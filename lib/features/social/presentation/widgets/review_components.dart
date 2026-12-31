import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/error/error_translator.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/features/shell/presentation/special/avatar/customer_avatar_widget.dart';
import 'package:locato/features/social/domain/entities/review.dart';
import 'package:locato/features/social/presentation/controllers/social_controller.dart';

class ReviewListSection extends ConsumerWidget {
  final ReviewTargetType targetType;
  final String targetId;
  final bool isYouTubeStyle;

  const ReviewListSection({
    super.key,
    required this.targetType,
    required this.targetId,
    this.isYouTubeStyle = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final key = "${targetType.name}:$targetId";
    final statsAsync = ref.watch(reviewStatsProvider(key));
    final reviewsAsync = ref.watch(reviewListProvider(key));

    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(l10n.reviews,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 18)),
              statsAsync.when(
                data: (stats) => Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 20),
                    const SizedBox(width: 4),
                    Text(
                        '${stats.averageRating.toStringAsFixed(1)} (${stats.totalReviews})',
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
                loading: () => const SizedBox(),
                error: (_, __) => const SizedBox(),
              ),
            ],
          ),
        ),
        reviewsAsync.when(
          data: (reviews) {
            if (reviews.isEmpty) {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(l10n.noReviewsYet),
              );
            }
            return ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: reviews.length > 3 ? 3 : reviews.length,
              itemBuilder: (context, index) {
                return _ReviewItem(review: reviews[index]);
              },
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) =>
              Center(child: Text(l10n.errorWithDetails(e.toString()))),
        ),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: OutlinedButton(
            onPressed: () {
              if (!ModularLogic.checkAuthOrLogin(context, ref)) return;
              _showReviewSheet(context, ref);
            },
            child: Text(l10n.writeReview),
          ),
        ),
      ],
    );
  }

  void _showReviewSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) =>
          _ReviewSubmissionSheet(targetType: targetType, targetId: targetId),
    );
  }
}

class _ReviewItem extends StatelessWidget {
  final Review review;
  const _ReviewItem({required this.review});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CustomerAvatarWidget(
                  radius: 18, showName: false, showBadge: true),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(review.userName ?? l10n.anonymous,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 14)),
                    Row(
                      children: List.generate(5, (index) {
                        return Icon(
                          index < review.rating
                              ? Icons.star
                              : Icons.star_border,
                          color: Colors.amber,
                          size: 14,
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(review.reviewText, style: const TextStyle(fontSize: 14)),
          const Divider(),
        ],
      ),
    );
  }
}

class _ReviewSubmissionSheet extends StatefulWidget {
  final ReviewTargetType targetType;
  final String targetId;
  const _ReviewSubmissionSheet(
      {required this.targetType, required this.targetId});

  @override
  State<_ReviewSubmissionSheet> createState() => _ReviewSubmissionSheetState();
}

class _ReviewSubmissionSheetState extends State<_ReviewSubmissionSheet> {
  double _rating = 0;
  final _textController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).viewInsets.bottom;
    final l10n = context.l10n;
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: EdgeInsets.fromLTRB(20, 20, 20, 20 + bottomPadding),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.writeReview,
              style:
                  const TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (index) {
              return IconButton(
                onPressed: () => setState(() => _rating = index + 1.0),
                icon: Icon(
                  index < _rating ? Icons.star : Icons.star_border,
                  color: Colors.amber,
                  size: 32,
                ),
              );
            }),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _textController,
            decoration: InputDecoration(
              hintText: l10n.shareExperience,
              border: const OutlineInputBorder(),
            ),
            maxLines: 4,
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: Consumer(builder: (context, ref, child) {
              return ElevatedButton(
                onPressed: _isSubmitting || _rating == 0
                    ? null
                    : () async {
                        setState(() => _isSubmitting = true);
                        final error = await ref
                            .read(socialControllerProvider)
                            .submitReview(
                              targetType: widget.targetType,
                              targetId: widget.targetId,
                              rating: _rating,
                              text: _textController.text.trim(),
                            );
                        if (mounted) {
                          setState(() => _isSubmitting = false);
                          if (error != null) {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                content: Text(ErrorTranslator.translate(
                                    context, error))));
                          } else {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(l10n.reviewSubmitted)));
                          }
                        }
                      },
                child: _isSubmitting
                    ? const CircularProgressIndicator()
                    : Text(l10n.submitReview),
              );
            }),
          ),
        ],
      ),
    );
  }
}
