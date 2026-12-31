import 'package:flutter/material.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/features/orders/domain/entities/order.dart';

class ReceiptItemsTable extends StatelessWidget {
  final Order order;
  final String Function(double) formatNumber;

  const ReceiptItemsTable({
    super.key,
    required this.order,
    required this.formatNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Items Table Header
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          decoration: const BoxDecoration(
            border: Border(
              bottom: BorderSide(color: Colors.black, width: 1.5),
              top: BorderSide(color: Colors.black, width: 1.5),
            ),
          ),
          child: Row(
            children: [
              const Expanded(
                flex: 4,
                child: Text('ITEM / PARTICULAR',
                    style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.black)),
              ),
              SizedBox(
                width: 32,
                child: Text(context.l10n.qtyHeader.toUpperCase(),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.black)),
              ),
              SizedBox(
                width: 55,
                child: Text(context.l10n.priceHeader.toUpperCase(),
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.black)),
              ),
              SizedBox(
                width: 65,
                child: Text(context.l10n.totalHeader.toUpperCase(),
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.black)),
              ),
            ],
          ),
        ),

        // Items Table List Rows
        ...order.items.map((item) {
          final priceVal = item.price;
          final totalVal = item.totalPrice;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.black12)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 4,
                  child: Text(
                    item.productName.isNotEmpty ? item.productName : 'Item',
                    style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.black),
                  ),
                ),
                SizedBox(
                  width: 32,
                  child: Text(
                    '${item.quantity}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.black),
                  ),
                ),
                SizedBox(
                  width: 55,
                  child: Text(
                    '₹${formatNumber(priceVal)}',
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.black),
                  ),
                ),
                SizedBox(
                  width: 65,
                  child: Text(
                    '₹${formatNumber(totalVal)}',
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.black),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}
