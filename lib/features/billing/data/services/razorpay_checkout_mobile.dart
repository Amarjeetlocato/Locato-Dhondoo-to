import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

Razorpay? _activeRazorpay;

void _cleanup() {
  try {
    _activeRazorpay?.clear();
  } catch (_) {}
  _activeRazorpay = null;
}

void openPlatformRazorpayCheckout({
  required String keyId,
  required String orderId,
  required double amount,
  required String currency,
  required String businessName,
  required String userEmail,
  required String userPhone,
  required void Function(Map<String, dynamic> response) onSuccess,
  required void Function(String error) onFailure,
  required void Function() onDismiss,
}) {
  if (!Platform.isAndroid && !Platform.isIOS) {
    onFailure('Razorpay checkout is supported on Android, iOS, and Web.');
    return;
  }

  if (keyId.isEmpty) {
    onFailure('Razorpay key is not configured for this build.');
    return;
  }

  _cleanup();
  final razorpay = Razorpay();
  _activeRazorpay = razorpay;

  razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS,
      (PaymentSuccessResponse response) {
    _cleanup();
    onSuccess({
      'razorpay_payment_id': response.paymentId ?? '',
      'razorpay_order_id': response.orderId ?? orderId,
      'razorpay_signature': response.signature ?? '',
    });
  });

  razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, (PaymentFailureResponse response) {
    _cleanup();
    if (response.code == Razorpay.PAYMENT_CANCELLED) {
      onDismiss();
      return;
    }
    final msg =
        (response.message != null && response.message!.trim().isNotEmpty)
            ? response.message!.trim()
            : 'Razorpay payment failed (code: ${response.code})';
    onFailure(msg);
  });

  razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET,
      (ExternalWalletResponse response) {
    debugPrint(
        'ℹ️ [RAZORPAY] External wallet selected: ${response.walletName}');
  });

  final amountInPaise = (amount * 100).round();
  final isMockOrder = orderId.startsWith('order_rzp_mock_');

  final options = <String, dynamic>{
    'key': keyId,
    'amount': amountInPaise,
    'currency': currency.isNotEmpty ? currency : 'INR',
    'name': 'Dhondoo To',
    'description':
        '${businessName.isNotEmpty ? businessName : 'Payment'} (₹${amount.toStringAsFixed(0)})',
    if (orderId.isNotEmpty && !isMockOrder) 'order_id': orderId,
    'prefill': {
      'name': businessName,
      if (userEmail.isNotEmpty) 'email': userEmail,
      if (userPhone.isNotEmpty) 'contact': userPhone,
    },
    'theme': {
      'color': '#1A237E',
    },
  };

  try {
    razorpay.open(options);
  } catch (e) {
    _cleanup();
    onFailure('Failed to open Razorpay checkout: $e');
  }
}
