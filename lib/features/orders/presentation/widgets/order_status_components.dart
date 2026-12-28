import 'package:flutter/material.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

Widget buildOrderStatusChip(BuildContext context, String status) {
  final l10n = context.l10n;
  Color color;
  IconData icon;
  String label;
  switch (status.toUpperCase()) {
    case 'REQUESTED':
      color = Colors.orange;
      icon = Icons.pending_actions;
      label = l10n.orderRequested;
      break;
    case 'ACCEPTED':
      color = Colors.blue;
      icon = Icons.check_circle_outline;
      label = l10n.orderAccepted;
      break;
    case 'PAYMENT_CONFIRMED':
      color = Colors.teal;
      icon = Icons.verified_outlined;
      label = 'Payment Confirmed';
      break;
    case 'PREPARING':
      color = Colors.amber;
      icon = Icons.restaurant;
      label = l10n.orderPreparing;
      break;
    case 'READY':
      color = Colors.cyan;
      icon = Icons.shopping_bag_outlined;
      label = l10n.orderReady;
      break;
    case 'DISPATCHED':
      color = Colors.indigo;
      icon = Icons.local_shipping_outlined;
      label = 'Dispatched';
      break;
    case 'OUT_FOR_DELIVERY':
      color = Colors.blue.shade700;
      icon = Icons.delivery_dining;
      label = 'Out for Delivery';
      break;
    case 'DELIVERED':
    case 'COMPLETED':
      color = Colors.green;
      icon = Icons.done_all;
      label = l10n.orderDelivered;
      break;
    case 'CANCELLED':
    case 'REJECTED':
      color = Colors.red;
      icon = Icons.cancel;
      label = status.toUpperCase() == 'CANCELLED'
          ? l10n.orderCancelled
          : l10n.orderRejected;
      break;
    default:
      color = Colors.grey;
      icon = Icons.info_outline;
      label = status.toUpperCase();
  }

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: color.withValues(alpha: 0.5)),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: color),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(
              color: color, fontSize: 10, fontWeight: FontWeight.bold),
        ),
      ],
    ),
  );
}

class OrderProgressStepper extends StatelessWidget {
  final String status;

  const OrderProgressStepper({super.key, required this.status});

  int _getStepIndex(String s) {
    switch (s.toUpperCase()) {
      case 'REQUESTED':
        return 0;
      case 'ACCEPTED':
        return 1;
      case 'PAYMENT_CONFIRMED':
      case 'PREPARING':
        return 2;
      case 'READY':
      case 'DISPATCHED':
      case 'OUT_FOR_DELIVERY':
        return 3;
      case 'DELIVERED':
      case 'COMPLETED':
        return 4;
      case 'CANCELLED':
      case 'REJECTED':
      default:
        return -1;
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentStep = _getStepIndex(status);

    if (currentStep == -1) {
      final isCancelled = status.toUpperCase() == 'CANCELLED';
      return Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.red.shade50,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.red.shade200),
        ),
        child: Row(
          children: [
            const Icon(Icons.cancel_rounded, color: Colors.red, size: 18),
            const SizedBox(width: 8),
            Text(
              isCancelled ? 'Order Cancelled' : 'Order Rejected by Shop',
              style: const TextStyle(
                  fontWeight: FontWeight.bold, color: Colors.red, fontSize: 12),
            ),
          ],
        ),
      );
    }

    final steps = [
      {'title': 'Placed', 'icon': Icons.shopping_cart_outlined},
      {'title': 'Accepted', 'icon': Icons.check_circle_outline},
      {'title': 'Preparing', 'icon': Icons.soup_kitchen_rounded},
      {'title': 'On Way', 'icon': Icons.directions_bike_rounded},
      {'title': 'Delivered', 'icon': Icons.task_alt_rounded},
    ];

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(steps.length, (index) {
          final isCompleted = index <= currentStep;
          final isCurrent = index == currentStep;
          final color = isCompleted
              ? (isCurrent ? Colors.green.shade700 : Colors.green)
              : Colors.grey.shade400;

          return Expanded(
            child: Column(
              children: [
                Row(
                  children: [
                    if (index > 0)
                      Expanded(
                        child: Container(
                          height: 2.5,
                          color: index <= currentStep
                              ? Colors.green
                              : Colors.grey.shade300,
                        ),
                      ),
                    Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: isCompleted
                            ? color.withValues(alpha: 0.15)
                            : Colors.grey.shade200,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: color,
                          width: isCurrent ? 2 : 1,
                        ),
                      ),
                      child: Icon(
                        steps[index]['icon'] as IconData,
                        size: 13,
                        color: color,
                      ),
                    ),
                    if (index < steps.length - 1)
                      Expanded(
                        child: Container(
                          height: 2.5,
                          color: index < currentStep
                              ? Colors.green
                              : Colors.grey.shade300,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  steps[index]['title'] as String,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 9.5,
                    fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                    color: isCompleted ? Colors.black87 : Colors.grey,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
