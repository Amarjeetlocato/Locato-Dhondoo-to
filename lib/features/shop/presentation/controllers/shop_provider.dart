import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/shop/domain/entities/shop.dart';
import 'package:locato/features/shop/domain/entities/customer_profile.dart';
import 'package:locato/features/shop/data/repositories/shop_repository_impl.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/core/storage/storage_service.dart';
import 'package:locato/core/services/location_service.dart';
import 'package:locato/features/shop/data/services/shop_follow_service.dart';
import 'package:locato/features/shop/domain/repositories/shop_repository.dart';
import 'shop_follow_controller.dart';

final shopRepositoryProvider = Provider<ShopRepository>((ref) => ShopRepositoryImpl(
  ref.watch(dioProvider),
  ref.watch(shopFollowServiceProvider),
));

// 1. Search Query
final shopSearchQueryProvider = NotifierProvider<ShopSearchQuery, String>(ShopSearchQuery.new);

class ShopSearchQuery extends Notifier<String> {
  @override
  String build() => '';
  void updateQuery(String query) => state = query;
}

// 2. Main Shop List
final shopControllerProvider = AsyncNotifierProvider<ShopController, List<Shop>>(ShopController.new);

class ShopController extends AsyncNotifier<List<Shop>> {
  @override
  FutureOr<List<Shop>> build() async {
    final userAsync = ref.watch(authControllerProvider);
    final userId = userAsync.value?.id;
    
    // Watch location updates
    ref.watch(locationServiceProvider); 
    
    final query = ref.watch(shopSearchQueryProvider);
    final repo = ref.watch(shopRepositoryProvider);
    
    final results = await repo.getNearbyShops(
      userId: userId,
      query: query,
    );

    // GLITCH FIX: If backend returns empty but we have data, KEEP THE OLD DATA
    if (results.isEmpty && state.hasValue && state.value!.isNotEmpty && query.isEmpty) {
      print('⚠️ [SHOP CTRL] Backend returned empty, preserving ${state.value!.length} shops');
      return state.value!;
    }

    // MERGE LOGIC: Combine new results with old results to avoid flickering
    if (state.hasValue && query.isEmpty) {
      final existing = state.value!;
      final Map<String, Shop> merged = {for (var s in existing) s.id: s};
      for (var s in results) {
        merged[s.id] = s;
      }
      return merged.values.toList();
    }

    return results;
  }

  Future<void> refresh() async {
    print('🔄 [SHOP CTRL] Refreshing shops');
    ref.invalidateSelf();
    await future;
  }
}

// 3. Products
final nearbyProductsControllerProvider = AsyncNotifierProvider<NearbyProductsController, List<dynamic>>(NearbyProductsController.new);

class NearbyProductsController extends AsyncNotifier<List<dynamic>> {
  @override
  FutureOr<List<dynamic>> build() async {
    final user = ref.watch(authControllerProvider).value;
    ref.watch(locationServiceProvider);
    final query = ref.watch(shopSearchQueryProvider);
    final repo = ref.watch(shopRepositoryProvider);
    
    final results = await repo.getProducts(
      userId: user?.id,
      query: query,
    );

    // GLITCH FIX: Preserve existing products if new fetch is empty
    if (results.isEmpty && state.hasValue && state.value!.isNotEmpty && query.isEmpty) {
      return state.value!;
    }

    // MERGE LOGIC
    if (state.hasValue && query.isEmpty) {
      final existing = state.value!;
      final Map<String, dynamic> merged = {for (var item in existing) item['id'].toString(): item};
      for (var item in results) {
        merged[item['id'].toString()] = item;
      }
      return merged.values.toList();
    }
    
    return results;
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }
}

// 4. Services
final nearbyServicesControllerProvider = AsyncNotifierProvider<NearbyServicesController, List<dynamic>>(NearbyServicesController.new);

class NearbyServicesController extends AsyncNotifier<List<dynamic>> {
  @override
  FutureOr<List<dynamic>> build() async {
    final user = ref.watch(authControllerProvider).value;
    ref.watch(locationServiceProvider);
    final query = ref.watch(shopSearchQueryProvider);
    final repo = ref.watch(shopRepositoryProvider);
    
    final results = await repo.getServices(
      userId: user?.id,
      query: query,
    );

    if (results.isEmpty && state.hasValue && state.value!.isNotEmpty && query.isEmpty) {
      return state.value!;
    }

    if (state.hasValue && query.isEmpty) {
      final existing = state.value!;
      final Map<String, dynamic> merged = {for (var item in existing) item['id'].toString(): item};
      for (var item in results) {
        merged[item['id'].toString()] = item;
      }
      return merged.values.toList();
    }

    return results;
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }
}

