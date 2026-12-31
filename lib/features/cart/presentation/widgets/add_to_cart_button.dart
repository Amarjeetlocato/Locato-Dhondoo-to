import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../controllers/cart_provider.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

class AddToCartButton extends ConsumerWidget {
  final String productId;
  final String shopId;
  final String productName;
  final String imageUrl;
  final double price;
  final double? width;
  final double? height;

  const AddToCartButton({
    super.key,
    required this.productId,
    required this.shopId,
    required this.productName,
    required this.imageUrl,
    required this.price,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final cartState = ref.watch(cartControllerProvider);
    final items = cartState.value ?? [];
    final item = items.where((i) => i.productId == productId).firstOrNull;
    final quantity = item?.quantity ?? 0;
    final itemId = item?.id;

    if (quantity == 0) {
      return SizedBox(
        width: width ?? 120,
        height: height ?? 36,
        child: ElevatedButton(
          onPressed: () async {
            try {
              await ref.read(cartControllerProvider.notifier).addItem(
                    productId: productId,
                    shopId: shopId,
                    productName: productName,
                    imageUrl: imageUrl,
                    price: price,
                  );
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(l10n.addedToCartSuccess(productName)),
                    duration: const Duration(seconds: 1),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              }
            } catch (e) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.failedToAddToCart(e.toString()))),
                );
              }
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            padding: EdgeInsets.zero,
          ),
          child: Text(
            l10n.addToCart.toUpperCase(),
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          ),
        ),
      );
    }

    return Container(
      width: width ?? 120,
      height: height ?? 36,
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.remove, color: Colors.white, size: 18),
            onPressed: () async {
              if (itemId != null) {
                try {
                  await ref
                      .read(cartControllerProvider.notifier)
                      .updateQuantity(itemId, quantity - 1);
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content:
                              Text(l10n.failedToUpdateQuantity(e.toString()))),
                    );
                  }
                }
              }
            },
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
          Text(
            '$quantity',
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
          ),
          IconButton(
            icon: const Icon(Icons.add, color: Colors.white, size: 18),
            onPressed: () async {
              try {
                if (itemId != null) {
                  await ref
                      .read(cartControllerProvider.notifier)
                      .updateQuantity(itemId, quantity + 1);
                } else {
                  await ref.read(cartControllerProvider.notifier).addItem(
                        productId: productId,
                        shopId: shopId,
                        productName: productName,
                        imageUrl: imageUrl,
                        price: price,
                      );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                        content:
                            Text(l10n.failedToUpdateQuantity(e.toString()))),
                  );
                }
              }
            },
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }
}
