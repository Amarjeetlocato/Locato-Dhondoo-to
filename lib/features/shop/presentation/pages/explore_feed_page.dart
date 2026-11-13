import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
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
                onRefresh: () async {
                  await Future.wait([
                    ref.read(shopControllerProvider.notifier).refresh(),
                    ref.read(nearbyProductsControllerProvider.notifier).refresh(),
                    ref.read(nearbyServicesControllerProvider.notifier).refresh(),
                    ref.read(nearbyReelsControllerProvider.notifier).refresh(),
                  ]).catchError((_) => []);
                },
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
                  return GrowthHookWidget(
                    text: l10n.beFirstInArea, 
                    buttonLabel: l10n.createShopNow, 
                    youtubeUrl: 'https://youtube.com/@whoami-amarjeet?si=pPjKqsA_V9j0n2sD',
                    onButtonPressed: () => GoRouter.of(context).push('/account/create-shop'),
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

        // Data Preservation: Always use the 'value' even if it's currently refreshing/loading
        final products = productsAsync.value ?? [];
        if (showProducts && products.isNotEmpty) {
          items.addAll(products.map((p) => SizedBox(
            width: MediaQuery.of(context).size.width * (MediaQuery.of(context).size.width > 900 ? 0.20 : 0.44), 
            child: DiscoveryProductCard(product: p)
          )));
        }

        final services = servicesAsync.value ?? [];
        if (showServices && services.isNotEmpty) {
          items.addAll(services.map((s) => SizedBox(
            width: MediaQuery.of(context).size.width * (MediaQuery.of(context).size.width > 900 ? 0.20 : 0.44), 
            child: DiscoveryServiceCard(service: s)
          )));
        }

        final reels = reelsAsync.value ?? [];
        if (showReels && reels.isNotEmpty) {
          items.addAll(reels.map((r) => SizedBox(
            width: MediaQuery.of(context).size.width * (MediaQuery.of(context).size.width > 900 ? 0.20 : 0.44), 
            child: DiscoveryReelCard(reel: r)
          )));
        }

        // If it's the very first load and we have no data at all, show progress
        if (items.isEmpty && (productsAsync.isLoading || servicesAsync.isLoading || reelsAsync.isLoading)) {
          return const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 40),
              child: Center(child: CircularProgressIndicator()),
            ),
          );
        }

        // If we are refreshing but already have data, we show the grid + a small overlay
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
