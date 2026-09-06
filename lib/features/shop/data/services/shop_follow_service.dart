import 'package:dio/dio.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/shop/data/dto/follow_shop_response.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ShopFollowService {
  final Dio _dio;

  ShopFollowService(this._dio);

  Future<FollowShopResponse> followShop(String shopId, String userId) async {
    final response = await _dio.post(
      '/api/shop-follow/follow',
      data: {
        'shopId': shopId,
        'userId': userId,
      },
    );
    return FollowShopResponse.fromJson(response.data);
  }

  Future<FollowShopResponse> unfollowShop(String shopId, String userId) async {
    final response = await _dio.delete(
      '/api/shop-follow/unfollow',
      data: {
        'shopId': shopId,
        'userId': userId,
      },
    );
    return FollowShopResponse.fromJson(response.data);
  }

  Future<FollowShopResponse> getFollowStatus(String shopId, String userId) async {
    final response = await _dio.get(
      '/api/shop-follow/status',
      queryParameters: {
        'shopId': shopId,
        'userId': userId,
      },
    );
    return FollowShopResponse.fromJson(response.data);
  }
}

final shopFollowServiceProvider = Provider<ShopFollowService>((ref) {
  return ShopFollowService(ref.watch(dioProvider));
});
