import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:locato/features/chat/domain/entities/conversation.dart';
import 'package:locato/features/chat/presentation/controllers/chat_provider.dart';
import 'package:locato/features/shell/presentation/special/avatar/business_avatar_widget.dart';
import 'package:locato/features/shell/presentation/special/avatar/customer_avatar_widget.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/shop/presentation/widgets/verified_badge_avatar.dart';
import 'package:locato/l10n/app_localizations.dart';

class ChatListWidget extends ConsumerWidget {
  final List<Conversation> conversations;
  final String currentUserEmail;
  final String currentUserId;

  const ChatListWidget({
    super.key,
    required this.conversations,
    required this.currentUserEmail,
    required this.currentUserId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListView.separated(
      padding: EdgeInsets.zero,
      itemCount: conversations.length,
      separatorBuilder: (context, index) =>
          const Divider(height: 1, indent: 84, color: Color(0xFFF1F1F1)),
      itemBuilder: (context, index) {
        final convo = conversations[index];
        bool isLastMessageFromMe = false;
        if (convo.messages.isNotEmpty) {
          final lastMsg = convo.messages.first;
          isLastMessageFromMe = lastMsg.senderId.toLowerCase() ==
                  currentUserEmail.toLowerCase() ||
              lastMsg.senderId.toLowerCase() == currentUserId.toLowerCase();
        }

        return _ConversationTile(
          convo: convo,
          isLastMessageFromMe: isLastMessageFromMe,
        );
      },
    );
  }
}

class _ConversationTile extends ConsumerWidget {
  final Conversation convo;
  final bool isLastMessageFromMe;

  const _ConversationTile({
    required this.convo,
    required this.isLastMessageFromMe,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resolvedAsync = ref.watch(resolvedProfileProvider(convo.otherUserId));
    final cachedShop =
        ref.watch(resolvedShopProfileProvider(convo.otherUserId)).value;
    final l10n = AppLocalizations.of(context)!;

    final displayName = resolvedAsync.value?['name'] ?? convo.otherUserName;
    final rawImage = resolvedAsync.value?['image'] ?? convo.otherUserImageUrl;
    final displayImage = (rawImage.isNotEmpty && rawImage != 'null')
        ? rawImage
        : (cachedShop?['logoUrl'] ?? '');
    final isSelf = displayName.toLowerCase() == 'saved messages' ||
        displayName == l10n.savedMessages;
    final time = _formatTimestamp(convo.lastMessageTimestamp, context);
    final bool isShop =
        (resolvedAsync.value?['isShop'] == true) || convo.isShop;

    return InkWell(
      onTap: () => context.push('/chat/detail/${convo.id}', extra: {
        'receiverId': convo.otherUserId,
        'name': displayName,
        'image': displayImage,
        'isShop': isShop,
        'shopId': resolvedAsync.value?['shopId'] ?? convo.shopId,
      }),
      onLongPress: () async {
        final confirm = await showDialog<bool>(
          context: context,
          builder: (dialogCtx) => AlertDialog(
            title: Text(l10n.deleteChat),
            content: Text(l10n.deleteChatConfirm),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogCtx, false),
                child: Text(l10n.cancel),
              ),
              TextButton(
                onPressed: () => Navigator.pop(dialogCtx, true),
                child: Text(l10n.deleteChat,
                    style: const TextStyle(color: Colors.red)),
              ),
            ],
          ),
        );

        if (confirm == true && context.mounted) {
          await ref
              .read(conversationControllerProvider.notifier)
              .deleteConversation(
                convo.id.isNotEmpty ? convo.id : convo.otherUserId,
              );
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${l10n.deleteChat} ${l10n.successful}')),
            );
          }
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            if (isShop)
              BusinessAvatarWidget(
                shopId: isSelf
                    ? null
                    : (resolvedAsync.value?['shopId']?.toString() ??
                        convo.shopId ??
                        convo.otherUserId),
                shopName: displayName,
                logoUrl: displayImage,
                radius: 28,
                showName: false,
                showStatusRing: true,
              )
            else
              const CustomerAvatarWidget(
                radius: 28,
                showName: false,
                showBadge: true,
              ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Flexible(
                              child: Text(
                                isSelf ? l10n.savedMessages : displayName,
                                style: TextStyle(
                                  fontWeight: convo.unreadCount > 0
                                      ? FontWeight.bold
                                      : FontWeight.w600,
                                  fontSize: 16,
                                  color: Colors.black87,
                                  letterSpacing: -0.2,
                                ),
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
                                      color: const Color(0xFF81C784),
                                      width: 0.8),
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
                      ),
                      const SizedBox(width: 8),
                      Text(
                        time,
                        style: TextStyle(
                          fontSize: 12,
                          color: convo.unreadCount > 0
                              ? Colors.black87
                              : Colors.grey[500],
                          fontWeight: convo.unreadCount > 0
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          isLastMessageFromMe
                              ? '${l10n.you}: ${convo.lastMessage}'
                              : convo.lastMessage,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: convo.unreadCount > 0
                                ? Colors.black87
                                : Colors.grey[600],
                            fontWeight: convo.unreadCount > 0
                                ? FontWeight.w500
                                : FontWeight.normal,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      if (convo.unreadCount > 0)
                        Container(
                          margin: const EdgeInsets.only(left: 8),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            '${convo.unreadCount}',
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatTimestamp(DateTime timestamp, BuildContext context) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final date = DateTime(timestamp.year, timestamp.month, timestamp.day);
    final l10n = AppLocalizations.of(context)!;

    if (date == today) {
      return DateFormat('hh:mm a').format(timestamp);
    } else if (date == today.subtract(const Duration(days: 1))) {
      return l10n.yesterday;
    } else if (now.difference(timestamp).inDays < 7) {
      return DateFormat('EEEE', Localizations.localeOf(context).toString())
          .format(timestamp);
    } else {
      return DateFormat('dd/MM/yy').format(timestamp);
    }
  }
}
