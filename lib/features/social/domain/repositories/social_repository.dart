import 'package:locato/features/social/domain/entities/review.dart';
import 'package:locato/features/social/domain/entities/report.dart';

abstract class SocialRepository {
  Future<List<Review>> getReviews(ReviewTargetType targetType, String targetId, {int page = 0, int size = 10});

  Future<ReviewStats> getReviewStats(ReviewTargetType targetType, String targetId);

  Future<bool> createReview(String userId, Review review);

  Future<bool> updateReview(String userId, String reviewId, Review review);

  Future<bool> deleteReview(String userId, String reviewId);

  Future<bool> createReport(String userId, Report report);

  Future<Map<String, dynamic>> toggleReelLike(String userId, String reelId);

  Future<bool> getReelLikeStatus(String userId, String reelId);

  Future<int> getReelLikeCount(String reelId);

  Future<List<dynamic>> getReelComments(String reelId, {int page = 0, int size = 10});

  Future<bool> addReelComment(String userId, String reelId, String comment);

  Future<bool> updateReelComment(String userId, String reelId, String commentId, String comment);

  Future<bool> deleteReelComment(String userId, String reelId, String commentId);
}