// 5. Reels
final nearbyReelsControllerProvider = AsyncNotifierProvider<NearbyReelsController, List<dynamic>>(NearbyReelsController.new);

class NearbyReelsController extends AsyncNotifier<List<dynamic>> {
  @override
  FutureOr<List<dynamic>> build() async {
    final user = ref.watch(authControllerProvider).value;
    ref.watch(locationServiceProvider);
    final query = ref.watch(shopSearchQueryProvider);
    final repo = ref.watch(shopRepositoryProvider);
    
    final results = await repo.getReels(
      userId: user?.id,
      query: query,
    );

    if (results.isEmpty && state.hasValue && state.value!.isNotEmpty && query.isEmpty) {
      return state.value!;
    }

    if (state.hasValue && query.isEmpty) {
      final existing = state.value!;
      final Map<String, dynamic> merged = {for (var item in existing) item['id'].toString(): item};
      for (var item in results) {
        merged[item['id'].toString()] = item;
      }
      return merged.values.toList();
    }

    return results;
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }
}

// 6. Dashboard
final shopkeeperDashboardControllerProvider = AsyncNotifierProvider<ShopkeeperDashboardController, Map<String, dynamic>>(ShopkeeperDashboardController.new);

class ShopkeeperDashboardController extends AsyncNotifier<Map<String, dynamic>> {
  @override
  Future<Map<String, dynamic>> build() async {
    final authUser = await ref.watch(authControllerProvider.future);
    if (authUser == null) return {};

    final storage = ref.read(storageServiceProvider);
    final userId = await storage.getUserId();
    if (userId == null) return {};

    final dashboard = await ref.watch(shopRepositoryProvider).getShopkeeperDashboard(userId, userEmail: authUser.email);
    
    // Attempt to fetch customerId if not present
    if (dashboard['customerId'] == null) {
      try {
        final res = await ref.read(dioProvider).get('/api/customer-profiles/user/$userId');
        final data = res.data;
        if (data != null) {
          final profile = data is List ? (data.isNotEmpty ? data[0] : null) : (data['data'] ?? data);
          if (profile != null) {
            dashboard['customerId'] = profile['customerId'];
            dashboard['username'] = profile['username'];
            dashboard['customerLogo'] = profile['logoUrl'];
            dashboard['customerBanner'] = profile['bannerUrl'];
          }
        }
      } catch (_) {}
    }
    
    return dashboard;
  }
}

// 🎯 CUSTOMER PROFILE MANAGEMENT
final customerProfileControllerProvider = AsyncNotifierProvider<CustomerProfileController, CustomerProfile?>(CustomerProfileController.new);

class CustomerProfileController extends AsyncNotifier<CustomerProfile?> {
  @override
  FutureOr<CustomerProfile?> build() async {
    final user = ref.watch(authControllerProvider).value;
    if (user == null || user.id == null) return null;

    try {
      final res = await ref.read(dioProvider).get('/api/customer-profiles/user/${user.id}');
      final data = res.data;
      final profileData = data is List ? (data.isNotEmpty ? data[0] : null) : (data['data'] ?? data);
      if (profileData != null) {
        return CustomerProfile.fromJson(Map<String, dynamic>.from(profileData as Map));
      }
    } catch (_) {}
    return null;
  }

  Future<void> updateProfile({String? email, String? logoUrl, String? bannerUrl}) async {
    final profile = state.value;
    debugPrint('👤 [PROFILE CTRL] Updating profile for: ${profile?.customerId}');
    debugPrint('👤 [PROFILE CTRL] Data: logo=$logoUrl, banner=$bannerUrl, email=$email');

    if (profile == null || profile.customerId == null) {
      debugPrint('👤 [PROFILE CTRL] Aborting: Profile or customerId is null');
      return;
    }

    final updatedProfile = profile.copyWith(
      email: email,
      logoUrl: logoUrl,
      bannerUrl: bannerUrl,
    );

    try {
      final result = await ref.read(shopRepositoryProvider).updateCustomerProfile(
        profile.customerId!,
        updatedProfile,
      );

      if (result != null) {
        debugPrint('👤 [PROFILE CTRL] Update successful: ${result.logoUrl}');
        state = AsyncValue.data(result);
        ref.invalidate(shopkeeperDashboardControllerProvider);
        if (email != null) {
           ref.invalidate(authControllerProvider);
        }
      } else {
        debugPrint('👤 [PROFILE CTRL] Repository returned null result');
      }
    } catch (e, stack) {
      debugPrint('❌ [PROFILE CTRL] ERROR: $e');
      debugPrint('❌ [PROFILE CTRL] STACK: $stack');
      rethrow;
    }
  }
}

