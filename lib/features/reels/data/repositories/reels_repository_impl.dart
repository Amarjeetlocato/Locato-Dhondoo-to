import 'package:flutter/foundation.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/reels/domain/entities/reel.dart';
import 'package:locato/features/reels/domain/repositories/reels_repository.dart';

final reelsRepositoryProvider = Provider<ReelsRepository>((ref) {
  return ReelsRepositoryImpl(ref.watch(dioProvider));
});

class ReelsRepositoryImpl implements ReelsRepository {
  final Dio _dio;
  ReelsRepositoryImpl(this._dio);

  @override
  Future<List<Reel>> getReels({
    double? lat,
    double? lon,
    double? radiusKm,
    String? category,
    String? query,
    int page = 0,
    int size = 10,
    String? userId,
  }) async {
    try {
      final hasCoords = lat != null && lon != null;
      final url = hasCoords ? '/api/nearby/reels' : '/api/reels';
      final response = await _dio.get(url, queryParameters: {
        if (userId != null) 'userId': userId,
        if (hasCoords) ...{
          'latitude': lat,
          'longitude': lon,
          'radiusKm': radiusKm ?? 1.0,
        },
        'limit': size,
      });

      final raw = response.data;
      final List data = raw is List ? raw : (raw['data'] ?? raw['content'] ?? []);
      return data.map((json) {
        if (json is Map) {
          return Reel.fromJson(Map<String, dynamic>.from(json));
        }
        return Reel.fromJson(json as Map<String, dynamic>);
      }).toList();
    } catch (e) {
      debugPrint('❌ Error fetching reels: $e');
      rethrow;
    }
  }

  @override
  Future<Reel> getReelDetail(String reelId) async {
    final res = await _dio.get('/api/reels/$reelId');
    final data = res.data is Map ? (res.data['data'] ?? res.data) : {};
    return Reel.fromJson(Map<String, dynamic>.from(data as Map));
  }

  @override
  Future<void> addReel(Map<String, dynamic> reelData) async {
    await _dio.post('/api/reels/create', data: reelData);
  }

  @override
  Future<void> updateReel(String reelId, Map<String, dynamic> reelData) async {
    await _dio.put('/api/reels/$reelId', data: reelData);
  }

  @override
  Future<void> deleteReel(String reelId) async {
    await _dio.delete('/api/reels/$reelId');
  }

  @override
  Future<void> likeReel(String reelId) async {
    await Future.delayed(const Duration(milliseconds: 200));
  }
}
