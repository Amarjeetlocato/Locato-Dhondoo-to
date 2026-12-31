import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/core/services/location_service.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/shop/presentation/widgets/verified_badge_avatar.dart';

/// Shell Special Widget: Single Source of Truth for Business Avatar, Banner, Distance (km) & Open/Closed Status
class BusinessAvatarWidget extends ConsumerWidget {
  final String? shopId;
  final String? shopName;
  final String? logoUrl;
  final String? bannerUrl;
  final double? distanceKm;
  final bool? isOpen;
  final bool? isVerified;
  final String? dailyStatus;
  final double radius;
  final bool showName;
  final bool showStatusRing;
  final bool showBannerCard;
  final bool showDistanceAndStatus;
  final VoidCallback? onTap;

  const BusinessAvatarWidget({
    super.key,
    this.shopId,
    this.shopName,
    this.logoUrl,
    this.bannerUrl,
    this.distanceKm,
    this.isOpen,
    this.isVerified,
    this.dailyStatus,
    this.radius = 22.0,
    this.showName = true,
    this.showStatusRing = true,
    this.showBannerCard = false,
    this.showDistanceAndStatus = true,
    this.onTap,
  });

  String _calculateDistanceStr(double? shopLat, double? shopLng,
      ActiveLocationMeta? userLoc, double? explicitKm) {
    if (explicitKm != null && explicitKm >= 0.0) {
      return explicitKm < 0.1
          ? 'Near You'
          : '${explicitKm.toStringAsFixed(1)} km away';
    }
    if (shopLat == null || shopLng == null || userLoc == null) {
      return 'Nearby';
    }
    try {
      final meters = Geolocator.distanceBetween(
        userLoc.latitude,
        userLoc.longitude,
        shopLat,
        shopLng,
      );
      final km = meters / 1000.0;
      return km < 0.1 ? 'Near You' : '${km.toStringAsFixed(1)} km away';
    } catch (_) {
      return 'Nearby';
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final dashboard = ref.watch(shopkeeperDashboardControllerProvider).value;
    final userLoc = ref.watch(activeLocationMetaProvider);

    final isOwnShop = shopId == null ||
        shopId!.isEmpty ||
        (dashboard != null &&
            (shopId == dashboard['shopId'] ||
                shopId == dashboard['businessId'] ||
                shopId == dashboard['id']));

    final resolvedShopId = shopId ??
        (dashboard?['shopId'] ?? dashboard?['businessId'] ?? dashboard?['id'])
            ?.toString() ??
        '';
    final resolvedShopName = shopName ??
        (isOwnShop
            ? (dashboard?['businessName'] ??
                    dashboard?['shopName'] ??
                    dashboard?['name'])
                ?.toString()
            : null) ??
        'Shop';
    final String? resolvedLogoUrl = CommonNetworkImage.cleanUrl(
      logoUrl ??
          (isOwnShop
              ? (dashboard != null
                  ? (dashboard['businessLogoUrl']?.toString() ??
                      dashboard['logoUrl']?.toString())
                  : null)
              : null),
    );
    final String? resolvedBannerUrl = CommonNetworkImage.cleanUrl(
      bannerUrl ??
          (isOwnShop
              ? (dashboard != null ? dashboard['bannerUrl']?.toString() : null)
              : null),
    );
    final resolvedVerified = isVerified ??
        (isOwnShop
            ? (dashboard?['isVerified'] == true ||
                dashboard?['verified'] == true)
            : false);

    final shopLat = double.tryParse(
        (dashboard?['latitude'] ?? dashboard?['lat'] ?? '').toString());
    final shopLng = double.tryParse(
        (dashboard?['longitude'] ?? dashboard?['lng'] ?? '').toString());
    final distanceText =
        _calculateDistanceStr(shopLat, shopLng, userLoc, distanceKm);

    final resolvedIsOpen = isOpen ??
        (dashboard?['acceptingOrders'] != false &&
            (dashboard?['isOpen'] == true ||
                (dashboard?['businessStatus']?.toString().toUpperCase() ==
                        'OPEN' ||
                    dashboard?['status']?.toString().toUpperCase() == 'OPEN' ||
                    dashboard?['businessStatus'] == null)));

    final existingStatus = (dailyStatus ??
            (isOwnShop
                ? (dashboard?['dailyStatus'] ??
                    dashboard?['dailyStatusText'] ??
                    dashboard?['statusText'])
                : null) ??
            '')
        .toString()
        .trim();
    final existingImageUrl = CommonNetworkImage.cleanUrl(isOwnShop
        ? (dashboard?['dailyStatusImageUrl'] ?? dashboard?['imageUrl'])
        : null);
    final hasActiveStatus = existingStatus.isNotEmpty ||
        (existingImageUrl != null && existingImageUrl.isNotEmpty);

    final VoidCallback defaultTap = onTap ??
        () {
          if (resolvedShopId.isNotEmpty) {
            context.push('/shop/$resolvedShopId');
          } else {
            context.push('${AppRoutes.account}/${AppRoutes.createShop}');
          }
        };

    // Compact Row Avatar Mode vs Banner Card Mode
    if (showBannerCard) {
      return Card(
        elevation: 2,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
              color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3)),
        ),
        child: InkWell(
          onTap: defaultTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Storefront Banner Header
              SizedBox(
                height: 100,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CommonNetworkImage(
                      imageUrl: resolvedBannerUrl,
                      fit: BoxFit.cover,
                      placeholderAsset: 'assets/images/default_banner.png',
                    ),

                    // Open / Closed Status Pill Badge
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: resolvedIsOpen ? Colors.green : Colors.red,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          resolvedIsOpen ? 'OPEN NOW' : 'CLOSED',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Logo & Shop Details Row
              Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    VerifiedBadgeAvatar(
                      logoUrl: resolvedLogoUrl,
                      radius: radius,
                      isVerified: resolvedVerified,
                      shopName: resolvedShopName,
                      shopId: resolvedShopId,
                      showBadge: true,
                      hasActiveStatus: showStatusRing && hasActiveStatus,
                      dailyStatus: existingStatus,
                      onLogoTap: defaultTap,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  resolvedShopName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14),
                                ),
                              ),
                              if (resolvedVerified) ...[
                                const SizedBox(width: 4),
                                const Icon(Icons.verified,
                                    size: 14, color: Colors.orange),
                              ],
                            ],
                          ),
                          const SizedBox(height: 2),
                          Row(
                            children: [
                              Icon(Icons.location_on_outlined,
                                  size: 12, color: Colors.grey.shade600),
                              const SizedBox(width: 2),
                              Text(
                                distanceText,
                                style: TextStyle(
                                    fontSize: 11, color: Colors.grey.shade600),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                width: 5,
                                height: 5,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: resolvedIsOpen
                                      ? Colors.green
                                      : Colors.red,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                resolvedIsOpen
                                    ? 'Accepting Orders'
                                    : 'Store Closed',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: resolvedIsOpen
                                      ? Colors.green.shade700
                                      : Colors.red.shade700,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    // Default Row Mode
    final Widget avatarContent = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        VerifiedBadgeAvatar(
          logoUrl: resolvedLogoUrl,
          radius: radius,
          isVerified: resolvedVerified,
          shopName: resolvedShopName,
          shopId: resolvedShopId,
          showBadge: true,
          hasActiveStatus: showStatusRing && hasActiveStatus,
          dailyStatus: existingStatus,
          onLogoTap: defaultTap,
        ),
        if (showName) ...[
          const SizedBox(width: 8),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        resolvedShopName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ),
                    if (resolvedVerified) ...[
                      const SizedBox(width: 3),
                      const Icon(
                        Icons.verified_rounded,
                        size: 14,
                        color: Colors.orange,
                      ),
                    ],
                  ],
                ),
                if (showDistanceAndStatus) ...[
                  const SizedBox(height: 2),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: resolvedIsOpen ? Colors.green : Colors.red,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        resolvedIsOpen ? 'OPEN' : 'CLOSED',
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: resolvedIsOpen
                              ? Colors.green.shade700
                              : Colors.red.shade700,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '• $distanceText',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ] else
                  Text(
                    resolvedShopId.isNotEmpty
                        ? (resolvedShopId.length > 12
                            ? 'ID: ${resolvedShopId.substring(0, 12)}'
                            : resolvedShopId)
                        : 'Verified Storefront',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.grey.shade600,
                      fontSize: 10,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ],
    );

    return InkWell(
      onTap: defaultTap,
      borderRadius: BorderRadius.circular(radius * 2),
      child: Padding(
        padding: const EdgeInsets.all(2.0),
        child: avatarContent,
      ),
    );
  }
}
