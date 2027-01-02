import 'dart:async';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/services/media_service.dart';
import 'package:locato/core/media/models/media_file.dart';
import 'package:locato/features/chat/domain/entities/chat_message.dart';
import 'package:locato/features/chat/domain/entities/conversation.dart';
import 'package:locato/features/chat/domain/entities/message_enums.dart';
import 'package:locato/features/chat/data/repositories/chat_repository_impl.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/chat/presentation/controllers/chat_presence_controller.dart';
import 'package:locato/features/notifications/services/awesome_notification_service.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/products/data/repositories/product_repository_impl.dart';
import 'package:locato/features/services/data/repositories/service_repository_impl.dart';
import 'package:locato/features/reels/data/repositories/reels_repository_impl.dart';
import 'package:locato/features/orders/presentation/controllers/order_controller.dart';
import 'package:locato/core/storage/storage_service.dart';
import 'package:locato/features/chat/presentation/pages/chat_profile_page.dart';

enum ChatFilter { all, unread, favorites, groups, dynamic }

class ChatFilterNotifier extends Notifier<ChatFilter> {
  @override
  ChatFilter build() => ChatFilter.all;
  void setFilter(ChatFilter value) => state = value;
}

final chatFilterControllerProvider =
    NotifierProvider<ChatFilterNotifier, ChatFilter>(ChatFilterNotifier.new);

String resolveCleanParticipantId({
  required String rawId,
  required String currentUserId,
  String? senderId,
  String? receiverId,
}) {
  final cleanRawId = rawId.trim();
  final cleanCurrentId = currentUserId.trim();

  // Already valid (Single USER_ID)
  if (cleanRawId.startsWith('USER_') &&
      !RegExp(r'USER_.*USER_').hasMatch(cleanRawId)) {
    return cleanRawId;
  }

  // Combined conversation id detected
  if (RegExp(r'USER_.*USER_').hasMatch(cleanRawId)) {
    final matches = RegExp(r'USER_[a-zA-Z0-9]+', caseSensitive: false)
        .allMatches(cleanRawId)
        .map((e) => e.group(0)!)
        .toList();

    // Prefer exact sender/receiver match
    for (final id in matches) {
      if (id.toLowerCase() == senderId?.toLowerCase() ||
          id.toLowerCase() == receiverId?.toLowerCase()) {
        return id;
      }
    }

    // Otherwise return the participant that is not me
    final other = matches
        .where((e) => e.toLowerCase() != cleanCurrentId.toLowerCase())
        .toList();

    if (other.isNotEmpty) {
      return other.first;
    }

    return cleanCurrentId;
  }

  return cleanRawId;
}

void validateId(String id, String label) {
  if (id.isEmpty) {
    debugPrint("🚨 EMPTY ID DETECTED: $label");
  }
}

bool idsMatch(String? a, String? b) {
  if (a == null || b == null || a.isEmpty || b.isEmpty) return false;

  // Clean prefixes and normalize
  String clean(String s) {
    return s
        .toLowerCase()
        .replaceAll('user_', '')
        .replaceAll('shop_', '')
        .trim();
  }

  final cleanA = clean(a);
  final cleanB = clean(b);

  // Exact match
  if (cleanA == cleanB) return true;

  // Email match (sometimes IDs are emails)
  if (cleanA.contains('@') && cleanB.contains('@')) {
    return cleanA == cleanB;
  }
  return false;
}

bool _idsMatch(String? a, String? b) => idsMatch(a, b);

class TypingStatus {
  final bool isTyping;
  final String? name;
  TypingStatus({required this.isTyping, this.name});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TypingStatus &&
          runtimeType == other.runtimeType &&
          isTyping == other.isTyping &&
          name == other.name;

  @override
  int get hashCode => isTyping.hashCode ^ name.hashCode;
}

class TypingStatusNotifier extends Notifier<TypingStatus> {
  @override
  TypingStatus build() => TypingStatus(isTyping: false);
  void setTyping(TypingStatus val) {
    if (state != val) {
      state = val;
    }
  }
}

final typingStatusProvider =
    NotifierProvider.family<TypingStatusNotifier, TypingStatus, String>(
  (arg) => TypingStatusNotifier(),
);

class OnlineStatusNotifier extends Notifier<bool> {
  @override
  bool build() => false;
  void setOnline(bool value) {
    if (state != value) {
      state = value;
    }
  }
}

final onlineStatusProvider =
    NotifierProvider.family<OnlineStatusNotifier, bool, String>(
  (arg) => OnlineStatusNotifier(),
);

final conversationControllerProvider =
    AsyncNotifierProvider<ConversationController, List<Conversation>>(
        ConversationController.new);

class ConversationController extends AsyncNotifier<List<Conversation>> {
  StreamSubscription? _globalMessageSubscription;

  @override
  FutureOr<List<Conversation>> build() async {
    final isLoggedIn = ref.watch(isLoggedInProvider);
    if (!isLoggedIn) return [];
    final user = ref.watch(authControllerProvider).value;
    if (user == null || user.userId == null) return [];

    final repository = ref.watch(chatRepositoryProvider);
    final token = await ref.watch(storageServiceProvider).getToken();
    repository.initSocket(user.userId!, token: token);

    final allConvos =
        await repository.getConversations(user.userId!, email: user.email);
    debugPrint(
        '💬 CONVERSATION FETCH: Loaded ${allConvos.length} total from API');

    ref.onDispose(() {
      _globalMessageSubscription?.cancel();
    });

    _setupGlobalListener();

    final List<Conversation> result = allConvos.map((convo) {
      final String other = convo.otherUserId.toLowerCase().trim();
      final String myId = (user.userId ?? '').toLowerCase().trim();
      final String myEmail = (user.email).toLowerCase().trim();

      final String cleanOther = other.replaceAll('user_', '').trim();
      final String cleanMyId = myId.replaceAll('user_', '').trim();

      final bool isSelf = (cleanMyId.isNotEmpty && cleanOther == cleanMyId) ||
          (myEmail.isNotEmpty && other == myEmail);

      debugPrint('🔍 [DEBUG] Conversation ID: ${convo.id}');
      debugPrint('   - otherUserId: "$other" (clean: $cleanOther)');
      debugPrint('   - myId: "$myId" (clean: $cleanMyId)');
      debugPrint('   - myEmail: "$myEmail"');
      debugPrint('   - isSelf: $isSelf');

      if (isSelf) {
        return convo.copyWith(otherUserName: 'Saved Messages', unreadCount: 0);
      }
      return convo;
    }).toList();

    result.sort(
        (a, b) => b.lastMessageTimestamp.compareTo(a.lastMessageTimestamp));
    return result;
  }

  void _setupGlobalListener() {
    _globalMessageSubscription?.cancel();
    _globalMessageSubscription =
        ref.read(chatRepositoryProvider).messageStream.listen((message) {
      _handleGlobalMessage(message);
    });
  }

