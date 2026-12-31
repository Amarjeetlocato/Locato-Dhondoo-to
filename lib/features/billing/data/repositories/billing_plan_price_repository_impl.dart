import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/billing/domain/repositories/billing_plan_price_repository.dart';
export 'package:locato/features/billing/domain/repositories/billing_plan_price_repository.dart';

final billingPlanPriceRepositoryProvider =
    Provider<BillingPlanPriceRepository>((ref) {
  return BillingPlanPriceRepositoryImpl(ref.watch(dioProvider));
});

class BillingPlanPriceRepositoryImpl implements BillingPlanPriceRepository {
  final Dio _dio;

  BillingPlanPriceRepositoryImpl(this._dio);

  @override
  Future<double> getVerificationPrice() async {
    const url = '/api/billing/plans/price/verification';
    debugPrint('💳 [BILLING PLAN PRICE REPO] GET $url');
    try {
      final response = await _dio.get(url);
      if (response.data is num) {
        return (response.data as num).toDouble();
      }
      throw Exception('Invalid price format received for verification plan');
    } catch (e) {
      debugPrint('❌ [BILLING PLAN PRICE REPO] getVerificationPrice Error: $e');
      rethrow;
    }
  }

  @override
  Future<double> getDailySubscriptionPrice() async {
    const url = '/api/billing/plans/price/daily';
    debugPrint('💳 [BILLING PLAN PRICE REPO] GET $url');
    try {
      final response = await _dio.get(url);
      if (response.data is num) {
        return (response.data as num).toDouble();
      }
      throw Exception('Invalid price format received for daily pass');
    } catch (e) {
      debugPrint(
          '❌ [BILLING PLAN PRICE REPO] getDailySubscriptionPrice Error: $e');
      rethrow;
    }
  }

  @override
  Future<double> getMonthlySubscriptionPrice() async {
    const url = '/api/billing/plans/price/monthly';
    debugPrint('💳 [BILLING PLAN PRICE REPO] GET $url');
    try {
      final response = await _dio.get(url);
      if (response.data is num) {
        return (response.data as num).toDouble();
      }
      throw Exception('Invalid price format received for monthly plan');
    } catch (e) {
      debugPrint(
          '❌ [BILLING PLAN PRICE REPO] getMonthlySubscriptionPrice Error: $e');
      rethrow;
    }
  }
}
