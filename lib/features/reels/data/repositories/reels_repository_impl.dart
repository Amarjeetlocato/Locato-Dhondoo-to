import 'package:flutter/foundation.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/reels/domain/entities/reel.dart';
import 'package:locato/features/reels/domain/entities/reel_like.dart';
import 'package:locato/features/reels/domain/entities/reel_comment.dart';
import 'package:locato/features/reels/domain/repositories/reels_repository.dart';

final reelsRepositoryProvider = Provider<ReelsRepository>((ref) {
  return ReelsRepositoryImpl(ref.watch(dioProvider));
});

class ReelsRepositoryImpl implements ReelsRepository {
  final Dio _dio;
  ReelsRepositoryImpl(this._dio);

  // ================= MAIN REEL CRUD =================

  @override
  Future<List<Reel>> getReels({
    double? lat,
    double? lon,
    double? radiusKm,
    String? query,
    int page = 0,
    int size = 10,
  }) async {
    try {
      final isSearching = query != null && query.isNotEmpty;
      final hasCoords = lat != null && lon != null;

      if (!hasCoords && !isSearching) {
        debugPrint(
            '📍 [REELS REPO] Coordinates null & no search query; returning [] to preserve local integrity');
        return [];
      }

      final url = isSearching ? '/api/reels/search/query' : '/api/nearby/reels';
      final response = await _dio.get(url, queryParameters: {
        if (isSearching) 'query': query,
        if (hasCoords) ...{
          'latitude': lat,
          'longitude': lon,
          'radiusKm': radiusKm ?? 1.0,
        },
        'page': page,
        'size': size,
        'limit': size,
      });

      final raw = response.data;
      final List data =
          raw is List ? raw : (raw['data'] ?? raw['content'] ?? []);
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
  Future<Reel?> getReelById(String reelId) async {
    try {
      final res = await _dio.get('/api/reels/$reelId');
      final data = res.data is Map ? (res.data['data'] ?? res.data) : {};
      return Reel.fromJson(Map<String, dynamic>.from(data as Map));
    } catch (e) {
      debugPrint('❌ Error fetching reel by ID: $e');
      return null;
    }
  }

  @override
  Future<List<Reel>> getBusinessReels(String businessId,
      {int page = 0, int size = 10}) async {
    try {
      final res =
          await _dio.get('/api/businesses/$businessId/reels', queryParameters: {
        'page': page,
        'size': size,
      });
      final raw = res.data;
      final List data =
          raw is List ? raw : (raw['data'] ?? raw['content'] ?? []);
      return data
          .map((e) => Reel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    } catch (e) {
      debugPrint('❌ Error fetching business reels: $e');
      return [];
    }
  }

  @override
  Future<Reel> createReel(
      String businessId, Map<String, dynamic> reelData) async {
    final payload = Map<String, dynamic>.from(reelData);
    payload['businessId'] = businessId;
    final res = await _dio.post('/api/reels/create', data: payload);
    final data = res.data is Map ? (res.data['data'] ?? res.data) : {};
    return Reel.fromJson(Map<String, dynamic>.from(data as Map));
  }

  @override
  Future<Reel> updateReel(String reelId, Map<String, dynamic> reelData) async {
    final res = await _dio.put('/api/reels/$reelId', data: reelData);
    final data = res.data is Map ? (res.data['data'] ?? res.data) : {};
    return Reel.fromJson(Map<String, dynamic>.from(data as Map));
  }

  @override
  Future<void> deleteReel(String reelId) async {
    await _dio.delete('/api/reels/$reelId');
  }

  // ================= REEL LIKE CRUD =================

  @override
  Future<ReelLike> toggleLike(String userId, String reelId) async {
    try {
      final res = await _dio.post('/api/users/$userId/reels/$reelId/like');
      final data = res.data is Map ? (res.data['data'] ?? res.data) : {};
      return ReelLike.fromJson(Map<String, dynamic>.from(data as Map));
    } catch (e) {
      debugPrint('❌ Error toggling reel like: $e');
      rethrow;
    }
  }

  @override
  Future<int> getLikeCount(String reelId) async {
    try {
      final res = await _dio.get('/api/reels/$reelId/likes/count');
      final data = res.data is Map ? (res.data['data'] ?? res.data) : res.data;
      return (data as num?)?.toInt() ?? 0;
    } catch (e) {
      return 0;
    }
  }

  @override
  Future<bool> isLiked(String userId, String reelId) async {
    try {
      final res = await _dio.get('/api/users/$userId/reels/$reelId/liked');
      final data = res.data is Map ? (res.data['data'] ?? res.data) : res.data;
      return data == true;
    } catch (e) {
      return false;
    }
  }

  // ================= REEL COMMENT CRUD =================

  @override
  Future<List<ReelComment>> getComments(String reelId,
      {int page = 0, int size = 10}) async {
    try {
      final res =
          await _dio.get('/api/reels/$reelId/comments', queryParameters: {
        'page': page,
        'size': size,
      });
      final raw = res.data;
      final List data = raw is List
          ? raw
          : (raw['data']?['content'] ?? raw['content'] ?? raw['data'] ?? []);
      return data
          .map((e) => ReelComment.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    } catch (e) {
      debugPrint('❌ Error fetching reel comments: $e');
      return [];
    }
  }

  @override
  Future<ReelComment> addComment(
      String userId, String reelId, String comment) async {
    try {
      final res = await _dio.post('/api/users/$userId/reels/comments', data: {
        'reelId': reelId,
        'comment': comment,
      });
      final data = res.data is Map ? (res.data['data'] ?? res.data) : {};
      return ReelComment.fromJson(Map<String, dynamic>.from(data as Map));
    } catch (e) {
      debugPrint('❌ Error adding reel comment: $e');
      rethrow;
    }
  }

  @override
  Future<ReelComment> updateComment(
      String userId, String commentId, String reelId, String comment) async {
    try {
      final res =
          await _dio.put('/api/users/$userId/reels/comments/$commentId', data: {
        'reelId': reelId,
        'comment': comment,
      });
      final data = res.data is Map ? (res.data['data'] ?? res.data) : {};
      return ReelComment.fromJson(Map<String, dynamic>.from(data as Map));
    } catch (e) {
      debugPrint('❌ Error updating reel comment: $e');
      rethrow;
    }
  }

  @override
  Future<void> deleteComment(String userId, String commentId) async {
    try {
      await _dio.delete('/api/users/$userId/reels/comments/$commentId');
    } catch (e) {
      debugPrint('❌ Error deleting reel comment: $e');
      rethrow;
    }
  }
}
