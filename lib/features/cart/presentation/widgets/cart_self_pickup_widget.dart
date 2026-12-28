import 'package:flutter/material.dart';

class CartSelfPickupWidget extends StatelessWidget {
  const CartSelfPickupWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.amber.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.amber.shade300),
      ),
      child: const Row(
        children: [
          Icon(Icons.storefront, color: Colors.amber),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Self-Pickup Selected: Visit store directly to collect your order. No delivery fee! 🏪',
              style: TextStyle(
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
