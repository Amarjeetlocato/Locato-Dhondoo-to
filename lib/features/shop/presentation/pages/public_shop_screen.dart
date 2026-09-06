import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/features/shop/domain/entities/shop.dart';
import 'package:locato/features/shop/presentation/controllers/public_shop_provider.dart';
import 'package:locato/features/shop/presentation/widgets/discovery_components.dart';
import 'package:locato/features/shop/presentation/widgets/profile_widgets.dart';
import 'package:locato/l10n/app_localizations.dart';
import 'package:locato/core/api/api_config.dart';

class PublicShopScreen extends ConsumerStatefulWidget {
  final String slug;
  const PublicShopScreen({super.key, required this.slug});

  @override
  ConsumerState<PublicShopScreen> createState() => _PublicShopScreenState();
}

class _PublicShopScreenState extends ConsumerState<PublicShopScreen> with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final shopAsync = ref.watch(publicShopProvider(widget.slug));
    final l10n = context.l10n;

    return shopAsync.when(
      data: (shop) => _buildScaffold(shop),
      loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (err, _) => Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              Text(l10n.somethingWentWrong),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => ref.invalidate(publicShopProvider(widget.slug)),
                child: Text(l10n.retry),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScaffold(Shop shop) {
    final theme = Theme.of(context);
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: NestedScrollView(
        headerSliverBuilder: (context, _) => [
          _buildSliverAppBar(shop),
          SliverToBoxAdapter(child: _buildHeader(shop)),
          SliverToBoxAdapter(child: _buildStats(shop)),
          SliverPersistentHeader(
            pinned: true,
            delegate: _SliverAppBarDelegate(
              TabBar(
                controller: _tabController,
                labelColor: theme.colorScheme.onSurface,
                unselectedLabelColor: theme.colorScheme.onSurface.withOpacity(0.5),
                indicatorColor: theme.colorScheme.primary,
                tabs: [
                  Tab(text: l10n.products),
                  Tab(text: l10n.services),
                  Tab(text: l10n.reels),
                  Tab(text: l10n.reviews),
                ],
              ),
            ),
          ),
        ],
        body: TabBarView(
          controller: _tabController,
          children: [
            _PublicPaginatedGrid(slug: widget.slug, type: 'products', itemBuilder: (item) => DiscoveryProductCard(product: item)),
            _PublicPaginatedGrid(slug: widget.slug, type: 'services', itemBuilder: (item) => DiscoveryServiceCard(service: item)),
            _PublicPaginatedGrid(slug: widget.slug, type: 'reels', itemBuilder: (item) => DiscoveryReelCard(reel: item), childAspectRatio: 0.7),
            _PublicPaginatedList(slug: widget.slug, type: 'reviews', itemBuilder: (item) => _ReviewCard(review: item)),
          ],
        ),
      ),
    );
  }

  Widget _buildSliverAppBar(Shop shop) {
    return SliverAppBar(
      expandedHeight: 200,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        background: ProfileBanner(bannerUrl: shop.bannerUrl),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.share, color: Colors.white),
          onPressed: () => _shareShop(shop),
        ),
      ],
    );
  }

  Widget _buildHeader(Shop shop) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ProfileHeader(
        name: shop.name,
        logoUrl: shop.imageUrl,
        address: shop.address,
        phone: shop.phone,
        description: shop.description,
        followerCount: shop.followerCount,
        rating: shop.rating,
      ),
    );
  }

  Widget _buildStats(Shop shop) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _StatItem(label: l10n.products, value: shop.productCount.toString()),
          _StatItem(label: l10n.services, value: shop.serviceCount.toString()),
          _StatItem(label: l10n.reels, value: shop.reelCount.toString()),
          _StatItem(label: l10n.reviews, value: shop.reviewCount.toString()),
        ],
      ),
    );
  }

  void _shareShop(Shop shop) {
    final url = '$qrBaseUrl/s/${shop.slug}';
    // Share.share(url);
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverAppBarDelegate(this._tabBar);
  final TabBar _tabBar;

  @override
  double get minExtent => _tabBar.preferredSize.height;
  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: _tabBar,
    );
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) => false;
}

class _PublicPaginatedGrid extends ConsumerWidget {
  final String slug;
  final String type;
  final Widget Function(Map<String, dynamic>) itemBuilder;
  final double childAspectRatio;

  const _PublicPaginatedGrid({required this.slug, required this.type, required this.itemBuilder, this.childAspectRatio = 0.8});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncValue = _getProvider(ref);
    
    return asyncValue.when(
      data: (page) {
        if (page == null) return const Center(child: CircularProgressIndicator());
        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: childAspectRatio,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: page.content.length,
          itemBuilder: (context, index) {
            if (index == page.content.length - 1 && !page.last) {
               _loadMore(ref);
            }
            return itemBuilder(page.content[index]);
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(child: Text(err.toString())),
    );
  }

  dynamic _getProvider(WidgetRef ref) {
    if (type == 'products') return ref.watch(publicProductsProvider((slug, type)));
    if (type == 'services') return ref.watch(publicServicesProvider((slug, type)));
    if (type == 'reels') return ref.watch(publicReelsProvider((slug, type)));
    return ref.watch(publicReviewsProvider((slug, type)));
  }

  void _loadMore(WidgetRef ref) {
     if (type == 'products') ref.read(publicProductsProvider((slug, type)).notifier).loadMore();
     else if (type == 'services') ref.read(publicServicesProvider((slug, type)).notifier).loadMore();
     else if (type == 'reels') ref.read(publicReelsProvider((slug, type)).notifier).loadMore();
  }
}

class _PublicPaginatedList extends ConsumerWidget {
  final String slug;
  final String type;
  final Widget Function(Map<String, dynamic>) itemBuilder;

  const _PublicPaginatedList({required this.slug, required this.type, required this.itemBuilder});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncValue = ref.watch(publicReviewsProvider((slug, type)));
    
    return asyncValue.when(
      data: (page) {
        if (page == null) return const Center(child: CircularProgressIndicator());
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: page.content.length,
          itemBuilder: (context, index) {
            if (index == page.content.length - 1 && !page.last) {
              ref.read(publicReviewsProvider((slug, type)).notifier).loadMore();
            }
            return itemBuilder(page.content[index]);
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(child: Text(err.toString())),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final Map<String, dynamic> review;
  const _ReviewCard({required this.review});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ...List.generate(5, (i) => Icon(
                  i < (review['rating'] ?? 0) ? Icons.star : Icons.star_border,
                  size: 16,
                  color: Colors.amber,
                )),
              ],
            ),
            const SizedBox(height: 8),
            Text(review['comment'] ?? ''),
            const SizedBox(height: 4),
            Text(
              review['userEmail'] ?? 'Anonymous',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