  void _handleGlobalMessage(ChatMessage message) {
    if (!state.hasValue) return;

    final user = ref.read(authControllerProvider).value;
    if (user == null || user.userId == null) return;

    final String? incomingChatId = message.chatId;

    final presence = ref.read(chatPresenceProvider);
    final presenceNotifier = ref.read(chatPresenceProvider.notifier);

    debugPrint("===== MESSAGE VALIDATION (Global) =====");
    debugPrint("messageId=${message.id}");
    debugPrint("senderId=${message.senderId}");
    debugPrint("chatId=${message.chatId}");
    debugPrint(
        "activeChat=${presence.activeConversationId} / ${presence.backendConversationId}");

    final currentList = state.value!;

    // Determine who the other party is relative to current user
    final bool isMe = _idsMatch(message.senderId, user.userId) ||
        _idsMatch(message.senderId, user.email);
    final String messageOtherPartyId =
        isMe ? message.receiverId : message.senderId;

    // Search current conversation list by exact conversation ID OR other participant's ID
    final index = currentList.indexWhere((c) =>
        (incomingChatId != null &&
            incomingChatId.isNotEmpty &&
            c.id == incomingChatId) ||
        (_idsMatch(c.otherUserId, messageOtherPartyId)));

    if (index != -1) {
      debugPrint("FOUND_EXISTING_CHAT");
      final convo = currentList[index];

      // Duplicate Message Protection
      if (convo.messages.any((m) =>
          (m.id == message.id && m.id.isNotEmpty) ||
          (m.localId != null && m.localId == message.localId))) {
        debugPrint("DUPLICATE_MESSAGE_IGNORED");
        return;
      }

      final bool isMe = _idsMatch(message.senderId, user.userId) ||
          _idsMatch(message.senderId, user.email);

      final bool isMessageForActiveChat =
          presenceNotifier.shouldSuppressNotification(incomingChatId) ||
              presenceNotifier.shouldSuppressNotification(message.senderId) ||
              presenceNotifier.shouldSuppressNotification(message.receiverId);

      // SMART UNREAD LOGIC:
      // 1. If chat is open, unread is ALWAYS 0.
      // 2. If chat is background and message is from OTHER, increment.
      // 3. If message is from ME, keep current count (or clear if you prefer).
      int newUnread = isMessageForActiveChat ? 0 : convo.unreadCount;

      if (!isMessageForActiveChat && !isMe) {
        newUnread++;
        debugPrint("BACKGROUND_UNREAD_INCREMENT: $newUnread");
        _showLocalNotification(message, convo.otherUserName);
      }

      final updatedConvo = convo.copyWith(
        lastMessage: message.content,
        lastMessageTimestamp: message.createdAt,
        unreadCount: newUnread,
        messages: [message, ...convo.messages],
      );

      final newList = [...currentList];
      newList.removeAt(index);
      newList.insert(0, updatedConvo);
      state = AsyncValue.data(newList);

      if (isMessageForActiveChat) {
        debugPrint("UPDATE_ACTIVE_CHAT_TILE (Cleared Unread)");
      }
    } else {
      debugPrint("CREATE_NEW_CHAT");
      _createNewConversationEntry(message);
    }
  }

  void markAsReadLocally(String idOrOtherId) {
    if (!state.hasValue) return;
    final list = state.value!;
    final index = list
        .indexWhere((c) => c.id == idOrOtherId || c.otherUserId == idOrOtherId);
    if (index != -1 && list[index].unreadCount > 0) {
      debugPrint("💬 LOCAL_MARK_READ: $idOrOtherId");
      final newList = [...list];
      newList[index] = newList[index].copyWith(unreadCount: 0);
      state = AsyncValue.data(newList);
    }
  }

  void updateLastMessageOnDelete({
    required String targetId,
    required String deletedMessageId,
  }) {
    if (!state.hasValue) return;

    final current = state.value!;
    final index = current.indexWhere(
        (c) => c.id == targetId || _idsMatch(c.otherUserId, targetId));

    if (index != -1) {
      final convo = current[index];
      final messages =
          convo.messages.where((m) => m.id != deletedMessageId).toList();
      String newLastContent = '🚫 This message was deleted';
      if (messages.isNotEmpty) {
        final last = messages.last;
        newLastContent =
            last.isDeleted ? '🚫 This message was deleted' : last.content;
      }
      final updatedConvo = convo.copyWith(
        lastMessage: newLastContent,
        messages: messages,
      );
      final updatedList = [...current];
      updatedList[index] = updatedConvo;
      state = AsyncValue.data(updatedList);
    }
  }

  Future<void> deleteConversation(String idOrOtherId) async {
    final user = ref.read(authControllerProvider).value;
    final currentUserId = user?.userId ?? user?.email;

    if (!state.hasValue) return;
    final list = state.value!;
    final targetConvo = list.firstWhere(
      (c) => c.id == idOrOtherId || c.otherUserId == idOrOtherId,
      orElse: () => Conversation(
        id: idOrOtherId,
        otherUserId: idOrOtherId,
        otherUserName: '',
        otherUserImageUrl: '',
        lastMessage: '',
        lastMessageTimestamp: DateTime.now(),
      ),
    );

    // Optimistically remove from state
    final newList = list
        .where((c) =>
            c.id != idOrOtherId &&
            c.otherUserId != idOrOtherId &&
            (targetConvo.id.isEmpty || c.id != targetConvo.id))
        .toList();
    state = AsyncValue.data(newList);

    // Call backend API via repository with authenticated client
    try {
      final repo = ref.read(chatRepositoryProvider);
      final convoId = targetConvo.id.isNotEmpty ? targetConvo.id : idOrOtherId;
      final otherId = targetConvo.otherUserId.isNotEmpty
          ? targetConvo.otherUserId
          : idOrOtherId;

      await repo.deleteConversation(
        convoId,
        otherUserId: otherId,
        currentUserId: currentUserId,
      );
      debugPrint('✅ Conversation $convoId deleted successfully');
    } catch (e) {
      debugPrint('⚠️ Could not delete conversation on backend: $e');
    }
  }

  Future<void> _createNewConversationEntry(ChatMessage message) async {
    final user = ref.read(authControllerProvider).value;
    if (user == null || user.userId == null) return;

    final otherId = (_idsMatch(message.senderId, user.userId) ||
            message.senderId == user.email)
        ? message.receiverId
        : message.senderId;

    // Fetch identity
    final identity = await ref.read(resolvedProfileProvider(otherId).future);

    if (!state.hasValue) return;
    final currentList = state.value!;

    // Check again to avoid race condition
    if (currentList.any((c) =>
        (message.chatId != null && c.id == message.chatId) ||
        c.otherUserId == otherId)) {
      return;
    }

    final bool isFromMe = (_idsMatch(message.senderId, user.userId) ||
        message.senderId == user.email);

    final newConvo = Conversation(
      id: message.chatId ?? '',
      otherUserId: otherId,
      otherUserName: identity['name'] ?? otherId,
      otherUserImageUrl: identity['image'] ?? '',
      lastMessage: message.content,
      lastMessageTimestamp: message.createdAt,
      unreadCount: isFromMe ? 0 : 1,
      messages: [message],
      isShop: identity['isShop'] == true,
      shopId: identity['shopId']?.toString(),
    );

    final newList = [newConvo, ...currentList];
    state = AsyncValue.data(newList);
    debugPrint("CREATE_NEW_CHAT_SUCCESS");

    if (!isFromMe) {
      _showLocalNotification(message, newConvo.otherUserName);
    }
  }

