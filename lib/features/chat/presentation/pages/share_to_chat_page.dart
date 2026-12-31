import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/features/chat/domain/entities/conversation.dart';
import 'package:locato/features/chat/domain/entities/message_enums.dart';
import 'package:locato/features/chat/presentation/controllers/chat_provider.dart';
import 'package:locato/features/chat/presentation/widgets/chat_ui_components.dart';
import 'package:locato/features/shop/presentation/widgets/verified_badge_avatar.dart';
import '../../../../l10n/app_localizations.dart';

class ShareToChatPage extends ConsumerStatefulWidget {
  final Map<String, dynamic> item;
  final String type;

  const ShareToChatPage({
    super.key,
    required this.item,
    required this.type,
  });

  @override
  ConsumerState<ShareToChatPage> createState() => _ShareToChatPageState();
}

class _ShareToChatPageState extends ConsumerState<ShareToChatPage> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(conversationControllerProvider.notifier).refresh();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _shareToConversation(Conversation convo) {
    final referenceId = (widget.item['id'] ??
            widget.item['productId'] ??
            widget.item['serviceId'] ??
            widget.item['reelId'] ??
            widget.item['shopId'] ??
            widget.item['orderId'])
        .toString();
    final content = widget.item['name'] ??
        widget.item['productName'] ??
        widget.item['serviceName'] ??
        widget.item['caption'] ??
        widget.item['shopName'] ??
        'Order #${widget.item['orderId']}';

    ref
        .read(chatControllerProvider(
                convo.id.isNotEmpty ? convo.id : convo.otherUserId)
            .notifier)
        .sendMessage(
          content,
          type: MessageType.values.firstWhere(
              (e) => e.name == widget.type.toUpperCase(),
              orElse: () => MessageType.TEXT),
          referenceId: referenceId,
          referenceType: widget.type.toUpperCase(),
        );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content: Text(
              AppLocalizations.of(context)!.sharedTo(convo.otherUserName))),
    );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final conversationsAsync = ref.watch(conversationControllerProvider);

    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(l10n.shareToChat,
            style: const TextStyle(
                color: Colors.black87, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black87),
          onPressed: () => context.pop(),
        ),
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          Expanded(
            child: conversationsAsync.when(
              data: (conversations) {
                var displayList = conversations;
                if (_searchQuery.isNotEmpty) {
                  displayList = displayList
                      .where((c) => c.otherUserName
                          .toLowerCase()
                          .contains(_searchQuery.toLowerCase()))
                      .toList();
                }

                if (displayList.isEmpty && _searchQuery.isEmpty) {
                  return ChatEmptyState(
                    title: l10n.noMessagesYet,
                    subtitle: l10n.startConversation,
                  );
                }

                return ListView.separated(
                  itemCount: displayList.length,
                  separatorBuilder: (context, index) => const Divider(
                      height: 1, indent: 70, color: Color(0xFFF1F1F1)),
                  itemBuilder: (context, index) {
                    final convo = displayList[index];
                    return _ShareTile(
                      convo: convo,
                      onTap: () => _shareToConversation(convo),
                    );
                  },
                );
              },
              loading: () => const ChatLoadingSkeleton(),
              error: (err, _) =>
                  Center(child: Text(l10n.errorWithDetails(err.toString()))),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(16),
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
            hintText: AppLocalizations.of(context)!.searchPeopleMessages,
            hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
            prefixIcon: const Icon(Icons.search, color: Colors.grey, size: 20),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 11),
          ),
        ),
      ),
    );
  }
}

class _ShareTile extends ConsumerWidget {
  final Conversation convo;
  final VoidCallback onTap;

  const _ShareTile({required this.convo, required this.onTap});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resolvedAsync = ref.watch(resolvedProfileProvider(convo.otherUserId));
    final displayName = resolvedAsync.value?['name'] ?? convo.otherUserName;
    final displayImage =
        resolvedAsync.value?['image'] ?? convo.otherUserImageUrl;

    return Material(
      color: Colors.transparent,
      child: ListTile(
        onTap: onTap,
        leading: VerifiedBadgeAvatar(
          logoUrl: displayImage,
          radius: 24,
          shopId: resolvedAsync.value?['shopId'] ??
              convo.shopId ??
              convo.otherUserId,
          shopName: displayName,
        ),
        title: Text(displayName,
            style: const TextStyle(fontWeight: FontWeight.w600)),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(AppLocalizations.of(context)!.send,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}
