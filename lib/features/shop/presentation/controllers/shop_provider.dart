import 'dart:async';
import 'package:dio/dio.dart';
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
import 'package:locato/features/business_verification/presentation/controllers/verification_controller.dart';
import 'package:locato/features/billing/data/repositories/subscription_repository_impl.dart';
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

// 📍 User-adjustable Distance Radius Filter (in Kilometers)
final nearbyRadiusProvider = NotifierProvider<NearbyRadiusNotifier, double>(NearbyRadiusNotifier.new);

class NearbyRadiusNotifier extends Notifier<double> {
  bool _isManualSelection = false;
  bool get isManualSelection => _isManualSelection;

  @override
  double build() => 1.0;

  void setRadius(double radius, {bool isManual = true}) {
    _isManualSelection = isManual;
    state = radius;
  }

  void resetToAuto() {
    _isManualSelection = false;
    state = 1.0;
  }
}

// 2. Main Shop List
final shopControllerProvider = AsyncNotifierProvider<ShopController, List<Shop>>(ShopController.new);

class ShopController extends AsyncNotifier<List<Shop>> {
  @override
  FutureOr<List<Shop>> build() async {
    final userAsync = ref.watch(authControllerProvider);
    final userId = userAsync.value?.userId;
    
    final meta = ref.watch(activeLocationMetaProvider);
    final locationAsync = ref.watch(locationServiceProvider); 
    if (meta == null && locationAsync.isLoading && !state.hasValue) {
      return [];
    }

    final pos = locationAsync.value;
    final lat = meta?.latitude ?? pos?.latitude;
    final lon = meta?.longitude ?? pos?.longitude;
    final radius = ref.watch(nearbyRadiusProvider);
    
    final query = ref.watch(shopSearchQueryProvider);
    final repo = ref.watch(shopRepositoryProvider);
    
    final results = await repo.getNearbyShops(
      lat: lat,
      lon: lon,
      radiusKm: radius,
      userId: userId,
      query: query,
    );

    return results;
  }

  Future<void> refresh() async {
    debugPrint('🔄 [SHOP CTRL] Refreshing shops');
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
    final meta = ref.watch(activeLocationMetaProvider);
    final locationAsync = ref.watch(locationServiceProvider);
    if (meta == null && locationAsync.isLoading && !state.hasValue) {
      return [];
    }

    final pos = locationAsync.value;
    final lat = meta?.latitude ?? pos?.latitude;
    final lon = meta?.longitude ?? pos?.longitude;
    final radius = ref.watch(nearbyRadiusProvider);

    final query = ref.watch(shopSearchQueryProvider);
    final repo = ref.watch(shopRepositoryProvider);
    
    final results = await repo.getProducts(
      lat: lat,
      lon: lon,
      radiusKm: radius,
      userId: user?.userId,
      query: query,
    );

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
    final meta = ref.watch(activeLocationMetaProvider);
    final locationAsync = ref.watch(locationServiceProvider);
    if (meta == null && locationAsync.isLoading && !state.hasValue) {
      return [];
    }

    final pos = locationAsync.value;
    final lat = meta?.latitude ?? pos?.latitude;
    final lon = meta?.longitude ?? pos?.longitude;
    final radius = ref.watch(nearbyRadiusProvider);

    final query = ref.watch(shopSearchQueryProvider);
    final repo = ref.watch(shopRepositoryProvider);
    
    final results = await repo.getServices(
      lat: lat,
      lon: lon,
      radiusKm: radius,
      userId: user?.userId,
      query: query,
    );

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
    final meta = ref.watch(activeLocationMetaProvider);
    final locationAsync = ref.watch(locationServiceProvider);
    if (meta == null && locationAsync.isLoading && !state.hasValue) {
      return [];
    }

    final pos = locationAsync.value;
    final lat = meta?.latitude ?? pos?.latitude;
    final lon = meta?.longitude ?? pos?.longitude;
    final radius = ref.watch(nearbyRadiusProvider);

    final query = ref.watch(shopSearchQueryProvider);
    final repo = ref.watch(shopRepositoryProvider);
    
    final results = await repo.getReels(
      lat: lat,
      lon: lon,
      radiusKm: radius,
      userId: user?.userId,
      query: query,
    );

    return results;
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    await future;
  }
}

