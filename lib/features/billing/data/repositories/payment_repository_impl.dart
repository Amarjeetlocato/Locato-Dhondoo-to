import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/billing/domain/models/payment_response.dart';
import 'package:locato/features/billing/domain/repositories/payment_repository.dart';
export 'package:locato/features/billing/domain/repositories/payment_repository.dart';

final paymentRepositoryProvider = Provider<PaymentRepository>((ref) {
  return PaymentRepositoryImpl(ref.watch(dioProvider));
});

class PaymentRepositoryImpl implements PaymentRepository {
  final Dio _dio;

  PaymentRepositoryImpl(this._dio);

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
  Future<PaymentResponse> createPayment({
    required String customerId,
    required String planType,
    String gateway = 'RAZORPAY',
    String currency = 'INR',
  }) async {
    final payload = {
      'customerId': customerId,
      'planType': planType,
      'gateway': gateway,
      'currency': currency,
    };

    debugPrint('💳 [PAYMENT REPO] POST /api/billing/payments: $payload');

    try {
      final response = await _dio.post(
        '/api/billing/payments',
        data: payload,
      );
      final data = _cast(response.data);
      return PaymentResponse.fromJson(data);
    } on DioException catch (e) {
      debugPrint('❌ [PAYMENT REPO] createPayment Error: ${e.message}');
      rethrow;
    }
  }

  @override
  Future<PaymentResponse> verifyRazorpayPayment({
    required String paymentId,
    required String razorpayPaymentId,
    required String razorpaySignature,
  }) async {
    final url = '/api/billing/payments/$paymentId/success';
    debugPrint('💳 [PAYMENT REPO] PUT $url');

    try {
      final response = await _dio.put(
        url,
        queryParameters: {
          'gatewayPaymentId': razorpayPaymentId,
          'gatewaySignature': razorpaySignature,
        },
      );
      final data = _cast(response.data);
      return PaymentResponse.fromJson(data);
    } on DioException catch (e) {
      debugPrint('❌ [PAYMENT REPO] verifyRazorpayPayment Error: ${e.message}');
      rethrow;
    }
  }
}
