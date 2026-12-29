import 'package:locato/features/feed/domain/entities/feed_item.dart';

abstract class FeedRepository {
  Future<List<FeedItem>> getNearbyFeed({
    required double latitude,
    required double longitude,
    double radiusKm = 5.0,
    int limit = 20,
  });
}
