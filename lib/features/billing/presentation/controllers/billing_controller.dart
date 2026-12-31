import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/config/environment_config.dart';
import 'package:locato/features/billing/data/repositories/billing_repository_impl.dart';
import 'package:locato/features/billing/data/repositories/payment_repository_impl.dart';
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
      isGuidelinesAccepted &&
      !isLoading &&
      step != VerificationPaymentStep.paymentSuccess;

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
    BusinessVerificationController, BusinessVerificationPaymentState, String>(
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
        errorMessage:
            'Please accept the mandatory verification guidelines first.',
      );
      return;
    }

    if (state.isLoading ||
        state.step == VerificationPaymentStep.paymentSuccess) {
      return;
    }

    state = state.copyWith(
      step: VerificationPaymentStep.creatingPayment,
      errorMessage: null,
    );

    final paymentRepo = ref.read(paymentRepositoryProvider);
    final verificationRepo = ref.read(verificationRepositoryProvider);

    try {
      // Pre-ensure BusinessVerification record exists in backend before creating payment order
      try {
        var verif = await verificationRepo.getVerification(businessId);
        if (verif == null) {
          final resolvedAppId = (dashboard['applicationId'] ??
                  dashboard['appId'] ??
                  dashboard['application_id'])
              ?.toString();
          if (resolvedAppId != null && resolvedAppId.isNotEmpty) {
            await verificationRepo.createVerification(
              businessId: businessId,
              applicationId: resolvedAppId,
            );
          }
        }
      } catch (verifErr) {
        debugPrint('⚠️ [BILLING CTRL] Pre-verification check note: $verifErr');
      }

      final customerId = (dashboard['ownerUserId'] ??
              dashboard['customerId'] ??
              dashboard['userId'] ??
              'USER_$businessId')
          .toString();

      const planType = 'VERIFICATION';

      // Create (or reuse CREATED) payment order directly via POST /api/billing/payments
      final payment = await paymentRepo.createPayment(
        customerId: customerId,
        planType: planType,
        gateway: 'RAZORPAY',
        currency: 'INR',
      );

      // If already paid, complete verification immediately
      if (payment.isConfirmedSuccess) {
        debugPrint(
            '✅ [BILLING CTRL] Payment order is already SUCCESS! Completing verification.');
        await ref
            .read(verificationRepositoryProvider)
            .markPaymentCompleted(businessId);
        try {
          await ref
              .read(
                  verificationDashboardControllerProvider(businessId).notifier)
              .loadOrInitDashboard(businessId: businessId);
        } catch (_) {}

        state = state.copyWith(
          step: VerificationPaymentStep.paymentSuccess,
          payment: payment,
          errorMessage: null,
        );
        return;
      }

      state = state.copyWith(
        step: VerificationPaymentStep.processingGateway,
        payment: payment,
      );

      // Launch Razorpay Checkout with server-enforced amount & order ID
      RazorpayCheckoutService.openCheckout(
        keyId: EnvironmentConfig.razorpayKeyId,
        orderId: payment.gatewayOrderId ?? '',
        amount: payment.amount,
        currency: payment.currency.isNotEmpty ? payment.currency : 'INR',
        businessName:
            (dashboard['businessName'] ?? 'Business Verification').toString(),
        userEmail: (dashboard['email'] ?? '').toString(),
        userPhone:
            (dashboard['mobileNumber'] ?? dashboard['phone'] ?? '').toString(),
        onSuccess: (Map<String, dynamic> response) async {
          debugPrint('✅ [RAZORPAY] Payment Success response: $response');
          final razorpayPaymentId =
              (response['razorpay_payment_id'] ?? '').toString();
          final razorpaySignature =
              (response['razorpay_signature'] ?? '').toString();

          try {
            final verifiedPayment = await paymentRepo.verifyRazorpayPayment(
              paymentId: payment.id,
              razorpayPaymentId: razorpayPaymentId,
              razorpaySignature: razorpaySignature,
            );

            // Update BusinessVerification status to PAYMENT_COMPLETED in BusinessOperationService
            final verifRepo = ref.read(verificationRepositoryProvider);
            var updatedVerif = await verifRepo.markPaymentCompleted(businessId);
            if (updatedVerif == null) {
              final resolvedAppId = (dashboard['applicationId'] ??
                      dashboard['appId'] ??
                      dashboard['application_id'])
                  ?.toString();
              if (resolvedAppId != null && resolvedAppId.isNotEmpty) {
                await verifRepo.createVerification(
                    businessId: businessId, applicationId: resolvedAppId);
                await verifRepo.markPaymentCompleted(businessId);
              }
            }

            try {
              await ref
                  .read(verificationDashboardControllerProvider(businessId)
                      .notifier)
                  .loadOrInitDashboard(businessId: businessId);
            } catch (_) {}

            state = state.copyWith(
              step: VerificationPaymentStep.paymentSuccess,
              payment: verifiedPayment,
              errorMessage: null,
            );
          } catch (verifyErr) {
            debugPrint('❌ [RAZORPAY] Backend verification failed: $verifyErr');
            state = state.copyWith(
              step: VerificationPaymentStep.failed,
              errorMessage:
                  'Payment verification failed: ${getDioError(verifyErr)}',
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

  Future<void> initiateSubscriptionPlanPayment({
    required String businessId,
    required Map<String, dynamic> dashboard,
    required double amount,
    required String planName,
    required String purpose,
  }) async {
    state = state.copyWith(
      step: VerificationPaymentStep.creatingPayment,
      errorMessage: null,
    );

    try {
      final paymentRepo = ref.read(paymentRepositoryProvider);
      final customerId = (dashboard['ownerUserId'] ??
              dashboard['customerId'] ??
              dashboard['userId'] ??
              'USER_$businessId')
          .toString();

      final p = purpose.toUpperCase();
      String planType = 'DAILY';
      if (p.contains('MONTHLY') || p.contains('SUBSCRIPTION')) {
        planType = 'MONTHLY';
      } else if (p.contains('VERIFICATION')) {
        planType = 'VERIFICATION';
      }

      final payment = await paymentRepo.createPayment(
        customerId: customerId,
        planType: planType,
        gateway: 'RAZORPAY',
        currency: 'INR',
      );

      state = state.copyWith(
        step: VerificationPaymentStep.processingGateway,
        payment: payment,
      );

      RazorpayCheckoutService.openCheckout(
        keyId: EnvironmentConfig.razorpayKeyId,
        orderId: payment.gatewayOrderId ?? '',
        amount: payment.amount > 0 ? payment.amount : amount,
        currency: payment.currency.isNotEmpty ? payment.currency : 'INR',
        businessName: planName,
        userEmail: (dashboard['email'] ?? '').toString(),
        userPhone:
            (dashboard['mobileNumber'] ?? dashboard['phone'] ?? '').toString(),
        onSuccess: (Map<String, dynamic> response) async {
          final razorpayPaymentId =
              (response['razorpay_payment_id'] ?? '').toString();
          final razorpaySignature =
              (response['razorpay_signature'] ?? '').toString();

          try {
            final verifiedPayment = await paymentRepo.verifyRazorpayPayment(
              paymentId: payment.id,
              razorpayPaymentId: razorpayPaymentId,
              razorpaySignature: razorpaySignature,
            );

            state = state.copyWith(
              step: VerificationPaymentStep.paymentSuccess,
              payment: verifiedPayment,
              errorMessage: null,
            );
          } catch (verifyErr) {
            debugPrint(
                '❌ [RAZORPAY] Subscription verification failed: $verifyErr');
            state = state.copyWith(
              step: VerificationPaymentStep.failed,
              errorMessage:
                  'Subscription payment verification failed: ${getDioError(verifyErr)}',
            );
          }
        },
        onFailure: (String error) {
          state = state.copyWith(
            step: VerificationPaymentStep.failed,
            errorMessage: 'Subscription payment failed: $error',
          );
        },
        onDismiss: () {
          if (state.step != VerificationPaymentStep.paymentSuccess) {
            state = state.copyWith(step: VerificationPaymentStep.initial);
          }
        },
      );
    } catch (e) {
      state = state.copyWith(
        step: VerificationPaymentStep.failed,
        errorMessage:
            'Subscription payment initialization failed: ${getDioError(e)}',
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
