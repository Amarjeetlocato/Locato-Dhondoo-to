import 'package:flutter/material.dart';
import 'package:locato/features/orders/domain/entities/order.dart';
import 'package:locato/features/receipt/order_receipt_dialog.dart';

class DownloadReceiptButton extends StatelessWidget {
  final Order order;
  const DownloadReceiptButton({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    if (order.status == 'REQUESTED' ||
        order.status == 'CANCELLED' ||
        order.status == 'REJECTED') {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          onPressed: () {
            OrderReceiptDialog.show(
              context,
              order: order,
              isOwner: false,
            );
          },
          icon: const Icon(Icons.receipt, size: 16),
          label: const Text('View / Download Receipt 📄',
              style: TextStyle(fontWeight: FontWeight.bold)),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black87,
            foregroundColor: Colors.white,
            minimumSize: const Size(0, 42),
            elevation: 0,
          ),
        ),
      ),
    );
  }
}
