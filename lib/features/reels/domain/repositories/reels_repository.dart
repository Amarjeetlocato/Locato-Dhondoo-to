import '../entities/reel.dart';
import '../entities/reel_like.dart';
import '../entities/reel_comment.dart';

abstract class ReelsRepository {
  // Main Reel CRUD
  Future<List<Reel>> getReels(
      {double? lat,
      double? lon,
      double? radiusKm,
      String? query,
      int page = 0,
      int size = 10});
  Future<Reel?> getReelById(String reelId);
  Future<List<Reel>> getBusinessReels(String businessId,
      {int page = 0, int size = 10});
  Future<Reel> createReel(String businessId, Map<String, dynamic> reelData);
  Future<Reel> updateReel(String reelId, Map<String, dynamic> reelData);
  Future<void> deleteReel(String reelId);

  // Like CRUD Operations
  Future<ReelLike> toggleLike(String userId, String reelId);
  Future<int> getLikeCount(String reelId);
  Future<bool> isLiked(String userId, String reelId);

  // Comment CRUD Operations
  Future<List<ReelComment>> getComments(String reelId,
      {int page = 0, int size = 10});
  Future<ReelComment> addComment(String userId, String reelId, String comment);
  Future<ReelComment> updateComment(
      String userId, String commentId, String reelId, String comment);
  Future<void> deleteComment(String userId, String commentId);
}
