import '../entities/reel.dart';

abstract class ReelsRepository {
  Future<List<Reel>> getReels({
    double? lat, 
    double? lon, 
    String? category, 
    String? query,
    int page = 0, 
    int size = 10,
    String? userId,
  });
  Future<void> likeReel(String reelId);
}
