void openWebRazorpayCheckout({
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
  onFailure('Razorpay web checkout is available on Web platform.');
}
