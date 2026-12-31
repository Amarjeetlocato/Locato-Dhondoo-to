import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/feed/domain/entities/feed_item.dart';
import 'package:locato/features/feed/domain/repositories/feed_repository.dart';

final feedRepositoryProvider = Provider<FeedRepository>((ref) {
  return FeedRepositoryImpl(ref.watch(dioProvider));
});

class FeedRepositoryImpl implements FeedRepository {
  final Dio _dio;
  FeedRepositoryImpl(this._dio);

  Map<String, dynamic> _castMap(Map m) => m.map(
        (k, v) => MapEntry(
          k.toString(),
          v is Map
              ? _castMap(v)
              : (v is List
                  ? v.map((e) => e is Map ? _castMap(e) : e).toList()
                  : v),
        ),
      );

  List _extractList(dynamic rawData) {
    if (rawData is List) return rawData;
    if (rawData is Map) {
      if (rawData['data'] is List) return rawData['data'];
      if (rawData['content'] is List) return rawData['content'];
      if (rawData['items'] is List) return rawData['items'];
    }
    return const [];
  }

  @override
  Future<List<FeedItem>> getNearbyFeed({
    required double latitude,
    required double longitude,
    double radiusKm = 5.0,
    int limit = 20,
  }) async {
    try {
      final res = await _dio.get(
        '/api/nearby/feed',
        queryParameters: {
          'latitude': latitude,
          'longitude': longitude,
          'radiusKm': radiusKm,
          'limit': limit,
        },
      );
      final list = _extractList(res.data);
      return list
          .whereType<Map>()
          .map((e) => FeedItem.fromJson(_castMap(e)))
          .where((item) => item.itemType != FeedItemType.unknown)
          .toList();
    } catch (e) {
      debugPrint(
          '❌ [FEED REPO] GET /api/nearby/feed failed: ${getDioError(e)}');
      return const [];
    }
  }
}
