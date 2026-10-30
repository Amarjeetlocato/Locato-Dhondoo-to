import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:async';
import 'package:locato/features/social/domain/entities/review.dart';
import 'package:locato/features/social/domain/entities/report.dart';
import 'package:locato/features/social/data/repositories/social_repository.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';

final reviewListProvider = AsyncNotifierProvider.family<ReviewListNotifier, List<Review>, String>(
  (arg) => ReviewListNotifier(arg),
);

class ReviewListNotifier extends AsyncNotifier<List<Review>> {
  final String arg;
  ReviewListNotifier(this.arg);

  @override
  FutureOr<List<Review>> build() async {
    final parts = arg.split(':');
    final type = parts[0] == 'SERVICE' ? ReviewTargetType.SERVICE : ReviewTargetType.PRODUCT;
    final id = parts[1];
    return ref.read(socialRepositoryProvider).getReviews(type, id);
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final parts = arg.split(':');
      final type = parts[0] == 'SERVICE' ? ReviewTargetType.SERVICE : ReviewTargetType.PRODUCT;
      final id = parts[1];
      return ref.read(socialRepositoryProvider).getReviews(type, id);
    });
  }
}

final reviewStatsProvider = AsyncNotifierProvider.family<ReviewStatsNotifier, ReviewStats, String>(
  (arg) => ReviewStatsNotifier(arg),
);

class ReviewStatsNotifier extends AsyncNotifier<ReviewStats> {
  final String arg;
  ReviewStatsNotifier(this.arg);

  @override
  FutureOr<ReviewStats> build() async {
    final parts = arg.split(':');
    final type = parts[0] == 'SERVICE' ? ReviewTargetType.SERVICE : ReviewTargetType.PRODUCT;
    final id = parts[1];
    return ref.read(socialRepositoryProvider).getReviewStats(type, id);
  }

  Future<void> refresh() async {
    state = await AsyncValue.guard(() async {
      final parts = arg.split(':');
      final type = parts[0] == 'SERVICE' ? ReviewTargetType.SERVICE : ReviewTargetType.PRODUCT;
      final id = parts[1];
      return ref.read(socialRepositoryProvider).getReviewStats(type, id);
    });
  }
}

final socialControllerProvider = Provider((ref) => SocialController(ref));

class SocialController {
  final Ref _ref;
  SocialController(this._ref);

  String _getKey(ReviewTargetType type, String id) => "${type.name}:$id";

  Future<String?> submitReview({
    required ReviewTargetType targetType,
    required String targetId,
    required double rating,
    required String text,
    String? reviewId,
  }) async {
    final user = _ref.read(authControllerProvider).value;
    if (user == null || user.userId == null) return 'Please login to review';

    final review = Review(
      id: reviewId ?? '',
      userId: user.userId!,
      targetType: targetType,
      targetId: targetId,
      rating: rating,
      reviewText: text,
    );

    final repo = _ref.read(socialRepositoryProvider);
    bool success;
    if (reviewId != null) {
      success = await repo.updateReview(user.userId!, reviewId, review);
    } else {
      success = await repo.createReview(user.userId!, review);
    }

    if (success) {
      final key = _getKey(targetType, targetId);
      _ref.invalidate(reviewListProvider(key));
      _ref.invalidate(reviewStatsProvider(key));
      return null;
    }
    return 'Failed to submit review';
  }

  Future<String?> deleteReview(ReviewTargetType targetType, String targetId, String reviewId) async {
    final user = _ref.read(authControllerProvider).value;
    if (user == null || user.userId == null) return 'Please login';

    final success = await _ref.read(socialRepositoryProvider).deleteReview(user.userId!, reviewId);
    if (success) {
      final key = _getKey(targetType, targetId);
      _ref.invalidate(reviewListProvider(key));
      _ref.invalidate(reviewStatsProvider(key));
      return null;
    }
    return 'Failed to delete review';
  }

  Future<String?> submitReport({
    required ReportTargetType targetType,
    required String targetId,
    required ReportReason reason,
    required String description,
  }) async {
    final user = _ref.read(authControllerProvider).value;
    if (user == null || user.userId == null) return 'Please login to report';

    final report = Report(
      userId: user.userId!,
      targetType: targetType,
      targetId: targetId,
      reason: reason,
      description: description,
    );

    final success = await _ref.read(socialRepositoryProvider).createReport(user.userId!, report);
    return success ? null : 'Failed to submit report';
  }

  // --- Reel Interactions ---

  Future<void> toggleLike(String reelId) async {
    final user = _ref.read(authControllerProvider).value;
    if (user == null || user.userId == null) return;

    try {
      await _ref.read(socialRepositoryProvider).toggleReelLike(user.userId!, reelId);
      _ref.invalidate(reelLikeStatusProvider(reelId));
      _ref.invalidate(reelLikeCountProvider(reelId));
    } catch (_) {}
  }
}

final reelLikeStatusProvider = FutureProvider.family<bool, String>((ref, reelId) async {
  final user = ref.watch(authControllerProvider).value;
  if (user == null || user.userId == null) return false;
  return ref.read(socialRepositoryProvider).getReelLikeStatus(user.userId!, reelId);
});

final reelLikeCountProvider = FutureProvider.family<int, String>((ref, reelId) async {
  return ref.read(socialRepositoryProvider).getReelLikeCount(reelId);
});

final reelCommentsProvider = FutureProvider.family<List<dynamic>, String>((ref, reelId) async {
  return ref.read(socialRepositoryProvider).getReelComments(reelId);
});
