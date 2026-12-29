import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/feed/data/repositories/feed_repository_impl.dart';
import 'package:locato/features/feed/domain/entities/feed_item.dart';

/// Immutable query parameters for the unified blended feed plugin.
/// Keeping this in `features/feed` ensures the feed module has zero
/// dependencies on `features/shop`.
class FeedQueryParams {
  final double latitude;
  final double longitude;
  final double radiusKm;
  final int limit;

  const FeedQueryParams({
    required this.latitude,
    required this.longitude,
    this.radiusKm = 5.0,
    this.limit = 20,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FeedQueryParams &&
          runtimeType == other.runtimeType &&
          latitude == other.latitude &&
          longitude == other.longitude &&
          radiusKm == other.radiusKm &&
          limit == other.limit;

  @override
  int get hashCode =>
      latitude.hashCode ^
      longitude.hashCode ^
      radiusKm.hashCode ^
      limit.hashCode;
}

/// Plugin provider: fetches blended items from `GET /api/nearby/feed`
/// for any explicit coordinate/radius/limit parameters.
final blendedFeedByParamsProvider =
    FutureProvider.family<List<FeedItem>, FeedQueryParams>((ref, params) {
  return ref.read(feedRepositoryProvider).getNearbyFeed(
        latitude: params.latitude,
        longitude: params.longitude,
        radiusKm: params.radiusKm,
        limit: params.limit,
      );
});
