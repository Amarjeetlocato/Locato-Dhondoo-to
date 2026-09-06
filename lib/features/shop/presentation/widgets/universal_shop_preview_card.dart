import 'package:locato/core/widgets/common_network_image.dart';
import '../../../../l10n/app_localizations.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:locato/core/router/route_helpers.dart';
import 'package:locato/core/widgets/common_circle_avatar.dart';
import '../../domain/models/shop_preview_model.dart';
import '../controllers/shop_follow_controller.dart';
import '../controllers/shop_provider.dart';

class UniversalShopPreviewCard extends ConsumerWidget {
  final ShopPreviewModel? shopModel;
  final String? shopId;
  final bool compact;

  const UniversalShopPreviewCard({
    super.key,
    this.shopModel,
    this.shopId,
    this.compact = false,
  }) : assert(shopModel != null || shopId != null, 'Either shopModel or shopId must be provided');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (shopModel != null) {
      return _buildCard(context, shopModel!);
    }

    final shopAsync = ref.watch(shopDetailControllerProvider(shopId!));

    return shopAsync.when(
      data: (data) {
        final model = ShopPreviewModel.fromJson(data);
        return _buildCard(context, model);
      },
      loading: () => _buildLoading(context),
      error: (err, _) => _buildError(context),
    );
  }

  Widget _buildCard(BuildContext context, ShopPreviewModel shop) {
    final theme = Theme.of(context);
    
    return InkWell(
      onTap: () => AppNav.openShop(context, shop.shopId),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: EdgeInsets.all(compact ? 4 : 10),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHighest.withOpacity(0.2),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: theme.colorScheme.outlineVariant.withOpacity(0.3),
            width: 0.5,
          ),
        ),
        child: Row(
          children: [
            // Shop Logo
            CommonCircleAvatar(shop.logoUrl, radius: compact ? 12 : 22),
            const SizedBox(width: 8),
            // Shop Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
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
                        Icon(Icons.verified, color: Colors.blue, size: compact ? 10 : 12),
                      ],
                    ],
                  ),
                  if (!compact) ...[
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 12),
                        const SizedBox(width: 2),
                        Text(
                          shop.rating.toStringAsFixed(1),
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Icon(Icons.people, color: Colors.grey, size: 12),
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
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Icon(Icons.location_on, color: Colors.grey, size: 12),
                        const SizedBox(width: 2),
                        Text(
                          context.l10n.distanceKm(shop.distance.toStringAsFixed(1)),
                          style: TextStyle(
                            fontSize: 11,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(width: 8),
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
                      ],
                    ),
                  ] else ...[
                    // Compact mode single line info
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 8),
                        const SizedBox(width: 1),
                        Text(
                          shop.rating.toStringAsFixed(1),
                          style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold, color: theme.colorScheme.onSurface),
                        ),
                        const SizedBox(width: 4),
                        Consumer(
                          builder: (context, ref, _) {
                            final followState = ref.watch(shopFollowControllerProvider(shop.shopId));
                            return Text(
                              _formatCount(followState.followersCount),
                              style: TextStyle(fontSize: 8, color: theme.colorScheme.onSurfaceVariant),
                            );
                          }
                        ),
                        const SizedBox(width: 4),
                        Text(
                          context.l10n.distanceKm(shop.distance.toStringAsFixed(1)).replaceAll(' ', ''),
                          style: TextStyle(fontSize: 8, color: theme.colorScheme.onSurfaceVariant),
                        ),
                        const SizedBox(width: 4),
                        Container(
                          width: 4,
                          height: 4,
                          decoration: BoxDecoration(shape: BoxShape.circle, color: shop.isOpen ? Colors.green : Colors.red),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoading(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      height: compact ? 44 : 64,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(child: SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))),
    );
  }

  Widget _buildError(BuildContext context) {
    return const SizedBox.shrink();
  }

  String _formatCount(int count) {
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    }
    return count.toString();
  }
}
