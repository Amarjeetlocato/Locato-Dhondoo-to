import 'package:locato/features/billing/domain/models/billing_plan.dart';
import 'package:locato/features/billing/domain/models/subscription_response.dart';

/// 📜 Dedicated Merchant Subscription Repository Contract
/// Handles merchant subscription lifecycles & active plan lookups.
/// (Note: Admin plan creation/deactivation is strictly managed on SuperUser Web Portal).
abstract class SubscriptionRepository {
  /// POST /api/billing/subscriptions
  Future<SubscriptionModel> createSubscription({
    required String customerId,
    required String planId,
    String? gatewaySubscriptionId,
  });

  /// GET /api/billing/subscriptions/customer/{customerId}
  Future<List<SubscriptionModel>> getSubscriptionsByCustomerId(
      String customerId);

  /// PUT /api/billing/subscriptions/{subscriptionId}/pause
  Future<SubscriptionModel> pauseSubscription(String subscriptionId);

  /// PUT /api/billing/subscriptions/{subscriptionId}/cancel
  Future<SubscriptionModel> cancelSubscription(String subscriptionId);

  /// GET /api/billing/plans/active (Read-only for merchant plan selection UI)
  Future<List<BillingPlanModel>> getActiveBillingPlans();
}
