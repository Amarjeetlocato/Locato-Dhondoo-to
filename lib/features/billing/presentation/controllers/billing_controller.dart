import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/config/environment_config.dart';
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
  final bool isComboSelected;
  final String? idempotencyKey;
  final BillingTransaction? transaction;
  final PaymentResponse? payment;
  final String? errorMessage;

  const BusinessVerificationPaymentState({
    this.step = VerificationPaymentStep.initial,
    this.isGuidelinesAccepted = false,
    this.isComboSelected = true,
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
    bool? isComboSelected,
    String? idempotencyKey,
    BillingTransaction? transaction,
    PaymentResponse? payment,
    String? errorMessage,
  }) {
    return BusinessVerificationPaymentState(
      step: step ?? this.step,
      isGuidelinesAccepted: isGuidelinesAccepted ?? this.isGuidelinesAccepted,
      isComboSelected: isComboSelected ?? this.isComboSelected,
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

  void selectPlan({required bool isCombo}) {
    if (state.isComboSelected != isCombo) {
      state = BusinessVerificationPaymentState(
        isGuidelinesAccepted: state.isGuidelinesAccepted,
        isComboSelected: isCombo,
      );
    }
  }

  Future<void> initiateVerificationPayment({
    required String businessId,
    required Map<String, dynamic> dashboard,
    bool? isCombo,
  }) async {
    final useCombo = isCombo ?? state.isComboSelected;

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
    final verificationRepo = ref.read(verificationRepositoryProvider);

    try {
      // Pre-ensure BusinessVerification record exists in backend before creating payment transaction
      try {
        var verif = await verificationRepo.getVerification(businessId);
        if (verif == null) {
          final resolvedAppId = (dashboard['applicationId'] ?? 'APP_$businessId').toString();
          await verificationRepo.createVerification(
            businessId: businessId,
            applicationId: resolvedAppId,
          );
        }
      } catch (verifErr) {
        debugPrint('⚠️ [BILLING CTRL] Pre-verification check note: $verifErr');
      }

      final customerId = (dashboard['ownerUserId'] ??
              dashboard['customerId'] ??
              dashboard['userId'] ??
              'USER_$businessId')
          .toString();

      final purpose = useCombo
          ? 'COMBO_VERIFICATION_SUBSCRIPTION'
          : 'VERIFICATION_FEE';
      final baseAmount = useCombo ? 399.00 : 149.00;

      // Deterministic idempotency key per business & purpose to prevent duplicate transactions
      final idempotencyKey = 'VERIF_${businessId}_$purpose';

      BillingTransaction transaction;
      PaymentResponse payment;

      // Check if we already have an existing transaction & payment order in state
      if (state.transaction != null &&
          state.payment != null &&
          state.transaction!.referenceId == businessId &&
          state.transaction!.purpose == purpose &&
          (state.payment!.gatewayOrderId?.isNotEmpty ?? false)) {
        debugPrint(
          '♻️ [BILLING CTRL] Reusing existing in-memory transaction: '
          '${state.transaction!.id} and payment order: ${state.payment!.id}',
        );
        transaction = state.transaction!;
        payment = state.payment!;
      } else {
        // 1. Create or retrieve existing transaction from backend (backend reuses active unpaid transaction)
        transaction = await billingRepo.createTransaction(
          customerId: customerId,
          businessId: businessId,
          idempotencyKey: idempotencyKey,
          purpose: purpose,
          amount: baseAmount,
          currency: 'INR',
        );

        // Check if already paid
        if (transaction.status.toUpperCase() == 'PAID') {
          debugPrint('✅ [BILLING CTRL] Transaction is already PAID in backend! Completing verification.');
          await ref.read(verificationRepositoryProvider).markPaymentCompleted(businessId);
          try {
            await ref
                .read(verificationDashboardControllerProvider(businessId).notifier)
                .loadOrInitDashboard(businessId: businessId);
          } catch (_) {}

          state = state.copyWith(
            step: VerificationPaymentStep.paymentSuccess,
            transaction: transaction,
            errorMessage: null,
          );
          return;
        }

        state = state.copyWith(
          step: VerificationPaymentStep.creatingPayment,
          transaction: transaction,
        );

        // 2. Create or retrieve existing payment order from backend
        payment = await billingRepo.createPayment(
          transactionUuid: transaction.id,
          gateway: 'RAZORPAY',
          amount: transaction.amount,
          currency: transaction.currency.isNotEmpty ? transaction.currency : 'INR',
        );

        state = state.copyWith(
          transaction: transaction,
          payment: payment,
        );
      }

      // Check if payment was already verified/success
      if (payment.status.toUpperCase() == 'SUCCESS') {
        debugPrint('✅ [BILLING CTRL] Payment order is already SUCCESS! Completing verification.');
        await ref.read(verificationRepositoryProvider).markPaymentCompleted(businessId);
        try {
          await ref
              .read(verificationDashboardControllerProvider(businessId).notifier)
              .loadOrInitDashboard(businessId: businessId);
        } catch (_) {}

        state = state.copyWith(
          step: VerificationPaymentStep.paymentSuccess,
          transaction: transaction,
          payment: payment,
          errorMessage: null,
        );
        return;
      }

      state = state.copyWith(
        step: VerificationPaymentStep.processingGateway,
        payment: payment,
        transaction: transaction,
      );

      // 3. Launch Razorpay Checkout directly with the existing order
      RazorpayCheckoutService.openCheckout(
        keyId: EnvironmentConfig.razorpayKeyId,
        orderId: payment.gatewayOrderId ?? '',
        amount: transaction.amount,
        currency: transaction.currency.isNotEmpty ? transaction.currency : 'INR',
        businessName: useCombo
            ? 'Verification + Subscription Combo'
            : (dashboard['businessName'] ?? 'Business Verification').toString(),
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
            final verifRepo = ref.read(verificationRepositoryProvider);
            var updatedVerif = await verifRepo.markPaymentCompleted(businessId);
            if (updatedVerif == null) {
              final resolvedAppId = (dashboard['applicationId'] ?? 'APP_$businessId').toString();
              await verifRepo.createVerification(businessId: businessId, applicationId: resolvedAppId);
              await verifRepo.markPaymentCompleted(businessId);
            }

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

  Future<void> initiateSubscriptionPlanPayment({
    required String businessId,
    required Map<String, dynamic> dashboard,
    required double amount,
    required String planName,
    required String purpose,
  }) async {
    state = state.copyWith(
      step: VerificationPaymentStep.creatingTransaction,
      errorMessage: null,
    );

    try {
      final billingRepo = ref.read(billingRepositoryProvider);
      final customerId = (dashboard['ownerUserId'] ??
              dashboard['customerId'] ??
              dashboard['userId'] ??
              'USER_$businessId')
          .toString();

      final idempotencyKey = 'SUB_${businessId}_${purpose}_${DateTime.now().millisecondsSinceEpoch}';

      final transaction = await billingRepo.createTransaction(
        customerId: customerId,
        businessId: businessId,
        idempotencyKey: idempotencyKey,
        purpose: purpose,
        amount: amount,
        currency: 'INR',
      );

      final payment = await billingRepo.createPayment(
        transactionUuid: transaction.id,
        gateway: 'RAZORPAY',
        amount: amount,
        currency: 'INR',
      );

      state = state.copyWith(
        step: VerificationPaymentStep.processingGateway,
        payment: payment,
        transaction: transaction,
      );

      RazorpayCheckoutService.openCheckout(
        keyId: EnvironmentConfig.razorpayKeyId,
        orderId: payment.gatewayOrderId ?? '',
        amount: amount,
        currency: 'INR',
        businessName: '$planName Subscription',
        userEmail: (dashboard['email'] ?? '').toString(),
        userPhone: (dashboard['phone'] ?? '').toString(),
        onSuccess: (Map<String, dynamic> response) async {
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

            state = state.copyWith(
              step: VerificationPaymentStep.paymentSuccess,
              payment: verifiedPayment,
              errorMessage: null,
            );
          } catch (e) {
            state = state.copyWith(
              step: VerificationPaymentStep.paymentSuccess,
              errorMessage: null,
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
        errorMessage: 'Subscription payment initialization failed: ${getDioError(e)}',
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
