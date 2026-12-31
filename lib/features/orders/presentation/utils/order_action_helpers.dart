import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/features/orders/domain/entities/order.dart';
import 'package:locato/features/orders/presentation/controllers/order_controller.dart';
import 'package:locato/features/chat/presentation/controllers/chat_provider.dart';

class OrderActionHelpers {
  static Future<void> openTrackingUrl(BuildContext context, Order order) async {
    final messenger = ScaffoldMessenger.of(context);
    final trackingUrl = order.dispatchApiUrl;

    if (trackingUrl != null && trackingUrl.trim().isNotEmpty) {
      final uri = Uri.tryParse(trackingUrl.trim());
      if (uri != null) {
        try {
          final launched =
              await launchUrl(uri, mode: LaunchMode.externalApplication);
          if (launched) return;
        } catch (e) {
          debugPrint('⚠️ [ORDERS] Failed to launch tracking URL: $e');
        }
      }
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(context.l10n.couldNotOpenTrackingUrl(trackingUrl))),
        );
      }
    } else {
      messenger.showSnackBar(
        SnackBar(
          content: Text(context.l10n.liveTrackingUnavailable),
        ),
      );
    }
  }

  static void navigateToChat(BuildContext context, WidgetRef ref, String id,
      String name, Order order) {
    final l10n = context.l10n;
    final targetId = (name == l10n.shop) ? (order.sellerUserId ?? id) : id;
    final isShop = (name == l10n.shop);

    ref.read(chatNavigationProvider).navigateToChat(
          context: context,
          shopId: isShop
              ? order.shopId
              : '', // We don't necessarily have shopId for the customer
          sellerUserId: targetId,
          displayName: isShop ? l10n.seller : l10n.customer,
          displayImage: '',
          prefilledItem: order.toJson(),
        );
  }

  static void showCancelCourierDialog(
      BuildContext context, WidgetRef ref, Order order) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.warning_amber_rounded, color: Colors.red),
            const SizedBox(width: 8),
            Text(context.l10n.cancelCourierTitle),
          ],
        ),
        content: const Text(
          'Are you sure you want to cancel the courier booking for this order?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(context.l10n.noKeepBooking),
          ),
          ElevatedButton.icon(
            onPressed: () async {
              Navigator.pop(ctx);
              try {
                final actionProvider = ref.read(orderActionProvider);
                await actionProvider.cancelOrder(order.orderId, order.shopId);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(context.l10n.courierBookingCancelled),
                      backgroundColor: Colors.orange,
                    ),
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                        content: Text(
                            context.l10n.failedToCancelCourier(e.toString()))),
                  );
                }
              }
            },
            icon: const Icon(Icons.cancel, size: 16),
            label: Text(context.l10n.yesCancelCourier),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
