import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:locato/features/shop/presentation/widgets/verified_badge_avatar.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/chat/domain/entities/conversation.dart';
import 'package:locato/features/chat/presentation/controllers/chat_provider.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/chat/presentation/widgets/chat_ui_components.dart';
import 'package:locato/core/error/error_translator.dart';
import '../../../../l10n/app_localizations.dart';

class ChatListPage extends ConsumerStatefulWidget {
  const ChatListPage({super.key});

  @override
  ConsumerState<ChatListPage> createState() => _ChatListPageState();
}

class _ChatListPageState extends ConsumerState<ChatListPage> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(conversationControllerProvider.notifier).refresh();
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final conversationsAsync = ref.watch(conversationControllerProvider);
    final filter = ref.watch(chatFilterControllerProvider);
    final currentUser = ref.watch(authControllerProvider).value;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            _buildSearchBar(),
            conversationsAsync.when(
              data: (conversations) {
                final unreadCountTotal = conversations.where((c) => c.unreadCount > 0).length;
                
                var displayList = conversations.where((convo) {
                  if (filter == ChatFilter.unread) return convo.unreadCount > 0;
                  return true;
                }).toList();

                if (_searchQuery.isNotEmpty) {
                  displayList = displayList.where((c) => 
                    c.otherUserName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                    c.lastMessage.toLowerCase().contains(_searchQuery.toLowerCase())
                  ).toList();
                }

                return Expanded(
                  child: Column(
                    children: [
                      _buildDynamicFilterChips(conversations, filter, unreadCountTotal),
                      Expanded(
                        child: RefreshIndicator(
                          onRefresh: () => ref.read(conversationControllerProvider.notifier).refresh(),
                          child: displayList.isEmpty
                            ? ChatEmptyState(
                                title: l10n.noMessagesYet,
                                subtitle: l10n.startConversation,
                              )
                            : ListView.separated(
                                padding: EdgeInsets.zero,
                                itemCount: displayList.length,
                                separatorBuilder: (context, index) => const Divider(height: 1, indent: 84, color: Color(0xFFF1F1F1)),
                                itemBuilder: (context, index) {
                                  final convo = displayList[index];
                                  
                                  bool isLastMessageFromMe = false;
                                  if (convo.messages.isNotEmpty) {
                                    final lastMsg = convo.messages.first;
                                    isLastMessageFromMe = lastMsg.senderId.toLowerCase() == currentUser?.email.toLowerCase() || 
                                                         lastMsg.senderId.toLowerCase() == currentUser?.userId?.toLowerCase();
                                  }

                                  return _ConversationTile(
                                    convo: convo,
                                    isLastMessageFromMe: isLastMessageFromMe,
                                  );
                                },
                              ),
                        ),
                      ),
                    ],
                  ),
                );
              },
              loading: () => const Expanded(child: ChatLoadingSkeleton()),
              error: (err, _) => Expanded(child: _buildErrorState(err)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 10, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(l10n.messages, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, letterSpacing: -1)),
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: Colors.black87),
            onPressed: () => context.push('/notification-settings'),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        height: 44,
        decoration: BoxDecoration(
          color: const Color(0xFFF3F3F3),
          borderRadius: BorderRadius.circular(12),
        ),
        child: TextField(
          controller: _searchController,
          onChanged: (val) => setState(() => _searchQuery = val),
          decoration: InputDecoration(
            hintText: l10n.searchPeopleMessages,
            hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
            prefixIcon: const Icon(Icons.search, color: Colors.grey, size: 20),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 11),
          ),
        ),
      ),
    );
  }

  Widget _buildErrorState(Object err) {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 48, color: Colors.redAccent),
          const SizedBox(height: 16),
          Text(l10n.somethingWentWrong, style: TextStyle(color: Colors.grey[800], fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Text(ErrorTranslator.translate(context, err.toString()), textAlign: TextAlign.center, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          TextButton(
            onPressed: () => ref.read(conversationControllerProvider.notifier).refresh(),
            child: Text(l10n.retry.toUpperCase()),
          ),
        ],
      ),
    );
  }

  Widget _buildDynamicFilterChips(List<Conversation> conversations, ChatFilter currentFilter, int unreadCount) {
    final l10n = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          _filterChip(l10n.all, ChatFilter.all, isSelected: currentFilter == ChatFilter.all),
          if (unreadCount > 0)
            _filterChip(l10n.unread, ChatFilter.unread, count: unreadCount, isSelected: currentFilter == ChatFilter.unread),
          _filterChip(l10n.business, ChatFilter.groups, isSelected: currentFilter == ChatFilter.groups),
          _filterChip(l10n.favorites, ChatFilter.favorites, isSelected: currentFilter == ChatFilter.favorites),
        ],
      ),
    );
  }

  Widget _filterChip(String label, ChatFilter filter, {bool isSelected = false, int? count}) {
    return GestureDetector(
      onTap: () => ref.read(chatFilterControllerProvider.notifier).setFilter(filter),
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.black : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? Colors.black : const Color(0xFFE8E8E8)),
        ),
        child: Row(
          children: [
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                fontSize: 13,
              ),
            ),
            if (count != null && count > 0) ...[
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.white : Colors.redAccent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '$count',
                  style: TextStyle(
                    color: isSelected ? Colors.black : Colors.white, 
                    fontSize: 10, 
                    fontWeight: FontWeight.bold
                  ),
                ),
              ),
            ]
          ],
        ),
      ),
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
    final cachedShop = ref.watch(resolvedShopProfileProvider(convo.otherUserId)).value;
    final l10n = AppLocalizations.of(context)!;
    
    final displayName = resolvedAsync.value?['name'] ?? convo.otherUserName;
    final rawImage = resolvedAsync.value?['image'] ?? convo.otherUserImageUrl;
    final displayImage = (rawImage.isNotEmpty && rawImage != 'null')
        ? rawImage
        : (cachedShop?['logoUrl'] ?? '');
    final isSelf = displayName.toLowerCase() == 'saved messages' || displayName == l10n.savedMessages;
    final time = _formatTimestamp(convo.lastMessageTimestamp, context);

    final bool isShop = (resolvedAsync.value?['isShop'] == true) || convo.isShop;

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
                child: Text(l10n.deleteChat, style: const TextStyle(color: Colors.red)),
              ),
            ],
          ),
        );

        if (confirm == true && context.mounted) {
          await ref.read(conversationControllerProvider.notifier).deleteConversation(convo.id.isNotEmpty ? convo.id : convo.otherUserId);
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
            VerifiedBadgeAvatar(
              logoUrl: displayImage,
              radius: 28,
              shopId: isSelf ? null : (isShop ? (resolvedAsync.value?['shopId']?.toString() ?? convo.shopId ?? convo.otherUserId) : convo.otherUserId),
              shopName: displayName,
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
                                  fontWeight: convo.unreadCount > 0 ? FontWeight.bold : FontWeight.w600, 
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
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE8F5E9),
                                  borderRadius: BorderRadius.circular(4),
                                  border: Border.all(color: const Color(0xFF81C784), width: 0.8),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: const [
                                    Icon(Icons.storefront_rounded, size: 11, color: Color(0xFF2E7D32)),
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
                          color: convo.unreadCount > 0 ? Colors.black87 : Colors.grey[500],
                          fontWeight: convo.unreadCount > 0 ? FontWeight.bold : FontWeight.normal,
                        )
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          isLastMessageFromMe ? '${l10n.you}: ${convo.lastMessage}' : convo.lastMessage,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: convo.unreadCount > 0 ? Colors.black87 : Colors.grey[600],
                            fontWeight: convo.unreadCount > 0 ? FontWeight.w500 : FontWeight.normal,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      if (convo.unreadCount > 0)
                        Container(
                          margin: const EdgeInsets.only(left: 8),
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.black, 
                            borderRadius: BorderRadius.circular(10)
                          ),
                          child: Text(
                            '${convo.unreadCount}',
                            style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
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
      return DateFormat('EEEE', Localizations.localeOf(context).toString()).format(timestamp);
    } else {
      return DateFormat('dd/MM/yy').format(timestamp);
    }
  }
}
