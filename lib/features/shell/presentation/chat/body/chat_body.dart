import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/chat/domain/entities/conversation.dart';
import 'package:locato/features/chat/presentation/controllers/chat_provider.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/chat/presentation/widgets/chat_ui_components.dart';
import 'package:locato/core/error/error_translator.dart';
import 'package:locato/l10n/app_localizations.dart';
import 'chat_list_widget.dart';

class ChatBody extends ConsumerWidget {
  final String searchQuery;

  const ChatBody({
    super.key,
    required this.searchQuery,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final conversationsAsync = ref.watch(conversationControllerProvider);
    final filter = ref.watch(chatFilterControllerProvider);
    final currentUser = ref.watch(authControllerProvider).value;
    final l10n = AppLocalizations.of(context)!;

    return conversationsAsync.when(
      data: (conversations) {
        final unreadCountTotal =
            conversations.where((c) => c.unreadCount > 0).length;

        var displayList = conversations.where((convo) {
          if (filter == ChatFilter.unread) return convo.unreadCount > 0;
          return true;
        }).toList();

        if (searchQuery.isNotEmpty) {
          displayList = displayList
              .where((c) =>
                  c.otherUserName
                      .toLowerCase()
                      .contains(searchQuery.toLowerCase()) ||
                  c.lastMessage
                      .toLowerCase()
                      .contains(searchQuery.toLowerCase()))
              .toList();
        }

        return Expanded(
          child: Column(
            children: [
              _buildDynamicFilterChips(
                  context, ref, conversations, filter, unreadCountTotal),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () => ref
                      .read(conversationControllerProvider.notifier)
                      .refresh(),
                  child: displayList.isEmpty
                      ? ChatEmptyState(
                          title: l10n.noMessagesYet,
                          subtitle: l10n.startConversation,
                        )
                      : ChatListWidget(
                          conversations: displayList,
                          currentUserEmail: currentUser?.email ?? '',
                          currentUserId: currentUser?.userId ?? '',
                        ),
                ),
              ),
            ],
          ),
        );
      },
      loading: () => const Expanded(child: ChatLoadingSkeleton()),
      error: (err, _) => Expanded(child: _buildErrorState(context, ref, err)),
    );
  }

  Widget _buildErrorState(BuildContext context, WidgetRef ref, Object err) {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 48, color: Colors.redAccent),
          const SizedBox(height: 16),
          Text(l10n.somethingWentWrong,
              style: TextStyle(
                  color: Colors.grey[800], fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          Text(ErrorTranslator.translate(context, err.toString()),
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey, fontSize: 12)),
          TextButton(
            onPressed: () =>
                ref.read(conversationControllerProvider.notifier).refresh(),
            child: Text(l10n.retry.toUpperCase()),
          ),
        ],
      ),
    );
  }

  Widget _buildDynamicFilterChips(
      BuildContext context,
      WidgetRef ref,
      List<Conversation> conversations,
      ChatFilter currentFilter,
      int unreadCount) {
    final l10n = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          _filterChip(ref, l10n.all, ChatFilter.all,
              isSelected: currentFilter == ChatFilter.all),
          if (unreadCount > 0)
            _filterChip(ref, l10n.unread, ChatFilter.unread,
                count: unreadCount,
                isSelected: currentFilter == ChatFilter.unread),
          _filterChip(ref, l10n.business, ChatFilter.groups,
              isSelected: currentFilter == ChatFilter.groups),
          _filterChip(ref, l10n.favorites, ChatFilter.favorites,
              isSelected: currentFilter == ChatFilter.favorites),
        ],
      ),
    );
  }

  Widget _filterChip(WidgetRef ref, String label, ChatFilter filter,
      {bool isSelected = false, int? count}) {
    return GestureDetector(
      onTap: () =>
          ref.read(chatFilterControllerProvider.notifier).setFilter(filter),
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.black : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
              color: isSelected ? Colors.black : const Color(0xFFE8E8E8)),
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
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
