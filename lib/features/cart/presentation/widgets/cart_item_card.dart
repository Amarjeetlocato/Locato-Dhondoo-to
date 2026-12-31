import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/features/cart/domain/entities/cart_item.dart';
import 'package:locato/features/cart/presentation/controllers/cart_provider.dart';

class CartItemCard extends ConsumerWidget {
  final CartItem item;

  const CartItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final updatingSet = ref.watch(cartUpdatingItemsProvider);
    final isUpdating =
        updatingSet.contains(item.id) || updatingSet.contains(item.productId);

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: CommonNetworkImage(
              imageUrl: item.imageUrl,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.productName,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Text('₹${item.price}',
                    style: const TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                        fontSize: 14)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _buildQtyBtn(
                        Icons.remove,
                        isUpdating
                            ? null
                            : () {
                                ref
                                    .read(cartControllerProvider.notifier)
                                    .updateQuantity(
                                      item.id,
                                      item.quantity - 1,
                                      productId: item.productId,
                                      shopId: item.shopId,
                                      productName: item.productName,
                                      imageUrl: item.imageUrl ?? '',
                                      price: item.price,
                                    );
                              },
                        isUpdating: isUpdating),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: isUpdating
                          ? const SizedBox(
                              width: 12,
                              height: 12,
                              child: CircularProgressIndicator(strokeWidth: 2))
                          : Text('${item.quantity}',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16)),
                    ),
                    _buildQtyBtn(
                        Icons.add,
                        isUpdating
                            ? null
                            : () {
                                ref
                                    .read(cartControllerProvider.notifier)
                                    .updateQuantity(
                                      item.id,
                                      item.quantity + 1,
                                      productId: item.productId,
                                      shopId: item.shopId,
                                      productName: item.productName,
                                      imageUrl: item.imageUrl ?? '',
                                      price: item.price,
                                    );
                              },
                        isUpdating: isUpdating),
                    const Spacer(),
                    IconButton(
                      icon: Icon(Icons.delete_outline,
                          color: isUpdating ? Colors.grey : Colors.red),
                      onPressed: isUpdating
                          ? null
                          : () => ref
                              .read(cartControllerProvider.notifier)
                              .removeItem(item.id, productId: item.productId),
                      constraints: const BoxConstraints(),
                      padding: const EdgeInsets.all(8),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQtyBtn(IconData icon, VoidCallback? onTap,
      {bool isUpdating = false}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          border: Border.all(
              color: isUpdating ? Colors.grey[200]! : Colors.grey[300]!),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon,
            size: 18, color: isUpdating ? Colors.grey : Colors.black87),
      ),
    );
  }
}
