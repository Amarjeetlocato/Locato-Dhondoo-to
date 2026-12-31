import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/shop/data/repositories/shop_repository_impl.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/core/storage/storage_service.dart';
import 'package:locato/core/services/location_service.dart';
import 'package:locato/features/business_verification/presentation/controllers/verification_controller.dart';
import 'package:locato/features/billing/data/repositories/subscription_repository_impl.dart';
import 'package:locato/features/products/data/repositories/product_repository_impl.dart';
import 'package:locato/features/services/data/repositories/service_repository_impl.dart';
import 'package:locato/features/reels/data/repositories/reels_repository_impl.dart';
import 'package:locato/features/social/domain/entities/review.dart';
import 'package:locato/features/social/presentation/controllers/social_controller.dart';
import 'package:locato/features/social/data/repositories/social_repository.dart';
import 'package:locato/features/shop/data/repositories/business_access_state_repository_impl.dart';
import 'shop_provider.dart';

// 🎯 ACTIVE SELECTED BUSINESS ID
class SelectedBusinessIdNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void select(String? id) {
    state = id;
  }
}

final selectedBusinessIdProvider =
    NotifierProvider<SelectedBusinessIdNotifier, String?>(
        SelectedBusinessIdNotifier.new);

// 🎯 ALL BUSINESSES OWNED BY LOGGED-IN USER (Matches Backend BusinessController GET /api/businesses/user/{userId})
final userBusinessesProvider =
    FutureProvider<List<Map<String, dynamic>>>((ref) async {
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
      final id =
          (map['businessId'] ?? map['shopId'] ?? map['id'] ?? '').toString();
      final name =
          (map['businessName'] ?? map['shopName'] ?? map['name'] ?? 'Business')
              .toString();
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

// 🎯 SHOPKEEPER DASHBOARD (Matches Backend BusinessController GET /api/businesses/user/{userId})
final shopkeeperDashboardControllerProvider =
    AsyncNotifierProvider<ShopkeeperDashboardController, Map<String, dynamic>>(
        ShopkeeperDashboardController.new);

class ShopkeeperDashboardController
    extends AsyncNotifier<Map<String, dynamic>> {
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
      dashboard = await ref
          .watch(shopRepositoryProvider)
          .getShopDetail(selectedId, userEmail: authUser.email);
    } else {
      dashboard = await ref
          .watch(shopRepositoryProvider)
          .getShopkeeperDashboard(userId, userEmail: authUser.email);
    }

    // Ensure essential user and customer identifiers are always set
    dashboard['userId'] = userId;
    dashboard['ownerUserId'] =
        dashboard['ownerUserId'] ?? dashboard['ownerId'] ?? userId;
    dashboard['customerId'] = dashboard['customerId'] ?? userId;

    // Live business access state, verification & subscription details
    final bId = dashboard['shopId'] ?? dashboard['businessId'] ?? selectedId;
    if (bId != null && bId.toString().isNotEmpty && bId.toString() != 'null') {
      final businessIdStr = bId.toString();

      try {
        final accessData = await ref
            .read(businessAccessStateRepositoryProvider)
            .getBusinessAccessState(businessIdStr, forceRefresh: true);
        if (accessData['verified'] == true ||
            accessData['isVerified'] == true) {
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
        debugPrint(
            '⚠️ [DASHBOARD] Could not fetch access state for $businessIdStr: $e');
      }

      try {
        final verif = await ref
            .read(verificationRepositoryProvider)
            .getVerification(businessIdStr);
        if (verif != null) {
          dashboard['verificationVideoUrl'] = verif.verificationVideoUrl;
          dashboard['verificationStatus'] = verif.verificationStatus;
          if (verif.isApproved) {
            dashboard['isVerified'] = true;
            dashboard['verified'] = true;
          }
        }
      } catch (_) {}

      final resolvedCustomerId = (dashboard['customerId'] ??
              dashboard['ownerUserId'] ??
              dashboard['userId'] ??
              userId)
          .toString();
      try {
        final subs = await ref
            .read(subscriptionRepositoryProvider)
            .getSubscriptionsByCustomerId(resolvedCustomerId);
        final hasActiveSub = subs.any((s) =>
            s.isActive &&
            (s.calculatedRemainingSeconds > 0 ||
                s.endDate == null ||
                s.endDate!.isEmpty));
        if (hasActiveSub) {
          dashboard['subscriptionActive'] = true;
        }
      } catch (_) {}
    }

    return dashboard;
  }
}

// 🎯 SHOP DETAIL CONTROLLER (Matches Backend BusinessController GET /api/businesses/{businessId})
final shopDetailControllerProvider = AsyncNotifierProvider.family<
    ShopDetailController, Map<String, dynamic>, String>(
  (arg) => ShopDetailController(arg),
);

class ShopDetailController extends AsyncNotifier<Map<String, dynamic>> {
  final String arg;
  ShopDetailController(this.arg);

  @override
  FutureOr<Map<String, dynamic>> build() async {
    final user = ref.read(authControllerProvider).value;
    final details = await ref
        .watch(shopRepositoryProvider)
        .getShopDetail(arg, userEmail: user?.email);

    final sId = (details['shopId'] ?? details['businessId'] ?? arg).toString();
    if (sId.isNotEmpty && details['isVerified'] != true) {
      final access = await ref
          .read(businessAccessStateRepositoryProvider)
          .getBusinessAccessState(sId);
      if (access['verified'] == true) {
        details['isVerified'] = true;
      }
    }

    return details;
  }
}

// 🎯 SHOP REVIEWS
final shopReviewsProvider =
    FutureProvider.family<List<dynamic>, String>((ref, shopId) async {
  final reviews = await ref
      .watch(socialRepositoryProvider)
      .getReviews(ReviewTargetType.PRODUCT, shopId);
  return reviews.map((r) => r.toJson()).toList();
});

// 🎯 USER CHANNEL
final userChannelControllerProvider =
    AsyncNotifierProvider<UserChannelController, Map<String, dynamic>?>(
        UserChannelController.new);

class UserChannelController extends AsyncNotifier<Map<String, dynamic>?> {
  @override
  FutureOr<Map<String, dynamic>?> build() async {
    final user = ref.watch(authControllerProvider).value;
    if (user == null || user.userId == null) return null;

    try {
      final res =
          await ref.read(dioProvider).get('/api/shops/user/${user.userId}');
      final list = res.data is List ? res.data : (res.data['data'] ?? []);
      if (list is List && list.isNotEmpty) {
        return Map<String, dynamic>.from(list[0] as Map);
      }
    } catch (_) {}
    return null;
  }
}

// 🎯 SHOP MANAGEMENT (Matches Backend BusinessController / ProductController / ServiceController CRUD)
final shopManagementControllerProvider =
    NotifierProvider<ShopManagementController, AsyncValue<void>>(
        ShopManagementController.new);

class ShopManagementController extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() => const AsyncValue.data(null);

  Future<String?> updateCustomerLocation() async {
    try {
      final user = ref.read(authControllerProvider).value;
      final pos = ref.read(locationServiceProvider).value ??
          await ref
              .read(locationServiceProvider.notifier)
              .getCurrentLocation(fallbackToDefault: false);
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
        return null;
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
        final safeName = (existingBusinessName != null &&
                existingBusinessName.trim().length >= 3)
            ? existingBusinessName.trim()
            : fullName.trim();
        final safePhone = (existingMobileNumber != null &&
                existingMobileNumber.trim().length == 10)
            ? existingMobileNumber.trim()
            : normalizedPhone;

        await ref.read(shopRepositoryProvider).updateShopDetails({
          'businessId': shopId,
          'businessName': safeName,
          'mobileNumber': safePhone,
          'businessType': (businessType ?? 'RETAIL').toUpperCase(),
          'businessStatus': (status ?? 'OPEN').toUpperCase(),
          if (acceptingOrders != null) 'acceptingOrders': acceptingOrders,
          if (hideProductsWhenClosed != null)
            'hideProductsWhenClosed': hideProductsWhenClosed,
          if (autoMode != null) 'autoMode': autoMode,
          if (openingTime != null) 'openingTime': openingTime,
          if (closingTime != null) 'closingTime': closingTime,
          if (bannerUrl != null && bannerUrl.isNotEmpty) 'bannerUrl': bannerUrl,
          if (logoUrl != null && logoUrl.isNotEmpty) 'businessLogoUrl': logoUrl,
        });

        if (submitChangeRequestForCoreDetails) {
          await ref
              .read(shopRepositoryProvider)
              .submitBusinessChangeRequest(shopId, {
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
        await ref.read(shopRepositoryProvider).createShop({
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
          if (logoUrl != null && logoUrl.isNotEmpty) 'businessLogoUrl': logoUrl,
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
      ref.invalidate(nearbyFeedControllerProvider);
    });
  }

  Future<void> toggleFollow(String shopId) async {
    final user = ref.read(authControllerProvider).value;
    if (user?.userId != null) {
      await ref
          .read(shopFollowControllerProvider(shopId).notifier)
          .toggleFollow(user!.userId!);
    }
  }

  Future<void> submitReview(
      String shopId, double rating, String comment) async {
    await ref.read(socialControllerProvider).submitReview(
          targetType: ReviewTargetType.PRODUCT,
          targetId: shopId,
          rating: rating,
          text: comment,
        );
    ref.invalidate(shopReviewsProvider(shopId));
  }

  Future<void> patchShop(
      {required String shopId, required Map<String, dynamic> details}) async {
    await ref.read(shopRepositoryProvider).patchShop(shopId, details);
    ShopRepositoryImpl.invalidateShopCache(shopId);
    ref.invalidate(shopkeeperDashboardControllerProvider);
    ref.invalidate(userChannelControllerProvider);
    ref.invalidate(userBusinessesProvider);
    ref.invalidate(shopControllerProvider);
    ref.invalidate(nearbyFeedControllerProvider);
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
      ref.invalidate(nearbyFeedControllerProvider);
      ref.invalidate(nearbyProductsControllerProvider);
      ref.invalidate(nearbyServicesControllerProvider);
      ref.invalidate(nearbyReelsControllerProvider);
    });
  }

  Future<void> deleteItem(String id, String type, {String? shopId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      if (type == 'PRODUCT') {
        await ref.read(productRepositoryProvider).deleteProduct(id);
        ref.invalidate(nearbyProductsControllerProvider);
      } else if (type == 'SERVICE') {
        await ref.read(serviceRepositoryProvider).deleteService(id);
        ref.invalidate(nearbyServicesControllerProvider);
      } else if (type == 'REEL') {
        await ref.read(reelsRepositoryProvider).deleteReel(id);
        ref.invalidate(nearbyReelsControllerProvider);
      }
      if (shopId != null && shopId.isNotEmpty) {
        ShopRepositoryImpl.invalidateShopCache(shopId);
        ref.invalidate(shopDetailControllerProvider(shopId));
      }
      ref.invalidate(shopkeeperDashboardControllerProvider);
    });
  }

  Future<void> updateItemStatus(String id, String type, String status,
      {String? shopId}) async {
    state = await AsyncValue.guard(() async {
      if (type == 'PRODUCT') {
        await ref
            .read(productRepositoryProvider)
            .updateProduct(id, {'visibility': status});
        ref.invalidate(nearbyProductsControllerProvider);
      } else if (type == 'SERVICE') {
        await ref
            .read(serviceRepositoryProvider)
            .updateService(id, {'visibility': status});
        ref.invalidate(nearbyServicesControllerProvider);
      } else if (type == 'REEL') {
        await ref
            .read(reelsRepositoryProvider)
            .updateReel(id, {'visibility': status});
        ref.invalidate(nearbyReelsControllerProvider);
      }
      if (shopId != null && shopId.isNotEmpty) {
        ShopRepositoryImpl.invalidateShopCache(shopId);
        ref.invalidate(shopDetailControllerProvider(shopId));
      }
      ref.invalidate(shopkeeperDashboardControllerProvider);
    });
  }

  Future<void> updateProductStock(String id, String stockStatus,
      {int? quantity, String? shopId}) async {
    state = await AsyncValue.guard(() async {
      await ref.read(productRepositoryProvider).updateProduct(id, {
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
      await ref.read(productRepositoryProvider).addProduct({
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
        'badges': badges is List
            ? badges.join(',')
            : (badges?.toString() ?? 'REGULAR'),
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
      await ref.read(productRepositoryProvider).updateProduct(id, {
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
        'badges': badges is List
            ? badges.join(',')
            : (badges?.toString() ?? 'REGULAR'),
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
      await ref.read(serviceRepositoryProvider).addService({
        'businessId': shopId,
        'name': name,
        'price': price,
        'duration': duration ?? '1 Hour',
        'description': description ?? '',
        'thumbnailUrl': thumbnailUrl ?? '',
        'videoUrl': promoVideoUrl ?? '',
        'suggestion': suggestion ?? 'DEFAULT',
        'badges': badges is List
            ? badges.join(',')
            : (badges?.toString() ?? 'REGULAR'),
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
      await ref.read(serviceRepositoryProvider).updateService(id, {
        'serviceId': id,
        'businessId': shopId,
        'name': name,
        'price': price,
        'duration': duration ?? '1 Hour',
        'description': description ?? '',
        'thumbnailUrl': thumbnailUrl ?? '',
        'videoUrl': promoVideoUrl ?? '',
        'suggestion': suggestion ?? 'DEFAULT',
        'badges': badges is List
            ? badges.join(',')
            : (badges?.toString() ?? 'REGULAR'),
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
      final bId = shopId ?? '';
      await ref.read(reelsRepositoryProvider).createReel(bId, {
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
      await ref.read(reelsRepositoryProvider).updateReel(id, {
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
