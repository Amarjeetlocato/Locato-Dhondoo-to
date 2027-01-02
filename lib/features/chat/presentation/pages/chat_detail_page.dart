import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/features/chat/domain/entities/chat_message.dart';
import 'package:locato/features/chat/domain/entities/message_enums.dart';
import 'package:locato/features/chat/presentation/controllers/chat_provider.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/chat/presentation/widgets/message_bubble.dart';
import 'package:locato/features/chat/presentation/widgets/chat_ui_components.dart';
import 'package:locato/features/chat/presentation/widgets/chat_composer.dart';
import 'package:locato/features/chat/presentation/controllers/chat_presence_controller.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/core/media/services/media_picker_service.dart';
import 'package:locato/core/media/models/media_file.dart';
import 'package:locato/core/media/enums/media_type.dart' as core_media;
import 'package:locato/core/media/widgets/media_source_bottom_sheet.dart';
import 'package:locato/core/media/widgets/image_preview_screen.dart';
import 'package:locato/core/media/widgets/video_preview_screen.dart';
import 'package:locato/features/shop/presentation/widgets/verified_badge_avatar.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/core/utils/navigation_launcher.dart';
import 'package:locato/features/chat/presentation/pages/chat_profile_page.dart';
import 'package:locato/core/config/environment_config.dart';
import '../../../../l10n/app_localizations.dart';

class ChatDetailPage extends ConsumerStatefulWidget {
  final String conversationId;
  final String? receiverId;
  final String name, imageUrl;
  final Map<String, dynamic>? prefilledItem;

  const ChatDetailPage(
      {super.key,
      required this.conversationId,
      this.receiverId,
      required this.name,
      required this.imageUrl,
      this.prefilledItem});

  @override
  ConsumerState<ChatDetailPage> createState() => _ChatDetailPageState();
}

class _ChatDetailPageState extends ConsumerState<ChatDetailPage> {
  final _scrollController = ScrollController();
  final _searchController = TextEditingController();
  bool _isSearching = false;
  List<int> _searchResults = [];
  int _currentSearchIndex = -1;
  late ChatPresenceController _presenceController;
  Map<String, dynamic>? _pendingAttachment;

  bool _isSelectionMode = false;
  final Set<String> _selectedMessageIds = {};

  void _enterSelectionMode(String initialMessageId) {
    if (initialMessageId.isEmpty) return;
    setState(() {
      _isSelectionMode = true;
      _selectedMessageIds.add(initialMessageId);
    });
    HapticFeedback.mediumImpact();
  }

  void _exitSelectionMode() {
    setState(() {
      _isSelectionMode = false;
      _selectedMessageIds.clear();
    });
  }

  void _toggleMessageSelection(String messageId) {
    if (messageId.isEmpty) return;
    setState(() {
      if (_selectedMessageIds.contains(messageId)) {
        _selectedMessageIds.remove(messageId);
        if (_selectedMessageIds.isEmpty) {
          _isSelectionMode = false;
        }
      } else {
        _selectedMessageIds.add(messageId);
      }
    });
  }