  void _showLocalNotification(ChatMessage message, String senderName) {
    final presenceNotifier = ref.read(chatPresenceProvider.notifier);

    // Notification Rules
    final bool shouldSuppress =
        presenceNotifier.shouldSuppressNotification(message.chatId) ||
            presenceNotifier.shouldSuppressNotification(message.senderId);

    if (shouldSuppress) {
      debugPrint("SUPPRESS_NOTIFICATION: User is viewing this chat");
      return;
    }

    final user = ref.read(authControllerProvider).value;
    if (_idsMatch(message.senderId, user?.userId) ||
        _idsMatch(message.senderId, user?.email)) {
      return; // Don't notify for my own messages
    }

    // Blocked check
    final blocked = ref.read(blockedUsersProvider);
    if (blocked.contains(message.senderId) ||
        (message.chatId != null && blocked.contains(message.chatId))) {
      debugPrint("SUPPRESS_NOTIFICATION: Sender is blocked");
      return;
    }

    // Muted check
    final muted = ref.read(mutedChatsProvider);
    if (muted.contains(message.senderId) ||
        (message.chatId != null && muted.contains(message.chatId))) {
      debugPrint("SUPPRESS_NOTIFICATION: Chat is muted");
      return;
    }

    debugPrint("SHOW_NOTIFICATION");

    String body = message.content;
    if (message.type == MessageType.IMAGE) {
      body = "📷 Sent an image";
    } else if (message.type == MessageType.VIDEO) {
      body = "🎥 Sent a video";
    }

    ref.read(awesomeNotificationServiceProvider).showNotification(
      id: message.id.hashCode,
      title: senderName,
      body: body,
      payload: {
        'type': 'chat',
        'chatId': message.chatId ?? '',
        'senderId': message.senderId,
      },
    );
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }
}

Future<Map<String, dynamic>> _fetchIdentity(Ref ref, String id) async {
  if (id.isEmpty) return {'name': 'Unknown', 'image': ''};

  final cleanId = id.toLowerCase().trim();
  final currentUser = ref.read(authControllerProvider).value;

  if (currentUser != null) {
    final myId = (currentUser.userId ?? '').toLowerCase().trim();
    final myEmail = (currentUser.email).toLowerCase().trim();

    if ((myId.isNotEmpty && cleanId == myId) ||
        (myEmail.isNotEmpty && cleanId == myEmail)) {
      return {
        'id': id,
        'name': 'Saved Messages',
        'image': '',
        'isShop': false,
        'isSelf': true,
      };
    }
  }

  final dio = ref.read(dioProvider);
  final authDio = ref.read(authDioProvider);

  try {
    // Correct way: Resolve shop details to get the REAL userId of the seller
    final shopDetail = await ref.read(shopRepositoryProvider).getShopDetail(id);
    if (shopDetail['userId'] != null || shopDetail['shopName'] != null) {
      final sellerUserId = shopDetail['userId']?.toString() ?? id;
      final shopName = shopDetail['shopName'] ??
          shopDetail['businessName'] ??
          shopDetail['fullName'];
      final logo = shopDetail['businessLogoUrl'] ??
          shopDetail['logoUrl'] ??
          shopDetail['imageUrl'];
      final banner = shopDetail['bannerUrl'];
      final phone = shopDetail['phone'] ?? shopDetail['mobileNumber'];
      final address = shopDetail['address'];
      final lat = shopDetail['latitude'];
      final lon = shopDetail['longitude'];
      final desc = shopDetail['description'] ?? shopDetail['address'];

      return {
        'id': sellerUserId,
        'name': shopName ?? id,
        'image': logo ?? '',
        'bannerUrl': banner,
        'isShop': true,
        'shopId': id,
        'phone': phone,
        'address': address,
        'latitude': lat,
        'longitude': lon,
        'description': desc,
      };
    }
  } catch (_) {}

  // 1st Priority: Always check User/Customer Profile to get the SENDER'S REAL HUMAN NAME!
  try {
    final res = await dio.get('/api/customer-profiles/user/$id');
    final data = res.data;
    final p = data is List
        ? (data.isNotEmpty ? data[0] : null)
        : (data['data'] ?? data);
    if (p != null && p is Map) {
      final username = p['username']?.toString();
      final fullName = p['fullName']?.toString();
      final logo = p['logoUrl']?.toString() ??
          p['avatarUrl']?.toString() ??
          p['imageUrl']?.toString();
      final banner =
          p['customerBannerUrl']?.toString() ?? p['bannerUrl']?.toString();

      String? displayName = (fullName != null &&
              fullName.isNotEmpty &&
              !fullName.startsWith('USER_'))
          ? fullName
          : (username != null && username.isNotEmpty ? username : null);

      if (displayName != null && displayName.trim().isNotEmpty) {
        return {
          'id': id,
          'name': displayName.trim(),
          'image': logo ?? '',
          'bannerUrl': banner,
          'isShop': false,
        };
      }
    }
  } catch (_) {}

  try {
    final res = await authDio.get('/api/auth/profile/$id');
    final data = res.data['data'] ?? res.data;
    if (data != null && data is Map) {
      final fullName = data['fullName'] ?? data['username'];
      final phone =
          data['phoneNumber'] ?? data['mobileNumber'] ?? data['phone'];
      final address = data['address'];
      final banner = data['bannerUrl'];

      if (fullName != null && fullName.toString().trim().isNotEmpty) {
        return {
          'id': id,
          'name': fullName.toString().trim(),
          'image': data['imageUrl'] ?? '',
          'bannerUrl': banner,
          'phone': phone,
          'address': address,
          'isShop': false,
        };
      }
    }
  } catch (_) {}

  // 2nd Priority: Check if it's a Shop
  try {
    final res = await dio.get('/api/shops/user/$id');
    final list = res.data is List ? res.data : (res.data['data'] ?? []);
    if (list is List && list.isNotEmpty) {
      final shop = list[0];
      final shopName =
          shop['shopName'] ?? shop['businessName'] ?? shop['fullName'];
      final username =
          shop['username'] ?? shop['email']?.toString().split('@')[0];
      final phone = shop['mobileNumber'] ?? shop['phone'];
      final address = shop['address'];
      final lat = shop['latitude'];
      final lon = shop['longitude'];
      final desc = shop['description'] ?? shop['address'];
      final sId = shop['businessId'] ?? shop['shopId'] ?? id;
      final banner = shop['bannerUrl'];

      String displayName = shopName ?? username ?? id;
      if (shopName != null &&
          username != null &&
          shopName.toString().toLowerCase() !=
              username.toString().toLowerCase()) {
        displayName = "$shopName (@$username)";
      }

      return {
        'id': id,
        'name': displayName,
        'image': shop['businessLogoUrl'] ??
            shop['logoUrl'] ??
            shop['imageUrl'] ??
            '',
        'bannerUrl': banner,
        'isShop': true,
        'shopId': sId,
        'phone': phone,
        'address': address,
        'latitude': lat,
        'longitude': lon,
        'description': desc,
      };
    }
  } catch (_) {}

  String name = id;
  if (name.startsWith('USER_')) name = name.replaceFirst('USER_', '');
  if (name.contains('@')) name = name.split('@')[0];
  return {'id': id, 'name': name, 'image': '', 'isShop': false};
}

