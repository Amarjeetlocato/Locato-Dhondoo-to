import 'package:flutter/foundation.dart';
import 'package:dio/dio.dart';
import 'package:locato/features/reels/domain/entities/reel.dart';
import 'package:locato/features/reels/domain/repositories/reels_repository.dart';

// DEPRECATED: Use ShopRepository instead as per new unified API documentation
class ReelsRepositoryImpl implements ReelsRepository {
  final Dio _dio;
  ReelsRepositoryImpl(this._dio);

  @override
  Future<List<Reel>> getReels({
    double? lat, 
    double? lon, 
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
          'radiusKm': 10,
        },
        'limit': size,
      });
      
      final List data = response.data;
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
  Future<void> likeReel(String reelId) async {
    await Future.delayed(const Duration(milliseconds: 200));
  }
}
