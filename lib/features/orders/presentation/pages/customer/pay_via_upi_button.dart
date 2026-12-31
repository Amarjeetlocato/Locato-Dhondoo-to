import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/utils/navigation_launcher.dart';
import 'package:locato/features/order_payment/presentation/controllers/order_payment_controller.dart';
import 'package:locato/features/orders/domain/entities/order.dart';

class PayViaUpiButton extends ConsumerWidget {
  final Order order;
  const PayViaUpiButton({super.key, required this.order});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (order.status == 'CANCELLED' || order.status == 'REJECTED') {
      return const SizedBox.shrink();
    }

    final targetBusinessId =
        order.businessId.isNotEmpty ? order.businessId : order.shopId;
    if (targetBusinessId.isEmpty || targetBusinessId == 'null') {
      return const SizedBox.shrink();
    }

    final paymentState =
        ref.watch(orderPaymentControllerProvider(targetBusinessId));
    final paymentDetails = paymentState.details;

    // Hide payment button completely if shopkeeper has not configured payment details
    if (paymentDetails == null || !paymentDetails.isConfigured) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          onPressed: () {
            NavigationLauncher.payOrderViaUpi(
              context,
              ref: ref,
              shopId: targetBusinessId,
              shopName: order.businessName ?? 'Shop',
              orderId: order.orderId,
              amount: order.grandTotal > 0 ? order.grandTotal : order.subtotal,
            );
          },
          icon: const Icon(Icons.flash_on_rounded, size: 18),
          label: const Text(
            'Pay Shop via UPI (GPay/PhonePe/Paytm) ⚡',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1B5E20),
            foregroundColor: Colors.white,
            minimumSize: const Size(0, 44),
            elevation: 0,
          ),
        ),
      ),
    );
  }
}
