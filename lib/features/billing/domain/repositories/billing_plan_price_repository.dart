/// 📜 Dedicated Billing Plan Prices Repository Contract
/// Maps strictly to Backend BillingPlanController (/api/billing/plans/price/*).
abstract class BillingPlanPriceRepository {
  /// GET /api/billing/plans/price/verification
  Future<double> getVerificationPrice();

  /// GET /api/billing/plans/price/daily
  Future<double> getDailySubscriptionPrice();

  /// GET /api/billing/plans/price/monthly
  Future<double> getMonthlySubscriptionPrice();
}