// 7. Details
final shopDetailControllerProvider = AsyncNotifierProvider.family<ShopDetailController, Map<String, dynamic>, String>(
  (arg) => ShopDetailController(arg),
);

// 🎯 RESOLVED SHOP PROFILE (Lazily fetch profile images by userId)
final resolvedShopProfileProvider = FutureProvider.family<Map<String, String?>, String>((ref, userId) async {
  try {
    final res = await ref.read(dioProvider).get('/api/customer-profiles/user/$userId');
    final data = res.data;
    final p = data is List ? (data.isNotEmpty ? data[0] : null) : (data['data'] ?? data);
    if (p != null) {
      return {
        'logoUrl': p['logoUrl']?.toString(),
        'bannerUrl': p['bannerUrl']?.toString(),
      };
    }
  } catch (_) {}
  return {'logoUrl': null, 'bannerUrl': null};
});

class ShopDetailController extends AsyncNotifier<Map<String, dynamic>> {
  final String arg;
  ShopDetailController(this.arg);

  @override
  FutureOr<Map<String, dynamic>> build() async {
    final user = ref.read(authControllerProvider).value;
    return ref.watch(shopRepositoryProvider).getShopDetail(arg, userEmail: user?.email);
  }
}

final shopReviewsProvider = FutureProvider.family<List<dynamic>, String>((ref, shopId) {
  return ref.watch(shopRepositoryProvider).getReviews(shopId);
});

final productDetailProvider = FutureProvider.family<Map<String, dynamic>, String>((ref, id) {
  return ref.watch(shopRepositoryProvider).getProductDetail(id);
});

final serviceDetailProvider = FutureProvider.family<Map<String, dynamic>, String>((ref, id) {
  return ref.watch(shopRepositoryProvider).getServiceDetail(id);
});

// 8. User Channel (The Shop owned by the current logged-in user)
final userChannelControllerProvider = AsyncNotifierProvider<UserChannelController, Map<String, dynamic>?>(UserChannelController.new);

class UserChannelController extends AsyncNotifier<Map<String, dynamic>?> {
  @override
  FutureOr<Map<String, dynamic>?> build() async {
    final user = ref.watch(authControllerProvider).value;
    if (user == null || user.id == null) return null;
    
    // We strictly use /api/shops/user/$userId to find if the current user owns a shop.
    // This endpoint should return an empty list or 200 OK, not a 404 if no shop exists.
    try {
      final res = await ref.read(dioProvider).get('/api/shops/user/${user.id}');
      final list = res.data is List ? res.data : (res.data['data'] ?? []);
      if (list is List && list.isNotEmpty) {
        return Map<String, dynamic>.from(list[0] as Map);
      }
    } catch (e) {
      // Silently fail, user simply doesn't have a shop channel
    }
    return null;
  }
}

// 9. MANAGEMENT
final shopManagementControllerProvider = NotifierProvider<ShopManagementController, AsyncValue<void>>(ShopManagementController.new);

