import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/customer_profile/domain/entities/customer_profile.dart';
import 'package:locato/features/customer_profile/data/repositories/customer_profile_repository_impl.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/core/storage/storage_service.dart';
import 'package:locato/features/shop/data/repositories/shop_repository_impl.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';

bool isPlaceholderProfileName(String? value, {String? userId}) {
  if (value == null) return true;
  final v = value.trim();
  if (v.isEmpty || v.toLowerCase() == 'null' || v.toLowerCase() == 'undefined')
    return true;
  final upper = v.toUpperCase();
  if (upper.startsWith('USER_') ||
      upper.startsWith('CUSTOMER_') ||
      upper.startsWith('BUSINESS_')) {
    return true;
  }
  if (userId != null && userId.isNotEmpty) {
    final cleanId = userId.trim().toUpperCase();
    final strippedId = cleanId.replaceFirst('USER_', '');
    if (upper == cleanId ||
        upper == strippedId ||
        upper == 'USER $strippedId') {
      return true;
    }
  }
  if (RegExp(r'^User\s+[A-Za-z0-9_-]{6,}$', caseSensitive: false).hasMatch(v)) {
    return true;
  }
  return false;
}

// 🎯 RESOLVED USER LOGO PROFILE (Matches Backend CustomerProfile GET /api/customer-profiles/user/{userId})
final resolvedShopProfileProvider =
    FutureProvider.family<Map<String, String?>, String>((ref, userId) async {
  if (userId.isEmpty || userId == 'null') {
    return {
      'logoUrl': null,
      'businessLogoUrl': null,
      'customerBannerUrl': null,
      'bannerUrl': null
    };
  }
  final cached = ShopRepositoryImpl.getCachedShop(userId);
  if (cached != null) {
    final cachedLogo =
        (cached['businessLogoUrl'] ?? cached['logoUrl'])?.toString();
    final cachedBanner =
        (cached['bannerUrl'] ?? cached['customerBannerUrl'])?.toString();
    if (cachedLogo != null && cachedLogo.isNotEmpty) {
      return {
        'logoUrl': cachedLogo,
        'businessLogoUrl': cachedLogo,
        'bannerUrl': cachedBanner,
        'customerBannerUrl': cached['customerBannerUrl']?.toString(),
      };
    }
  }

  final repo = ref.read(customerProfileRepositoryProvider);
  final profile = await repo.getCustomerProfileByUserId(userId);
  return {
    'logoUrl': profile?.logoUrl,
    'businessLogoUrl': profile?.logoUrl,
    'customerBannerUrl': profile?.customerBannerUrl,
    'bannerUrl': profile?.customerBannerUrl,
  };
});

// 🎯 CUSTOMER PROFILE CONTROLLER (Matches Backend CustomerProfileController GET/PUT /api/customer-profiles)
final customerProfileControllerProvider =
    AsyncNotifierProvider<CustomerProfileController, CustomerProfile?>(
        CustomerProfileController.new);

class CustomerProfileController extends AsyncNotifier<CustomerProfile?> {
  @override
  FutureOr<CustomerProfile?> build() async {
    final user = ref.watch(authControllerProvider).value;
    if (user == null || user.userId == null) return null;

    final repo = ref.read(customerProfileRepositoryProvider);
    var profile = await repo.getCustomerProfileByUserId(user.userId!);

    if (profile != null) {
      if (isPlaceholderProfileName(profile.fullName, userId: user.userId) &&
          !isPlaceholderProfileName(user.fullName, userId: user.userId)) {
        profile = profile.copyWith(fullName: user.fullName.trim());
      }
      if ((profile.email == null || profile.email!.endsWith('@dhondoto.com')) &&
          user.email.isNotEmpty) {
        profile = profile.copyWith(email: user.email);
      }
    }
    return profile;
  }

  // UPDATE (PUT /api/customer-profiles/{customerId})
  Future<void> updateProfile({
    String? fullName,
    String? email,
    String? logoUrl,
    String? customerBannerUrl,
  }) async {
    final authUser = ref.read(authControllerProvider).value;
    final current = state.value;
    final effectiveId = current?.customerId ?? authUser?.userId;
    debugPrint('👤 [PROFILE CTRL] Updating profile for: $effectiveId');
    debugPrint(
        '👤 [PROFILE CTRL] Data: fullName=$fullName, email=$email, logo=$logoUrl, banner=$customerBannerUrl');

    if (effectiveId == null || effectiveId.isEmpty) {
      debugPrint(
          '👤 [PROFILE CTRL] Aborting: No customerId or userId available');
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
      fullName: (fullName != null && fullName.trim().isNotEmpty)
          ? fullName.trim()
          : null,
      email: (email != null && email.trim().isNotEmpty) ? email.trim() : null,
      logoUrl: (logoUrl != null && logoUrl.trim().isNotEmpty)
          ? logoUrl.trim()
          : null,
      customerBannerUrl:
          (customerBannerUrl != null && customerBannerUrl.trim().isNotEmpty)
              ? customerBannerUrl.trim()
              : null,
    );

    try {
      // 1. Update shop-service Customer Profile DB
      CustomerProfile? result = updatedProfile;
      if (fullName != null ||
          email != null ||
          logoUrl != null ||
          customerBannerUrl != null) {
        result = await ref
            .read(customerProfileRepositoryProvider)
            .updateCustomerProfile(
              effectiveId,
              updatedProfile,
            );
        if (result == null) {
          throw Exception(
              'Internal Server Error: Failed to update customer profile');
        }
      }

      // 2. Update userRegistry Auth DB (BOTH APIs MUST SUCCEED FOR TRANSACTIONAL INTEGRITY)
      if (fullName != null && fullName.trim().isNotEmpty) {
        await ref
            .read(authDioProvider)
            .put('/api/auth/update-name', data: {'fullName': fullName.trim()});
        debugPrint(
            '👤 [PROFILE CTRL] Synced updated fullName to userRegistry DB');
      }

      if (email != null && email.trim().isNotEmpty) {
        await ref
            .read(authDioProvider)
            .put('/api/auth/change-email', data: {'newEmail': email.trim()});
        debugPrint('👤 [PROFILE CTRL] Synced updated email to userRegistry DB');
      }

      // 3. ONLY ON DUAL-API SUCCESS: Commit local storage & Riverpod state
      final storage = ref.read(storageServiceProvider);
      if (fullName != null && fullName.trim().isNotEmpty) {
        await storage.setUserName(fullName.trim());
      }
      if (email != null && email.trim().isNotEmpty) {
        await storage.setUserEmail(email.trim());
      }

      debugPrint(
          '👤 [PROFILE CTRL] Both APIs succeeded! Update committed: name=${result.fullName}, logo=${result.logoUrl}');
      state = AsyncValue.data(result);
      ref.invalidate(shopkeeperDashboardControllerProvider);
      if (authUser?.userId != null) {
        ref.invalidate(resolvedShopProfileProvider(authUser!.userId!));
      }
      if (email != null || fullName != null) {
        ref.invalidate(authControllerProvider);
      }
    } catch (e, stack) {
      debugPrint('❌ [PROFILE CTRL] Transactional Update Failed: $e');
      debugPrint('❌ [PROFILE CTRL] STACK: $stack');
      rethrow;
    }
  }
}
