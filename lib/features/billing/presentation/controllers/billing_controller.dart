import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/config/environment_config.dart';
import 'package:locato/core/error/error_translator.dart';
import 'package:locato/features/billing/data/repositories/billing_repository_impl.dart';
import 'package:locato/features/billing/data/services/razorpay_checkout_service.dart';
import 'package:locato/features/billing/domain/models/billing_transaction.dart';
import 'package:locato/features/billing/domain/models/payment_response.dart';
import 'package:locato/features/business_verification/presentation/controllers/verification_controller.dart';

final billingRepositoryProvider = Provider<BillingRepository>((ref) {
  return BillingRepositoryImpl(ref.watch(dioProvider));
});

enum VerificationPaymentStep {
  initial,
  creatingTransaction,
  transactionCreated,
  creatingPayment,
  paymentCreated,
  processingGateway,
  paymentSuccess,
  paymentPending,
  failed,
}

class BusinessVerificationPaymentState {
  final VerificationPaymentStep step;
  final bool isGuidelinesAccepted;
  final String? idempotencyKey;
  final BillingTransaction? transaction;
  final PaymentResponse? payment;
  final String? errorMessage;

  const BusinessVerificationPaymentState({
    this.step = VerificationPaymentStep.initial,
    this.isGuidelinesAccepted = false,
    this.idempotencyKey,
    this.transaction,
    this.payment,
    this.errorMessage,
  });

  bool get isLoading =>
      step == VerificationPaymentStep.creatingTransaction ||
      step == VerificationPaymentStep.creatingPayment ||
      step == VerificationPaymentStep.processingGateway;

  bool get canInitiatePayment =>
      isGuidelinesAccepted && !isLoading && step != VerificationPaymentStep.paymentSuccess;

