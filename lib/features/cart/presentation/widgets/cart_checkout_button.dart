import 'package:flutter/material.dart';
import 'package:locato/core/utils/auto_semantics.dart';
import 'package:locato/l10n/app_localizations.dart';

class CartCheckoutButton extends StatelessWidget {
  final double totalAmount;
  final bool isHomeDelivery;
  final bool isPlacingOrder;
  final VoidCallback onPressed;

  const CartCheckoutButton({
    super.key,
    required this.totalAmount,
    required this.isHomeDelivery,
    required this.isPlacingOrder,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              isHomeDelivery ? 'Items Total' : l10n.totalAmount,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            Text(
              '₹${totalAmount.toStringAsFixed(2)}',
              style: const TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold, color: Colors.red),
            ),
          ],
        ),
        const SizedBox(height: 16),
        AutoSemantics(
          label: 'place_order_button',
          isButton: true,
          child: ElevatedButton(
            onPressed: isPlacingOrder ? null : onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 54),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
            child: isPlacingOrder
                ? const CircularProgressIndicator(color: Colors.white)
                : Text(
                    isHomeDelivery
                        ? 'CONFIRM & PLACE ORDER 🚗💨'
                        : 'PLACE PICKUP ORDER 🏪',
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.bold),
                  ),
          ),
        ),
      ],
    );
  }
}
