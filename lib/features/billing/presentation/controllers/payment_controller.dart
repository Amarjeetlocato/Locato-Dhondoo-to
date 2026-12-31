import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/config/environment_config.dart';
import 'package:locato/features/billing/data/repositories/payment_repository_impl.dart';
import 'package:locato/features/billing/data/services/razorpay_checkout_service.dart';
import 'package:locato/features/billing/domain/models/payment_response.dart';

enum PaymentStep {
  initial,
  creatingPayment,
  processingGateway,
  success,
  failed,
}

class PaymentState {
  final PaymentStep step;
  final PaymentResponse? payment;
  final String? errorMessage;

  const PaymentState({
    this.step = PaymentStep.initial,
    this.payment,
    this.errorMessage,
  });

  bool get isLoading =>
      step == PaymentStep.creatingPayment ||
      step == PaymentStep.processingGateway;

  PaymentState copyWith({
    PaymentStep? step,
    PaymentResponse? payment,
    String? errorMessage,
  }) {
    return PaymentState(
      step: step ?? this.step,
      payment: payment ?? this.payment,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

final paymentControllerProvider =
    NotifierProvider.family<PaymentControllerNotifier, PaymentState, String>(
  (arg) => PaymentControllerNotifier(arg),
);

class PaymentControllerNotifier extends Notifier<PaymentState> {
  final String businessId;

  PaymentControllerNotifier(this.businessId);

  @override
  PaymentState build() {
    return const PaymentState();
  }

  Future<bool> initiatePayment({
    required Map<String, dynamic> dashboard,
    required double amount,
    required String purpose,
    required String planName,
  }) async {
    state = state.copyWith(
      step: PaymentStep.creatingPayment,
      errorMessage: null,
    );

    try {
      final repo = ref.read(paymentRepositoryProvider);
      final customerId = (dashboard['ownerUserId'] ??
              dashboard['customerId'] ??
              dashboard['userId'] ??
              'USER_$businessId')
          .toString();

      // Resolve backend planType enum string
      final p = purpose.toUpperCase();
      String planType = 'DAILY';
      if (p.contains('MONTHLY') || p.contains('SUBSCRIPTION_299')) {
        planType = 'MONTHLY';
      } else if (p.contains('COMBO')) {
        planType = 'COMBO';
      } else if (p.contains('VERIFICATION') && !p.contains('COMBO')) {
        planType = 'VERIFICATION';
      }

      // 1. Create Payment Order directly via Backend PaymentController (POST /api/billing/payments)
      final payment = await repo.createPayment(
        customerId: customerId,
        planType: planType,
        gateway: 'RAZORPAY',
        currency: 'INR',
      );

      state = state.copyWith(
        step: PaymentStep.processingGateway,
        payment: payment,
      );

      bool isSuccess = false;

      // 2. Launch Razorpay Checkout Modal
      RazorpayCheckoutService.openCheckout(
        keyId: EnvironmentConfig.razorpayKeyId,
        orderId: payment.gatewayOrderId ?? '',
        amount: payment.amount > 0 ? payment.amount : amount,
        currency: 'INR',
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
            // 3. Verify Payment Signature via Backend (PUT /api/billing/payments/{id}/success)
            final verifiedPayment = await repo.verifyRazorpayPayment(
              paymentId: payment.id,
              razorpayPaymentId: razorpayPaymentId,
              razorpaySignature: razorpaySignature,
            );

            state = state.copyWith(
              step: PaymentStep.success,
              payment: verifiedPayment,
              errorMessage: null,
            );
            isSuccess = true;
          } catch (e) {
            state = state.copyWith(
              step: PaymentStep.failed,
              errorMessage: 'Payment verification failed: ${getDioError(e)}',
            );
            isSuccess = false;
          }
        },
        onFailure: (String error) {
          state = state.copyWith(
            step: PaymentStep.failed,
            errorMessage: 'Payment failed: $error',
          );
          isSuccess = false;
        },
        onDismiss: () {
          if (state.step != PaymentStep.success) {
            state = state.copyWith(step: PaymentStep.initial);
          }
        },
      );

      return isSuccess;
    } catch (e) {
      debugPrint('❌ [PAYMENT CTRL] initiatePayment error: $e');
      state = state.copyWith(
        step: PaymentStep.failed,
        errorMessage: 'Payment initialization failed: ${getDioError(e)}',
      );
      return false;
    }
  }
}
