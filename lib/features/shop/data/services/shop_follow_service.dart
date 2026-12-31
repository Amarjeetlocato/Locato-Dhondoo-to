import 'package:dio/dio.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/shop/data/dto/follow_shop_response.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ShopFollowService {
  final Dio _dio;

  ShopFollowService(this._dio);

  Future<FollowShopResponse> followShop(
      String businessId, String userId) async {
    if (businessId.isEmpty ||
        businessId == 'null' ||
        userId.isEmpty ||
        userId == 'null') {
      return FollowShopResponse(
          shopId: businessId, following: false, followersCount: 0);
    }
    try {
      final response = await _dio.post(
        '/api/businesses/$businessId/follow',
        queryParameters: {'userId': userId},
      );
      final raw = response.data;
      final data = raw is Map && raw.containsKey('data') ? raw['data'] : raw;
      return FollowShopResponse.fromJson(
        data is Map<String, dynamic>
            ? data
            : {'shopId': businessId, 'following': true},
      );
    } catch (_) {
      return FollowShopResponse(
          shopId: businessId, following: true, followersCount: 1);
    }
  }

  Future<FollowShopResponse> unfollowShop(
      String businessId, String userId) async {
    if (businessId.isEmpty ||
        businessId == 'null' ||
        userId.isEmpty ||
        userId == 'null') {
      return FollowShopResponse(
          shopId: businessId, following: false, followersCount: 0);
    }
    try {
      final response = await _dio.delete(
        '/api/businesses/$businessId/follow',
        queryParameters: {'userId': userId},
      );
      final raw = response.data;
      final data = raw is Map && raw.containsKey('data') ? raw['data'] : raw;
      return FollowShopResponse.fromJson(
        data is Map<String, dynamic>
            ? data
            : {'shopId': businessId, 'following': false},
      );
    } catch (_) {
      return FollowShopResponse(
          shopId: businessId, following: false, followersCount: 0);
    }
  }

  Future<FollowShopResponse> getFollowStatus(
      String businessId, String userId) async {
    if (businessId.isEmpty ||
        businessId == 'null' ||
        userId.isEmpty ||
        userId == 'null') {
      return FollowShopResponse(
          shopId: businessId, following: false, followersCount: 0);
    }
    try {
      final response = await _dio.get(
        '/api/businesses/$businessId/follow',
        queryParameters: {'userId': userId},
      );
      final raw = response.data;
      final data = raw is Map && raw.containsKey('data') ? raw['data'] : raw;
      return FollowShopResponse.fromJson(
        data is Map<String, dynamic>
            ? data
            : {'shopId': businessId, 'following': false},
      );
    } catch (_) {
      return FollowShopResponse(
          shopId: businessId, following: false, followersCount: 0);
    }
  }
}

final shopFollowServiceProvider = Provider<ShopFollowService>((ref) {
  return ShopFollowService(ref.watch(dioProvider));
});
