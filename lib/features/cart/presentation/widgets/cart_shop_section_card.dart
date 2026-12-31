import 'package:flutter/material.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/features/cart/domain/entities/cart_item.dart';
import 'package:locato/features/shop/presentation/widgets/universal_shop_preview_card.dart';
import 'cart_item_card.dart';

class CartShopSectionCard extends StatelessWidget {
  final String shopId;
  final List<CartItem> items;
  final VoidCallback onCheckout;

  const CartShopSectionCard({
    super.key,
    required this.shopId,
    required this.items,
    required this.onCheckout,
  });

  @override
  Widget build(BuildContext context) {
    final double shopTotal =
        items.fold(0.0, (sum, item) => sum + (item.price * item.quantity));

    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: UniversalShopPreviewCard(
              shopId: shopId,
              compact: true,
              disableTap: true,
            ),
          ),
          ...items.map((item) => CartItemCard(item: item)),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(context.l10n.shopSubtotal,
                    style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                        fontWeight: FontWeight.bold)),
                Text('₹${shopTotal.toStringAsFixed(2)}',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: onCheckout,
                icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                label: Text(
                    'PROCEED TO CHECKOUT (₹${shopTotal.toStringAsFixed(2)})',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 13)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