// 🎯 ACTIVE SELECTED BUSINESS ID
class SelectedBusinessIdNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void select(String? id) {
    state = id;
  }
}

final selectedBusinessIdProvider = NotifierProvider<SelectedBusinessIdNotifier, String?>(SelectedBusinessIdNotifier.new);

// 🎯 ALL BUSINESSES OWNED BY LOGGED-IN USER
final userBusinessesProvider = FutureProvider<List<Map<String, dynamic>>>((ref) async {
  final authUser = await ref.watch(authControllerProvider.future);
  if (authUser == null) return [];

  final storage = ref.read(storageServiceProvider);
  final userId = await storage.getUserId();
  if (userId == null || userId.isEmpty) return [];

  try {
    final dio = ref.read(dioProvider);
    Response res;
    try {
      res = await dio.get('/api/businesses/user/$userId');
    } catch (_) {
      res = await dio.get('/api/shops/user/$userId');
    }
    final raw = res.data;
    List list = raw is List ? raw : (raw['data'] ?? []);
    return list.map((e) {
      final map = Map<String, dynamic>.from(e as Map);
      final id = (map['businessId'] ?? map['shopId'] ?? map['id'] ?? '').toString();
      final name = (map['businessName'] ?? map['shopName'] ?? map['name'] ?? 'Business').toString();
      return {
        ...map,
        'businessId': id,
        'shopId': id,
        'businessName': name,
        'shopName': name,
      };
    }).toList();
  } catch (e) {
    debugPrint('❌ [USER BUSINESSES] Error fetching user businesses: $e');
    return [];
  }
});