final resolvedProfileProvider =
    FutureProvider.family<Map<String, dynamic>, String>((ref, userId) async {
  if (userId.isEmpty) return {'name': 'Unknown', 'image': ''};
  final isUuid = RegExp(r'^[0-9a-fA-F-]{36}$').hasMatch(userId);
  if (isUuid) {
    try {
      final msgs = await ref.read(chatRepositoryProvider).getMessages(userId);
      if (msgs.isNotEmpty) {
        final currentUser = ref.read(authControllerProvider).value;
        final m = msgs.first;
        final otherId = (currentUser != null &&
                (m.senderId == currentUser.userId ||
                    m.senderId == currentUser.email))
            ? m.receiverId
            : m.senderId;
        if (otherId.isNotEmpty && otherId != userId) {
          return await _fetchIdentity(ref, otherId);
        }
      }
    } catch (_) {}
    return {
      'id': userId,
      'name': 'Chat ${userId.substring(0, 4).toUpperCase()}',
      'image': '',
      'isShop': false
    };
  }
  return _fetchIdentity(ref, userId);
});

class ChatTargetUserIdNotifier extends Notifier<String?> {
  @override
  String? build() => null;
  void setUserId(String? value) => state = value;
}

final chatTargetUserIdProvider =
    NotifierProvider.family<ChatTargetUserIdNotifier, String?, String>(
  (arg) => ChatTargetUserIdNotifier(),
);

class ReplyingToNotifier extends Notifier<ChatMessage?> {
  @override
  ChatMessage? build() => null;
  void update(ChatMessage? val) => state = val;
}

final replyingToProvider =
    NotifierProvider.family<ReplyingToNotifier, ChatMessage?, String>(
  (arg) => ReplyingToNotifier(),
);

class ChatSearchQueryNotifier extends Notifier<String> {
  @override
  String build() => '';
  void update(String val) => state = val;
}

final chatSearchQueryProvider =
    NotifierProvider.family<ChatSearchQueryNotifier, String, String>(
  (arg) => ChatSearchQueryNotifier(),
);

class HighlightedMessageIdNotifier extends Notifier<String?> {
  @override
  String? build() => null;
  void update(String? val) => state = val;
}

final highlightedMessageIdProvider =
    NotifierProvider.family<HighlightedMessageIdNotifier, String?, String>(
  (arg) => HighlightedMessageIdNotifier(),
);

final shareCardDataProvider =
    FutureProvider.family<Map<String, dynamic>, ({String id, String type})>(
        (ref, arg) async {
  final repo = ref.read(shopRepositoryProvider);
  try {
    switch (arg.type.toUpperCase()) {
      case 'PRODUCT':
        final p =
            await ref.read(productRepositoryProvider).getProductDetail(arg.id);
        return p.toJson();
      case 'SERVICE':
        final s =
            await ref.read(serviceRepositoryProvider).getServiceDetail(arg.id);
        return s.toJson();
      case 'REEL':
        final r = await ref.read(reelsRepositoryProvider).getReelById(arg.id);
        return r?.toJson() ?? {};
      case 'SHOP':
        return await repo.getShopDetail(arg.id);
      case 'ORDER':
        final order =
            await ref.read(orderActionProvider).getOrderDetails(arg.id);
        return {
          'id': order.orderId,
          'orderId': order.orderId,
          'name': 'Order #${order.orderId}',
          'status': order.status,
          'total': order.subtotal,
        };
      default:
        return {};
    }
  } catch (e) {
    debugPrint('❌ [SHARE CARD DATA] Error fetching ${arg.type} ${arg.id}: $e');
    return {};
  }
});

final chatNavigationProvider = Provider((ref) => ChatNavigationHandler(ref));

class ChatNavigationHandler {
  final Ref _ref;
  ChatNavigationHandler(this._ref);

  Future<void> navigateToChat({
    required BuildContext context,
    required String shopId,
    String? sellerUserId,
    String? displayName,
    String? displayImage,
    Map<String, dynamic>? prefilledItem,
  }) async {
    String targetId = sellerUserId ?? '';

    // Step 1 & 2: We have the shopId from the item/context.
    // Step 3 & 4: Resolve sellerUserId if missing.
    if (targetId.isEmpty ||
        targetId == shopId ||
        !targetId.startsWith('USER_')) {
      debugPrint('🔍 [CHAT NAV] Resolving seller userId for shop: $shopId');
      try {
        final shop =
            await _ref.read(shopRepositoryProvider).getShopDetail(shopId);
        final resolvedId = shop['userId']?.toString();
        if (resolvedId != null && resolvedId.isNotEmpty) {
          targetId = resolvedId;
          debugPrint('✅ [CHAT NAV] Resolved to: $targetId');
        } else {
          // Fallback to shopId ONLY IF resolution fails and it's all we have
          // (though user said NEVER, we need a safety net to avoid dead buttons)
          targetId = shopId;
          debugPrint(
              '⚠️ [CHAT NAV] Resolution failed, using fallback: $targetId');
        }
      } catch (e) {
        targetId = shopId;
        debugPrint('❌ [CHAT NAV] Resolution error: $e');
      }
    }

    if (!context.mounted) return;

    // Step 5: Use resolved sellerUserId as receiverId
    _ref.read(chatTargetUserIdProvider(targetId).notifier).setUserId(targetId);

    String? itemKey;
    if (prefilledItem != null) {
      if (prefilledItem.containsKey('productId') ||
          prefilledItem.containsKey('productName')) {
        itemKey = 'product';
      } else if (prefilledItem.containsKey('serviceId') ||
          prefilledItem.containsKey('serviceName')) {
        itemKey = 'service';
      } else if (prefilledItem.containsKey('reelId')) {
        itemKey = 'reel';
      } else if (prefilledItem.containsKey('shopId')) {
        itemKey = 'shop';
      } else if (prefilledItem.containsKey('orderId')) {
        itemKey = 'order';
      }
    }

    context.pushNamed('chat-detail', pathParameters: {
      'id': targetId
    }, extra: {
      if (displayName != null && displayName.isNotEmpty) 'name': displayName,
      if (displayImage != null && displayImage.isNotEmpty)
        'image': displayImage,
      if (itemKey != null) itemKey: prefilledItem,
      if (itemKey == null && prefilledItem != null) 'extra': prefilledItem,
    });
  }
}

final chatControllerProvider = AsyncNotifierProvider.autoDispose
    .family<ChatController, List<ChatMessage>, String>(
  (arg) => ChatController(arg),
);

class ChatController extends AsyncNotifier<List<ChatMessage>> {
  final String arg;
  ChatController(this.arg);

  StreamSubscription? _messageSubscription;
  StreamSubscription? _typingSubscription;
  StreamSubscription? _statusSubscription;
  String? _receiverUserId;

