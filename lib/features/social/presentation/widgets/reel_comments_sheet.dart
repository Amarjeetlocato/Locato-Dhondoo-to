import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/l10n/app_localizations.dart';
import 'package:intl/intl.dart';
import '../../domain/entities/report.dart';
import '../controllers/social_controller.dart';
import 'report_bottom_sheet.dart';
import 'package:locato/core/widgets/modular_components.dart';
import '../../data/repositories/social_repository.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import 'package:locato/core/widgets/common_circle_avatar.dart';

class ReelCommentsSheet extends ConsumerStatefulWidget {
  final String reelId;

  const ReelCommentsSheet({super.key, required this.reelId});

  static void show(BuildContext context, String reelId) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ReelCommentsSheet(reelId: reelId),
    );
  }

  @override
  ConsumerState<ReelCommentsSheet> createState() => _ReelCommentsSheetState();
}

class _ReelCommentsSheetState extends ConsumerState<ReelCommentsSheet> {
  final _commentController = TextEditingController();
  bool _isSending = false;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _submitComment() async {
    final l10n = AppLocalizations.of(context)!;
    final text = _commentController.text.trim();
    if (text.isEmpty) return;

    setState(() => _isSending = true);
    final repo = ref.read(socialRepositoryProvider);
    final user = ref.read(authControllerProvider).value;
    
    if (user == null || user.id == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.pleaseLoginToComment)));
      setState(() => _isSending = false);
      return;
    }

    try {
      await repo.addReelComment(user.id!, widget.reelId, text);
      _commentController.clear();
      ref.invalidate(reelCommentsProvider(widget.reelId));
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${l10n.somethingWentWrong}: $e')));
    } finally {
      if (mounted) setState(() => _isSending = false);
    }
  }

  String _formatTime(dynamic timestamp) {
    if (timestamp == null) return '';
    final l10n = AppLocalizations.of(context)!;
    try {
      final date = DateTime.parse(timestamp.toString());
      final now = DateTime.now();
      final diff = now.difference(date);
      
      if (diff.inMinutes < 1) return l10n.justNow;
      if (diff.inMinutes < 60) return l10n.mAgo(diff.inMinutes);
      if (diff.inHours < 24) return l10n.hAgo(diff.inHours);
      if (diff.inDays < 7) return '${diff.inDays}d';
      
      return DateFormat('MMM d').format(date);
    } catch (_) {
      return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final commentsAsync = ref.watch(reelCommentsProvider(widget.reelId));
    final bottomPadding = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      height: MediaQuery.of(context).size.height * 0.7,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2)),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(l10n.comments, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          ),
          const Divider(height: 1),
          Expanded(
            child: commentsAsync.when(
              data: (comments) {
                if (comments.isEmpty) {
                  return Center(child: Text(l10n.noCommentsYetBeFirst));
                }
                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: comments.length,
                  itemBuilder: (context, index) {
                    final c = comments[index];
                    
                    // Improved fallbacks for comment data
                    final userName = c['userName'] ?? 
                                   c['user']?['fullName'] ?? 
                                   c['user']?['name'] ?? 
                                   c['fullName'] ?? 'User';
                                   
                    final commentText = c['text'] ?? 
                                      c['comment'] ?? 
                                      c['content'] ?? 
                                      c['message'] ?? '';
                                      
                    final userImage = c['userImageUrl'] ?? 
                                    c['user']?['imageUrl'] ?? 
                                    c['user']?['avatarUrl'] ?? 
                                    c['avatarUrl'];
                                    
                    final time = _formatTime(c['createdAt'] ?? c['timestamp']);

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonCircleAvatar(userImage, radius: 16),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(userName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                    if (time.isNotEmpty) ...[
                                      const SizedBox(width: 8),
                                      Text(time, style: TextStyle(color: Colors.grey[500], fontSize: 11)),
                                    ],
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(commentText, style: const TextStyle(fontSize: 14)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('${l10n.somethingWentWrong}: $e')),
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 8 + bottomPadding),
            child: Row(
              children: [
                CommonCircleAvatar(ref.read(authControllerProvider).value?.imageUrl, radius: 18),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _commentController,
                    decoration: InputDecoration(hintText: l10n.addComment, border: InputBorder.none),
                    maxLines: null,
                  ),
                ),
                if (_isSending)
                  const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2))
                else
                  IconButton(onPressed: _submitComment, icon: const Icon(Icons.send, color: Colors.blue)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
