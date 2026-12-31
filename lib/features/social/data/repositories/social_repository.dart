import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/social/domain/entities/review.dart';
import 'package:locato/features/social/domain/entities/report.dart';
import 'package:locato/features/social/domain/repositories/social_repository.dart';
export 'package:locato/features/social/domain/repositories/social_repository.dart';

final socialRepositoryProvider = Provider<SocialRepository>((ref) {
  return SocialRepositoryImpl(ref.read(dioProvider));
});

class SocialRepositoryImpl implements SocialRepository {
  final Dio _dio;

  SocialRepositoryImpl(this._dio);

  // --- REVIEWS ---

  @override
  Future<List<Review>> getReviews(ReviewTargetType targetType, String targetId,
      {int page = 0, int size = 10}) async {
    try {
      final response = await _dio.get('/api/reviews', queryParameters: {
        'targetType': targetType.name,
        'targetId': targetId,
        'page': page,
        'size': size,
      });

      if (response.data != null && response.data['success'] == true) {
        final rawData = response.data['data'];
        List dataList = [];
        if (rawData is List) {
          dataList = rawData;
        } else if (rawData is Map && rawData.containsKey('content')) {
          dataList = rawData['content'] as List;
        }
        return dataList
            .map((e) => Review.fromJson(Map<String, dynamic>.from(e as Map)))
            .toList();
      }
      return [];
    } catch (_) {
      return [];
    }
  }

  @override
  Future<ReviewStats> getReviewStats(
      ReviewTargetType targetType, String targetId) async {
    try {
      final response = await _dio.get('/api/reviews/stats', queryParameters: {
        'targetType': targetType.name,
        'targetId': targetId,
      });

      if (response.data != null &&
          response.data['success'] == true &&
          response.data['data'] != null) {
        return ReviewStats.fromJson(
            Map<String, dynamic>.from(response.data['data'] as Map));
      }
      return ReviewStats(averageRating: 0.0, totalReviews: 0);
    } catch (_) {
      return ReviewStats(averageRating: 0.0, totalReviews: 0);
    }
  }

  @override
  Future<bool> createReview(String userId, Review review) async {
    final response =
        await _dio.post('/api/users/$userId/reviews', data: review.toJson());
    return response.data['success'] == true;
  }

  @override
  Future<bool> updateReview(
      String userId, String reviewId, Review review) async {
    final response = await _dio.put('/api/users/$userId/reviews/$reviewId',
        data: review.toJson());
    return response.data['success'] == true;
  }

  @override
  Future<bool> deleteReview(String userId, String reviewId) async {
    final response = await _dio.delete('/api/users/$userId/reviews/$reviewId');
    return response.data['success'] == true;
  }

  // --- REPORTS ---

  @override
  Future<bool> createReport(String userId, Report report) async {
    final response =
        await _dio.post('/api/users/$userId/reports', data: report.toJson());
    return response.data['success'] == true;
  }
}
