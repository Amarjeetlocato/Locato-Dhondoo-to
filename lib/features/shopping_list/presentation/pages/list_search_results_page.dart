import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/products/data/repositories/product_repository_impl.dart';
import 'package:locato/features/services/data/repositories/service_repository_impl.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/shop/presentation/widgets/discovery_components.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/error/error_translator.dart';
import '../controllers/shopping_list_controller.dart';

class ListSearchResultsPage extends ConsumerWidget {
  const ListSearchResultsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listItems = ref.watch(shoppingListControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.matchingProducts),
      ),
      body: listItems.isEmpty
          ? Center(child: Text(context.l10n.noItemsInList))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: listItems.length,
              itemBuilder: (context, index) {
                final listItem = listItems[index];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Text(
                        listItem.name,
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                    _MatchingProductsList(query: listItem.name),
                    const Divider(height: 32),
                  ],
                );
              },
            ),
    );
  }
}

class _MatchingProductsList extends ConsumerWidget {
  final String query;
  const _MatchingProductsList({required this.query});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final matchesAsync = ref.watch(_matchingItemsProvider(query));

    return matchesAsync.when(
      data: (items) {
        if (items.isEmpty) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Text(context.l10n.noMatchesFoundNearby,
                style: const TextStyle(color: Colors.grey, fontSize: 13)),
          );
        }
        return SizedBox(
          height: 170, // Reduced height to prevent overflow
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              final isService =
                  item['serviceName'] != null || item['duration'] != null;

              return Padding(
                padding: const EdgeInsets.only(right: 12.0),
                child: SizedBox(
                  width: 140, // Slightly narrower
                  child: isService
                      ? DiscoveryServiceCard(service: item)
                      : DiscoveryProductCard(product: item),
                ),
              );
            },
          ),
        );
      },
      loading: () => const SizedBox(
          height: 100, child: Center(child: CircularProgressIndicator())),
      error: (e, _) => Text(ErrorTranslator.translate(context, e.toString())),
    );
  }
}

final _matchingItemsProvider =
    FutureProvider.family<List<dynamic>, String>((ref, query) async {
  final productRepo = ref.read(productRepositoryProvider);
  final serviceRepo = ref.read(serviceRepositoryProvider);

  final products = await productRepo.getProducts(query: query);
  final services = await serviceRepo.getServices(query: query);

  return [
    ...products.map((p) => p.toJson()),
    ...services.map((s) => s.toJson())
  ];
});
