import 'package:flutter/material.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/features/orders/domain/entities/order.dart';
import 'package:locato/features/orders/presentation/utils/order_action_helpers.dart';

class TrackDeliveryButton extends StatelessWidget {
  final Order order;
  const TrackDeliveryButton({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final fulfillment = order.fulfillmentType.toUpperCase();
    final isSelfPickup = fulfillment == 'SELF_PICKUP' ||
        fulfillment == 'PICKUP' ||
        fulfillment == 'STORE_PICKUP' ||
        order.deliveryAddress == 'SELF_PICKUP_STORE';
    final isHomeDelivery = !isSelfPickup;

    if (!isHomeDelivery ||
        (order.trackingId == null &&
            order.status != 'OUT_FOR_DELIVERY' &&
            order.status != 'DISPATCHED' &&
            order.status != 'DELIVERED')) {
      return const SizedBox.shrink();
    }

    final hasTrackingUrl =
        order.dispatchApiUrl != null && order.dispatchApiUrl!.trim().isNotEmpty;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: SizedBox(
        width: double.infinity,
        child: hasTrackingUrl
            ? ElevatedButton.icon(
                onPressed: () =>
                    OrderActionHelpers.openTrackingUrl(context, order),
                icon: const Icon(Icons.directions_bike, size: 16),
                label: const Text('Live Track Delivery 🛵',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade800,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(0, 42),
                  elevation: 0,
                ),
              )
            : ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(context.l10n.courierBookingInProgress),
                    ),
                  );
                },
                icon: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.white),
                    ),
                    SizedBox(width: 8),
                    Text('Booking Courier... ⏳',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
                label: const SizedBox.shrink(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber.shade900,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(0, 42),
                  elevation: 0,
                ),
              ),
      ),
    );
  }
}