class ShopManagementController extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() => const AsyncValue.data(null);

  Future<String?> updateCustomerLocation() async {
    try {
      final user = ref.read(authControllerProvider).value;
      if (user == null || user.id == null) return 'UNAUTHORIZED';
      
      final pos = await ref.read(locationServiceProvider.notifier).getCurrentLocation();
      if (pos != null) {
        await ref.read(shopRepositoryProvider).updateCustomerLocation(
          latitude: pos.latitude,
          longitude: pos.longitude,
          userId: user.id,
        );
        return null; // Success
      }
      return 'COULD_NOT_GET_LOCATION';
    } catch (e) {
      return e.toString();
    }
  }

  Future<void> updateShopDetails({
    String? shopId,
    required String email,
    required String fullName,
    String? phone,
    String? address,
    String? village,
    String? block,
    String? district,
    String? regionState,
    String? country,
    String? pincode,
    required double latitude,
    required double longitude,
    String? logoUrl,
    String? logoUrlPublicId,
    String? bannerUrl,
    String? bannerUrlPublicId,
    String? status,
    String? activity,
    bool? acceptingOrders,
    bool? autoMode,
    String? openingTime,
    String? closingTime,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final storage = ref.read(storageServiceProvider);
      final userId = await storage.getUserId();
      
      await ref.read(shopRepositoryProvider).updateShopDetails({
        'shopId': shopId,
        'userId': userId,
        'email': email,
        'shopName': fullName,
        'mobileNumber': phone,
        'address': address,
        'village': village,
        'block': block,
        'district': district,
        'state': regionState,
        'country': country,
        'pincode': pincode,
        'latitude': latitude,
        'longitude': longitude,
        'logoUrl': logoUrl,
        'logoUrlPublicId': logoUrlPublicId,
        'bannerUrl': bannerUrl,
        'bannerUrlPublicId': bannerUrlPublicId,
        'status': status,
        'activity': activity,
        'acceptingOrders': acceptingOrders,
        'autoMode': autoMode,
        'openingTime': openingTime,
        'closingTime': closingTime,
      });
      ref.invalidate(shopkeeperDashboardControllerProvider);
    });
  }

  Future<void> toggleFollow(String shopId) async {
    final user = ref.read(authControllerProvider).value;
    if (user?.id != null) {
      await ref.read(shopFollowControllerProvider(shopId).notifier).toggleFollow(user!.id!);
    }
  }

  Future<void> submitReview(String shopId, double rating, String comment) async {
    final user = ref.read(authControllerProvider).value;
    await ref.read(shopRepositoryProvider).submitReview(shopId, rating, comment, userEmail: user?.email);
    ref.invalidate(shopReviewsProvider(shopId));
  }

  Future<void> patchShop({required String shopId, required Map<String, dynamic> details}) async {
    await ref.read(shopRepositoryProvider).patchShop(shopId, details);
    ref.invalidate(shopkeeperDashboardControllerProvider);
    ref.invalidate(shopDetailControllerProvider(shopId));
  }

  Future<void> updateShopStatus(String shopId, String status) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(shopRepositoryProvider).updateShopStatus(shopId, status);
      ref.invalidate(shopkeeperDashboardControllerProvider);
      ref.invalidate(shopDetailControllerProvider(shopId));
    });
  }

  Future<void> deleteItem(String id, String type) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      if (type == 'PRODUCT') {
        await ref.read(shopRepositoryProvider).deleteProduct(id);
      } else if (type == 'SERVICE') {
        await ref.read(shopRepositoryProvider).deleteService(id);
      } else if (type == 'REEL') {
        await ref.read(shopRepositoryProvider).deleteReel(id);
      }
      ref.invalidate(shopkeeperDashboardControllerProvider);
    });
  }

  Future<void> updateItemStatus(String id, String type, String status) async {
    state = await AsyncValue.guard(() async {
      if (type == 'PRODUCT') {
        await ref.read(shopRepositoryProvider).updateProduct(id, {'visibility': status});
      } else if (type == 'SERVICE') {
        await ref.read(shopRepositoryProvider).updateService(id, {'visibility': status});
      } else if (type == 'REEL') {
        await ref.read(shopRepositoryProvider).updateReel(id, {'visibility': status});
      }
      ref.invalidate(shopkeeperDashboardControllerProvider);
      // Also invalidate shop detail if it's currently being viewed.
      // Note: We don't have the shopId here easily, so we rely on dashboard refresh
      // or manual refresh by the user. But most item updates happen from the dashboard.
    });
  }

  Future<void> addProduct({
    required String name,
    required double price,
    required List<String> imageUrls,
    String? description,
    int? quantity,
    String? stockStatus,
    String? quality,
    String? orderType,
    String? shopId,
    String? visibility,
    dynamic badges,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(shopRepositoryProvider).addProduct({
        'productName': name,
        'productPrice': price,
        'productImages': imageUrls,
        'productDescription': description,
        'quantity': quantity,
        'stockStatus': stockStatus ?? 'AVAILABLE',
        'quality': quality,
        'orderType': orderType,
        'shopId': shopId,
        'visibility': visibility,
        'badges': badges is List ? badges.join(',') : badges?.toString(),
      });
      ref.invalidate(shopkeeperDashboardControllerProvider);
    });
  }

  Future<void> updateProduct({
    required String id,
    required String name,
    required double price,
    required List<String> imageUrls,
    String? description,
    int? quantity,
    String? stockStatus,
    String? quality,
    String? orderType,
    String? shopId,
    String? visibility,
    dynamic badges,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(shopRepositoryProvider).updateProduct(id, {
        'productId': id,
        'productName': name,
        'productPrice': price,
        'productImages': imageUrls,
        'productDescription': description,
        'quantity': quantity,
        'stockStatus': stockStatus ?? 'AVAILABLE',
        'quality': quality,
        'orderType': orderType,
        'shopId': shopId,
        'visibility': visibility,
        'badges': badges is List ? badges.join(',') : badges?.toString(),
      });
      ref.invalidate(shopkeeperDashboardControllerProvider);
    });
  }

  Future<void> addService({
    required String name,
    required double price,
    String? duration,
    String? description,
    String? thumbnailUrl,
    String? thumbnailPublicId,
    String? promoVideoUrl,
    String? videoPublicId,
    String? suggestion,
    dynamic badges,
    String? visibility,
    String? shopId,
    String? orderType,
    double? latitude,
    double? longitude,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(shopRepositoryProvider).addService({
        'serviceName': name,
        'price': price,
        'duration': duration,
        'serviceDescription': description,
        'thumbnailUrl': thumbnailUrl,
        'thumbnailPublicId': thumbnailPublicId,
        'promoVideoUrl': promoVideoUrl,
        'videoPublicId': videoPublicId,
        'suggestion': suggestion,
        'badges': badges is String ? [badges] : badges,
        'visibility': visibility,
        'shopId': shopId,
        'orderType': orderType,
        'latitude': latitude,
        'longitude': longitude,
      });
      ref.invalidate(shopkeeperDashboardControllerProvider);
    });
  }

  Future<void> updateService({
    required String id,
    required String name,
    required double price,
    String? duration,
    String? description,
    String? thumbnailUrl,
    String? thumbnailPublicId,
    String? promoVideoUrl,
    String? videoPublicId,
    String? suggestion,
    dynamic badges,
    String? visibility,
    String? shopId,
    String? orderType,
    double? latitude,
    double? longitude,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(shopRepositoryProvider).updateService(id, {
        'serviceName': name,
        'price': price,
        'duration': duration,
        'serviceDescription': description,
        'thumbnailUrl': thumbnailUrl,
        'thumbnailPublicId': thumbnailPublicId,
        'promoVideoUrl': promoVideoUrl,
        'videoPublicId': videoPublicId,
        'suggestion': suggestion,
        'badges': badges is String ? [badges] : badges,
        'visibility': visibility,
        'shopId': shopId,
        'orderType': orderType,
        'latitude': latitude,
        'longitude': longitude,
      });
      ref.invalidate(shopkeeperDashboardControllerProvider);
    });
  }

  Future<void> addReel({
    required String videoUrl,
    String? videoUrlPublicId,
    String? thumbnail,
    String? caption,
    String? channelEmail,
    String? shopId,
    String? category,
    double? latitude,
    double? longitude,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(shopRepositoryProvider).addReel({
        'reelVideo': videoUrl,
        'videoUrlPublicId': videoUrlPublicId,
        'reelThumbnail': thumbnail,
        'reelDescription': caption,
        'channelEmail': channelEmail,
        'shopId': shopId,
        'category': category,
        'latitude': latitude,
        'longitude': longitude,
      });
      ref.invalidate(shopkeeperDashboardControllerProvider);
    });
  }

  Future<void> updateReel({
    required String id,
    required String videoUrl,
    String? videoUrlPublicId,
    String? thumbnail,
    String? caption,
    String? channelEmail,
    String? shopId,
    String? category,
    double? latitude,
    double? longitude,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(shopRepositoryProvider).updateReel(id, {
        'reelVideo': videoUrl,
        'videoUrlPublicId': videoUrlPublicId,
        'reelThumbnail': thumbnail,
        'reelDescription': caption,
        'channelEmail': channelEmail,
        'shopId': shopId,
        'category': category,
        'latitude': latitude,
        'longitude': longitude,
      });
      ref.invalidate(shopkeeperDashboardControllerProvider);
    });
  }
}
