import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/products/presentation/widgets/discovery_product_card.dart';
import 'package:locato/features/services/presentation/widgets/discovery_service_card.dart';
import 'package:locato/features/reels/presentation/widgets/discovery_reel_card.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'categories_widget.dart';
import 'radius_widget.dart';
import 'shop_card_widget.dart';
import '../footer/explore_footer.dart';

class ExploreBody extends ConsumerStatefulWidget {
  const ExploreBody({super.key});

  @override
  ConsumerState<ExploreBody> createState() => _ExploreBodyState();
}

class _ExploreBodyState extends ConsumerState<ExploreBody> {
  String _selectedCategory = 'all';

  Future<void> _refreshFeeds() async {
    await Future.wait([
      ref.read(shopControllerProvider.notifier).refresh(),
      ref.read(nearbyProductsControllerProvider.notifier).refresh(),
      ref.read(nearbyServicesControllerProvider.notifier).refresh(),
      ref.read(nearbyReelsControllerProvider.notifier).refresh(),
    ]).catchError((_) => []);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CategoriesWidget(
          selectedCategory: _selectedCategory,
          onCategorySelected: (cat) => setState(() => _selectedCategory = cat),
        ),
        const RadiusWidget(),
        Expanded(
          child: RefreshIndicator(
            onRefresh: _refreshFeeds,
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
              slivers: [
                if (_selectedCategory == 'all' || _selectedCategory == 'shops')
                  const SliverToBoxAdapter(child: ShopCardWidget()),
                _buildMiscellaneousVerticalFeed(),
                const SliverToBoxAdapter(child: ExploreFooter()),
                const SliverToBoxAdapter(child: SizedBox(height: 40)),
              ],
            ),
          ),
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
          items.addAll(products.map((p) {
            final pid = (p['id'] ?? p['productId'] ?? '').toString();
            return SizedBox(
              key: ValueKey('product_$pid'),
              width: MediaQuery.of(context).size.width * (MediaQuery.of(context).size.width > 900 ? 0.20 : 0.44),
              child: DiscoveryProductCard(product: p),
            );
          }));
        }

        final services = servicesAsync.value ?? [];
        if (showServices && services.isNotEmpty) {
          items.addAll(services.map((s) {
            final sid = (s['id'] ?? s['serviceId'] ?? '').toString();
            return SizedBox(
              key: ValueKey('service_$sid'),
              width: MediaQuery.of(context).size.width * (MediaQuery.of(context).size.width > 900 ? 0.20 : 0.44),
              child: DiscoveryServiceCard(service: s),
            );
          }));
        }

        final reels = reelsAsync.value ?? [];
        if (showReels && reels.isNotEmpty) {
          items.addAll(reels.map((r) {
            final rid = (r['id'] ?? r['reelId'] ?? '').toString();
            return SizedBox(
              key: ValueKey('reel_$rid'),
              width: MediaQuery.of(context).size.width * (MediaQuery.of(context).size.width > 900 ? 0.20 : 0.44),
              child: DiscoveryReelCard(reel: r),
            );
          }));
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