bool _isPlaceholderProfileName(String? value, {String? userId}) {
  if (value == null) return true;
  final v = value.trim();
  if (v.isEmpty || v.toLowerCase() == 'null' || v.toLowerCase() == 'undefined') return true;
  final upper = v.toUpperCase();
  if (upper.startsWith('USER_') || upper.startsWith('CUSTOMER_') || upper.startsWith('BUSINESS_')) {
    return true;
  }
  if (userId != null && userId.isNotEmpty) {
    final cleanId = userId.trim().toUpperCase();
    final strippedId = cleanId.replaceFirst('USER_', '');
    if (upper == cleanId || upper == strippedId || upper == 'USER $strippedId') {
      return true;
    }
  }
  // Backend auto-heal sets "User <alphanum_id>" when CustomerProfile was created on the fly
  if (RegExp(r'^User\s+[A-Za-z0-9_-]{6,}$', caseSensitive: false).hasMatch(v)) {
    return true;
  }
  return false;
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
    if (userId == null || userId.isEmpty) return {};

    final selectedId = ref.watch(selectedBusinessIdProvider);

    Map<String, dynamic> dashboard;
    if (selectedId != null && selectedId.isNotEmpty) {
      dashboard = await ref.watch(shopRepositoryProvider).getShopDetail(selectedId, userEmail: authUser.email);
    } else {
      dashboard = await ref.watch(shopRepositoryProvider).getShopkeeperDashboard(userId, userEmail: authUser.email);
    }
    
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
            final rawProfileName = profile['fullName']?.toString().trim();
            if (!_isPlaceholderProfileName(rawProfileName, userId: userId)) {
              dashboard['customerName'] = rawProfileName;
            } else if (!_isPlaceholderProfileName(authUser.fullName, userId: userId)) {
              dashboard['customerName'] = authUser.fullName.trim();
            }
            dashboard['customerLogo'] = profile['logoUrl'];
            dashboard['customerBanner'] = profile['bannerUrl'];

            if (dashboard['logoUrl'] == null || dashboard['logoUrl'].toString().trim().isEmpty || dashboard['logoUrl'] == 'null') {
              dashboard['logoUrl'] = profile['logoUrl'];
            }
            if (dashboard['bannerUrl'] == null || dashboard['bannerUrl'].toString().trim().isEmpty || dashboard['bannerUrl'] == 'null') {
              dashboard['bannerUrl'] = profile['bannerUrl'];
            }
          }
        }
      } catch (_) {}
    }
    
    // Ensure essential user and customer identifiers are always set
    dashboard['userId'] = userId;
    dashboard['ownerUserId'] = dashboard['ownerUserId'] ?? dashboard['ownerId'] ?? userId;
    dashboard['customerId'] = dashboard['customerId'] ?? userId;

    // ⚡ Live business access state, verification & subscription details
    final bId = dashboard['shopId'] ?? dashboard['businessId'] ?? selectedId;
    if (bId != null && bId.toString().isNotEmpty && bId.toString() != 'null') {
      final businessIdStr = bId.toString();

      // 1. Fetch live Business Access State
      try {
        final accessData = await ref.read(shopRepositoryProvider).getBusinessAccessState(businessIdStr, forceRefresh: true);
        if (accessData['verified'] == true || accessData['isVerified'] == true) {
          dashboard['verified'] = true;
          dashboard['isVerified'] = true;
        }
        if (accessData['subscriptionActive'] == true) {
          dashboard['subscriptionActive'] = true;
        }
        if (accessData['paymentCompleted'] == true) {
          dashboard['paymentCompleted'] = true;
        }
      } catch (e) {
        debugPrint('⚠️ [DASHBOARD] Could not fetch access state for $businessIdStr: $e');
      }

      // 2. Fetch live Verification details
      try {
        final verif = await ref.read(verificationRepositoryProvider).getVerification(businessIdStr);
        if (verif != null) {
          dashboard['verificationVideoUrl'] = verif.verificationVideoUrl;
          dashboard['verificationStatus'] = verif.verificationStatus;
          if (verif.isApproved) {
            dashboard['isVerified'] = true;
            dashboard['verified'] = true;
          }
        }
      } catch (_) {}

      // 3. Fetch Customer Subscriptions to double-check active subscription
      final resolvedCustomerId = (dashboard['customerId'] ?? dashboard['ownerUserId'] ?? dashboard['userId'] ?? userId).toString();
      try {
        final subs = await ref.read(subscriptionRepositoryProvider).getSubscriptionsByCustomerId(resolvedCustomerId);
        final hasActiveSub = subs.any((s) => s.isActive && (s.calculatedRemainingSeconds > 0 || s.endDate == null || s.endDate!.isEmpty));
        if (hasActiveSub) {
          dashboard['subscriptionActive'] = true;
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
    if (user == null || user.userId == null) return null;

    try {
      final res = await ref.read(dioProvider).get('/api/customer-profiles/user/${user.userId}');
      final data = res.data;
      final profileData = data is List ? (data.isNotEmpty ? data[0] : null) : (data['data'] ?? data);
      if (profileData != null) {
        var profile = CustomerProfile.fromJson(Map<String, dynamic>.from(profileData as Map));
        if (_isPlaceholderProfileName(profile.fullName, userId: user.userId) &&
            !_isPlaceholderProfileName(user.fullName, userId: user.userId)) {
          profile = profile.copyWith(fullName: user.fullName.trim());
        }
        if ((profile.email == null || profile.email!.endsWith('@dhondoto.com')) &&
            user.email.isNotEmpty) {
          profile = profile.copyWith(email: user.email);
        }
        return profile;
      }
    } catch (_) {}
    return null;
  }

  Future<void> updateProfile({
    String? fullName,
    String? email,
    String? logoUrl,
    String? bannerUrl,
  }) async {
    final authUser = ref.read(authControllerProvider).value;
    final current = state.value;
    final effectiveId = current?.customerId ?? authUser?.userId;
    debugPrint('👤 [PROFILE CTRL] Updating profile for: $effectiveId');
    debugPrint('👤 [PROFILE CTRL] Data: fullName=$fullName, email=$email, logo=$logoUrl, banner=$bannerUrl');

    if (effectiveId == null || effectiveId.isEmpty) {
      debugPrint('👤 [PROFILE CTRL] Aborting: No customerId or userId available');
      return;
    }

    final baseProfile = current ??
        CustomerProfile(
          customerId: effectiveId,
          userId: authUser?.userId,
          fullName: authUser?.fullName,
          email: authUser?.email,
        );

    final updatedProfile = baseProfile.copyWith(
      fullName: (fullName != null && fullName.trim().isNotEmpty) ? fullName.trim() : null,
      email: (email != null && email.trim().isNotEmpty) ? email.trim() : null,
      logoUrl: (logoUrl != null && logoUrl.trim().isNotEmpty) ? logoUrl.trim() : null,
    );

    try {
      CustomerProfile? result = updatedProfile;
      if (fullName != null || email != null || logoUrl != null) {
        result = await ref.read(shopRepositoryProvider).updateCustomerProfile(
          effectiveId,
          updatedProfile,
        );
      }

      final dashboard = ref.read(shopkeeperDashboardControllerProvider).value;
      final bId = (dashboard?['businessId'] ?? dashboard?['shopId'])?.toString();
      if (bannerUrl != null && bId != null && bId.isNotEmpty) {
        await ref.read(shopRepositoryProvider).patchShop(bId, {'bannerUrl': bannerUrl});
      }

      final storage = ref.read(storageServiceProvider);
      if (fullName != null && fullName.trim().isNotEmpty) {
        await storage.setUserName(fullName.trim());
      }
      if (email != null && email.trim().isNotEmpty) {
        await storage.setUserEmail(email.trim());
      }

      if (result != null) {
        debugPrint('👤 [PROFILE CTRL] Update successful: name=${result.fullName}, logo=${result.logoUrl}');
        state = AsyncValue.data(result);
        ref.invalidate(shopkeeperDashboardControllerProvider);
        if (authUser?.userId != null) {
          ref.invalidate(resolvedShopProfileProvider(authUser!.userId!));
        }
        if (bId != null && bId.isNotEmpty) {
          ShopRepositoryImpl.invalidateShopCache(bId);
          ref.invalidate(resolvedShopProfileProvider(bId));
          ref.invalidate(shopDetailControllerProvider(bId));
        }
        if (email != null || fullName != null) {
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

// 🎯 RESOLVED SHOP PROFILE (Lazily fetch profile images by userId or return cached shop assets)
final resolvedShopProfileProvider = FutureProvider.family<Map<String, String?>, String>((ref, userId) async {
  if (userId.isEmpty || userId == 'null') {
    return {'logoUrl': null, 'bannerUrl': null};
  }
  // Check if repository already has cached data for this business / user
  final cached = ShopRepositoryImpl.getCachedShop(userId);
  if (cached != null) {
    final cachedLogo = (cached['logoUrl'] ?? cached['logo_url'] ?? cached['customerLogo'] ?? cached['imageUrl'])?.toString();
    final cachedBanner = (cached['bannerUrl'] ?? cached['banner_url'] ?? cached['customerBanner'])?.toString();
    if (cachedLogo != null || cachedBanner != null) {
      return {
        'logoUrl': cachedLogo,
        'bannerUrl': cachedBanner,
      };
    }
  }
  try {
    final res = await ref.read(dioProvider).get('/api/customer-profiles/user/$userId');
    final data = res.data;
    final p = data is List ? (data.isNotEmpty ? data[0] : null) : (data['data'] ?? data);
    if (p != null) {
      return {
        'logoUrl': (p['logoUrl'] ?? p['logo_url'] ?? p['customerLogo'] ?? p['imageUrl'])?.toString(),
        'bannerUrl': (p['bannerUrl'] ?? p['banner_url'] ?? p['customerBanner'])?.toString(),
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
    final details = await ref.watch(shopRepositoryProvider).getShopDetail(arg, userEmail: user?.email);

    final sId = (details['shopId'] ?? details['businessId'] ?? arg).toString();
    if (sId.isNotEmpty && details['isVerified'] != true) {
      final access = await ref.read(shopRepositoryProvider).getBusinessAccessState(sId);
      if (access['verified'] == true) {
        details['isVerified'] = true;
      }
    }

    return details;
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
    if (user == null || user.userId == null) return null;
    
    // We strictly use /api/shops/user/$userId to find if the current user owns a shop.
    // This endpoint should return an empty list or 200 OK, not a 404 if no shop exists.
    try {
      final res = await ref.read(dioProvider).get('/api/shops/user/${user.userId}');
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
      final pos = ref.read(locationServiceProvider).value ??
          await ref.read(locationServiceProvider.notifier).getCurrentLocation(fallbackToDefault: false);
      if (pos != null) {
        if (user != null && user.userId != null && user.userId!.isNotEmpty) {
          try {
            await ref.read(shopRepositoryProvider).updateCustomerLocation(
              latitude: pos.latitude,
              longitude: pos.longitude,
              userId: user.userId!,
            );
          } catch (e) {
            debugPrint('⚠️ [LOCATION] Background server sync deferred: $e');
          }
        }
        return null; // Local location successfully acquired and updated
      }
      return 'COULD_NOT_GET_LOCATION';
    } catch (e) {
      return getDioError(e);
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
    bool? hideProductsWhenClosed,
    bool? autoMode,
    String? openingTime,
    String? closingTime,
    String? businessType,
    String? existingBusinessName,
    String? existingMobileNumber,
    bool submitChangeRequestForCoreDetails = false,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final storage = ref.read(storageServiceProvider);
      final userId = await storage.getUserId();

      final cleanPhone = (phone ?? '').replaceAll(RegExp(r'\D'), '');
      final normalizedPhone = cleanPhone.length > 10
          ? cleanPhone.substring(cleanPhone.length - 10)
          : cleanPhone;

      if (shopId != null && shopId.isNotEmpty) {
        final safeName = (existingBusinessName != null && existingBusinessName.trim().length >= 3)
            ? existingBusinessName.trim()
            : fullName.trim();
        final safePhone = (existingMobileNumber != null && existingMobileNumber.trim().length == 10)
            ? existingMobileNumber.trim()
            : normalizedPhone;

        await ref.read(shopRepositoryProvider).updateShopDetails({
          'businessId': shopId,
          'businessName': safeName,
          'mobileNumber': safePhone,
          'businessType': (businessType ?? 'RETAIL').toUpperCase(),
          'businessStatus': (status ?? 'OPEN').toUpperCase(),
          if (acceptingOrders != null) 'acceptingOrders': acceptingOrders,
          if (hideProductsWhenClosed != null) 'hideProductsWhenClosed': hideProductsWhenClosed,
          if (autoMode != null) 'autoMode': autoMode,
          if (openingTime != null) 'openingTime': openingTime,
          if (closingTime != null) 'closingTime': closingTime,
          if (bannerUrl != null && bannerUrl.isNotEmpty) 'bannerUrl': bannerUrl,
        });

        if (submitChangeRequestForCoreDetails) {
          await ref.read(shopRepositoryProvider).submitBusinessChangeRequest(shopId, {
            'businessName': fullName.trim(),
            'mobileNumber': normalizedPhone,
            'address': address,
            'village': village,
            'block': block,
            'district': district,
            'state': regionState,
            'country': country,
            'pincode': pincode,
            'latitude': latitude,
            'longitude': longitude,
          });
        }
      } else {
        await ref.read(shopRepositoryProvider).updateShopDetails({
          'userId': userId,
          'businessName': fullName.trim(),
          'mobileNumber': normalizedPhone,
          'address': address,
          'village': village,
          'block': block,
          'district': district,
          'state': regionState,
          'country': country,
          'pincode': pincode,
          'latitude': latitude,
          'longitude': longitude,
          'businessType': (businessType ?? 'RETAIL').toUpperCase(),
          'openingTime': openingTime ?? '09:00:00',
          'closingTime': closingTime ?? '21:00:00',
          'acceptingOrders': acceptingOrders ?? true,
          'autoMode': autoMode ?? false,
          'bannerUrl': bannerUrl ?? '',
        });
      }

      if (shopId != null && shopId.isNotEmpty) {
        ShopRepositoryImpl.invalidateShopCache(shopId);
        ref.invalidate(shopDetailControllerProvider(shopId));
      }
      ref.invalidate(shopkeeperDashboardControllerProvider);
      ref.invalidate(userChannelControllerProvider);
      ref.invalidate(userBusinessesProvider);
      ref.invalidate(shopControllerProvider);
    });
  }

  Future<void> toggleFollow(String shopId) async {
    final user = ref.read(authControllerProvider).value;
    if (user?.userId != null) {
      await ref.read(shopFollowControllerProvider(shopId).notifier).toggleFollow(user!.userId!);
    }
  }

  Future<void> submitReview(String shopId, double rating, String comment) async {
    final user = ref.read(authControllerProvider).value;
    await ref.read(shopRepositoryProvider).submitReview(
      shopId,
      rating,
      comment,
      userEmail: user?.email,
      userId: user?.userId,
    );
    ref.invalidate(shopReviewsProvider(shopId));
  }

  Future<void> patchShop({required String shopId, required Map<String, dynamic> details}) async {
    await ref.read(shopRepositoryProvider).patchShop(shopId, details);
    ShopRepositoryImpl.invalidateShopCache(shopId);
    ref.invalidate(shopkeeperDashboardControllerProvider);
    ref.invalidate(userChannelControllerProvider);
    ref.invalidate(userBusinessesProvider);
    ref.invalidate(shopControllerProvider);
    ref.invalidate(shopDetailControllerProvider(shopId));
  }

  Future<void> updateShopStatus(String shopId, String status) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(shopRepositoryProvider).updateShopStatus(shopId, status);
      ShopRepositoryImpl.invalidateShopCache(shopId);
      ref.invalidate(shopkeeperDashboardControllerProvider);
      ref.invalidate(userChannelControllerProvider);
      ref.invalidate(userBusinessesProvider);
      ref.invalidate(shopControllerProvider);
      ref.invalidate(shopDetailControllerProvider(shopId));
    });
  }

  Future<void> deleteShop(String shopId) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(shopRepositoryProvider).deleteShop(shopId);
      ShopRepositoryImpl.invalidateShopCache(shopId);
      if (ref.read(selectedBusinessIdProvider) == shopId) {
        ref.read(selectedBusinessIdProvider.notifier).select(null);
      }
      ref.invalidate(shopDetailControllerProvider(shopId));
      ref.invalidate(shopkeeperDashboardControllerProvider);
      ref.invalidate(userChannelControllerProvider);
      ref.invalidate(userBusinessesProvider);
      ref.invalidate(shopControllerProvider);
      ref.invalidate(nearbyProductsControllerProvider);
      ref.invalidate(nearbyServicesControllerProvider);
      ref.invalidate(nearbyReelsControllerProvider);
    });
  }

  Future<void> deleteItem(String id, String type, {String? shopId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      if (type == 'PRODUCT') {
        await ref.read(shopRepositoryProvider).deleteProduct(id);
        ref.invalidate(nearbyProductsControllerProvider);
      } else if (type == 'SERVICE') {
        await ref.read(shopRepositoryProvider).deleteService(id);
        ref.invalidate(nearbyServicesControllerProvider);
      } else if (type == 'REEL') {
        await ref.read(shopRepositoryProvider).deleteReel(id);
        ref.invalidate(nearbyReelsControllerProvider);
      }
      if (shopId != null && shopId.isNotEmpty) {
        ShopRepositoryImpl.invalidateShopCache(shopId);
        ref.invalidate(shopDetailControllerProvider(shopId));
      }
      ref.invalidate(shopkeeperDashboardControllerProvider);
    });
  }

  Future<void> updateItemStatus(String id, String type, String status, {String? shopId}) async {
    state = await AsyncValue.guard(() async {
      if (type == 'PRODUCT') {
        await ref.read(shopRepositoryProvider).updateProduct(id, {'visibility': status});
        ref.invalidate(nearbyProductsControllerProvider);
      } else if (type == 'SERVICE') {
        await ref.read(shopRepositoryProvider).updateService(id, {'visibility': status});
        ref.invalidate(nearbyServicesControllerProvider);
      } else if (type == 'REEL') {
        await ref.read(shopRepositoryProvider).updateReel(id, {'visibility': status});
        ref.invalidate(nearbyReelsControllerProvider);
      }
      if (shopId != null && shopId.isNotEmpty) {
        ShopRepositoryImpl.invalidateShopCache(shopId);
        ref.invalidate(shopDetailControllerProvider(shopId));
      }
      ref.invalidate(shopkeeperDashboardControllerProvider);
    });
  }

  Future<void> updateProductStock(String id, String stockStatus, {int? quantity, String? shopId}) async {
    state = await AsyncValue.guard(() async {
      await ref.read(shopRepositoryProvider).updateProduct(id, {
        'stockStatus': stockStatus,
        'stock': stockStatus,
        if (quantity != null) 'quantity': quantity,
      });
      ref.invalidate(nearbyProductsControllerProvider);
      ref.invalidate(shopkeeperDashboardControllerProvider);
      ref.invalidate(shopControllerProvider);
      if (shopId != null && shopId.isNotEmpty) {
        ShopRepositoryImpl.invalidateShopCache(shopId);
        ref.invalidate(shopDetailControllerProvider(shopId));
      }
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
    String? category,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(shopRepositoryProvider).addProduct({
        'businessId': shopId,
        'name': name,
        'price': price,
        'images': imageUrls,
        'description': description ?? '',
        'quantity': quantity ?? 1,
        'stockStatus': stockStatus ?? 'AVAILABLE',
        'stock': stockStatus ?? 'AVAILABLE',
        'quality': quality ?? 'NEW',
        'orderType': orderType ?? 'STANDARD',
        'visibility': visibility ?? 'PUBLIC',
        'badges': badges is List ? badges.join(',') : (badges?.toString() ?? 'REGULAR'),
        'category': category ?? 'General',
      });
      ref.invalidate(shopkeeperDashboardControllerProvider);
      ref.invalidate(nearbyProductsControllerProvider);
      ref.invalidate(shopControllerProvider);
      if (shopId != null && shopId.isNotEmpty) {
        ShopRepositoryImpl.invalidateShopCache(shopId);
        ref.invalidate(shopDetailControllerProvider(shopId));
      }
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
    String? category,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(shopRepositoryProvider).updateProduct(id, {
        'productId': id,
        'businessId': shopId,
        'name': name,
        'price': price,
        'images': imageUrls,
        'description': description ?? '',
        'quantity': quantity ?? 1,
        'stockStatus': stockStatus ?? 'AVAILABLE',
        'stock': stockStatus ?? 'AVAILABLE',
        'quality': quality ?? 'NEW',
        'orderType': orderType ?? 'STANDARD',
        'visibility': visibility ?? 'PUBLIC',
        'badges': badges is List ? badges.join(',') : (badges?.toString() ?? 'REGULAR'),
        'category': category ?? 'General',
      });
      ref.invalidate(shopkeeperDashboardControllerProvider);
      ref.invalidate(nearbyProductsControllerProvider);
      ref.invalidate(shopControllerProvider);
      if (shopId != null && shopId.isNotEmpty) {
        ShopRepositoryImpl.invalidateShopCache(shopId);
        ref.invalidate(shopDetailControllerProvider(shopId));
      }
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
    String? category,
    double? latitude,
    double? longitude,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(shopRepositoryProvider).addService({
        'businessId': shopId,
        'name': name,
        'price': price,
        'duration': duration ?? '1 Hour',
        'description': description ?? '',
        'thumbnailUrl': thumbnailUrl ?? '',
        'videoUrl': promoVideoUrl ?? '',
        'suggestion': suggestion ?? 'DEFAULT',
        'badges': badges is List ? badges.join(',') : (badges?.toString() ?? 'REGULAR'),
        'visibility': visibility ?? 'PUBLIC',
        'orderType': orderType ?? 'STANDARD',
        'category': category ?? 'General',
      });
      ref.invalidate(shopkeeperDashboardControllerProvider);
      ref.invalidate(nearbyServicesControllerProvider);
      if (shopId != null && shopId.isNotEmpty) {
        ShopRepositoryImpl.invalidateShopCache(shopId);
        ref.invalidate(shopDetailControllerProvider(shopId));
      }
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
    String? category,
    double? latitude,
    double? longitude,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(shopRepositoryProvider).updateService(id, {
        'serviceId': id,
        'businessId': shopId,
        'name': name,
        'price': price,
        'duration': duration ?? '1 Hour',
        'description': description ?? '',
        'thumbnailUrl': thumbnailUrl ?? '',
        'videoUrl': promoVideoUrl ?? '',
        'suggestion': suggestion ?? 'DEFAULT',
        'badges': badges is List ? badges.join(',') : (badges?.toString() ?? 'REGULAR'),
        'visibility': visibility ?? 'PUBLIC',
        'orderType': orderType ?? 'STANDARD',
        'category': category ?? 'General',
      });
      ref.invalidate(shopkeeperDashboardControllerProvider);
      ref.invalidate(nearbyServicesControllerProvider);
      if (shopId != null && shopId.isNotEmpty) {
        ShopRepositoryImpl.invalidateShopCache(shopId);
        ref.invalidate(shopDetailControllerProvider(shopId));
      }
    });
  }

  Future<void> addReel({
    required String title,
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
        'businessId': shopId,
        'reelTitle': title,
        'reelVideo': videoUrl,
        'reelThumbnail': thumbnail ?? '',
        'reelDescription': caption ?? '',
        'ratings': 0.0,
        'reelLikes': 0,
      });
      ref.invalidate(shopkeeperDashboardControllerProvider);
      ref.invalidate(nearbyReelsControllerProvider);
      if (shopId != null && shopId.isNotEmpty) {
        ShopRepositoryImpl.invalidateShopCache(shopId);
        ref.invalidate(shopDetailControllerProvider(shopId));
      }
    });
  }

  Future<void> updateReel({
    required String id,
    required String title,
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
        'reelId': id,
        'businessId': shopId,
        'reelTitle': title,
        'reelVideo': videoUrl,
        'reelThumbnail': thumbnail ?? '',
        'reelDescription': caption ?? '',
      });
      ref.invalidate(shopkeeperDashboardControllerProvider);
      ref.invalidate(nearbyReelsControllerProvider);
      if (shopId != null && shopId.isNotEmpty) {
        ShopRepositoryImpl.invalidateShopCache(shopId);
        ref.invalidate(shopDetailControllerProvider(shopId));
      }
    });
  }
}
