import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/services/location_service.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/shop/presentation/widgets/discovery_components.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/location_test.dart';
import 'package:locato/l10n/app_localizations.dart';
import 'package:locato/features/shell/presentation/special/validation/create_shop_platform_validator.dart';

class ShopCardWidget extends ConsumerWidget {
  const ShopCardWidget({super.key});

  Future<void> _openLocationPicker(BuildContext context, WidgetRef ref) async {
    final pos = ref.read(locationServiceProvider).value;
    final res = await LocationTestScreen.showModalPicker(
      context,
      initialLat: pos?.latitude,
      initialLng: pos?.longitude,
    );
    if (res != null) {
      await applyLocationPinAndRefreshFeed(
        ref: ref,
        lat: res.latitude,
        lng: res.longitude,
        addressLabel: res.fullAddress,
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final currentRadius = ref.watch(nearbyRadiusProvider);
    final shopsAsync = ref.watch(shopControllerProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(l10n.nearbyShops,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w900)),
              Consumer(
                builder: (context, ref, child) {
                  final isLoading = ref
                      .watch(shopControllerProvider.select((s) => s.isLoading));
                  return isLoading
                      ? const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(strokeWidth: 2))
                      : const SizedBox.shrink();
                },
              ),
            ],
          ),
        ),
        shopsAsync.when(
          skipLoadingOnRefresh: true,
          data: (data) {
            if (data.isEmpty) {
              const tiers = [1.0, 2.0, 3.0, 5.0, 9.0];
              double? nextRadius;
              for (final t in tiers) {
                if (t > currentRadius + 0.1) {
                  nextRadius = t;
                  break;
                }
              }
              final isLoggedIn = ref.watch(isLoggedInProvider);
              final authAsync = ref.watch(authControllerProvider);
              final loggedIn = isLoggedIn || authAsync.value != null;
              final dashboardAsync = loggedIn
                  ? ref.watch(shopkeeperDashboardControllerProvider)
                  : null;
              final dashboard = dashboardAsync?.value;
              final resolvedShopId = (dashboard?['businessId'] ??
                      dashboard?['shopId'] ??
                      dashboard?['id'])
                  ?.toString()
                  .trim();
              final hasShop = resolvedShopId != null &&
                  resolvedShopId.isNotEmpty &&
                  resolvedShopId != 'null';
              final showCreateShopHook = !loggedIn
                  ? !authAsync.isLoading
                  : (dashboardAsync != null &&
                      dashboardAsync.hasValue &&
                      !hasShop);

              return Column(
                children: [
                  Container(
                    margin: const EdgeInsets.fromLTRB(16, 6, 16, 0),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: Theme.of(context)
                          .colorScheme
                          .primary
                          .withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Theme.of(context)
                            .colorScheme
                            .primary
                            .withValues(alpha: 0.25),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.radar_rounded, size: 18),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'No shops within ${currentRadius < 1.0 ? "${(currentRadius * 1000).toInt()}m" : "${currentRadius.toInt()}km"} of this point.',
                            style: const TextStyle(
                                fontSize: 12, fontWeight: FontWeight.w600),
                          ),
                        ),
                        if (nextRadius != null)
                          TextButton(
                            onPressed: () => ref
                                .read(nearbyRadiusProvider.notifier)
                                .setRadius(nextRadius!),
                            child: Text('Try ${nextRadius.toInt()}km',
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 12)),
                          ),
                        TextButton(
                          onPressed: () => _openLocationPicker(context, ref),
                          child: const Text('Change Pin',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 12)),
                        ),
                      ],
                    ),
                  ),
                  if (showCreateShopHook)
                    GrowthHookWidget(
                      text: l10n.beFirstInArea,
                      buttonLabel: l10n.createShopNow,
                      youtubeUrl:
                          'https://youtube.com/@whoami-amarjeet?si=pPjKqsA_V9j0n2sD',
                      onButtonPressed: () {
                        if (!CreateShopPlatformValidator
                            .validateMobileForShopCreation(context)) {
                          return;
                        }
                        GoRouter.of(context).push('/account/create-shop');
                      },
                    ),
                ],
              );
            }
            return SizedBox(
              height: 180,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: data.length,
                itemBuilder: (context, index) {
                  final item = data[index];
                  final shopData = {
                    'shopId': item.id,
                    'userId': item.userId,
                    'shopName': item.name,
                    'imageUrl': item.imageUrl,
                    'bannerUrl': item.bannerUrl,
                    'distanceKm': item.distanceKm,
                    'distance': item.distanceKm,
                    'latitude': item.latitude,
                    'longitude': item.longitude,
                    'address': item.address,
                    'rating': item.rating,
                    'followerCount': item.followerCount,
                    'isOpen': item.isOpen,
                    'isVerified': item.isVerified,
                  };
                  return Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: DiscoveryShopCard(
                        key: ValueKey(item.id),
                        shop: shopData,
                        width: 220,
                        height: 100),
                  );
                },
              ),
            );
          },
          loading: () => const SizedBox(
              height: 180, child: Center(child: CircularProgressIndicator())),
          error: (e, _) => Container(
            width: double.infinity,
            height: 180,
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.red[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.red[100]!),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, color: Colors.red, size: 24),
                  const SizedBox(height: 4),
                  Text('${l10n.somethingWentWrong}: $e',
                      style: const TextStyle(color: Colors.red, fontSize: 12),
                      textAlign: TextAlign.center),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