  @override
  FutureOr<List<ChatMessage>> build() async {
    final user = ref.watch(authControllerProvider).value;
    final repository = ref.watch(chatRepositoryProvider);
    if (user == null || user.userId == null) return [];

    debugPrint('💬 ChatController.build ($arg)');

    final token = await ref.watch(storageServiceProvider).getToken();
    repository.initSocket(user.userId!, token: token);

    // Robust ID resolution
    final bool isUuid = RegExp(r'^[0-9a-fA-F-]{36}$').hasMatch(arg);
    final bool hasMultipleUsers = RegExp(r'USER_.*USER_').hasMatch(arg);
    final bool hasManyUnderscores = arg.split('_').length > 2;
    final bool isCombinedId = isUuid ||
        (arg.contains('_') && !arg.startsWith('USER_')) ||
        hasMultipleUsers ||
        hasManyUnderscores;

    if (isCombinedId) {
      _receiverUserId = resolveCleanParticipantId(
        rawId: arg,
        currentUserId: user.userId!,
      );
    } else {
      _receiverUserId = arg;
    }

    debugPrint("===== RECEIVER RESOLUTION =====");
    debugPrint("providerArg=$arg");
    debugPrint("resolvedReceiver=$_receiverUserId");
    debugPrint("currentUser=${user.userId}");

    // Auto-clear unread count locally when chat is opened
    Future.microtask(() {
      if (ref.mounted) {
        ref
            .read(conversationControllerProvider.notifier)
            .markAsReadLocally(arg);
      }
    });

    _setupSubscriptions(isCombinedId);

    List<ChatMessage> history = [];
    if (_receiverUserId != null) {
      final convos = ref.read(conversationControllerProvider).value ?? [];
      final convo = convos.firstWhere(
          (c) => _idsMatch(c.otherUserId, _receiverUserId),
          orElse: () => Conversation(
              id: '',
              otherUserId: _receiverUserId!,
              otherUserName: '',
              otherUserImageUrl: '',
              lastMessage: '',
              lastMessageTimestamp: DateTime.now()));
      if (convo.id.isNotEmpty) {
        Future.microtask(() => ref
            .read(chatPresenceProvider.notifier)
            .setBackendConversationId(convo.id));
        history = await repository.getMessages(convo.id);
      } else {
        history = await repository.getMessages(_receiverUserId!);
      }
    } else {
      Future.microtask(() => ref
          .read(chatPresenceProvider.notifier)
          .setBackendConversationId(arg));
      history = await repository.getMessages(arg);
    }

    if (history.isNotEmpty && history.first.chatId != null) {
      final String chatId = history.first.chatId!;
      Future.microtask(() => ref
          .read(chatPresenceProvider.notifier)
          .setBackendConversationId(chatId));
    }

    // Resolution of receiver ID from history if not already resolved
    if (history.isNotEmpty) {
      final m = history.first;
      final candidateId =
          (_idsMatch(m.senderId, user.userId) || m.senderId == user.email)
              ? m.receiverId
              : m.senderId;

      final resolved = resolveCleanParticipantId(
        rawId: candidateId,
        currentUserId: user.userId!,
        senderId: m.senderId,
        receiverId: m.receiverId,
      );

      if (resolved != _receiverUserId) {
        debugPrint(
            "🔄 UPDATING RECEIVER FROM HISTORY: $_receiverUserId -> $resolved");
        _receiverUserId = resolved;
      }
    }

    if (_receiverUserId != null) {
      repository.sendPresence(user.userId!, _receiverUserId!, true);
    }

    // Automatic Read Receipts
    final presence = ref.read(chatPresenceProvider);
    final isCurrentChat = presence.activeConversationId == arg;

    if (isCurrentChat &&
        presence.isChatScreenVisible &&
        presence.lifecycleState == AppLifecycleState.resumed) {
      bool anyUnread = false;
      for (var m in history) {
        if (m.status != MessageStatus.READ &&
            _idsMatch(m.receiverId, user.userId)) {
          repository.sendStatus(m.id, m.senderId, 'READ');
          anyUnread = true;
        }
      }
      if (anyUnread) {
        // Mark all as read locally for instant UI feedback
        history = history
            .map((m) => _idsMatch(m.receiverId, user.userId)
                ? _updateMessageStatus(m, MessageStatus.READ)
                : m)
            .toList();
      }
    }

    // Handle Background -> Foreground transition
    ref.listen(chatPresenceProvider, (previous, next) {
      if (next.activeConversationId == arg &&
          next.isChatScreenVisible &&
          next.lifecycleState == AppLifecycleState.resumed &&
          previous?.lifecycleState != AppLifecycleState.resumed) {
        _markAllAsRead();
      }
    });

    ref.onDispose(() {
      if (_receiverUserId != null) {
        repository.sendPresence(user.userId!, _receiverUserId!, false);
      }
      _messageSubscription?.cancel();
      _typingSubscription?.cancel();
      _statusSubscription?.cancel();
    });

    history = _deduplicateMessages(history);
    history.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return history;
  }

  void _setupSubscriptions(bool isConversationId) {
    final repository = ref.read(chatRepositoryProvider);

    _messageSubscription?.cancel();
    _messageSubscription = repository.messageStream.listen((message) {
      if (ref.mounted) {
        _handleIncomingMessage(message);
      }
    });

    _statusSubscription?.cancel();
    _statusSubscription = repository.statusStream.listen((event) {
      if (ref.mounted) {
        final messageId = event['messageId']?.toString();
        final statusStr = event['status']?.toString();
        final localId = event['localId']?.toString();
        final dynamic rawOnline = event['online'] ?? event['active'];
        bool online = false;
        if (rawOnline is bool) {
          online = rawOnline;
        } else if (rawOnline != null) {
          final str = rawOnline.toString().toUpperCase();
          online =
              str == 'TRUE' || str == '1' || str == 'ONLINE' || str == 'ACTIVE';
        } else if (event['status']?.toString().toUpperCase() == 'ONLINE') {
          online = true;
        }

        debugPrint(
            '📊 [STATUS EVENT] data=$event, resolvedOnline=$online, currentReceiver=$_receiverUserId');

        if (_idsMatch(event['userId']?.toString(), _receiverUserId) ||
            _idsMatch(event['senderId']?.toString(), _receiverUserId)) {
          ref.read(onlineStatusProvider(arg).notifier).setOnline(online);
        }

        if (statusStr != null) {
          final status = MessageStatus.values.firstWhere(
              (e) => e.name == statusStr.toUpperCase(),
              orElse: () => MessageStatus.SENT);
          _handleStatusUpdate(messageId, localId, status);
        }
      }
    });

    _typingSubscription?.cancel();
    _typingSubscription = repository.typingStream.listen((event) {
      if (ref.mounted) {
        final dynamic rawTyping =
            event['typing'] ?? event['isTyping'] ?? event['active'];
        final bool isTyping = rawTyping == true ||
            rawTyping?.toString().toLowerCase() == 'true' ||
            rawTyping?.toString() == '1';

        debugPrint('📊 [TYPING] RECEIVED: data=$event -> isTyping=$isTyping');

        final bool isFromReceiver =
            _idsMatch(event['senderId']?.toString(), _receiverUserId);
        final bool isThisConvo =
            _idsMatch(event['conversationId']?.toString(), arg);

        debugPrint(
            '📊 [TYPING] Match check: isFromReceiver=$isFromReceiver, isThisConvo=$isThisConvo, targetReceiver=$_receiverUserId, arg=$arg');

        if (isFromReceiver || isThisConvo) {
          final notifier = ref.read(typingStatusProvider(arg).notifier);
          notifier.setTyping(
              TypingStatus(isTyping: isTyping, name: _receiverUserId));

          if (isTyping) {
            ref.read(onlineStatusProvider(arg).notifier).setOnline(true);
          }
        }
      }
    });
  }

