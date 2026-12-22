import 'package:locato/features/billing/domain/models/billing_transaction.dart';
import 'package:locato/features/billing/domain/models/payment_response.dart';
import 'package:locato/features/billing/domain/models/subscription_response.dart';
import 'package:locato/features/billing/domain/models/billing_plan.dart';

abstract class BillingRepository {
  Future<BillingTransaction> createTransaction({
    required String customerId,
    required String businessId,
    required String idempotencyKey,
    String purpose = 'VERIFICATION_FEE',
    double amount = 149.00,
    String currency = 'INR',
    String? referenceType,
  });

  Future<PaymentResponse> createPayment({
    required String transactionUuid,
    required String gateway,
    double amount = 149.00,
    String currency = 'INR',
    String? paymentMethod,
  });

  Future<PaymentResponse> verifyRazorpayPayment({
    required String paymentId,
    required String razorpayPaymentId,
    required String razorpayOrderId,
    required String razorpaySignature,
  });

  Future<PaymentResponse> checkPaymentStatus(String paymentId);

  Future<BillingTransaction> checkTransactionStatus(String transactionId);

  Future<List<SubscriptionModel>> getSubscriptions(String customerId);

  Future<List<BillingPlanModel>> getBillingPlans();
}
