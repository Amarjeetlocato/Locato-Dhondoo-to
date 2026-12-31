import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/shop/presentation/widgets/discovery_components.dart';

class DetailRecommendationStrip extends ConsumerStatefulWidget {
  final String currentId;
  const DetailRecommendationStrip({super.key, required this.currentId});

  @override
  ConsumerState<DetailRecommendationStrip> createState() =>
      _DetailRecommendationStripState();
}

class _DetailRecommendationStripState
    extends ConsumerState<DetailRecommendationStrip> {
  String _selected = 'all';

  @override
  Widget build(BuildContext context) {
    final pAsync = ref.watch(nearbyProductsControllerProvider);
    final sAsync = ref.watch(nearbyServicesControllerProvider);
    final rAsync = ref.watch(nearbyReelsControllerProvider);
    final List<Widget> cards = [];

    if (_selected == 'all' || _selected == 'products') {
      pAsync.whenData((l) => cards.addAll(l
          .where((p) =>
              (p['id'] ?? p['productId'] ?? '').toString() != widget.currentId)
          .take(3)
          .map((p) => DiscoveryProductCard(product: p))));
    }
    if (_selected == 'all' || _selected == 'services') {
      sAsync.whenData((l) => cards.addAll(l
          .where((s) =>
              (s['id'] ?? s['serviceId'] ?? '').toString() != widget.currentId)
          .take(2)
          .map((s) => DiscoveryServiceCard(service: s))));
    }
    if (_selected == 'all' || _selected == 'reels') {
      rAsync.whenData((l) =>
          cards.addAll(l.take(3).map((r) => DiscoveryReelCard(reel: r))));
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      ModularCategoryBar(
        categories: const ['all', 'products', 'services', 'reels'],
        selectedCategory: _selected,
        onCategorySelected: (cat) => setState(() => _selected = cat),
        height: 50,
        borderRadius: 20,
        fontSize: 13,
        padding: const EdgeInsets.symmetric(horizontal: 16),
      ),
      const SizedBox(height: 16),
      if (cards.isNotEmpty)
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: cards.length,
            itemBuilder: (c, i) => Padding(
              padding: const EdgeInsets.only(right: 12),
              child: SizedBox(width: 120, child: cards[i]),
            ),
          ),
        ),
    ]);
  }
}
