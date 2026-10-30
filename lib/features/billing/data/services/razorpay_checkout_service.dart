import 'package:flutter/foundation.dart';

import 'razorpay_checkout_stub.dart'
    if (dart.library.html) 'razorpay_checkout_web.dart';

class RazorpayCheckoutService {
  static void openCheckout({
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
    if (kIsWeb) {
      openWebRazorpayCheckout(
        keyId: keyId,
        orderId: orderId,
        amount: amount,
        currency: currency,
        businessName: businessName,
        userEmail: userEmail,
        userPhone: userPhone,
        onSuccess: onSuccess,
        onFailure: onFailure,
        onDismiss: onDismiss,
      );
    } else {
      openWebRazorpayCheckout(
        keyId: keyId,
        orderId: orderId,
        amount: amount,
        currency: currency,
        businessName: businessName,
        userEmail: userEmail,
        userPhone: userPhone,
        onSuccess: onSuccess,
        onFailure: onFailure,
        onDismiss: onDismiss,
      );
    }
  }
}
