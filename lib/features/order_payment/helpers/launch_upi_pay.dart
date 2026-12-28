import 'package:flutter/material.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:url_launcher/url_launcher.dart';

class LaunchUpiPayHelper {
  static Future<void> launch({
    required BuildContext context,
    required String targetUpi,
    required String shopName,
    required String orderId,
    required double amount,
  }) async {
    final upi = targetUpi.trim();
    if (upi.isEmpty) return;

    final Uri upiUri;
    if (upi.toLowerCase().startsWith('upi://')) {
      var uriStr = upi;
      final amountStr = amount.toStringAsFixed(2);
      if (!uriStr.contains('&am=') && !uriStr.contains('?am=')) {
        uriStr += (uriStr.contains('?') ? '&' : '?') + 'am=$amountStr&cu=INR';
      }
      upiUri = Uri.parse(uriStr);
    } else {
      final amountStr = amount.toStringAsFixed(2);
      final cleanShopName =
          shopName.replaceAll(RegExp(r'[^a-zA-Z0-9 ]'), '');
      final shortOrderId = orderId.length > 6
          ? orderId.substring(orderId.length - 6)
          : orderId;

      final upiUriString =
          'upi://pay?pa=$upi&pn=${Uri.encodeComponent(cleanShopName)}&am=$amountStr&cu=INR&tn=${Uri.encodeComponent('Order_$shortOrderId')}';
      upiUri = Uri.parse(upiUriString);
    }

    try {
      final launched =
          await launchUrl(upiUri, mode: LaunchMode.externalApplication);
      if (!launched && context.mounted) {
        await launchUrl(upiUri);
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content:
                Text(context.l10n.couldNotOpenPaymentAppError(e.toString())),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }
  }
}
