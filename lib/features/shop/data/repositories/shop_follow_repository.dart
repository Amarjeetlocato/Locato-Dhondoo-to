import 'package:locato/features/shop/data/dto/follow_shop_response.dart';
import 'package:locato/features/shop/data/services/shop_follow_service.dart';

class ShopFollowRepository {
  final ShopFollowService _followService;
  ShopFollowRepository(this._followService);

  Future<FollowShopResponse> followShop(String shopId, String userId) async {
    return await _followService.followShop(shopId, userId);
  }

  Future<FollowShopResponse> unfollowShop(String shopId, String userId) async {
    return await _followService.unfollowShop(shopId, userId);
  }

  Future<FollowShopResponse> getFollowStatus(
      String shopId, String userId) async {
    return await _followService.getFollowStatus(shopId, userId);
  }
}
