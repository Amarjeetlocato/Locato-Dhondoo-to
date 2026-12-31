import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/billing/domain/models/billing_plan.dart';
import 'package:locato/features/billing/domain/models/subscription_response.dart';
import 'package:locato/features/billing/domain/repositories/subscription_repository.dart';
export 'package:locato/features/billing/domain/repositories/subscription_repository.dart';

final subscriptionRepositoryProvider = Provider<SubscriptionRepository>((ref) {
  return SubscriptionRepositoryImpl(ref.watch(dioProvider));
});

class SubscriptionRepositoryImpl implements SubscriptionRepository {
  final Dio _dio;

  SubscriptionRepositoryImpl(this._dio);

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

  List _castList(dynamic data) {
    if (data is List) return data;
    if (data is Map) {
      return data['data'] ??
          data['content'] ??
          data['subscriptions'] ??
          data['plans'] ??
          [];
    }
    return [];
  }

  @override
  Future<SubscriptionModel> createSubscription({
    required String customerId,
    required String planId,
    String? gatewaySubscriptionId,
  }) async {
    final payload = {
      'customerId': customerId,
      'planId': planId,
      if (gatewaySubscriptionId != null && gatewaySubscriptionId.isNotEmpty)
        'gatewaySubscriptionId': gatewaySubscriptionId,
    };

    debugPrint(
        '💳 [SUBSCRIPTION REPO] POST /api/billing/subscriptions: $payload');

    try {
      final response = await _dio.post(
        '/api/billing/subscriptions',
        data: payload,
      );
      final data = _cast(response.data);
      return SubscriptionModel.fromJson(data);
    } on DioException catch (e) {
      debugPrint(
          '❌ [SUBSCRIPTION REPO] createSubscription Error: ${e.message}');
      rethrow;
    }
  }

  @override
  Future<List<SubscriptionModel>> getSubscriptionsByCustomerId(
      String customerId) async {
    final url = '/api/billing/subscriptions/customer/$customerId';
    debugPrint('💳 [SUBSCRIPTION REPO] GET $url');

    try {
      final response = await _dio.get(
        url,
        options:
            Options(validateStatus: (status) => status != null && status < 500),
      );
      if (response.statusCode == 404) return [];
      final list = _castList(response.data);
      return list
          .map((e) => SubscriptionModel.fromJson(_cast(e as Map)))
          .toList();
    } catch (e) {
      debugPrint(
          '💳 [SUBSCRIPTION REPO] getSubscriptionsByCustomerId note: $e');
      return [];
    }
  }

  @override
  Future<SubscriptionModel> pauseSubscription(String subscriptionId) async {
    final url = '/api/billing/subscriptions/$subscriptionId/pause';
    debugPrint('💳 [SUBSCRIPTION REPO] PUT $url');

    try {
      final response = await _dio.put(url);
      final data = _cast(response.data);
      return SubscriptionModel.fromJson(data);
    } on DioException catch (e) {
      debugPrint('❌ [SUBSCRIPTION REPO] pauseSubscription Error: ${e.message}');
      rethrow;
    }
  }

  @override
  Future<SubscriptionModel> cancelSubscription(String subscriptionId) async {
    final url = '/api/billing/subscriptions/$subscriptionId/cancel';
    debugPrint('💳 [SUBSCRIPTION REPO] PUT $url');

    try {
      final response = await _dio.put(url);
      final data = _cast(response.data);
      return SubscriptionModel.fromJson(data);
    } on DioException catch (e) {
      debugPrint(
          '❌ [SUBSCRIPTION REPO] cancelSubscription Error: ${e.message}');
      rethrow;
    }
  }

  @override
  Future<List<BillingPlanModel>> getActiveBillingPlans() async {
    const url = '/api/billing/plans/active';
    debugPrint('💳 [SUBSCRIPTION REPO] GET $url');

    try {
      final response = await _dio.get(url);
      final list = _castList(response.data);
      return list
          .map((e) => BillingPlanModel.fromJson(_cast(e as Map)))
          .toList();
    } catch (e) {
      debugPrint('💳 [SUBSCRIPTION REPO] getActiveBillingPlans note: $e');
      return [];
    }
  }
}
