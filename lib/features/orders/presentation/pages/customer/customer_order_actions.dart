import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/features/orders/domain/entities/order.dart';
import 'package:locato/features/orders/presentation/controllers/order_controller.dart';
import 'package:locato/features/orders/presentation/utils/order_action_helpers.dart';

import 'pay_via_upi_button.dart';
import 'download_receipt_button.dart';
import 'track_delivery_button.dart';

class CustomerOrderActions extends ConsumerWidget {
  final Order order;

  const CustomerOrderActions({super.key, required this.order});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;

    return Column(
      children: [
        // 1. Pay Shop via UPI App
        PayViaUpiButton(order: order),

        // 2. Download / View Receipt Button
        DownloadReceiptButton(order: order),

        // 3. Live Tracking
        TrackDeliveryButton(order: order),

        // 4. Mark Delivered
        if (order.status == 'OUT_FOR_DELIVERY' ||
            order.status == 'DISPATCHED') ...[
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => ref
                  .read(customerOrdersProvider.notifier)
                  .updateOrderStatus(order.orderId, 'DELIVERED'),
              icon: const Icon(Icons.check_circle_outline, size: 16),
              label: const Text(
                  'Confirm Parcel Received / Mark Delivered ✅',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                minimumSize: const Size(0, 42),
                elevation: 0,
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],

        // 5. Cancel & Chat Row
        Row(
          children: [
            if (order.status == 'REQUESTED' || order.status == 'ACCEPTED')
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => ref
                      .read(customerOrdersProvider.notifier)
                      .cancelOrder(order.orderId, shopId: order.shopId),
                  icon: const Icon(Icons.cancel_outlined, size: 16),
                  label: Text(l10n.cancel),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red, width: 1),
                    minimumSize: const Size(0, 44),
                  ),
                ),
              ),
            if (order.status == 'REQUESTED' || order.status == 'ACCEPTED')
              const SizedBox(width: 8),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () => OrderActionHelpers.navigateToChat(
                    context, ref, order.shopId, l10n.shop, order),
                icon: const Icon(Icons.chat_bubble_outline, size: 16),
                label: Text(l10n.chat),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF075E54),
                  foregroundColor: Colors.white,
                  minimumSize: const Size(0, 44),
                  elevation: 0,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
