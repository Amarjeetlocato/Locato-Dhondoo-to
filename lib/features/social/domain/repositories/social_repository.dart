import 'package:locato/features/social/domain/entities/review.dart';
import 'package:locato/features/social/domain/entities/report.dart';

abstract class SocialRepository {
  Future<List<Review>> getReviews(ReviewTargetType targetType, String targetId,
      {int page = 0, int size = 10});

  Future<ReviewStats> getReviewStats(
      ReviewTargetType targetType, String targetId);

  Future<bool> createReview(String userId, Review review);

  Future<bool> updateReview(String userId, String reviewId, Review review);

  Future<bool> deleteReview(String userId, String reviewId);

  Future<bool> createReport(String userId, Report report);
}