  Future<void> _deleteSelectedMessages() async {
    if (_selectedMessageIds.isEmpty) return;

    final l10n = AppLocalizations.of(context)!;
    final count = _selectedMessageIds.length;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: Text(l10n.delete),
        content: Text(l10n.deleteSelectedMessagesConfirm(count)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx, false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx, true),
            child: Text(l10n.delete, style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm == true && mounted) {
      final idsToDelete = _selectedMessageIds.toList();
      _exitSelectionMode();

      for (final msgId in idsToDelete) {
        await ref
            .read(chatControllerProvider(widget.conversationId).notifier)
            .deleteMessage(msgId);
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.deletedMessagesSuccess(count))),
        );
      }
    }
  }

  void _copySelectedMessages(List<ChatMessage> allMessages) {
    if (_selectedMessageIds.isEmpty) return;
    final l10n = AppLocalizations.of(context)!;

    final selectedMsgs =
        allMessages.where((m) => _selectedMessageIds.contains(m.id)).toList();

    selectedMsgs.sort((a, b) => a.createdAt.compareTo(b.createdAt));

    final combinedText = selectedMsgs.map((m) => m.content).join('\n');
    Clipboard.setData(ClipboardData(text: combinedText));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.copiedToClipboard)),
    );
    _exitSelectionMode();
  }

  PreferredSizeWidget _buildSelectionAppBar(List<ChatMessage> messages) {
    final l10n = AppLocalizations.of(context)!;
    return AppBar(
      backgroundColor: Colors.blue.shade900,
      foregroundColor: Colors.white,
      leading: IconButton(
        icon: const Icon(Icons.close),
        onPressed: _exitSelectionMode,
      ),
      title: Text(
        l10n.selectedCount(_selectedMessageIds.length),
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
      ),
      actions: [
        if (_selectedMessageIds.isNotEmpty) ...[
          IconButton(
            icon: const Icon(Icons.copy),
            tooltip: l10n.copySelectedMessages,
            onPressed: () => _copySelectedMessages(messages),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
            tooltip: l10n.deleteSelectedMessages,
            onPressed: _deleteSelectedMessages,
          ),
        ],
        const SizedBox(width: 8),
      ],
    );
  }

  @override
  void initState() {
    super.initState();
    _presenceController = ref.read(chatPresenceProvider.notifier);
    _pendingAttachment = widget.prefilledItem;
    _handleLostData();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _presenceController.setActiveConversation(widget.conversationId);
      }
    });
  }

  Widget _buildPendingAttachmentPreview() {
    if (_pendingAttachment == null) return const SizedBox.shrink();
    final item = _pendingAttachment!;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    String title = '';
    String subtitle = '';
    String? imageUrl;
    IconData icon = Icons.attachment_rounded;
    Color iconColor = theme.colorScheme.primary;

    if (item.containsKey('productId') || item.containsKey('productName')) {
      title = item['name'] ?? item['productName'] ?? l10n.addProduct;
      final price = item['price'] ?? item['sellingPrice'];
      subtitle =
          price != null ? '₹$price • ${l10n.addProduct}' : l10n.addProduct;
      imageUrl = item['imageUrl'] ??
          (item['images'] is List && (item['images'] as List).isNotEmpty
              ? item['images'][0]
              : null);
      icon = Icons.shopping_bag_rounded;
    } else if (item.containsKey('serviceId') ||
        item.containsKey('serviceName')) {
      title = item['name'] ?? item['serviceName'] ?? l10n.services;
      final price = item['price'];
      subtitle = price != null ? '₹$price • ${l10n.services}' : l10n.services;
      imageUrl = item['imageUrl'];
      icon = Icons.handyman_rounded;
    } else if (item.containsKey('shopId')) {
      title = item['shopName'] ?? item['name'] ?? l10n.shop;
      subtitle = l10n.shop;
      imageUrl = item['logoUrl'] ?? item['imageUrl'];
      icon = Icons.storefront_rounded;
    } else if (item.containsKey('reelId')) {
      title = item['caption'] ?? l10n.reels;
      subtitle = l10n.reels;
      imageUrl = item['thumbnailUrl'];
      icon = Icons.video_collection_rounded;
    } else if (item.containsKey('orderId')) {
      title = '${l10n.orders} #${item['orderId']}';
      subtitle = l10n.orders;
      icon = Icons.receipt_long_rounded;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.6),
        border: Border(
          top: BorderSide(
              color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
              width: 0.8),
        ),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: imageUrl != null && imageUrl.isNotEmpty
                ? Image.network(
                    imageUrl,
                    width: 44,
                    height: 44,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 44,
                      height: 44,
                      color: iconColor.withValues(alpha: 0.1),
                      child: Icon(icon, color: iconColor, size: 22),
                    ),
                  )
                : Container(
                    width: 44,
                    height: 44,
                    color: iconColor.withValues(alpha: 0.1),
                    child: Icon(icon, color: iconColor, size: 22),
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: iconColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: iconColor,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Tooltip(
            message: l10n.removeAttachment,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () {
                  setState(() {
                    _pendingAttachment = null;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.all(6),
                  child: Icon(
                    Icons.close_rounded,
                    size: 20,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    Future.microtask(() {
      _presenceController.clearActiveConversation();
    });
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onSend(String text) {
    _onComposerInteraction();
    final replyingTo = ref.read(replyingToProvider(widget.conversationId));

    if (_pendingAttachment != null) {
      final item = _pendingAttachment!;
      final l10n = AppLocalizations.of(context)!;
      String? referenceId;
      String? referenceType;
      String defaultContent = '';

      if (item.containsKey('productId') || item.containsKey('productName')) {
        referenceId = (item['productId'] ?? item['id']).toString();
        referenceType = 'PRODUCT';
        defaultContent = item['name'] ?? item['productName'] ?? l10n.addProduct;
      } else if (item.containsKey('serviceId') ||
          item.containsKey('serviceName')) {
        referenceId = (item['serviceId'] ?? item['id']).toString();
        referenceType = 'SERVICE';
        defaultContent = item['name'] ?? item['serviceName'] ?? l10n.services;
      } else if (item.containsKey('reelId')) {
        referenceId = (item['reelId'] ?? item['id']).toString();
        referenceType = 'REEL';
        defaultContent = item['caption'] ?? l10n.reels;
      } else if (item.containsKey('shopId')) {
        referenceId = (item['shopId'] ?? item['id']).toString();
        referenceType = 'SHOP';
        defaultContent = item['shopName'] ?? l10n.shop;
      } else if (item.containsKey('orderId')) {
        referenceId = (item['orderId'] ?? item['id']).toString();
        referenceType = 'ORDER';
        defaultContent = '${l10n.orders} #${item['orderId']}';
      }

      if (referenceId != null && referenceType != null) {
        final msgType = MessageType.values.firstWhere(
          (e) => e.name == referenceType,
          orElse: () => MessageType.TEXT,
        );

        ref
            .read(chatControllerProvider(widget.conversationId).notifier)
            .sendMessage(
              defaultContent,
              type: msgType,
              referenceId: referenceId,
              referenceType: referenceType,
              replyingTo: replyingTo,
            );

        if (text.trim().isNotEmpty && text.trim() != defaultContent) {
          ref
              .read(chatControllerProvider(widget.conversationId).notifier)
              .sendMessage(
                text.trim(),
                type: MessageType.TEXT,
              );
        }

        setState(() {
          _pendingAttachment = null;
        });

        if (replyingTo != null) {
          ref
              .read(replyingToProvider(widget.conversationId).notifier)
              .update(null);
        }

        if (_scrollController.hasClients) {
          _scrollController.animateTo(
            0,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        }
        return;
      }
    }

    if (text.trim().isNotEmpty) {
      ref
          .read(chatControllerProvider(widget.conversationId).notifier)
          .sendMessage(
            text.trim(),
            replyingTo: replyingTo,
          );
      if (replyingTo != null) {
        ref
            .read(replyingToProvider(widget.conversationId).notifier)
            .update(null);
      }
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    }
  }

  void _scrollToMessage(String messageId) {
    final l10n = AppLocalizations.of(context)!;
    final chatAsync = ref.read(chatControllerProvider(widget.conversationId));
    if (!chatAsync.hasValue) return;

    final msgs = chatAsync.value!;
    final index = msgs.indexWhere((m) => m.id == messageId);
    if (index != -1) {
      _scrollController.animateTo(
        index * 100.0,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );

      ref
          .read(highlightedMessageIdProvider(widget.conversationId).notifier)
          .update(messageId);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.noDataFound)),
      );
    }
  }

  void _handleSearch(String query, List<ChatMessage> messages) {
    if (query.isEmpty) {
      setState(() {
        _searchResults = [];
        _currentSearchIndex = -1;
      });
      return;
    }

    final results = <int>[];
    for (int i = 0; i < messages.length; i++) {
      if (messages[i].content.toLowerCase().contains(query.toLowerCase())) {
        results.add(i);
      }
    }

    setState(() {
      _searchResults = results;
      _currentSearchIndex = results.isNotEmpty ? 0 : -1;
    });

    if (results.isNotEmpty) {
      _scrollToIndex(results[0]);
    }
  }

  void _scrollToIndex(int index) {
    _scrollController.animateTo(
      index * 80.0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  void _handleBackNavigation() {
    if (_isSelectionMode) {
      _exitSelectionMode();
      return;
    }
    if (_isSearching) {
      setState(() {
        _isSearching = false;
        _searchController.clear();
        _searchResults = [];
        _currentSearchIndex = -1;
      });
      return;
    }

    try {
      final router = GoRouter.of(context);
      final currentLoc = router.routeInformationProvider.value.uri.path;
      if (context.canPop() && currentLoc != AppRoutes.splash) {
        context.pop();
        return;
      }
    } catch (_) {}

    context.go(AppRoutes.chat);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    ref.listen(chatControllerProvider(widget.conversationId), (previous, next) {
      if (next.hasValue && next.value!.isNotEmpty) {
        final chatId = next.value!.first.chatId;
        if (chatId != null && chatId != widget.conversationId) {
          ref
              .read(chatPresenceProvider.notifier)
              .setBackendConversationId(chatId);
        }
      }
    });

    final chatAsync = ref.watch(chatControllerProvider(widget.conversationId));
    final typingStatus = ref.watch(typingStatusProvider(widget.conversationId));
    debugPrint(
        '🎨 [UI] ChatDetailPage rebuild. isTyping=${typingStatus.isTyping}');

    final replyingTo = ref.watch(replyingToProvider(widget.conversationId));
    final highlightedId =
        ref.watch(highlightedMessageIdProvider(widget.conversationId));

    final rId = widget.receiverId ?? widget.conversationId;
    final resolvedAsync = ref.watch(resolvedProfileProvider(rId));
    final cachedShop = ref.watch(resolvedShopProfileProvider(rId)).value;

    final isShop = (resolvedAsync.value?['isShop'] == true) ||
        (cachedShop?['logoUrl'] != null && cachedShop!['logoUrl']!.isNotEmpty);

    final rawName = resolvedAsync.value?['name'] ?? widget.name;
    final cleanName = (rawName != null &&
            rawName.toString().trim().isNotEmpty &&
            rawName != 'null' &&
            rawName != 'undefined')
        ? rawName.toString().trim()
        : null;

    final displayName = cleanName ?? (isShop ? l10n.shop : '');

    final rawImg = resolvedAsync.value?['image']?.toString();
    final displayImage =
        (rawImg != null && rawImg.isNotEmpty && rawImg != 'null')
            ? rawImg
            : (cachedShop?['businessLogoUrl']?.toString() ??
                cachedShop?['logoUrl']?.toString() ??
                (widget.imageUrl.isNotEmpty && widget.imageUrl != 'null'
                    ? widget.imageUrl
                    : 'assets/images/default_logo.png'));

    final isOnline = ref.watch(onlineStatusProvider(widget.conversationId));
    final isSelf = resolvedAsync.value?['isSelf'] ?? false;
    final user = ref.watch(authControllerProvider).value;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        _handleBackNavigation();
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.surface,
        appBar: _isSelectionMode
            ? _buildSelectionAppBar(chatAsync.value ?? [])
            : (_isSearching
                ? _buildSearchAppBar(chatAsync.value ?? [])
                : _buildAppBar(
                    context,
                    displayName,
                    displayImage,
                    isSelf ? false : isOnline,
                    isSelf ? false : typingStatus.isTyping,
                    rId,
                    isShop: isShop)),
        body: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  chatAsync.when(
                    data: (msgs) {
                      if (msgs.isEmpty) {
                        return ChatEmptyState(
                          title: l10n.noMessagesYet,
                          subtitle: l10n.startConversation,
                        );
                      }

                      final isolatedItems = _groupMessages(msgs, user?.userId);

                      return ListView.builder(
                        controller: _scrollController,
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        reverse: true,
                        itemCount: isolatedItems.length +
                            (typingStatus.isTyping ? 1 : 0),
                        addAutomaticKeepAlives: true,
                        itemBuilder: (context, index) {
                          if (typingStatus.isTyping && index == 0) {
                            return const TypingIndicator();
                          }

                          final item = isolatedItems[
                              typingStatus.isTyping ? index - 1 : index];

                          if (item is _DateItem) {
                            return ChatDateSeparator(date: item.date);
                          }

                          if (item is _UnreadDividerItem) {
                            return _buildUnreadDivider(
                                theme: Theme.of(context));
                          }

                          final msgItem = item as _MessageItem;
                          final m = msgItem.message;
                          final isMe = user != null &&
                              ((user.userId != null &&
                                      idsMatch(m.senderId, user.userId)) ||
                                  (user.email.isNotEmpty &&
                                      idsMatch(m.senderId, user.email)));

                          final repliedMessage = m.replyToMessageId != null
                              ? msgs.firstWhere(
                                  (element) => element.id == m.replyToMessageId,
                                  orElse: () => ChatMessage(
                                      id: 'deleted',
                                      senderId: '',
                                      receiverId: '',
                                      content: l10n.messageDeleted,
                                      createdAt: DateTime.now()))
                              : null;

                          return MessageBubble(
                            key: ValueKey(m.id.isEmpty ? m.localId : m.id),
                            message: m,
                            isMe: isMe,
                            position: msgItem.position,
                            content: _buildMessageContent(m, isMe),
                            repliedMessage: repliedMessage,
                            isHighlighted: m.id == highlightedId,
                            isSelected: _selectedMessageIds.contains(m.id),
                            isSelectionMode: _isSelectionMode,
                            onTap: _isSelectionMode
                                ? () => _toggleMessageSelection(m.id)
                                : null,
                            onReply: () {
                              ref
                                  .read(
                                      replyingToProvider(widget.conversationId)
                                          .notifier)
                                  .update(m);
                            },
                            onReplyTap: m.replyToMessageId != null
                                ? () => _scrollToMessage(m.replyToMessageId!)
                                : null,
                            contextMenuItems: [
                              PopupMenuItem(
                                  value: 'select',
                                  child: Row(children: [
                                    const Icon(Icons.checklist, size: 18),
                                    const SizedBox(width: 8),
                                    Text(l10n.selectMessages)
                                  ])),
                              PopupMenuItem(
                                  value: 'reply',
                                  child: Row(children: [
                                    const Icon(Icons.reply, size: 18),
                                    const SizedBox(width: 8),
                                    Text(l10n.reply)
                                  ])),
                              PopupMenuItem(
                                  value: 'copy',
                                  child: Row(children: [
                                    const Icon(Icons.copy, size: 18),
                                    const SizedBox(width: 8),
                                    Text(l10n.copy)
                                  ])),
                              if (isMe)
                                PopupMenuItem(
                                    value: 'delete',
                                    child: Row(children: [
                                      const Icon(Icons.delete_outline,
                                          color: Colors.red, size: 18),
                                      const SizedBox(width: 8),
                                      Text(l10n.delete,
                                          style: const TextStyle(
                                              color: Colors.red))
                                    ])),
                            ],
                            onContextMenuItemSelected: (value) async {
                              if (value == 'select') {
                                _enterSelectionMode(m.id);
                              } else if (value == 'reply') {
                                ref
                                    .read(replyingToProvider(
                                            widget.conversationId)
                                        .notifier)
                                    .update(m);
                              } else if (value == 'copy') {
                                Clipboard.setData(
                                    ClipboardData(text: m.content));
                                ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                        content: Text(l10n.copiedToClipboard),
                                        duration: const Duration(seconds: 1)));
                              } else if (value == 'delete') {
                                _enterSelectionMode(m.id);
                              }
                            },
                          );
                        },
                      );
                    },
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    error: (e, _) => Center(
                        child: Text(EnvironmentConfig.isProduction
                            ? l10n.somethingWentWrong
                            : '${l10n.somethingWentWrong}: $e')),
                  ),
                ],
              ),
            ),
            ChatComposer(
              onSend: _onSend,
              replyingTo: replyingTo,
              onCancelReply: () => ref
                  .read(replyingToProvider(widget.conversationId).notifier)
                  .update(null),
              attachmentPreview: _pendingAttachment != null
                  ? _buildPendingAttachmentPreview()
                  : null,
              canSendWithoutText: _pendingAttachment != null,
              onTyping: (typing) {
                if (typing) _onComposerInteraction();
                ref
                    .read(
                        chatControllerProvider(widget.conversationId).notifier)
                    .setTyping(typing);
              },
              onAttach: _onAttach,
            ),
          ],
        ),
      ),
    );
  }

  Widget? _buildMessageContent(ChatMessage m, bool isMe) {
    if (m.type == MessageType.TEXT ||
        m.type == MessageType.IMAGE ||
        m.type == MessageType.VIDEO ||
        m.type == MessageType.DOCUMENT ||
        m.type == MessageType.SYSTEM) {
      return null;
    }

    return ShareCard(
      referenceId: m.referenceId ?? '',
      referenceType: m.referenceType ?? m.type.name,
      title: m.content,
      isMe: isMe,
      onTap: () => _handleCardTap(m),
    );
  }

  Future<void> _handleLostData() async {
    final media = await MediaPickerService.retrieveLostData();
    if (media != null) {
      debugPrint("📸 [CAMERA] Recovered lost media: ${media.path}");
      if (mounted) {
        _showMediaPreview(media);
      }
    }
  }

  void _onAttach() async {
    final media = await MediaSourceBottomSheet.show(context);
    if (media != null && mounted) {
      _showMediaPreview(media);
    }
  }

  void _showMediaPreview(MediaFile media) {
    if (media.type == core_media.MediaType.image) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => ImagePreviewScreen(
            imagePath: media.path,
            onConfirm: () => _sendMedia(media),
          ),
        ),
      );
    } else {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => VideoPreviewScreen(
            videoPath: media.path,
            onConfirm: () => _sendMedia(media),
          ),
        ),
      );
    }
  }

  void _sendMedia(MediaFile media) {
    debugPrint("📤 [CHAT] Media confirmed for sending: ${media.path}");
    ref
        .read(chatControllerProvider(widget.conversationId).notifier)
        .sendMediaMessage(
          media,
          media.type == core_media.MediaType.image
              ? MessageType.IMAGE
              : MessageType.VIDEO,
        );
  }

  void _handleCardTap(ChatMessage m) {
    final type = m.referenceType ?? m.type.name;
    final id = m.referenceId;
    if (id == null) return;

    switch (type.toUpperCase()) {
      case 'PRODUCT':
        context.push('/product/${Uri.encodeComponent(id)}');
        break;
      case 'SERVICE':
        context.push('/service/${Uri.encodeComponent(id)}');
        break;
      case 'REEL':
        context.push('/reel/${Uri.encodeComponent(id)}');
        break;
      case 'SHOP':
        context.push('${AppRoutes.shop}/$id');
        break;
      case 'ORDER':
        context.push(AppRoutes.orders);
        break;
    }
  }

  PreferredSizeWidget _buildSearchAppBar(List<ChatMessage> messages) {
    final l10n = AppLocalizations.of(context)!;
    return AppBar(
      backgroundColor: Colors.white,
      leading: IconButton(
        icon: const Icon(Icons.close, color: Colors.black87),
        onPressed: () {
          setState(() {
            _isSearching = false;
            _searchController.clear();
            _searchResults = [];
            _currentSearchIndex = -1;
          });
        },
      ),
      title: TextField(
        controller: _searchController,
        autofocus: true,
        decoration: InputDecoration(
          hintText: '${l10n.searchMessages}...',
          border: InputBorder.none,
        ),
        onChanged: (val) => _handleSearch(val, messages),
      ),
      actions: [
        if (_searchResults.isNotEmpty) ...[
          Center(
              child: Text('${_currentSearchIndex + 1}/${_searchResults.length}',
                  style: const TextStyle(color: Colors.grey))),
          IconButton(
            icon: const Icon(Icons.keyboard_arrow_up, color: Colors.black87),
            onPressed: () {
              setState(() {
                _currentSearchIndex =
                    (_currentSearchIndex + 1) % _searchResults.length;
              });
              _scrollToIndex(_searchResults[_currentSearchIndex]);
            },
          ),
          IconButton(
            icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black87),
            onPressed: () {
              setState(() {
                _currentSearchIndex =
                    (_currentSearchIndex - 1 + _searchResults.length) %
                        _searchResults.length;
              });
              _scrollToIndex(_searchResults[_currentSearchIndex]);
            },
          ),
        ],
      ],
    );
  }

  Widget _buildUnreadDivider({required ThemeData theme}) {
    final l10n = AppLocalizations.of(context)!;
    return InkWell(
      onTap: () {
        // Jumping to unread is already implicitly where this is placed
        // But we can add a specific scroll if needed.
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Row(
          children: [
            Expanded(
                child: Divider(
                    color: theme.colorScheme.primary.withValues(alpha: 0.2))),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                    color: theme.colorScheme.primary.withValues(alpha: 0.2)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.arrow_downward,
                      size: 14, color: theme.colorScheme.primary),
                  const SizedBox(width: 8),
                  Text(
                    l10n.unread,
                    style: TextStyle(
                      color: theme.colorScheme.primary,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
                child: Divider(
                    color: theme.colorScheme.primary.withValues(alpha: 0.2))),
          ],
        ),
      ),
    );
  }

  void _onComposerInteraction() {
    // Clear unread divider locally when user interacts with composer
    Future.microtask(() {
      if (mounted) {
        ref
            .read(chatControllerProvider(widget.conversationId).notifier)
            .markAsReadLocally();
        ref
            .read(conversationControllerProvider.notifier)
            .markAsReadLocally(widget.conversationId);
      }
    });
  }

  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    String name,
    String image,
    bool online,
    bool isTyping,
    String userId, {
    bool isShop = false,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final isSelf =
        name.toLowerCase() == 'saved messages' || name == l10n.savedMessages;
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      scrolledUnderElevation: 1,
      leadingWidth: 40,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new_rounded,
            color: Colors.black87, size: 20),
        onPressed: _handleBackNavigation,
      ),
      titleSpacing: 0,
      title: InkWell(
        onTap: () => context.push('/chat/profile/$userId',
            extra: {'name': name, 'image': image}),
        child: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.black.withValues(alpha: 0.08),
                  width: 1.5,
                ),
              ),
              child: VerifiedBadgeAvatar(
                logoUrl: image,
                radius: 20,
                shopId: isSelf ? null : userId,
                shopName: name,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: Text(
                          isSelf ? l10n.savedMessages : name,
                          style: const TextStyle(
                              color: Colors.black87,
                              fontSize: 16,
                              fontWeight: FontWeight.bold),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (!isSelf && isShop) ...[
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE8F5E9),
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(
                                color: const Color(0xFF81C784), width: 0.8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Icon(Icons.storefront_rounded,
                                  size: 11, color: Color(0xFF2E7D32)),
                              SizedBox(width: 3),
                              Text(
                                'SHOP',
                                style: TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF2E7D32),
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                  if (!isSelf)
                    Text(
                      isTyping
                          ? l10n.typing.toLowerCase()
                          : (online ? l10n.online : l10n.offline),
                      style: TextStyle(
                          color:
                              isTyping || online ? Colors.green : Colors.grey,
                          fontSize: 11,
                          fontWeight: FontWeight.w600),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.search, color: Colors.black87),
          onPressed: () => setState(() => _isSearching = true),
        ),
        IconButton(
          icon:
              const Icon(Icons.call_outlined, color: Colors.black87, size: 22),
          onPressed: () {
            final profile = ref.read(resolvedProfileProvider(userId)).value;
            final phone = profile?['phone']?.toString();
            if (phone != null && phone.isNotEmpty) {
              NavigationLauncher.makePhoneCall(phone);
            } else {
              context.push('/chat/profile/$userId',
                  extra: {'name': name, 'image': image});
            }
          },
        ),
        _buildMenuButton(context, userId, name, image),
      ],
    );
  }

  Widget _buildMenuButton(BuildContext context, String targetUserId,
      String targetName, String targetImage) {
    final l10n = AppLocalizations.of(context)!;
    final blocked = ref.watch(blockedUsersProvider);
    final isBlocked = blocked.contains(targetUserId);

    return PopupMenuButton<String>(
      icon: const Icon(Icons.more_vert_rounded, color: Colors.black87),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      onSelected: (value) async {
        if (value == 'view_profile') {
          context.push('/chat/profile/$targetUserId',
              extra: {'name': targetName, 'image': targetImage});
        } else if (value == 'block') {
          if (isBlocked) {
            ref.read(blockedUsersProvider.notifier).toggle(targetUserId);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.unblockedUser(targetName))),
            );
          } else {
            showDialog(
              context: context,
              builder: (c) => AlertDialog(
                title: Text(l10n.blockUserQuestion(targetName)),
                content: Text(l10n.blockedContactsNotice),
                actions: [
                  TextButton(
                      onPressed: () => Navigator.pop(c),
                      child: Text(l10n.cancel)),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(c);
                      ref
                          .read(blockedUsersProvider.notifier)
                          .toggle(targetUserId);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(l10n.blockedUser(targetName))),
                      );
                    },
                    child: Text(l10n.blockUser,
                        style: const TextStyle(color: Colors.red)),
                  ),
                ],
              ),
            );
          }
        } else if (value == 'clear_chat') {
          showDialog(
            context: context,
            builder: (c) => AlertDialog(
              title: Text(l10n.clearChat),
              content: Text(l10n.clearChatConfirm),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(c),
                    child: Text(l10n.cancel)),
                TextButton(
                  onPressed: () async {
                    Navigator.pop(c);
                    await ref
                        .read(conversationControllerProvider.notifier)
                        .deleteConversation(targetUserId);
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content:
                                Text('${l10n.clearChat} ${l10n.successful}')),
                      );
                      context.go('/chat');
                    }
                  },
                  child: Text(l10n.clearChat,
                      style: const TextStyle(color: Colors.red)),
                ),
              ],
            ),
          );
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: 'view_profile',
          child: Row(
            children: [
              const Icon(Icons.person_outline, size: 20, color: Colors.black87),
              const SizedBox(width: 10),
              Text(l10n.viewProfile),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'block',
          child: Row(
            children: [
              Icon(Icons.block,
                  size: 20, color: isBlocked ? Colors.grey[700] : Colors.red),
              const SizedBox(width: 10),
              Text(
                isBlocked ? l10n.unblockUser(targetName) : l10n.blockUser,
                style:
                    TextStyle(color: isBlocked ? Colors.grey[700] : Colors.red),
              ),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'clear_chat',
          child: Row(
            children: [
              const Icon(Icons.delete_sweep_outlined,
                  size: 20, color: Colors.red),
              const SizedBox(width: 10),
              Text(l10n.clearChat, style: const TextStyle(color: Colors.red)),
            ],
          ),
        ),
      ],
    );
  }

  List<dynamic> _groupMessages(
      List<ChatMessage> messages, String? currentUserId) {
    if (messages.isEmpty) return [];

    final List<dynamic> items = [];
    bool unreadDividerAdded = false;

    for (int i = 0; i < messages.length; i++) {
      final current = messages[i];

      BubblePosition position = BubblePosition.single;

      if (i > 0 && i < messages.length - 1) {
        final prev = messages[i - 1]; // Newer
        final next = messages[i + 1]; // Older

        final isSameAsPrev = prev.senderId == current.senderId &&
            prev.createdAt.difference(current.createdAt).inMinutes < 5;
        final isSameAsNext = next.senderId == current.senderId &&
            current.createdAt.difference(next.createdAt).inMinutes < 5;

        if (isSameAsPrev && isSameAsNext) {
          position = BubblePosition.middle;
        } else if (isSameAsPrev) {
          position = BubblePosition.bottom;
        } else if (isSameAsNext) {
          position = BubblePosition.top;
        }
      } else if (i == 0 && messages.length > 1) {
        final next = messages[i + 1];
        if (next.senderId == current.senderId &&
            current.createdAt.difference(next.createdAt).inMinutes < 5) {
          position = BubblePosition.bottom;
        }
      } else if (i == messages.length - 1 && messages.length > 1) {
        final prev = messages[i - 1];
        if (prev.senderId == current.senderId &&
            prev.createdAt.difference(current.createdAt).inMinutes < 5) {
          position = BubblePosition.top;
        }
      }

      items.add(_MessageItem(current, position));

      if (!unreadDividerAdded &&
          current.status != MessageStatus.READ &&
          current.receiverId == currentUserId) {
        if (i == messages.length - 1 ||
            (messages[i + 1].status == MessageStatus.READ ||
                messages[i + 1].receiverId != currentUserId)) {
          items.add(_UnreadDividerItem());
          unreadDividerAdded = true;
        }
      }

      if (i == messages.length - 1) {
        items.add(_DateItem(current.createdAt));
      } else {
        final next = messages[i + 1];
        if (!_isSameDay(current.createdAt, next.createdAt)) {
          items.add(_DateItem(current.createdAt));
        }
      }
    }

    return items;
  }

  bool _isSameDay(DateTime d1, DateTime d2) {
    return d1.year == d2.year && d1.month == d2.month && d1.day == d2.day;
  }
}

class _UnreadDividerItem {}

class _MessageItem {
  final ChatMessage message;
  final BubblePosition position;
  _MessageItem(this.message, this.position);
}

class _DateItem {
  final DateTime date;
  _DateItem(this.date);
}
