import 'package:flutter/material.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

class CartSelfPickupWidget extends StatelessWidget {
  const CartSelfPickupWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.amber.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.amber.shade300),
      ),
      child: Row(
        children: [
          const Icon(Icons.storefront, color: Colors.amber),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              l10n.selfPickupSelectedSub,
              style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}
