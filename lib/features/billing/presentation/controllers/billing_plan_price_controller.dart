import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/billing/data/repositories/billing_plan_price_repository_impl.dart';

/// 📜 Dynamic Server-Enforced Plan Prices Map Provider
/// Fetches all 4 backend prices from BillingPlanController (/api/billing/plans/price/*) in parallel.
final billingPlanPricesProvider =
    FutureProvider<Map<String, double>>((ref) async {
  final repo = ref.watch(billingPlanPriceRepositoryProvider);

  final results = await Future.wait([
    repo.getVerificationPrice(),
    repo.getDailySubscriptionPrice(),
    repo.getMonthlySubscriptionPrice(),
  ]);

  final verif = results[0];
  final daily = results[1];
  final monthly = results[2];

  return {
    'verification': verif,
    'daily': daily,
    'monthly': monthly,
  };
});