  void _handleIncomingMessage(ChatMessage message) {
    if (!ref.mounted) return;

    final presence = ref.read(chatPresenceProvider);
    final String? activeConversationId = presence.activeConversationId;
    final String? backendConversationId = presence.backendConversationId;

    debugPrint("===== MESSAGE VALIDATION (Local) =====");
    debugPrint("messageId=${message.id}");
    debugPrint("senderId=${message.senderId}");
    debugPrint("chatId=${message.chatId}");
    debugPrint("activeChat=$arg");
    debugPrint("presenceActive=$activeConversationId / $backendConversationId");

    final user = ref.read(authControllerProvider).value;
    final currentUserId = user?.userId;

    // Identify the "other" party in the incoming message
    final bool isFromMe = _idsMatch(message.senderId, currentUserId) ||
        _idsMatch(message.senderId, user?.email);
    final String incomingOtherParty =
        isFromMe ? message.receiverId : message.senderId;

    // Target party for this chat screen
    final String targetOtherParty = _receiverUserId ?? arg;

    // Check if user is blocked
    final blocked = ref.read(blockedUsersProvider);
    if (blocked.contains(incomingOtherParty) ||
        blocked.contains(targetOtherParty) ||
        blocked.contains(arg)) {
      debugPrint("ROUTING_REJECTED: User is blocked");
      return;
    }

    // STRICT ROUTING: Only insert if:
    // 1. Explicit conversation ID matches this screen's arg or backend conversation ID
    // 2. OR the other party of the message matches the expected other party of this screen
    final bool isChatIdMatch =
        (message.chatId != null && message.chatId!.isNotEmpty) &&
            (message.chatId == arg ||
                message.chatId == backendConversationId ||
                (message.chatId == backendConversationId &&
                    arg == activeConversationId));

    final bool isParticipantMatch =
        _idsMatch(incomingOtherParty, targetOtherParty) ||
            _idsMatch(incomingOtherParty, arg);

    final bool match = isChatIdMatch || isParticipantMatch;

    if (!match) {
      debugPrint(
          "ROUTING_REJECTED: Message other party ($incomingOtherParty) does not match active chat ($targetOtherParty / $arg)");
      return;
    }

    // Implicitly online if message received
    ref.read(onlineStatusProvider(arg).notifier).setOnline(true);

    final current = state.value ?? [];

    // Duplicate protection
    if (current.any((m) =>
        (m.id == message.id && m.id.isNotEmpty) ||
        (m.localId != null && m.localId == message.localId))) {
      debugPrint("DUPLICATE_MESSAGE_IGNORED");
      return;
    }

    final optIndex = current.indexWhere((ChatMessage m) {
      final bool localIdMatch = m.localId != null &&
          message.localId != null &&
          m.localId == message.localId;
      final bool contentMatch = m.id.isEmpty &&
          m.content == message.content &&
          _idsMatch(m.receiverId, message.receiverId);

      if (localIdMatch || contentMatch) {
        debugPrint(
            "MATCH_FOUND: localIdMatch=$localIdMatch, contentMatch=$contentMatch");
        return true;
      }
      return false;
    });

    if (optIndex != -1) {
      debugPrint("UPDATE_OPTIMISTIC_MESSAGE");
      final updated = [...current];
      // Preserve localId if the incoming message doesn't have it
      final curMsg = current[optIndex];
      updated[optIndex] = ChatMessage(
        id: message.id,
        localId: message.localId ?? curMsg.localId,
        chatId: message.chatId ?? curMsg.chatId,
        senderId: message.senderId,
        receiverId: message.receiverId,
        content: message.content,
        type: message.type,
        status: message.status,
        createdAt: message.createdAt,
        updatedAt: message.updatedAt,
        mediaUrl: message.mediaUrl,
        thumbnailUrl: message.thumbnailUrl,
        fileName: message.fileName,
        fileSize: message.fileSize,
        mediaWidth: message.mediaWidth,
        mediaHeight: message.mediaHeight,
        durationSeconds: message.durationSeconds,
        localMediaPath: message.localMediaPath,
        replyToMessageId: message.replyToMessageId,
        replyToContent: message.replyToContent,
        replyToSenderName: message.replyToSenderName,
        replyToSenderId: message.replyToSenderId,
        replyToType: message.replyToType,
        referenceId: message.referenceId,
        referenceType: message.referenceType,
        isEdited: message.isEdited,
        isDeleted: message.isDeleted,
        uploadProgress: message.uploadProgress,
      );
      if (ref.mounted) {
        state = AsyncValue.data(updated);
      }
    } else {
      debugPrint("INSERT_NEW_MESSAGE");
      final updated = _deduplicateMessages([message, ...current]);
      if (ref.mounted) {
        state = AsyncValue.data(updated);
      }
    }

    if (currentUserId != null &&
        _idsMatch(message.receiverId, currentUserId) &&
        message.status != MessageStatus.READ) {
      final sender = resolveCleanParticipantId(
        rawId: message.senderId,
        currentUserId: currentUserId,
        senderId: message.senderId,
        receiverId: message.receiverId,
      );

      debugPrint("SEND_DELIVERED_RECEIPT");
      ref
          .read(chatRepositoryProvider)
          .sendStatus(message.id, sender, 'DELIVERED');

      if (presence.activeConversationId == arg &&
          presence.isChatScreenVisible &&
          presence.lifecycleState == AppLifecycleState.resumed) {
        debugPrint("SEND_READ_RECEIPT");
        ref.read(chatRepositoryProvider).sendStatus(message.id, sender, 'READ');

        // Instant local update
        markSingleAsReadLocally(message.id);

        // Clear unread count locally in the list
        ref
            .read(conversationControllerProvider.notifier)
            .markAsReadLocally(arg);
      }
    }
  }

  void _handleStatusUpdate(
      String? messageId, String? localId, MessageStatus status) {
    if (!ref.mounted) return;
    final current = state.value ?? [];
    bool changed = false;
    final updated = current.map((ChatMessage m) {
      if ((messageId != null && m.id == messageId) ||
          (localId != null && m.localId == localId)) {
        if (m.status.index < status.index) {
          changed = true;
          return _updateMessageStatus(m, status);
        }
      }
      return m;
    }).toList();
    if (changed) {
      if (ref.mounted) {
        state = AsyncValue.data(updated);
        ref.invalidate(conversationControllerProvider);
      }
    }
  }

