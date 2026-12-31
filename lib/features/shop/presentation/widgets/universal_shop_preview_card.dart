import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:geolocator/geolocator.dart';
import 'package:locato/core/router/route_helpers.dart';
import 'package:locato/core/services/location_service.dart';
import 'package:locato/features/shell/presentation/special/avatar/business_avatar_widget.dart';
import 'package:locato/features/shop/presentation/widgets/verified_badge_avatar.dart';
import 'package:locato/features/shop/presentation/widgets/shop_details_summary_bar.dart';
import 'package:locato/features/business_verification/presentation/controllers/verification_controller.dart';
import 'package:locato/features/shop/data/repositories/shop_repository_impl.dart';
import '../../domain/models/shop_preview_model.dart';
import '../controllers/shop_provider.dart';

class UniversalShopPreviewCard extends ConsumerWidget {
  final ShopPreviewModel? shopModel;
  final String? businessId;
  final String? shopId;
  final bool compact;
  final bool disableTap;
  final double? overrideDistance;
  final double? fallbackLatitude;
  final double? fallbackLongitude;
  final String? fallbackAddress;

  const UniversalShopPreviewCard({
    super.key,
    this.shopModel,
    this.businessId,
    this.shopId,
    this.compact = false,
    this.disableTap = false,
    this.overrideDistance,
    this.fallbackLatitude,
    this.fallbackLongitude,
    this.fallbackAddress,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (shopModel != null) {
      return _buildCard(context, ref, shopModel!);
    }

    final targetId = businessId ?? shopId;
    if (targetId == null || targetId.isEmpty) {
      return const SizedBox.shrink();
    }

    final shopAsync = ref.watch(shopDetailControllerProvider(targetId));

    return shopAsync.when(
      data: (data) {
        final model = ShopPreviewModel.fromJson(data);
        return _buildCard(context, ref, model);
      },
      loading: () => _buildLoading(context),
      error: (err, _) => _buildError(context),
    );
  }

  Widget _buildCard(
      BuildContext context, WidgetRef ref, ShopPreviewModel shop) {
    final theme = Theme.of(context);
    String? resolvedLogo;
    if (shop.logoUrl.isNotEmpty &&
        shop.logoUrl != 'null' &&
        shop.logoUrl != 'undefined') {
      resolvedLogo = shop.logoUrl;
    } else if (shop.shopId.isNotEmpty) {
      final cached = ShopRepositoryImpl.getCachedShop(shop.shopId);
      final raw = cached?['businessLogoUrl'] ?? cached?['logoUrl'];
      if (raw != null &&
          raw.toString().isNotEmpty &&
          raw.toString() != 'null') {
        resolvedLogo = raw.toString();
      }
    }
    if (resolvedLogo == null &&
        shop.userId != null &&
        shop.userId!.isNotEmpty &&
        (shop.userId!.startsWith('USER_') ||
            shop.userId!.startsWith('user_'))) {
      final prof = ref.watch(resolvedShopProfileProvider(shop.userId!)).value;
      if (prof?['logoUrl'] != null &&
          prof!['logoUrl'].toString().isNotEmpty &&
          prof['logoUrl'].toString() != 'null') {
        resolvedLogo = prof['logoUrl'].toString();
      }
    }

    // Dynamic distance calculation:
    // Prioritize real-time GPS distance calculation when physical coordinates are available.
    // If user is at or very near the shop (< 10 m), distance will be 0.0 km and formatted as '< 10 m'.
    final shopLat = shop.latitude ?? fallbackLatitude;
    final shopLng = shop.longitude ?? fallbackLongitude;
    final userLocation = ref.watch(locationServiceProvider).value;

    double? displayDistance;
    if (overrideDistance != null && overrideDistance! >= 0.0) {
      displayDistance = overrideDistance;
    } else if (shopLat != null &&
        shopLng != null &&
        shopLat != 0.0 &&
        shopLng != 0.0 &&
        userLocation != null &&
        userLocation.latitude != 0.0 &&
        userLocation.longitude != 0.0 &&
        !LocationService.isDefaultLocation(
            userLocation.latitude, userLocation.longitude)) {
      displayDistance = Geolocator.distanceBetween(
            userLocation.latitude,
            userLocation.longitude,
            shopLat,
            shopLng,
          ) /
          1000.0;
    } else if (shop.distance >= 0.0) {
      displayDistance = shop.distance;
    }

    final content = Container(
      padding: EdgeInsets.all(compact ? 4 : 10),
      decoration: BoxDecoration(
        color:
            theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.35),
          width: 0.5,
        ),
      ),
      child: Row(
        children: [
          BusinessAvatarWidget(
            shopId: shop.shopId,
            shopName: shop.shopName,
            logoUrl: resolvedLogo,
            bannerUrl: shop.bannerUrl,
            distanceKm: displayDistance,
            isOpen: shop.isOpen,
            isVerified: shop.isVerified,
            dailyStatus: shop.dailyStatus,
            radius: compact ? 15 : 24,
            showName: false,
            showStatusRing: true,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: Text(
                          shop.shopName,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: compact ? 10 : 14,
                            color: theme.colorScheme.onSurface,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (shop.isVerified) ...[
                        const SizedBox(width: 2),
                        GestureDetector(
                          onTap: () async {
                            String? videoUrl = shop.verificationVideoUrl;
                            if ((videoUrl == null || videoUrl.isEmpty) &&
                                shop.shopId.isNotEmpty) {
                              try {
                                final verif = await ref
                                    .read(verificationRepositoryProvider)
                                    .getVerification(shop.shopId);
                                if (verif != null &&
                                    verif.verificationVideoUrl != null &&
                                    verif.verificationVideoUrl!.isNotEmpty) {
                                  videoUrl = verif.verificationVideoUrl;
                                }
                              } catch (_) {}
                            }
                            if (context.mounted) {
                              if (videoUrl != null && videoUrl.isNotEmpty) {
                                showDialog(
                                  context: context,
                                  builder: (dialogContext) =>
                                      VerificationVideoModal(
                                    videoUrl: videoUrl!,
                                    shopName: shop.shopName,
                                  ),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content: Text(context
                                          .l10n.officialVerifiedMerchant)),
                                );
                              }
                            }
                          },
                          child: Icon(Icons.verified,
                              color: Colors.blue, size: compact ? 10 : 12),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 2),
                ShopDetailsSummaryBar(
                  shopId: shop.shopId,
                  rating: shop.rating,
                  followersCount: shop.followersCount,
                  distance: displayDistance,
                  latitude: shopLat,
                  longitude: shopLng,
                  address: shop.address ?? fallbackAddress,
                  isOpen: shop.isOpen,
                  compact: compact,
                ),
              ],
            ),
          ),
        ],
      ),
    );

    if (disableTap) {
      return IgnorePointer(child: content);
    }

    return InkWell(
      onTap: () => AppNav.openBusiness(context, shop.shopId),
      borderRadius: BorderRadius.circular(12),
      child: content,
    );
  }

  Widget _buildLoading(BuildContext context) {
    return Container(
      height: compact ? 32 : 54,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.grey.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
        child: SizedBox(
          width: 12,
          height: 12,
          child: CircularProgressIndicator(strokeWidth: 1.5),
        ),
      ),
    );
  }

  Widget _buildError(BuildContext context) {
    return Container(
      height: compact ? 32 : 54,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.red.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Row(
        children: [
          Icon(Icons.error_outline, size: 14, color: Colors.red),
          SizedBox(width: 4),
          Text(
            'Unavailable',
            style: TextStyle(fontSize: 10, color: Colors.red),
          ),
        ],
      ),
    );
  }
}
