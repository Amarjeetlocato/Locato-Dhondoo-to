import 'package:locato/features/shop/domain/entities/shop.dart';
import 'package:locato/features/shop/data/dto/follow_shop_response.dart';

abstract class ShopRepository {
  // Discovery & Search
  Future<List<Shop>> getNearbyShops(
      {double? lat,
      double? lon,
      double? radiusKm,
      String? query,
      String? userId});
  Future<Map<String, dynamic>> getShopkeeperDashboard(String userId,
      {String? userEmail});
  Future<Map<String, dynamic>> getShopDetail(String shopId,
      {String? userEmail});
  Future<bool> checkShopExists(String shopId);

  // Business Management CRUD
  Future<void> createShop(Map<String, dynamic> shopData);
  Future<void> patchShop(String shopId, Map<String, dynamic> shopDetails);
  Future<void> updateShopStatus(String shopId, String status);
  Future<void> updateShopDetails(Map<String, dynamic> shopData);
  Future<void> submitBusinessChangeRequest(
      String businessId, Map<String, dynamic> changeDetails);
  Future<void> deleteShop(String shopId);
  Future<void> updateCustomerLocation({
    required double latitude,
    required double longitude,
    String? userId,
  });

  // Follow System
  Future<FollowShopResponse> followShop(String shopId, String userId);
  Future<FollowShopResponse> unfollowShop(String shopId, String userId);
  Future<FollowShopResponse> getFollowStatus(String shopId, String userId);

  void clearCache();
}
