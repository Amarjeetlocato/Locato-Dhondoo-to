import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/features/orders/domain/entities/order.dart';
import 'package:locato/features/orders/presentation/controllers/order_controller.dart';
import 'package:locato/features/orders/presentation/utils/order_action_helpers.dart';
import 'package:locato/features/receipt/order_receipt_dialog.dart';
import 'package:locato/features/orders/presentation/pages/live_delivery_tracking_modal.dart';

class ShopkeeperOrderActions extends ConsumerWidget {
  final Order order;

  const ShopkeeperOrderActions({super.key, required this.order});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final fulfillment = order.fulfillmentType.toUpperCase();
    final isSelfPickup = fulfillment == 'SELF_PICKUP' ||
        fulfillment == 'PICKUP' ||
        fulfillment == 'STORE_PICKUP' ||
        order.deliveryAddress == 'SELF_PICKUP_STORE';
    final isHomeDelivery = !isSelfPickup;
    final hasTrackingUrl =
        order.dispatchApiUrl != null && order.dispatchApiUrl!.trim().isNotEmpty;

    return Column(
      children: [
        // 1. Progressive Status Buttons
        if (order.status == 'REQUESTED')
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => ref
                      .read(shopOrdersProvider.notifier)
                      .updateOrderStatus(order.orderId, 'ACCEPTED'),
                  icon: const Icon(Icons.check_circle_outline, size: 16),
                  label: const Text('Accept Order 🟢',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.shade700,
                      foregroundColor: Colors.white,
                      elevation: 0),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => ref
                      .read(shopOrdersProvider.notifier)
                      .updateOrderStatus(order.orderId, 'REJECTED'),
                  icon: const Icon(Icons.cancel_outlined, size: 16),
                  label: const Text('Reject Order 🔴',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade600,
                      foregroundColor: Colors.white,
                      elevation: 0),
                ),
              ),
            ],
          )
        else if (order.status == 'ACCEPTED')
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => ref
                      .read(shopOrdersProvider.notifier)
                      .updateOrderStatus(order.orderId, 'PREPARING'),
                  icon: const Icon(Icons.payment_rounded, size: 16),
                  label: const Text('Confirm Payment 🟢',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.shade700,
                      foregroundColor: Colors.white,
                      elevation: 0),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => ref
                      .read(shopOrdersProvider.notifier)
                      .updateOrderStatus(order.orderId, 'CANCELLED'),
                  icon: const Icon(Icons.close_rounded, size: 16),
                  label: const Text('Cancel Order 🔴',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade600,
                      foregroundColor: Colors.white,
                      elevation: 0),
                ),
              ),
            ],
          )
        else if (order.status == 'PREPARING' ||
            order.status == 'PAYMENT_CONFIRMED')
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => ref
                      .read(shopOrdersProvider.notifier)
                      .updateOrderStatus(order.orderId, 'READY'),
                  icon: const Icon(Icons.soup_kitchen_rounded, size: 16),
                  label: const Text('Mark Ready 🟢',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.shade700,
                      foregroundColor: Colors.white,
                      elevation: 0),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => ref
                      .read(shopOrdersProvider.notifier)
                      .updateOrderStatus(order.orderId, 'CANCELLED'),
                  icon: const Icon(Icons.close_rounded, size: 16),
                  label: const Text('Cancel Order 🔴',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade600,
                      foregroundColor: Colors.white,
                      elevation: 0),
                ),
              ),
            ],
          )
        else if (order.status == 'READY' ||
            order.status == 'OUT_FOR_DELIVERY' ||
            order.status == 'DISPATCHED') ...[
          if (!isHomeDelivery)
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => ref
                        .read(shopOrdersProvider.notifier)
                        .updateOrderStatus(order.orderId, 'DELIVERED'),
                    icon: const Icon(Icons.done_all, size: 16),
                    label: const Text('Handed Over 🟢',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green.shade700,
                        foregroundColor: Colors.white,
                        elevation: 0),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => ref
                        .read(shopOrdersProvider.notifier)
                        .updateOrderStatus(order.orderId, 'CANCELLED'),
                    icon: const Icon(Icons.close_rounded, size: 16),
                    label: const Text('Cancel Order 🔴',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red.shade600,
                        foregroundColor: Colors.white,
                        elevation: 0),
                  ),
                ),
              ],
            )
          else ...[
            if (order.status == 'READY')
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        ParcelDispatchModal.show(
                          context,
                          orderId: order.orderId,
                          businessId: order.shopId,
                          deliveryAddress: order.deliveryAddress,
                          customerLat: order.customerLat,
                          customerLng: order.customerLng,
                          customerPhone: order.customerPhone,
                          onDispatched: () => ref
                              .read(shopOrdersProvider.notifier)
                              .fetchOrders(),
                        );
                      },
                      icon: const Icon(Icons.directions_car, size: 16),
                      label: const Text('Dispatch / Courier 🟢',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 12)),
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                          elevation: 0),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => ref
                          .read(shopOrdersProvider.notifier)
                          .updateOrderStatus(order.orderId, 'CANCELLED'),
                      icon: const Icon(Icons.close_rounded, size: 16),
                      label: const Text('Cancel Order 🔴',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 12)),
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red.shade600,
                          foregroundColor: Colors.white,
                          elevation: 0),
                    ),
                  ),
                ],
              )
            else if (order.status == 'OUT_FOR_DELIVERY' ||
                order.status == 'DISPATCHED') ...[
              if (hasTrackingUrl)
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () =>
                            OrderActionHelpers.openTrackingUrl(context, order),
                        icon: const Icon(Icons.directions_bike, size: 16),
                        label: const Text('Track Order 🛵',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue.shade800,
                            foregroundColor: Colors.white,
                            elevation: 0),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () =>
                            OrderActionHelpers.showCancelCourierDialog(
                                context, ref, order),
                        icon: const Icon(Icons.cancel, size: 16),
                        label: const Text('Cancel Courier 🔴',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 12)),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.red,
                          side: const BorderSide(color: Colors.red),
                          minimumSize: const Size(0, 40),
                        ),
                      ),
                    ),
                  ],
                )
              else
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                  context.l10n.courierBookingInProgress),
                            ),
                          );
                        },
                        icon: const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: Colors.white),
                        ),
                        label: const Text('Booking Courier... ⏳',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 12)),
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.amber.shade900,
                            foregroundColor: Colors.white,
                            elevation: 0),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () =>
                            OrderActionHelpers.showCancelCourierDialog(
                                context, ref, order),
                        icon: const Icon(Icons.cancel, size: 16),
                        label: const Text('Cancel Courier 🔴',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 12)),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.red,
                          side: const BorderSide(color: Colors.red),
                          minimumSize: const Size(0, 40),
                        ),
                      ),
                    ),
                  ],
                ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => ref
                          .read(shopOrdersProvider.notifier)
                          .updateOrderStatus(order.orderId, 'DELIVERED'),
                      icon: const Icon(Icons.done_all, size: 16),
                      label: const Text('Mark Delivered 🟢',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green.shade700,
                          foregroundColor: Colors.white,
                          elevation: 0),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => ref
                          .read(shopOrdersProvider.notifier)
                          .updateOrderStatus(order.orderId, 'CANCELLED'),
                      icon: const Icon(Icons.close_rounded, size: 16),
                      label: const Text('Cancel Order 🔴',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red.shade600,
                          foregroundColor: Colors.white,
                          elevation: 0),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ],

        const SizedBox(height: 8),

        // 2. Receipt Action Button
        if (order.status != 'CANCELLED' && order.status != 'REJECTED') ...[
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                OrderReceiptDialog.show(
                  context,
                  order: order,
                  isOwner: true,
                  onReceiptSaved: () =>
                      ref.read(shopOrdersProvider.notifier).fetchOrders(),
                );
              },
              icon: const Icon(Icons.receipt_long, size: 16),
              label: const Text('Create / Edit Receipt 📄',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade900,
                foregroundColor: Colors.white,
                minimumSize: const Size(0, 42),
                elevation: 0,
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],

        // 3. Chat Action Button
        OutlinedButton.icon(
          onPressed: () => OrderActionHelpers.navigateToChat(
              context, ref, order.customerId, l10n.customer, order),
          icon: Icon(Icons.chat_bubble_outline,
              size: 16, color: theme.colorScheme.onSurface),
          label: Text(l10n.chat,
              style: TextStyle(color: theme.colorScheme.onSurface)),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(double.infinity, 44),
            side: BorderSide(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.1)),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
      ],
    );
  }
}