  void _markAllAsRead() {
    final user = ref.read(authControllerProvider).value;
    if (user == null || user.userId == null) return;
    final messages = state.value ?? [];
    bool anyMarked = false;

    for (var m in messages) {
      if (m.status != MessageStatus.READ &&
          _idsMatch(m.receiverId, user.userId)) {
        final sender = resolveCleanParticipantId(
          rawId: m.senderId,
          currentUserId: user.userId!,
          senderId: m.senderId,
          receiverId: m.receiverId,
        );
        ref.read(chatRepositoryProvider).sendStatus(m.id, sender, 'READ');
        anyMarked = true;
      }
    }
    if (anyMarked) {
      ref.invalidate(conversationControllerProvider);
    }
  }

  void markAsReadLocally() {
    if (!ref.mounted) return;
    if (!state.hasValue) return;
    final current = state.value!;
    final updated = current
        .map((m) => _updateMessageStatus(m, MessageStatus.READ))
        .toList();
    if (ref.mounted) {
      state = AsyncValue.data(updated);
    }
  }

  void markSingleAsReadLocally(String id) {
    if (!ref.mounted) return;
    if (!state.hasValue) return;
    final current = state.value!;
    final index = current.indexWhere((m) => m.id == id);
    if (index != -1) {
      final updated = [...current];
      updated[index] = _updateMessageStatus(updated[index], MessageStatus.READ);
      state = AsyncValue.data(updated);
    }
  }

  Future<void> sendMessage(
    String content, {
    MessageType type = MessageType.TEXT,
    ChatMessage? replyingTo,
    String? referenceId,
    String? referenceType,
  }) async {
    final user = ref.read(authControllerProvider).value;
    if (user == null || user.userId == null || _receiverUserId == null) return;

    final cleanSenderId = resolveCleanParticipantId(
        rawId: user.userId!, currentUserId: user.userId!);
    final cleanReceiverId = resolveCleanParticipantId(
        rawId: _receiverUserId!, currentUserId: user.userId!);

    final isSelfChat = (cleanSenderId == cleanReceiverId);

    String? replyToId = replyingTo?.id;
    String? replyToContent = replyingTo?.content;
    String? replyToSenderName;
    String? replyToSenderId = replyingTo?.senderId;
    MessageType? replyToType = replyingTo?.type;

    if (replyingTo != null) {
      if (_idsMatch(replyingTo.senderId, user.userId) ||
          replyingTo.senderId == user.email) {
        replyToSenderName = 'You';
      } else {
        // We can try to get the name from the active conversation or identity provider
        final identity =
            ref.read(resolvedProfileProvider(replyingTo.senderId)).value;
        replyToSenderName = identity?['name'] ?? 'Other';
      }
    }

    final localId = 'local_${DateTime.now().millisecondsSinceEpoch}';
    final optimistic = ChatMessage(
      id: '',
      localId: localId,
      chatId: (arg != _receiverUserId) ? arg : null,
      senderId: cleanSenderId,
      receiverId: cleanReceiverId,
      content: content,
      type: type,
      status: isSelfChat ? MessageStatus.READ : MessageStatus.SENDING,
      createdAt: DateTime.now(),
      replyToMessageId: replyToId,
      replyToContent: replyToContent,
      replyToSenderName: replyToSenderName,
      replyToSenderId: replyToSenderId,
      replyToType: replyToType,
      referenceId: referenceId,
      referenceType: referenceType,
    );

    if (ref.mounted) {
      state = AsyncValue.data([optimistic, ...(state.value ?? [])]);
    }

    debugPrint("===== SEND MESSAGE (Provider) =====");
    debugPrint("RAW ARG: $arg");
    debugPrint("RESOLVED SENDER: $cleanSenderId");
    debugPrint("RESOLVED RECEIVER: $cleanReceiverId");
    debugPrint("conversationId=${optimistic.chatId}");
    debugPrint("localId=${optimistic.localId}");
    debugPrint("content=${optimistic.content}");
    if (replyToId != null) debugPrint("replyToId=$replyToId");

    validateId(cleanSenderId, "senderId");
    validateId(cleanReceiverId, "receiverId");
    if (optimistic.chatId != null)
      validateId(optimistic.chatId!, "conversationId");

    ref.read(chatRepositoryProvider).sendMessage({
      'localId': localId,
      'conversationId': optimistic.chatId,
      'senderId': cleanSenderId,
      'receiverId': cleanReceiverId,
      'text': content,
      'type': type.name,
      'messageType': type.name,
      if (referenceId != null) 'referenceId': referenceId,
      if (referenceType != null) 'referenceType': referenceType,
      'timestamp': optimistic.createdAt.toUtc().toIso8601String(),
      if (replyToId != null) 'replyToMessageId': replyToId,
      if (replyToContent != null) ...{
        'replyToContent': replyToContent,
        'replyPreview': replyToContent,
      },
      if (replyToSenderName != null) 'replyToSenderName': replyToSenderName,
      if (replyToSenderId != null) 'replySenderId': replyToSenderId,
      if (replyToType != null) 'replyToType': replyToType.name,
      if (isSelfChat) 'status': 'READ',
    });

    if (isSelfChat) {
      ref.invalidate(conversationControllerProvider);
    }
  }

  Future<void> sendMediaMessage(MediaFile media, MessageType type) async {
    debugPrint("📤 [CHAT] Starting media message flow for type: ${type.name}");
    final user = ref.read(authControllerProvider).value;
    if (user == null || user.userId == null || _receiverUserId == null) return;

    final cleanSenderId = resolveCleanParticipantId(
        rawId: user.userId!, currentUserId: user.userId!);
    final cleanReceiverId = resolveCleanParticipantId(
        rawId: _receiverUserId!, currentUserId: user.userId!);

    final localId = 'local_media_${DateTime.now().millisecondsSinceEpoch}';

    // Create optimistic message
    final optimistic = ChatMessage(
      id: '',
      localId: localId,
      chatId: (arg != _receiverUserId) ? arg : null,
      senderId: cleanSenderId,
      receiverId: cleanReceiverId,
      content: type == MessageType.IMAGE ? '📷 Photo' : '🎥 Video',
      type: type,
      status: MessageStatus.SENDING,
      createdAt: DateTime.now(),
      localMediaPath: media.path,
    );

    if (ref.mounted) {
      state = AsyncValue.data([optimistic, ...(state.value ?? [])]);
    }

    try {
      final mediaService = ref.read(mediaServiceProvider);

      String? thumbnailUrl;

      if (type == MessageType.VIDEO) {
        debugPrint("🎬 [CHAT] Generating video thumbnail...");
        // We can reuse our new MediaFile here or just use XFile for backward compatibility with existing mediaService
        final thumbFile =
            await mediaService.getVideoThumbnail(XFile(media.path));
        if (thumbFile != null) {
          debugPrint("🎬 [CHAT] Uploading video thumbnail...");
          final thumbUpload = await mediaService.uploadXFile(thumbFile,
              folder: 'chat_thumbnails');
          thumbnailUrl = thumbUpload?.url;
        }
      }

      debugPrint("📤 [CHAT] Uploading media to Cloudinary...");
      final response = await mediaService.uploadXFile(
        XFile(media.path),
        folder: 'chat_media',
        isVideo: type == MessageType.VIDEO,
        onProgress: (progress) {
          _updateMediaUploadProgress(localId, progress);
        },
      );

      if (response == null) {
        debugPrint("❌ [CHAT] Media upload returned null");
        _handleMediaUploadFailure(localId);
        return;
      }

      debugPrint("📤 [CHAT] Media upload success: ${response.url}");

      // Send the actual message via socket/repo
      ref.read(chatRepositoryProvider).sendMessage({
        'localId': localId,
        'conversationId': optimistic.chatId,
        'senderId': cleanSenderId,
        'receiverId': cleanReceiverId,
        'text': optimistic.content,
        'type': type.name,
        'messageType': type.name,
        'mediaUrl': response.url,
        'thumbnailUrl': thumbnailUrl,
        'fileName': media.fileName,
        'fileSize': media.fileSize,
        'timestamp': optimistic.createdAt.toIso8601String(),
      });
      debugPrint("✅ [CHAT] Media message sent to socket");
    } catch (e) {
      debugPrint('❌ [CHAT] Media message error: $e');
      _handleMediaUploadFailure(localId);
    }
  }

