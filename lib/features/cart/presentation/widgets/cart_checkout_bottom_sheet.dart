import 'package:flutter/material.dart';
import 'package:locato/features/cart/domain/entities/cart_item.dart';
import 'package:locato/features/shop/presentation/widgets/universal_shop_preview_card.dart';
import 'package:locato/l10n/app_localizations.dart';

import 'cart_checkout_button.dart';
import 'cart_fulfillment_toggle_widget.dart';

class CartCheckoutBottomSheet extends StatefulWidget {
  final String shopId;
  final List<CartItem> shopItems;
  final TextEditingController addressController;
  final TextEditingController noteController;
  final String fulfillmentType;
  final Function(String) onFulfillmentTypeChanged;
  final Future<void> Function() onPlaceOrder;
  final bool isPlacingOrder;

  const CartCheckoutBottomSheet({
    super.key,
    required this.shopId,
    required this.shopItems,
    required this.addressController,
    required this.noteController,
    required this.fulfillmentType,
    required this.onFulfillmentTypeChanged,
    required this.onPlaceOrder,
    required this.isPlacingOrder,
  });

  @override
  State<CartCheckoutBottomSheet> createState() =>
      _CartCheckoutBottomSheetState();
}

class _CartCheckoutBottomSheetState extends State<CartCheckoutBottomSheet> {
  late String _activeFulfillmentType;

  @override
  void initState() {
    super.initState();
    _activeFulfillmentType = widget.fulfillmentType;
  }

  @override
  void didUpdateWidget(covariant CartCheckoutBottomSheet oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.fulfillmentType != widget.fulfillmentType) {
      setState(() {
        _activeFulfillmentType = widget.fulfillmentType;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final double shopTotal = widget.shopItems
        .fold(0.0, (sum, item) => sum + (item.price * item.quantity));

    final isHomeDelivery = _activeFulfillmentType == 'HOME_DELIVERY';

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.checkoutOrder,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 8),
            UniversalShopPreviewCard(
              shopId: widget.shopId,
              compact: true,
              disableTap: true,
            ),
            const SizedBox(height: 16),

            // Fulfillment Mode Toggle & Location Input
            CartFulfillmentToggleWidget(
              fulfillmentType: _activeFulfillmentType,
              onFulfillmentTypeChanged: (type) {
                setState(() {
                  _activeFulfillmentType = type;
                });
                widget.onFulfillmentTypeChanged(type);
              },
              addressController: widget.addressController,
            ),

            TextField(
              controller: widget.noteController,
              decoration: InputDecoration(
                hintText: l10n.addNote,
                prefixIcon: const Icon(Icons.note_alt_outlined),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
                fillColor: Colors.grey[50],
              ),
            ),
            const SizedBox(height: 16),

            // Checkout Button & Price Summary
            CartCheckoutButton(
              totalAmount: shopTotal,
              isHomeDelivery: isHomeDelivery,
              isPlacingOrder: widget.isPlacingOrder,
              onPressed: () async {
                Navigator.pop(context);
                await widget.onPlaceOrder();
              },
            ),
          ],
        ),
      ),
    );
  }
}
