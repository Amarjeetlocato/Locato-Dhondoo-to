import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/features/products/presentation/controllers/product_controller.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';

/// Tagged item model (Product or Service linked to Reel)
class TaggedItem {
  final String id;
  final String name;
  final double price;
  final String? imageUrl;
  final String type; // 'product' or 'service'

  const TaggedItem({
    required this.id,
    required this.name,
    required this.price,
    this.imageUrl,
    this.type = 'product',
  });
}

/// Instagram Shopping / YouTube Shorts style Dialog to tag catalog items onto Reel
class ReelProductTaggerDialog extends ConsumerStatefulWidget {
  final TaggedItem? initialTaggedItem;
  final ValueChanged<TaggedItem?> onTagSelected;

  const ReelProductTaggerDialog({
    super.key,
    this.initialTaggedItem,
    required this.onTagSelected,
  });

  static Future<TaggedItem?> show(
    BuildContext context, {
    TaggedItem? initialTaggedItem,
  }) {
    return showModalBottomSheet<TaggedItem?>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => ReelProductTaggerDialog(
        initialTaggedItem: initialTaggedItem,
        onTagSelected: (item) => Navigator.pop(ctx, item),
      ),
    );
  }

  @override
  ConsumerState<ReelProductTaggerDialog> createState() =>
      _ReelProductTaggerDialogState();
}

class _ReelProductTaggerDialogState
    extends ConsumerState<ReelProductTaggerDialog> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dashboard = ref.watch(shopkeeperDashboardControllerProvider).value;
    final businessId =
        (dashboard?['businessId'] ?? dashboard?['shopId'] ?? dashboard?['id'])
                ?.toString() ??
            '';

    final productsAsync = businessId.isNotEmpty
        ? ref.watch(businessProductsProvider(businessId))
        : null;

    return Container(
      height: MediaQuery.of(context).size.height * 0.7,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag handle
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade400,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Header
          Row(
            children: [
              const Icon(Icons.sell_outlined, color: Colors.purple, size: 22),
              const SizedBox(width: 8),
              const Text(
                'Tag Item to Reel',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              if (widget.initialTaggedItem != null)
                TextButton(
                  onPressed: () => widget.onTagSelected(null),
                  style: TextButton.styleFrom(foregroundColor: Colors.red),
                  child: const Text('Remove Tag'),
                ),
            ],
          ),
          const Text(
            'Tagged items show a floating purchase chip on your Reel for nearby customers.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 14),

          // Search Box
          TextField(
            controller: _searchController,
            onChanged: (val) =>
                setState(() => _searchQuery = val.toLowerCase()),
            decoration: InputDecoration(
              hintText: 'Search product or service...',
              prefixIcon: const Icon(Icons.search),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Products List
          Expanded(
            child: productsAsync == null
                ? const Center(
                    child: Text('No active shop found to load products.'))
                : productsAsync.when(
                    data: (products) {
                      final filtered = products.where((p) {
                        return p.name.toLowerCase().contains(_searchQuery) ||
                            p.category.toLowerCase().contains(_searchQuery);
                      }).toList();

                      if (filtered.isEmpty) {
                        return const Center(
                          child:
                              Text('No matching items in your shop catalog.'),
                        );
                      }

                      return ListView.separated(
                        itemCount: filtered.length,
                        separatorBuilder: (_, __) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          final p = filtered[index];
                          final isSelected =
                              widget.initialTaggedItem?.id == p.productId;

                          return ListTile(
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: CommonNetworkImage(
                                imageUrl:
                                    p.images.isNotEmpty ? p.images.first : null,
                                width: 44,
                                height: 44,
                                fit: BoxFit.cover,
                              ),
                            ),
                            title: Text(
                              p.name,
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text('₹${p.price} • ${p.category}'),
                            trailing: isSelected
                                ? const Icon(Icons.check_circle,
                                    color: Colors.green)
                                : const Icon(Icons.chevron_right),
                            onTap: () {
                              final item = TaggedItem(
                                id: p.productId,
                                name: p.name,
                                price: p.price,
                                imageUrl:
                                    p.images.isNotEmpty ? p.images.first : null,
                                type: 'product',
                              );
                              widget.onTagSelected(item);
                            },
                          );
                        },
                      );
                    },
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    error: (err, _) => Center(
                      child: Text('Error loading products: $err'),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
