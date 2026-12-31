import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:locato/features/billing/domain/models/billing_transaction.dart';
import 'package:locato/features/billing/domain/models/payment_response.dart';
import 'package:locato/features/billing/domain/models/subscription_response.dart';
import 'package:locato/features/billing/domain/models/billing_plan.dart';
import 'package:locato/features/billing/domain/repositories/billing_repository.dart';
export 'package:locato/features/billing/domain/repositories/billing_repository.dart';

class BillingRepositoryImpl implements BillingRepository {
  final Dio _dio;

  BillingRepositoryImpl(this._dio);

  Map<String, dynamic> _cast(dynamic data) {
    if (data is Map) {
      final map = data.map((k, v) => MapEntry(k.toString(), v));
      if (map.containsKey('data') && map['data'] is Map) {
        return (map['data'] as Map).map((k, v) => MapEntry(k.toString(), v));
      }
      return map;
    }
    return {};
  }

  @override
  Future<BillingTransaction> createTransaction({
    required String customerId,
    required String businessId,
    required String idempotencyKey,
    String purpose = 'VERIFICATION_FEE',
    double amount = 149.00,
    String currency = 'INR',
    String? referenceType,
  }) async {
    final refType = referenceType ??
        (purpose.contains('DAILY') ||
                purpose.contains('SUBSCRIPTION') ||
                purpose.contains('PASS')
            ? 'SUBSCRIPTION'
            : 'BUSINESS_VERIFICATION');

    final payload = {
      'customerId': customerId,
      'referenceType': refType,
      'referenceId': businessId,
      'purpose': purpose,
      'amount': amount,
      'currency': currency,
      'idempotencyKey': idempotencyKey,
    };

    debugPrint('💳 [BILLING REPO] POST /api/billing/transactions: $payload');

    try {
      final response = await _dio.post(
        '/api/billing/transactions',
        data: payload,
        options: Options(
          headers: {
            'Idempotency-Key': idempotencyKey,
          },
        ),
      );
      final data = _cast(response.data);
      return BillingTransaction.fromJson(data);
    } on DioException catch (e) {
      debugPrint('❌ [BILLING REPO] createTransaction Error: ${e.message}');
      rethrow;
    }
  }

  @override
  Future<PaymentResponse> createPayment({
    required String transactionUuid,
    required String gateway,
    double amount = 149.00,
    String currency = 'INR',
    String? paymentMethod,
  }) async {
    final payload = {
      'transactionId': transactionUuid,
      'gateway': gateway,
      'amount': amount,
      'currency': currency,
      if (paymentMethod != null) 'paymentMethod': paymentMethod,
    };

    debugPrint('💳 [BILLING REPO] POST /api/billing/payments: $payload');

    try {
      final response = await _dio.post(
        '/api/billing/payments',
        data: payload,
      );
      final data = _cast(response.data);
      return PaymentResponse.fromJson(data);
    } on DioException catch (e) {
      debugPrint('❌ [BILLING REPO] createPayment Error: ${e.message}');
      rethrow;
    }
  }

  @override
  Future<PaymentResponse> verifyRazorpayPayment({
    required String paymentId,
    required String razorpayPaymentId,
    required String razorpayOrderId,
    required String razorpaySignature,
  }) async {
    try {
      final response = await _dio.put(
        '/api/billing/payments/$paymentId/success',
        queryParameters: {
          'gatewayPaymentId': razorpayPaymentId,
          'gatewaySignature': razorpaySignature,
        },
      );

      final data = _cast(response.data);
      return PaymentResponse.fromJson(data);
    } on DioException catch (e) {
      debugPrint(
        '❌ [BILLING REPO] Razorpay verification failed: '
        '${e.response?.statusCode} ${e.message}',
      );
      rethrow;
    }
  }

  @override
  Future<PaymentResponse> checkPaymentStatus(String paymentId) async {
    try {
      final response = await _dio.get('/api/billing/payments/$paymentId');
      final data = _cast(response.data);
      return PaymentResponse.fromJson(data);
    } on DioException catch (e) {
      debugPrint('❌ [BILLING REPO] checkPaymentStatus Error: ${e.message}');
      rethrow;
    }
  }

  @override
  Future<BillingTransaction> checkTransactionStatus(
      String transactionId) async {
    try {
      final response =
          await _dio.get('/api/billing/transactions/$transactionId');
      final data = _cast(response.data);
      return BillingTransaction.fromJson(data);
    } on DioException catch (e) {
      debugPrint('❌ [BILLING REPO] checkTransactionStatus Error: ${e.message}');
      rethrow;
    }
  }

  @override
  Future<List<SubscriptionModel>> getSubscriptions(String customerId) async {
    try {
      final response =
          await _dio.get('/api/billing/subscriptions/customer/$customerId');
      final raw = response.data;
      final List list = raw is List
          ? raw
          : (raw is Map && raw['data'] is List ? raw['data'] : []);
      return list
          .map((e) =>
              SubscriptionModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    } on DioException catch (e) {
      debugPrint('❌ [BILLING REPO] getSubscriptions Error: ${e.message}');
      return [];
    }
  }

  @override
  Future<List<BillingPlanModel>> getBillingPlans() async {
    try {
      final response = await _dio.get('/api/billing/plans');
      final raw = response.data;
      final List list = raw is List
          ? raw
          : (raw is Map && raw['data'] is List ? raw['data'] : []);
      return list
          .map((e) =>
              BillingPlanModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    } on DioException catch (e) {
      debugPrint('❌ [BILLING REPO] getBillingPlans Error: ${e.message}');
      return [];
    }
  }
}