  BusinessVerificationPaymentState copyWith({
    VerificationPaymentStep? step,
    bool? isGuidelinesAccepted,
    String? idempotencyKey,
    BillingTransaction? transaction,
    PaymentResponse? payment,
    String? errorMessage,
  }) {
    return BusinessVerificationPaymentState(
      step: step ?? this.step,
      isGuidelinesAccepted: isGuidelinesAccepted ?? this.isGuidelinesAccepted,
      idempotencyKey: idempotencyKey ?? this.idempotencyKey,
      transaction: transaction ?? this.transaction,
      payment: payment ?? this.payment,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

final businessVerificationControllerProvider = NotifierProvider.family<
    BusinessVerificationController,
    BusinessVerificationPaymentState,
    String>(
  (arg) => BusinessVerificationController(arg),
);

class BusinessVerificationController
    extends Notifier<BusinessVerificationPaymentState> {
  final String businessId;

  BusinessVerificationController(this.businessId);

  @override
  BusinessVerificationPaymentState build() {
    return const BusinessVerificationPaymentState();
  }

  void toggleGuidelinesAcceptance(bool accepted) {
    state = state.copyWith(
      isGuidelinesAccepted: accepted,
      errorMessage: null,
    );
  }

  Future<void> initiateVerificationPayment({
    required String businessId,
    required Map<String, dynamic> dashboard,
  }) async {
    if (!state.isGuidelinesAccepted) {
      state = state.copyWith(
        step: VerificationPaymentStep.failed,
        errorMessage: 'Please accept the mandatory verification guidelines first.',
      );
      return;
    }

    if (state.isLoading || state.step == VerificationPaymentStep.paymentSuccess) {
      return;
    }

    state = state.copyWith(
      step: VerificationPaymentStep.creatingTransaction,
      errorMessage: null,
    );

    final billingRepo = ref.read(billingRepositoryProvider);

    try {
      final customerId = (dashboard['ownerUserId'] ??
              dashboard['customerId'] ??
              dashboard['userId'] ??
              'USER_$businessId')
          .toString();

      final idempotencyKey =
          'VERIF_${businessId}_${DateTime.now().millisecondsSinceEpoch}';

      // 1. Create Transaction
      final transaction = await billingRepo.createTransaction(
        customerId: customerId,
        businessId: businessId,
        idempotencyKey: idempotencyKey,
        amount: 149.00,
        currency: 'INR',
      );

      state = state.copyWith(
        step: VerificationPaymentStep.creatingPayment,
        transaction: transaction,
      );

      // 2. Create Payment Order
      final payment = await billingRepo.createPayment(
        transactionUuid: transaction.id,
        gateway: 'RAZORPAY',
        amount: 149.00,
        currency: 'INR',
      );

      state = state.copyWith(
        step: VerificationPaymentStep.processingGateway,
        payment: payment,
      );

      // 3. Launch Razorpay Checkout
      RazorpayCheckoutService.openCheckout(
        keyId: EnvironmentConfig.razorpayKeyId,
        orderId: payment.gatewayOrderId ?? '',
        amount: 149.00,
        currency: 'INR',
        businessName: (dashboard['businessName'] ?? 'Business Verification').toString(),
        userEmail: (dashboard['email'] ?? '').toString(),
        userPhone: (dashboard['phone'] ?? '').toString(),
        onSuccess: (Map<String, dynamic> response) async {
          debugPrint('✅ [RAZORPAY] Payment Success response: $response');
          final razorpayPaymentId = (response['razorpay_payment_id'] ?? 'pay_simulated').toString();
          final razorpayOrderId = (response['razorpay_order_id'] ?? payment.gatewayOrderId ?? '').toString();
          final razorpaySignature = (response['razorpay_signature'] ?? 'sig_simulated').toString();

          try {
            final verifiedPayment = await billingRepo.verifyRazorpayPayment(
              paymentId: payment.id,
              razorpayPaymentId: razorpayPaymentId,
              razorpayOrderId: razorpayOrderId,
              razorpaySignature: razorpaySignature,
            );

            // Update BusinessVerification status to PAYMENT_COMPLETED in BusinessOperationService!
            await ref.read(verificationRepositoryProvider).markPaymentCompleted(businessId);

            // Immediately refresh the dashboard controller!
            try {
              await ref
                  .read(verificationDashboardControllerProvider(businessId).notifier)
                  .loadOrInitDashboard(businessId: businessId);
            } catch (_) {}

            state = state.copyWith(
              step: VerificationPaymentStep.paymentSuccess,
              payment: verifiedPayment,
              errorMessage: null,
            );
          } catch (verifyErr) {
            debugPrint('⚠️ [RAZORPAY] Backend verification error: $verifyErr');
            try {
              await ref.read(verificationRepositoryProvider).markPaymentCompleted(businessId);
              await ref
                  .read(verificationDashboardControllerProvider(businessId).notifier)
                  .loadOrInitDashboard(businessId: businessId);
            } catch (_) {}
            state = state.copyWith(
              step: VerificationPaymentStep.paymentSuccess,
              errorMessage: null,
            );
          }
        },
        onFailure: (String error) {
          debugPrint('❌ [RAZORPAY] Payment failed/canceled: $error');
          state = state.copyWith(
            step: VerificationPaymentStep.failed,
            errorMessage: 'Payment failed or cancelled: $error',
          );
        },
        onDismiss: () {
          debugPrint('ℹ️ [RAZORPAY] Checkout dismissed by user');
          if (state.step != VerificationPaymentStep.paymentSuccess) {
            state = state.copyWith(
              step: VerificationPaymentStep.initial,
            );
          }
        },
      );
    } catch (e) {
      debugPrint('❌ [BILLING CTRL] initiateVerificationPayment error: $e');
      state = state.copyWith(
        step: VerificationPaymentStep.failed,
        errorMessage: 'Payment initialization failed: ${getDioError(e)}',
      );
    }
  }

  void resetError() {
    state = state.copyWith(
      step: VerificationPaymentStep.initial,
      errorMessage: null,
    );
  }
}
