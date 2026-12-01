import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/services/location_service.dart';
import 'package:locato/core/widgets/exact_location_picker_sheet.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/shop/presentation/widgets/discovery_components.dart';
import 'package:locato/features/shop/presentation/widgets/distance_filter_bar.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/features/shop/presentation/widgets/accessibility_action_menu.dart';
import 'package:locato/l10n/app_localizations.dart';
import 'package:locato/core/utils/seo_helper.dart';

class ExploreFeedPage extends ConsumerStatefulWidget {
  const ExploreFeedPage({super.key});

  @override
  ConsumerState<ExploreFeedPage> createState() => _ExploreFeedPageState();
}

class _ExploreFeedPageState extends ConsumerState<ExploreFeedPage> {
  String _selectedCategory = 'all';
  bool _isUpdatingGps = false;

  Future<void> _openLocationPicker() async {
    final meta = ref.read(activeLocationMetaProvider);
    final pos = ref.read(locationServiceProvider).value;
    final picked = await ExactLocationPickerSheet.show(
      context,
      initialLat: meta?.latitude ?? pos?.latitude,
      initialLng: meta?.longitude ?? pos?.longitude,
      gpsLat: pos?.latitude,
      gpsLng: pos?.longitude,
      gpsAccuracyMeters: meta?.accuracyMeters ?? pos?.accuracy,
      title: 'Choose Area / Pinpoint Location',
      confirmLabel: 'Show Nearby Shops Here',
      showUseLiveGpsButton: true,
    );

    if (picked == null || !mounted) return;

    if (picked.isManualPin) {
      await ref.read(locationServiceProvider.notifier).setManualLocation(
            latitude: picked.latitude,
            longitude: picked.longitude,
            areaLabel: picked.address?.shortLabel,
            pincode: picked.address?.pincode,
          );
    }

    final userId = ref.read(authControllerProvider).value?.userId;
    if (userId != null && userId.isNotEmpty) {
      ref.read(shopRepositoryProvider).updateCustomerLocation(
            latitude: picked.latitude,
            longitude: picked.longitude,
            userId: userId,
          );
    }

    if (mounted) {
      _refreshFeeds();
    }
  }

