import 'package:locato/features/shop/domain/entities/shop.dart';
import 'package:locato/features/shop/domain/entities/customer_profile.dart';
import 'package:locato/features/shop/data/dto/follow_shop_response.dart';
import 'package:locato/core/api/page_response.dart';

abstract class ShopRepository {
  Future<List<Shop>> getNearbyShops({double? lat, double? lon, double? radiusKm, String? query, String? userId});
  Future<Map<String, dynamic>> getShopkeeperDashboard(String userId, {String? userEmail});
  Future<Map<String, dynamic>> getShopDetail(String shopId, {String? userEmail});
  
  // Public APIs
  Future<Shop> getPublicShop(String slug);
  Future<PageResponse<Map<String, dynamic>>> getPublicProducts(String slug, {int page = 0, int size = 20});
  Future<PageResponse<Map<String, dynamic>>> getPublicServices(String slug, {int page = 0, int size = 20});
  Future<PageResponse<Map<String, dynamic>>> getPublicReels(String slug, {int page = 0, int size = 20});
  Future<PageResponse<Map<String, dynamic>>> getPublicReviews(String slug, {int page = 0, int size = 20});

  // Content Fetching
  Future<List<dynamic>> getProducts({double? lat, double? lon, double? radiusKm, String? category, String? query, String? channelEmail, String? userId});
  Future<List<dynamic>> getReels({double? lat, double? lon, double? radiusKm, String? category, String? query, String? channelEmail, String? userId});
  Future<List<dynamic>> getServices({double? lat, double? lon, double? radiusKm, String? category, String? query, String? channelEmail, String? userId});

  // Detail Fetching
  Future<bool> checkShopExists(String shopId);
  Future<Map<String, dynamic>> getProductDetail(String productId);
  Future<Map<String, dynamic>> getServiceDetail(String serviceId);
  Future<Map<String, dynamic>> getReelDetail(String reelId);

  // Shop Management
  Future<void> patchShop(String shopId, Map<String, dynamic> shopDetails);
  Future<void> updateShopStatus(String shopId, String status);
  Future<void> updateShopDetails(Map<String, dynamic> shopData);
  Future<void> submitBusinessChangeRequest(String businessId, Map<String, dynamic> changeDetails);
  Future<void> addProduct(Map<String, dynamic> productData);
  Future<void> addService(Map<String, dynamic> serviceData);
  Future<void> addReel(Map<String, dynamic> reelData);
  Future<void> updateCustomerLocation({
    required double latitude,
    required double longitude,
    String? userId,
  });
  
  // Follow System
  Future<FollowShopResponse> followShop(String shopId, String userId);
  Future<FollowShopResponse> unfollowShop(String shopId, String userId);
  Future<FollowShopResponse> getFollowStatus(String shopId, String userId);

  Future<void> submitReview(String shopId, double rating, String comment, {String? userEmail, String? userId});
  Future<List<dynamic>> getReviews(String shopId);

  // Content Management (Edit/Delete)
  Future<void> deleteShop(String id);
  Future<void> updateProduct(String id, Map<String, dynamic> productData);
  Future<void> deleteProduct(String id);
  Future<void> updateService(String id, Map<String, dynamic> serviceData);
  Future<void> deleteService(String id);
  Future<void> updateReel(String id, Map<String, dynamic> reelData);
  Future<void> deleteReel(String id);

  // Customer Profile
  Future<CustomerProfile?> updateCustomerProfile(String customerId, CustomerProfile profile);

  // Access State (Cached)
  Future<Map<String, dynamic>> getBusinessAccessState(String businessId, {bool forceRefresh = false});

  void clearCache();
}
