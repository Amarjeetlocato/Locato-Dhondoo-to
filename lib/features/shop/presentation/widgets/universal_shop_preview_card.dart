import '../../../../l10n/app_localizations.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:locato/core/router/route_helpers.dart';
import 'package:locato/core/services/location_service.dart';
import 'package:locato/core/widgets/common_circle_avatar.dart';
import 'package:locato/features/shop/presentation/widgets/verified_badge_avatar.dart';
import 'package:locato/features/business_verification/presentation/controllers/verification_controller.dart';
import 'package:locato/core/utils/navigation_launcher.dart';
import '../../domain/models/shop_preview_model.dart';
import '../controllers/shop_follow_controller.dart';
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
  }) : assert(shopModel != null || businessId != null || shopId != null, 'Either shopModel, businessId or shopId must be provided');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (shopModel != null) {
      return _buildCard(context, ref, shopModel!);
    }

    final targetId = businessId ?? shopId!;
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

  Widget _buildCard(BuildContext context, WidgetRef ref, ShopPreviewModel shop) {
    final theme = Theme.of(context);
    String? resolvedLogo;
    if (shop.logoUrl.isNotEmpty && shop.logoUrl != 'null') {
      resolvedLogo = shop.logoUrl;
    } else if (shop.userId != null && shop.userId!.isNotEmpty) {
      resolvedLogo = ref.watch(resolvedShopProfileProvider(shop.userId!)).value?['logoUrl'];
    } else if (shop.shopId.isNotEmpty) {
      resolvedLogo = ref.watch(resolvedShopProfileProvider(shop.shopId)).value?['logoUrl'];
    }

    // Dynamic distance calculation
    double displayDistance = overrideDistance ?? shop.distance;
    final shopLat = shop.latitude ?? fallbackLatitude;
    final shopLng = shop.longitude ?? fallbackLongitude;

    if (displayDistance <= 0.0 && shopLat != null && shopLng != null && shopLat != 0.0 && shopLng != 0.0) {
      final userLocation = ref.watch(locationServiceProvider).value;
      if (userLocation != null && userLocation.latitude != 0.0 && userLocation.longitude != 0.0) {
        displayDistance = Geolocator.distanceBetween(
          userLocation.latitude,
          userLocation.longitude,
          shopLat,
          shopLng,
        ) / 1000.0;
      }
    }

    final content = Container(
      padding: EdgeInsets.all(compact ? 4 : 10),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
          width: 0.5,
        ),
      ),
      child: Row(
        children: [
          CommonCircleAvatar(resolvedLogo, radius: compact ? 12 : 22),
            const SizedBox(width: 8),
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
                              if ((videoUrl == null || videoUrl.isEmpty) && shop.shopId.isNotEmpty) {
                                try {
                                  final verif = await ref.read(verificationRepositoryProvider).getVerification(shop.shopId);
                                  if (verif != null && verif.verificationVideoUrl != null && verif.verificationVideoUrl!.isNotEmpty) {
                                    videoUrl = verif.verificationVideoUrl;
                                  }
                                } catch (_) {}
                              }
                              if (context.mounted) {
                                if (videoUrl != null && videoUrl.isNotEmpty) {
                                  showDialog(
                                    context: context,
                                    builder: (dialogContext) => VerificationVideoModal(
                                      videoUrl: videoUrl!,
                                      shopName: shop.shopName,
                                    ),
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Official Verified Merchant ✓')),
                                  );
                                }
                              }
                            },
                            child: Icon(Icons.verified, color: Colors.blue, size: compact ? 10 : 12),
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (!compact) ...[
                    const SizedBox(height: 2),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 12),
                          const SizedBox(width: 2),
                          Text(
                            shop.rating.toStringAsFixed(1),
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: theme.colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(width: 6),
                          const Icon(Icons.people, color: Colors.grey, size: 12),
                          const SizedBox(width: 2),
                          Consumer(
                            builder: (context, ref, _) {
                              final followState = ref.watch(shopFollowControllerProvider(shop.shopId));
                              return Text(
                                _formatCount(followState.followersCount),
                                style: TextStyle(
                                  fontSize: 11,
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              );
                            }
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 2),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (displayDistance > 0.0) ...[
                            const Icon(Icons.location_on, color: Colors.grey, size: 12),
                            const SizedBox(width: 2),
                            Text(
                              NavigationLauncher.formatDistance(displayDistance),
                              style: TextStyle(
                                fontSize: 11,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(width: 8),
                          ],
                          Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: shop.isOpen ? Colors.green : Colors.red,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            shop.isOpen ? AppLocalizations.of(context)!.open : AppLocalizations.of(context)!.closed,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                              color: shop.isOpen ? Colors.green : Colors.red,
                            ),
                          ),
                          if (displayDistance <= 0.0 && ((shop.address != null && shop.address!.isNotEmpty) || (fallbackAddress != null && fallbackAddress!.isNotEmpty))) ...[
                            const SizedBox(width: 6),
                            const Icon(Icons.location_on, color: Colors.grey, size: 12),
                            const SizedBox(width: 2),
                            Text(
                              shop.address ?? fallbackAddress!,
                              style: TextStyle(
                                fontSize: 11,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ] else ...[
                    const SizedBox(height: 2),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 10),
                          const SizedBox(width: 1),
                          Text(
                            shop.rating.toStringAsFixed(1),
                            style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: theme.colorScheme.onSurface),
                          ),
                          const SizedBox(width: 6),
                          const Icon(Icons.people, color: Colors.grey, size: 10),
                          const SizedBox(width: 2),
                          Consumer(
                            builder: (context, ref, _) {
                              final followState = ref.watch(shopFollowControllerProvider(shop.shopId));
                              final count = followState.followersCount > 0 ? followState.followersCount : shop.followersCount;
                              return Text(
                                _formatCount(count),
                                style: TextStyle(fontSize: 10, color: theme.colorScheme.onSurfaceVariant),
                              );
                            }
                          ),
                          if (displayDistance > 0.0) ...[
                            const SizedBox(width: 6),
                            const Icon(Icons.location_on, color: Colors.grey, size: 10),
                            const SizedBox(width: 2),
                            Text(
                              NavigationLauncher.formatDistance(displayDistance),
                              style: TextStyle(fontSize: 10, color: theme.colorScheme.onSurfaceVariant),
                            ),
                          ],
                          const SizedBox(width: 6),
                          Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(shape: BoxShape.circle, color: shop.isOpen ? Colors.green : Colors.red),
                          ),
                          const SizedBox(width: 2),
                          Text(
                            shop.isOpen ? AppLocalizations.of(context)!.open : AppLocalizations.of(context)!.closed,
                            style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: shop.isOpen ? Colors.green : Colors.red),
                          ),
                        ],
                      ),
                    ),
                  ],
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

  String _formatCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    } else if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}k';
    }
    return count.toString();
  }
}