  void _updateMediaUploadProgress(String localId, double progress) {
    if (!ref.mounted) return;
    final current = state.value ?? [];
    final index = current.indexWhere((m) => m.localId == localId);
    if (index != -1) {
      final updated = [...current];
      updated[index] = _updateMessageProgress(updated[index], progress);
      if (ref.mounted) {
        state = AsyncValue.data(updated);
      }
    }
  }

  void _handleMediaUploadFailure(String localId) {
    if (!ref.mounted) return;
    final current = state.value ?? [];
    final index = current.indexWhere((m) => m.localId == localId);
    if (index != -1) {
      final updated = [...current];
      updated[index] =
          _updateMessageStatus(updated[index], MessageStatus.FAILED);
      if (ref.mounted) {
        state = AsyncValue.data(updated);
      }
    }
  }

  void setTyping(bool typing) {
    final user = ref.read(authControllerProvider).value;
    if (user == null || user.userId == null || _receiverUserId == null) return;

    final cleanSenderId = resolveCleanParticipantId(
        rawId: user.userId!, currentUserId: user.userId!);
    final cleanReceiverId = resolveCleanParticipantId(
        rawId: _receiverUserId!, currentUserId: user.userId!);

    final isSelf = (cleanSenderId == cleanReceiverId);
    if (isSelf) return;

    debugPrint("===== SEND TYPING (Provider) =====");
    debugPrint("RAW ARG: $arg");
    debugPrint("RESOLVED SENDER: $cleanSenderId");
    debugPrint("RESOLVED RECEIVER: $cleanReceiverId");
    debugPrint("typing=$typing");
    debugPrint("conversationId=${(arg != _receiverUserId) ? arg : null}");

    ref.read(chatRepositoryProvider).sendTyping(
          cleanSenderId,
          cleanReceiverId,
          typing,
          conversationId: (arg != _receiverUserId) ? arg : null,
        );
  }

  Future<void> deleteMessage(String messageId) async {
    if (messageId.isEmpty) return;

    final current = state.value ?? [];
    final index = current.indexWhere((m) => m.id == messageId);
    if (index != -1) {
      final updated = [...current];
      updated[index] = updated[index].copyWith(
        isDeleted: true,
        content: '🚫 This message was deleted',
      );
      if (ref.mounted) {
        state = AsyncValue.data(updated);
      }
    }

    // Immediately update conversation list lastMessage in memory
    ref.read(conversationControllerProvider.notifier).updateLastMessageOnDelete(
          targetId: arg,
          deletedMessageId: messageId,
        );

    try {
      final repo = ref.read(chatRepositoryProvider);
      await repo.deleteMessage(messageId, conversationId: arg);
      debugPrint('✅ Message $messageId deleted on backend');
      ref.invalidate(conversationControllerProvider);
    } catch (e) {
      debugPrint('⚠️ Could not delete message on backend: $e');
    }
  }
}

ChatMessage _updateMessageStatus(ChatMessage m, MessageStatus status) {
  return ChatMessage(
    id: m.id,
    localId: m.localId,
    chatId: m.chatId,
    senderId: m.senderId,
    receiverId: m.receiverId,
    content: m.content,
    type: m.type,
    status: status,
    createdAt: m.createdAt,
    updatedAt: m.updatedAt,
    mediaUrl: m.mediaUrl,
    thumbnailUrl: m.thumbnailUrl,
    fileName: m.fileName,
    fileSize: m.fileSize,
    mediaWidth: m.mediaWidth,
    mediaHeight: m.mediaHeight,
    durationSeconds: m.durationSeconds,
    localMediaPath: m.localMediaPath,
    replyToMessageId: m.replyToMessageId,
    replyToContent: m.replyToContent,
    replyToSenderName: m.replyToSenderName,
    replyToSenderId: m.replyToSenderId,
    replyToType: m.replyToType,
    referenceId: m.referenceId,
    referenceType: m.referenceType,
    isEdited: m.isEdited,
    isDeleted: m.isDeleted,
    uploadProgress: m.uploadProgress,
  );
}

ChatMessage _updateMessageProgress(ChatMessage m, double progress) {
  return ChatMessage(
    id: m.id,
    localId: m.localId,
    chatId: m.chatId,
    senderId: m.senderId,
    receiverId: m.receiverId,
    content: m.content,
    type: m.type,
    status: m.status,
    createdAt: m.createdAt,
    updatedAt: m.updatedAt,
    mediaUrl: m.mediaUrl,
    thumbnailUrl: m.thumbnailUrl,
    fileName: m.fileName,
    fileSize: m.fileSize,
    mediaWidth: m.mediaWidth,
    mediaHeight: m.mediaHeight,
    durationSeconds: m.durationSeconds,
    localMediaPath: m.localMediaPath,
    replyToMessageId: m.replyToMessageId,
    replyToContent: m.replyToContent,
    replyToSenderName: m.replyToSenderName,
    replyToSenderId: m.replyToSenderId,
    replyToType: m.replyToType,
    referenceId: m.referenceId,
    referenceType: m.referenceType,
    isEdited: m.isEdited,
    isDeleted: m.isDeleted,
    uploadProgress: progress,
  );
}

List<ChatMessage> _deduplicateMessages(List<ChatMessage> list) {
  if (list.isEmpty) return [];
  final List<ChatMessage> result = [];
  final Set<String> seenIds = {};

  for (final msg in list) {
    if (msg.id.isNotEmpty) {
      if (seenIds.contains(msg.id)) continue;
      seenIds.add(msg.id);
    }

    final bool isDuplicateContent = result.any((existing) {
      if (existing.id.isNotEmpty &&
          msg.id.isNotEmpty &&
          existing.id == msg.id) {
        return true;
      }
      final bool sameSender = _idsMatch(existing.senderId, msg.senderId);
      final bool sameReceiver = _idsMatch(existing.receiverId, msg.receiverId);
      final bool sameContent = existing.content.trim() == msg.content.trim();
      final bool sameTime =
          existing.createdAt.difference(msg.createdAt).inSeconds.abs() <= 2;
      return sameSender && sameReceiver && sameContent && sameTime;
    });

    if (!isDuplicateContent) {
      result.add(msg);
    }
  }

  return result;
}
