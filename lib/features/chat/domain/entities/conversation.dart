import 'package:locato/features/chat/domain/entities/chat_message.dart';
import 'package:locato/features/chat/domain/entities/message_enums.dart';

class Conversation {
  final String id;
  final String otherUserId;
  final String otherUserName;
  final String otherUserImageUrl;
  final String lastMessage;
  final DateTime lastMessageTimestamp;
  final int unreadCount;
  final List<ChatMessage> messages;
  final bool isShop;
  final String? shopId;

  Conversation({
    required this.id,
    required this.otherUserId,
    required this.otherUserName,
    required this.otherUserImageUrl,
    required this.lastMessage,
    required this.lastMessageTimestamp,
    this.unreadCount = 0,
    this.messages = const [],
    this.isShop = false,
    this.shopId,
  });

  factory Conversation.fromJson(Map<String, dynamic> json,
      {String? currentUserId, String? currentUserEmail}) {
    final id = (json['conversationId'] ?? json['id'] ?? '').toString();
    final List<dynamic> participants = json['participants'] ?? [];

    String otherId = 'Unknown';
    String otherName = '';
    String otherImage = '';
    dynamic otherParticipant;

    if (participants.isNotEmpty) {
      final String myId = currentUserId?.toLowerCase().trim() ?? '';
      final String myEmail = currentUserEmail?.toLowerCase().trim() ?? '';

      otherParticipant = participants.firstWhere(
        (p) {
          final pId = (p is Map) ? (p['userId'] ?? p['id'] ?? p['email']) : p;
          final String pidStr = pId?.toString().toLowerCase().trim() ?? '';
          if (pidStr.isEmpty) return false;

          final String cleanPid = pidStr.replaceAll('user_', '').trim();
          final String cleanMyId = myId.replaceAll('user_', '').trim();

          if (pidStr.contains('_') &&
              (myId.isNotEmpty &&
                      (pidStr.contains(myId) || cleanPid.contains(cleanMyId)) ||
                  myEmail.isNotEmpty && pidStr.contains(myEmail))) {
            final parts = pidStr.split('_');
            final hasOther = parts.any((part) {
              final cleanPart =
                  part.toLowerCase().trim().replaceAll('user', '');
              return cleanPart.isNotEmpty &&
                  cleanPart != cleanMyId &&
                  cleanPart != myEmail;
            });
            if (hasOther) return true;
          }

          final bool isMe = (cleanMyId.isNotEmpty && cleanPid == cleanMyId) ||
              (myEmail.isNotEmpty && pidStr == myEmail);
          return !isMe;
        },
        orElse: () => null,
      );

      otherParticipant ??= participants.first;

      if (otherParticipant is Map) {
        otherId = (otherParticipant['userId'] ??
                otherParticipant['email'] ??
                otherParticipant['id'] ??
                '')
            .toString();
      } else {
        otherId = otherParticipant.toString();
      }

      if (RegExp(r'USER_.*USER_', caseSensitive: false).hasMatch(otherId) ||
          (otherId.contains('_') &&
              !otherId.toLowerCase().startsWith('user_'))) {
        final matches = RegExp(r'USER_[a-zA-Z0-9]+', caseSensitive: false)
            .allMatches(otherId)
            .map((e) => e.group(0)!)
            .toList();

        if (matches.isNotEmpty) {
          otherId = matches.firstWhere(
            (p) =>
                p.toLowerCase().trim() != myId &&
                p.toLowerCase().trim() != myEmail,
            orElse: () => matches.first,
          );
        } else if (otherId.contains('_')) {
          final parts = otherId.split('_');
          otherId = parts.firstWhere(
            (p) =>
                p.toLowerCase().trim() != myId &&
                p.toLowerCase().trim() != myEmail,
            orElse: () => parts.first,
          );
        }
      }

      otherId = otherId.trim();
      otherName = (otherParticipant is Map)
          ? (otherParticipant['shopName'] ??
              otherParticipant['fullName'] ??
              otherParticipant['name'] ??
              '')
          : '';
      otherImage = (otherParticipant is Map)
          ? (otherParticipant['logoUrl'] ?? otherParticipant['imageUrl'] ?? '')
          : '';
    }

    if (otherName.isEmpty) {
      otherName = json['otherUserName'] ?? '';
      if (otherName.isEmpty) {
        otherName = otherId.contains('@') ? otherId.split('@')[0] : otherId;
        if (otherName.startsWith('USER_'))
          otherName = otherName.replaceFirst('USER_', '');
      }
    }

    if (otherImage.isEmpty) {
      otherImage = json['otherUserImageUrl'] ?? '';
    }

    final List<dynamic> messagesJson = json['messages'] ?? [];
    final List<ChatMessage> messagesList =
        messagesJson.map((m) => ChatMessage.fromJson(m)).toList();

    String displayLastMessage = json['lastMessage'] ?? '';
    DateTime displayTimestamp = DateTime.now();

    DateTime parseDate(dynamic value) {
      if (value == null) return DateTime.now();
      if (value is DateTime) return value.toLocal();
      if (value is int) {
        if (value < 10000000000) {
          return DateTime.fromMillisecondsSinceEpoch(value * 1000).toLocal();
        }
        return DateTime.fromMillisecondsSinceEpoch(value).toLocal();
      }
      final str = value.toString().trim();
      if (str.isEmpty) return DateTime.now();
      try {
        final parsed = DateTime.tryParse(str);
        if (parsed != null) {
          if (!str.endsWith('Z') && !RegExp(r'[+-]\d\d:?\d\d$').hasMatch(str)) {
            return DateTime.utc(
              parsed.year,
              parsed.month,
              parsed.day,
              parsed.hour,
              parsed.minute,
              parsed.second,
              parsed.millisecond,
              parsed.microsecond,
            ).toLocal();
          }
          return parsed.toLocal();
        }
      } catch (_) {}
      return DateTime.now();
    }

    if (json['lastMessageTimestamp'] != null) {
      displayTimestamp = parseDate(json['lastMessageTimestamp']);
    } else if (json['timestamp'] != null) {
      displayTimestamp = parseDate(json['timestamp']);
    }

    if (messagesList.isNotEmpty) {
      final sortedMessages = List<ChatMessage>.from(messagesList);
      sortedMessages.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      final actualLast = sortedMessages.first;

      if (displayLastMessage.isEmpty) {
        if (actualLast.type == MessageType.IMAGE) {
          displayLastMessage = '📷 Photo';
        } else if (actualLast.type == MessageType.VIDEO) {
          displayLastMessage = '🎥 Video';
        } else {
          displayLastMessage = actualLast.content;
        }
      }
      if (actualLast.createdAt.isAfter(displayTimestamp)) {
        displayTimestamp = actualLast.createdAt;
      }
    }

    final bool isShop = (otherParticipant is Map)
        ? (otherParticipant['isShop'] == true ||
            otherParticipant['shopId'] != null ||
            otherParticipant['businessId'] != null)
        : (json['isShop'] == true ||
            json['shopId'] != null ||
            json['businessId'] != null);
    final String? shopId = (otherParticipant is Map)
        ? (otherParticipant['shopId'] ?? otherParticipant['businessId'])
            ?.toString()
        : (json['shopId'] ?? json['businessId'])?.toString();

    return Conversation(
      id: id,
      otherUserId: otherId,
      otherUserName: otherName,
      otherUserImageUrl: otherImage,
      lastMessage: displayLastMessage,
      lastMessageTimestamp: displayTimestamp,
      unreadCount: json['unreadCount'] ?? 0,
      messages: messagesList,
      isShop: isShop,
      shopId: shopId,
    );
  }

  Conversation copyWith({
    String? id,
    String? otherUserId,
    String? otherUserName,
    String? otherUserImageUrl,
    String? lastMessage,
    DateTime? lastMessageTimestamp,
    int? unreadCount,
    List<ChatMessage>? messages,
    bool? isShop,
    String? shopId,
  }) {
    return Conversation(
      id: id ?? this.id,
      otherUserId: otherUserId ?? this.otherUserId,
      otherUserName: otherUserName ?? this.otherUserName,
      otherUserImageUrl: otherUserImageUrl ?? this.otherUserImageUrl,
      lastMessage: lastMessage ?? this.lastMessage,
      lastMessageTimestamp: lastMessageTimestamp ?? this.lastMessageTimestamp,
      unreadCount: unreadCount ?? this.unreadCount,
      messages: messages ?? this.messages,
      isShop: isShop ?? this.isShop,
      shopId: shopId ?? this.shopId,
    );
  }
}
