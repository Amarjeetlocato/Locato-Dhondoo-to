import '../entities/reel.dart';

abstract class ReelsRepository {
  Future<List<Reel>> getReels({
    double? lat,
    double? lon,
    double? radiusKm,
    String? category,
    String? query,
    int page = 0,
    int size = 10,
    String? userId,
  });
  Future<Reel> getReelDetail(String reelId);
  Future<void> addReel(Map<String, dynamic> reelData);
  Future<void> updateReel(String reelId, Map<String, dynamic> reelData);
  Future<void> deleteReel(String reelId);
  Future<void> likeReel(String reelId);
}
