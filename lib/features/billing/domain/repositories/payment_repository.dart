import 'package:locato/features/billing/domain/models/payment_response.dart';

/// 📜 Dedicated Payment Repository Contract
/// Maps strictly to Backend PaymentController (/api/billing/payments):
/// 1. POST /api/billing/payments (Creates Razorpay Order)
/// 2. PUT /api/billing/payments/{paymentId}/success (Verifies Razorpay HMAC signature)
abstract class PaymentRepository {
  /// POST /api/billing/payments (Generates Razorpay Order ID order_xxx)
  Future<PaymentResponse> createPayment({
    required String customerId,
    required String planType,
    String gateway = 'RAZORPAY',
    String currency = 'INR',
  });

  /// PUT /api/billing/payments/{paymentId}/success (Verifies Razorpay HMAC signature)
  Future<PaymentResponse> verifyRazorpayPayment({
    required String paymentId,
    required String razorpayPaymentId,
    required String razorpaySignature,
  });
}
