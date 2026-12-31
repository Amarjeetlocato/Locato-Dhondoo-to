import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:locato/core/config/environment_config.dart';
import 'package:locato/core/services/location_service.dart';
import 'package:locato/core/utils/navigation_launcher.dart';
import 'package:locato/l10n/app_localizations.dart';
import '../controllers/shop_follow_controller.dart';
import '../controllers/shop_provider.dart';
import 'package:locato/core/widgets/modular_components.dart';

class ShopDetailsSummaryBar extends ConsumerWidget {
  final String shopId;
  final double rating;
  final int followersCount;
  final double? distance;
  final double? latitude;
  final double? longitude;
  final String? address;
  final bool isOpen;
  final String? statusText;
  final bool isOwner;
  final bool compact;
  final VoidCallback? onStatusToggle;
  final bool showRating;
  final bool showFollowers;
  final bool showDistance;
  final bool showStatus;

  const ShopDetailsSummaryBar({
    super.key,
    required this.shopId,
    this.rating = 0.0,
    this.followersCount = 0,
    this.distance,
    this.latitude,
    this.longitude,
    this.address,
    this.isOpen = true,
    this.statusText,
    this.isOwner = false,
    this.compact = false,
    this.onStatusToggle,
    this.showRating = true,
    this.showFollowers = true,
    this.showDistance = true,
    this.showStatus = true,
  });

  String _formatCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    } else if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    }
    return count.toString();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    // Dynamic distance calculation:
    // Prioritize real-time GPS distance calculation when physical coordinates are available.
    // If coordinates are identical or < 10m away, display '< 10 m'.
    // Do NOT show distance if distance is null or invalid.
    double? displayDistance;
    final userLocation = ref.watch(locationServiceProvider).value;
    if (latitude != null &&
        longitude != null &&
        latitude != 0.0 &&
        longitude != 0.0 &&
        userLocation != null &&
        userLocation.latitude != 0.0 &&
        userLocation.longitude != 0.0 &&
        !LocationService.isDefaultLocation(
            userLocation.latitude, userLocation.longitude)) {
      displayDistance = Geolocator.distanceBetween(
            userLocation.latitude,
            userLocation.longitude,
            latitude!,
            longitude!,
          ) /
          1000.0;
    } else if (distance != null && distance! >= 0.0) {
      displayDistance = distance;
    }

    // Dynamic follower count
    int displayFollowers = followersCount;
    if (shopId.isNotEmpty) {
      final followState = ref.watch(shopFollowControllerProvider(shopId));
      if (followState.followersCount > 0) {
        displayFollowers = followState.followersCount;
      }
    }

    if (compact) {
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 1. Rating (Hidden in production)
            if (showRating &&
                rating > 0 &&
                !EnvironmentConfig.isProduction) ...[
              const Icon(Icons.star_rounded, color: Colors.amber, size: 14),
              const SizedBox(width: 2),
              Text(
                rating.toStringAsFixed(1),
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              const SizedBox(width: 8),
            ],

            // 2. Followers (Hidden in production)
            if (showFollowers &&
                shopId.isNotEmpty &&
                !EnvironmentConfig.isProduction) ...[
              Icon(Icons.people_alt_outlined,
                  color: theme.colorScheme.onSurfaceVariant, size: 13),
              const SizedBox(width: 2),
              Text(
                _formatCount(displayFollowers),
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(width: 8),
            ],

            // 3. Distance (Supports < 10 m when distance is 0.0 km)
            if (showDistance &&
                displayDistance != null &&
                displayDistance >= 0.0) ...[
              Icon(Icons.location_on_outlined,
                  color: theme.colorScheme.onSurfaceVariant, size: 13),
              const SizedBox(width: 2),
              Text(
                NavigationLauncher.formatDistance(displayDistance),
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(width: 8),
            ],

            // 4. Status (Open/Closed)
            if (showStatus) ...[
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isOpen ? Colors.green : Colors.red,
                ),
              ),
              const SizedBox(width: 4),
              Text(
                statusText ??
                    (isOpen
                        ? (l10n?.open ?? 'Open')
                        : (l10n?.closed ?? 'Closed')),
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: isOpen ? Colors.green : Colors.red,
                ),
              ),
            ],
          ],
        ),
      );
    }

    // Standard / Full Mode (For Shop Page, Dashboard, Public Shop Page)
    return Wrap(
      spacing: 8,
      runSpacing: 6,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        // 1. Rating Pill (Hidden in production)
        if (showRating && rating > 0 && !EnvironmentConfig.isProduction)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.amber.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.amber.withValues(alpha: 0.3)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.star_rounded, color: Colors.amber, size: 15),
                const SizedBox(width: 3),
                Text(
                  rating.toStringAsFixed(1),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.amber,
                  ),
                ),
              ],
            ),
          ),

        // 2. Followers Pill (Hidden in production)
        if (showFollowers &&
            shopId.isNotEmpty &&
            !EnvironmentConfig.isProduction)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest
                  .withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                  color:
                      theme.colorScheme.outlineVariant.withValues(alpha: 0.3)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.people_alt_outlined,
                    size: 14, color: theme.colorScheme.onSurfaceVariant),
                const SizedBox(width: 4),
                Text(
                  '${_formatCount(displayFollowers)} ${l10n?.followers ?? 'Followers'}',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),

        // 3. Distance Pill (Supports < 10 m when distance is 0.0 km)
        if (showDistance && displayDistance != null && displayDistance >= 0.0)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest
                  .withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                  color:
                      theme.colorScheme.outlineVariant.withValues(alpha: 0.3)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.near_me_outlined,
                    size: 14, color: theme.colorScheme.primary),
                const SizedBox(width: 4),
                Text(
                  NavigationLauncher.formatDistance(displayDistance),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),

        // 4. Status Badge or Toggle for Owner
        if (showStatus) ...[
          if (isOwner)
            Material(
              color: isOpen
                  ? Colors.red.withValues(alpha: 0.1)
                  : Colors.green.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
              child: InkWell(
                onTap: onStatusToggle ??
                    () {
                      if (!ModularLogic.validateShopOwnership(context, ref))
                        return;
                      final newStatus = isOpen ? 'CLOSED' : 'OPEN';
                      ref
                          .read(shopManagementControllerProvider.notifier)
                          .updateShopStatus(shopId, newStatus);
                    },
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isOpen ? Colors.red : Colors.green,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isOpen
                            ? Icons.do_not_disturb_on_outlined
                            : Icons.check_circle_outline,
                        size: 14,
                        color: isOpen ? Colors.red : Colors.green,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        isOpen ? 'Close Shop' : 'Open Shop',
                        style: TextStyle(
                          color: isOpen ? Colors.red : Colors.green,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          else
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color:
                    (isOpen ? Colors.green : Colors.red).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: (isOpen ? Colors.green : Colors.red)
                      .withValues(alpha: 0.3),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isOpen ? Colors.green : Colors.red,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    statusText ??
                        (isOpen
                            ? (l10n?.open ?? 'Open')
                            : (l10n?.closed ?? 'Closed')),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: isOpen ? Colors.green : Colors.red,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ],
    );
  }
}
