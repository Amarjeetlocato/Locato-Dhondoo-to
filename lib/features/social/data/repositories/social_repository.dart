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
  Future<List<Review>> getReviews(ReviewTargetType targetType, String targetId, {int page = 0, int size = 10}) async {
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
        return dataList.map((e) => Review.fromJson(Map<String, dynamic>.from(e as Map))).toList();
      }
      return [];
    } catch (_) {
      return [];
    }
  }

  @override
  Future<ReviewStats> getReviewStats(ReviewTargetType targetType, String targetId) async {
    try {
      final response = await _dio.get('/api/reviews/stats', queryParameters: {
        'targetType': targetType.name,
        'targetId': targetId,
      });
      
      if (response.data != null && response.data['success'] == true && response.data['data'] != null) {
        return ReviewStats.fromJson(Map<String, dynamic>.from(response.data['data'] as Map));
      }
      return ReviewStats(averageRating: 0.0, totalReviews: 0);
    } catch (_) {
      return ReviewStats(averageRating: 0.0, totalReviews: 0);
    }
  }

  @override
  Future<bool> createReview(String userId, Review review) async {
    final response = await _dio.post('/api/users/$userId/reviews', data: review.toJson());
    return response.data['success'] == true;
  }

  @override
  Future<bool> updateReview(String userId, String reviewId, Review review) async {
    final response = await _dio.put('/api/users/$userId/reviews/$reviewId', data: review.toJson());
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
    final response = await _dio.post('/api/users/$userId/reports', data: report.toJson());
    return response.data['success'] == true;
  }

  // --- REEL LIKES ---

  @override
  Future<Map<String, dynamic>> toggleReelLike(String userId, String reelId) async {
    final response = await _dio.post('/api/users/$userId/reels/$reelId/like');
    if (response.data['success'] == true) {
      return response.data['data'];
    }
    throw Exception(response.data['message'] ?? 'Failed to like reel');
  }

  @override
  Future<bool> getReelLikeStatus(String userId, String reelId) async {
    final response = await _dio.get('/api/users/$userId/reels/$reelId/liked');
    return response.data['success'] == true && response.data['data'] == true;
  }

  @override
  Future<int> getReelLikeCount(String reelId) async {
    final response = await _dio.get('/api/reels/$reelId/likes/count');
    if (response.data['success'] == true) {
      return (response.data['data'] ?? 0) as int;
    }
    return 0;
  }

  // --- REEL COMMENTS ---

  @override
  Future<List<dynamic>> getReelComments(String reelId, {int page = 0, int size = 10}) async {
    final response = await _dio.get('/api/reels/$reelId/comments', queryParameters: {
      'page': page,
      'size': size,
    });
    if (response.data['success'] == true) {
      final data = response.data['data'];
      if (data is List) {
        return data;
      } else if (data is Map && data.containsKey('content')) {
        return data['content'] as List<dynamic>;
      }
      return [];
    }
    return [];
  }

  @override
  Future<bool> addReelComment(String userId, String reelId, String comment) async {
    final response = await _dio.post('/api/users/$userId/reels/comments', data: {
      'reelId': reelId,
      'comment': comment,
    });
    return response.data['success'] == true;
  }

  @override
  Future<bool> updateReelComment(String userId, String reelId, String commentId, String comment) async {
    final response = await _dio.put('/api/users/$userId/reels/comments/$commentId', data: {
      'reelId': reelId,
      'comment': comment,
    });
    return response.data['success'] == true;
  }

  @override
  Future<bool> deleteReelComment(String userId, String reelId, String commentId) async {
    final response = await _dio.delete('/api/users/$userId/reels/comments/$commentId');
    return response.data['success'] == true;
  }
}