  Future<void> _refreshLiveGps() async {
    if (_isUpdatingGps) return;
    setState(() => _isUpdatingGps = true);
    try {
      final pos = await ref.read(locationServiceProvider.notifier).switchToLiveGps();
      if (!mounted) return;
      if (pos == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('GPS signal weak/off. Tap the location bar to pin your area or pincode.')),
        );
      } else {
        final userId = ref.read(authControllerProvider).value?.userId;
        if (userId != null && userId.isNotEmpty) {
          ref.read(shopRepositoryProvider).updateCustomerLocation(
                latitude: pos.latitude,
                longitude: pos.longitude,
                userId: userId,
              );
        }
        _refreshFeeds();
      }
    } finally {
      if (mounted) setState(() => _isUpdatingGps = false);
    }
  }

  Future<void> _refreshFeeds() async {
    await Future.wait([
      ref.read(shopControllerProvider.notifier).refresh(),
      ref.read(nearbyProductsControllerProvider.notifier).refresh(),
      ref.read(nearbyServicesControllerProvider.notifier).refresh(),
      ref.read(nearbyReelsControllerProvider.notifier).refresh(),
    ]).catchError((_) => []);
  }

  Widget _buildActiveLocationBar() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final meta = ref.watch(activeLocationMetaProvider);
    final locationAsync = ref.watch(locationServiceProvider);
    final pos = locationAsync.value;

    final hasReal = pos != null &&
        LocationService.isValidCoordinate(pos.latitude, pos.longitude) &&
        !LocationService.isDefaultLocation(pos.latitude, pos.longitude);

    String titleText;
    String badgeText;
    Color badgeColor;
    IconData leadingIcon;

    if (locationAsync.isLoading && meta == null) {
      titleText = 'Detecting your accurate location...';
      badgeText = 'GPS';
      badgeColor = Colors.blue;
      leadingIcon = Icons.gps_not_fixed;
    } else if (meta != null && meta.isReal) {
      titleText = (meta.areaLabel != null && meta.areaLabel!.isNotEmpty)
          ? meta.areaLabel!
          : '${meta.latitude.toStringAsFixed(4)}, ${meta.longitude.toStringAsFixed(4)}';
      if (meta.isManualPin) {
        badgeText = meta.pincode != null ? 'PIN ${meta.pincode}' : 'Pinned';
        badgeColor = Colors.deepOrange;
        leadingIcon = Icons.push_pin_rounded;
      } else {
        badgeText = 'GPS ±${meta.accuracyMeters.round()}m';
        badgeColor = meta.accuracyMeters <= 35 ? Colors.green : Colors.orange;
        leadingIcon = Icons.my_location;
      }
    } else if (hasReal) {
      titleText = '${pos.latitude.toStringAsFixed(4)}, ${pos.longitude.toStringAsFixed(4)}';
      badgeText = 'GPS ±${pos.accuracy.round()}m';
      badgeColor = pos.accuracy <= 35 ? Colors.green : Colors.orange;
      leadingIcon = Icons.my_location;
    } else {
      titleText = 'Location off — Tap to pick area or pincode';
      badgeText = 'Set Area';
      badgeColor = Colors.red;
      leadingIcon = Icons.location_off_outlined;
    }

    return Container(
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 4),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[900] : Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? Colors.grey[800]! : Colors.grey[300]!),
      ),
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              onTap: _openLocationPicker,
              borderRadius: BorderRadius.circular(8),
              child: Row(
                children: [
                  Icon(leadingIcon, size: 17, color: badgeColor),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      titleText,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: theme.colorScheme.onSurface,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                    decoration: BoxDecoration(
                      color: badgeColor.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      badgeText,
                      style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: badgeColor),
                    ),
                  ),
                  const SizedBox(width: 2),
                  Icon(Icons.keyboard_arrow_down_rounded, size: 18, color: Colors.grey[600]),
                ],
              ),
            ),
          ),
          const SizedBox(width: 4),
          if (!hasReal && !(locationAsync.isLoading && meta == null))
            TextButton(
              onPressed: () => Geolocator.openLocationSettings(),
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                minimumSize: const Size(0, 28),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: const Text('Turn On GPS', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
            ),
          InkWell(
            onTap: _isUpdatingGps ? null : _refreshLiveGps,
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: _isUpdatingGps
                  ? const SizedBox(width: 15, height: 15, child: CircularProgressIndicator(strokeWidth: 2))
                  : Icon(Icons.gps_fixed_rounded, size: 17, color: theme.colorScheme.primary),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    SeoHelper.updateMetadata(
      title: 'Explore Nearby Local Shops & Services',
      description: 'Discover nearby local businesses, products, bookable services, and promotional video reels on Dhondoo To.',
      canonicalPath: '/explore',
    );

    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      floatingActionButton: const AccessibilityActionMenu(),
      body: SafeArea(
        child: Column(
          children: [
            // 1. Modular Header
            const ModularSearchHeader(),

            // 1.1 Active Pin / GPS Location Selector Pill
            _buildActiveLocationBar(),

            // 2. Modular Categories Filter
            ModularCategoryBar(
              selectedCategory: _selectedCategory,
              onCategorySelected: (cat) => setState(() => _selectedCategory = cat),
            ),

            // 2.1 Distance Radius Filter Bar
            const DistanceFilterBar(),

            // 3. Main Mixed Feed
            Expanded(
              child: RefreshIndicator(
                onRefresh: _refreshFeeds,
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
                  slivers: [
                    // TOP ROW: SHOPS (Horizontal)
                    if (_selectedCategory == 'all' || _selectedCategory == 'shops')
                      SliverToBoxAdapter(child: _buildShopHorizontalRow()),

                    // MISC CONTENT: Products, Services, Reels (Vertical)
                    _buildMiscellaneousVerticalFeed(),

                    const SliverToBoxAdapter(child: SizedBox(height: 40)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShopHorizontalRow() {
    final l10n = AppLocalizations.of(context)!;
    final currentRadius = ref.watch(nearbyRadiusProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(l10n.nearbyShops, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
              Consumer(
                builder: (context, ref, child) {
                  final isLoading = ref.watch(shopControllerProvider.select((s) => s.isLoading));
                  return isLoading
                      ? const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2))
                      : const SizedBox.shrink();
                },
              ),
            ],
          ),
        ),
        Consumer(
          builder: (context, ref, child) {
            final shopsAsync = ref.watch(shopControllerProvider);
            return shopsAsync.when(
              skipLoadingOnRefresh: true,
              data: (data) {
                if (data.isEmpty) {
                  const tiers = [1.0, 2.0, 3.0, 5.0, 10.0, 100.0];
                  double nextRadius = 100.0;
                  for (final t in tiers) {
                    if (t > currentRadius + 0.1) {
                      nextRadius = t;
                      break;
                    }
                  }
                  return Column(
                    children: [
                      if (currentRadius < 100.0)
                        Container(
                          margin: const EdgeInsets.fromLTRB(16, 6, 16, 0),
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.25),
                            ),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.radar_rounded, size: 18),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'No shops within ${currentRadius < 1.0 ? "${(currentRadius * 1000).toInt()}m" : "${currentRadius.toInt()}km"} of this point.',
                                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                                ),
                              ),
                              TextButton(
                                onPressed: () => ref.read(nearbyRadiusProvider.notifier).setRadius(nextRadius),
                                child: Text('Try ${nextRadius.toInt()}km', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                              ),
                              TextButton(
                                onPressed: _openLocationPicker,
                                child: const Text('Change Pin', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                              ),
                            ],
                          ),
                        ),
                      GrowthHookWidget(
                        text: l10n.beFirstInArea,
                        buttonLabel: l10n.createShopNow,
                        youtubeUrl: 'https://youtube.com/@whoami-amarjeet?si=pPjKqsA_V9j0n2sD',
                        onButtonPressed: () => GoRouter.of(context).push('/account/create-shop'),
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
                        child: DiscoveryShopCard(shop: shopData, width: 220, height: 100),
                      );
                    },
                  ),
                );
              },
              loading: () => const SizedBox(height: 180, child: Center(child: CircularProgressIndicator())),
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
                      Text('${l10n.somethingWentWrong}: $e', style: const TextStyle(color: Colors.red, fontSize: 12), textAlign: TextAlign.center),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildMiscellaneousVerticalFeed() {
    bool showProducts = _selectedCategory == 'all' || _selectedCategory == 'products';
    bool showServices = _selectedCategory == 'all' || _selectedCategory == 'services';
    bool showReels = _selectedCategory == 'all' || _selectedCategory == 'reels';

    return Consumer(
      builder: (context, ref, child) {
        final productsAsync = ref.watch(nearbyProductsControllerProvider);
        final servicesAsync = ref.watch(nearbyServicesControllerProvider);
        final reelsAsync = ref.watch(nearbyReelsControllerProvider);

        final List<Widget> items = [];

        final products = productsAsync.value ?? [];
        if (showProducts && products.isNotEmpty) {
          items.addAll(products.map((p) => SizedBox(
                width: MediaQuery.of(context).size.width * (MediaQuery.of(context).size.width > 900 ? 0.20 : 0.44),
                child: DiscoveryProductCard(product: p),
              )));
        }

        final services = servicesAsync.value ?? [];
        if (showServices && services.isNotEmpty) {
          items.addAll(services.map((s) => SizedBox(
                width: MediaQuery.of(context).size.width * (MediaQuery.of(context).size.width > 900 ? 0.20 : 0.44),
                child: DiscoveryServiceCard(service: s),
              )));
        }

        final reels = reelsAsync.value ?? [];
        if (showReels && reels.isNotEmpty) {
          items.addAll(reels.map((r) => SizedBox(
                width: MediaQuery.of(context).size.width * (MediaQuery.of(context).size.width > 900 ? 0.20 : 0.44),
                child: DiscoveryReelCard(reel: r),
              )));
        }

        if (items.isEmpty && (productsAsync.isLoading || servicesAsync.isLoading || reelsAsync.isLoading)) {
          return const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 40),
              child: Center(child: CircularProgressIndicator()),
            ),
          );
        }

        return SliverToBoxAdapter(
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                child: Wrap(
                  spacing: 12,
                  runSpacing: 24,
                  children: items,
                ),
              ),
              if (productsAsync.isRefreshing || servicesAsync.isRefreshing || reelsAsync.isRefreshing)
                const Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: LinearProgressIndicator(minHeight: 2),
                ),
            ],
          ),
        );
      },
    );
  }
}
