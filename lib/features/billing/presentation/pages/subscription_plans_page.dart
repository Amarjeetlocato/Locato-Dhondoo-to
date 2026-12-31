import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/utils/auto_semantics.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/billing/domain/models/subscription_response.dart';
import 'package:locato/features/billing/presentation/controllers/billing_controller.dart';
import 'package:locato/features/billing/presentation/controllers/billing_plan_price_controller.dart';
import 'package:locato/features/billing/presentation/controllers/subscription_controller.dart';
import 'package:locato/features/billing/presentation/widgets/subscription_timer_widget.dart';
import 'package:locato/features/shop/presentation/widgets/verified_badge_avatar.dart';

/// 📄 Dedicated Full-Screen Subscription Plans Page
class SubscriptionPlansPage extends ConsumerStatefulWidget {
  final Map<String, dynamic> dashboard;

  const SubscriptionPlansPage({
    super.key,
    required this.dashboard,
  });

  @override
  ConsumerState<SubscriptionPlansPage> createState() =>
      _SubscriptionPlansPageState();
}

class _SubscriptionPlansPageState extends ConsumerState<SubscriptionPlansPage> {
  String? _clean(dynamic value) {
    if (value == null) return null;
    final s = value.toString().trim();
    if (s.isEmpty || s == 'null') return null;
    return s;
  }

  String get _businessId {
    final dashboard = ref.watch(shopkeeperDashboardControllerProvider).value ??
        widget.dashboard;
    return _clean(dashboard['businessId']) ?? '';
  }

  String get _businessName {
    final dashboard = ref.watch(shopkeeperDashboardControllerProvider).value ??
        widget.dashboard;
    return _clean(dashboard['businessName']) ?? '';
  }

  bool get _isVerified {
    final dashboard = ref.watch(shopkeeperDashboardControllerProvider).value ??
        widget.dashboard;
    return dashboard['verified'] == true || dashboard['isVerified'] == true;
  }

  String? get _logoUrl {
    final dashboard = ref.watch(shopkeeperDashboardControllerProvider).value ??
        widget.dashboard;
    return _clean(dashboard['logoUrl']);
  }

  String get _customerId {
    final user = ref.watch(authControllerProvider).value;
    return _clean(user?.userId) ?? _clean(widget.dashboard['userId']) ?? '';
  }

  SubscriptionModel? _findActiveSubscription(List<SubscriptionModel> subs) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    for (final sub in subs) {
      if (!sub.isActive) continue;
      if (sub.endDate == null || sub.endDate!.isEmpty) return sub;
      final parsedEnd = DateTime.tryParse(sub.endDate!);
      if (parsedEnd == null || !parsedEnd.isBefore(today)) {
        return sub;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = context.l10n;

    final activeBusinessId = _businessId;
    if (activeBusinessId.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: Text(l10n.merchantSubscriptions,
              style: const TextStyle(fontWeight: FontWeight.bold)),
          centerTitle: true,
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(28.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.amber.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.storefront_rounded,
                      size: 56, color: Colors.amber.shade900),
                ),
                const SizedBox(height: 20),
                Text(
                  l10n.merchantFeatureOnly,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Text(
                  l10n.merchantFeatureOnlySub,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      color: Colors.grey, fontSize: 13, height: 1.4),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: () => context
                      .push('${AppRoutes.account}/${AppRoutes.createShop}'),
                  icon: const Icon(Icons.add_business_rounded),
                  label: Text(l10n.createBusinessRegisterShop,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    // ⚡ Single GET fetch for server plan prices (No retries or hardcoded fallbacks)
    final pricesAsync = ref.watch(billingPlanPricesProvider);
    final subscriptionsAsync =
        ref.watch(customerSubscriptionsProvider(_customerId));
    final activeSub =
        _findActiveSubscription(subscriptionsAsync.value ?? const []);
    final hasActiveSubscription = activeSub != null;
    final paymentState =
        ref.watch(businessVerificationControllerProvider(_businessId));

    ref.listen<BusinessVerificationPaymentState>(
      businessVerificationControllerProvider(_businessId),
      (previous, next) {
        if (!mounted) return;
        if (next.step == VerificationPaymentStep.paymentSuccess &&
            previous?.step != VerificationPaymentStep.paymentSuccess) {
          ref.invalidate(customerSubscriptionsProvider(_customerId));
          showDialog<void>(
            context: context,
            builder: (ctx) => AlertDialog(
              title: Row(
                children: [
                  const Icon(Icons.check_circle, color: Colors.green),
                  const SizedBox(width: 8),
                  Expanded(child: Text(l10n.subscriptionActivatedTitle)),
                ],
              ),
              content: Text(
                '${l10n.subscriptionActivatedContent}'
                '${next.payment?.id != null ? '\n\nPayment ID: ${next.payment!.id}' : ''}',
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  child: Text(l10n.ok),
                ),
              ],
            ),
          );
        } else if (next.step == VerificationPaymentStep.failed &&
            next.errorMessage != null &&
            previous?.step != VerificationPaymentStep.failed) {
          showDialog<void>(
            context: context,
            builder: (ctx) => AlertDialog(
              title: Row(
                children: [
                  const Icon(Icons.error_outline, color: Colors.red),
                  const SizedBox(width: 8),
                  Expanded(child: Text(l10n.paymentNotProcessed)),
                ],
              ),
              content: Text(next.errorMessage!),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  child: Text(l10n.ok),
                ),
              ],
            ),
          );
        }
      },
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.unlimitedSubscriptionPlans,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: pricesAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, _) => Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.info_outline,
                      color: Colors.orange, size: 52),
                  const SizedBox(height: 14),
                  Text(
                    l10n.unableToFetchPlanPrices,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.bold, height: 1.4),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () => ref.invalidate(billingPlanPricesProvider),
                    icon: const Icon(Icons.refresh),
                    label: Text(l10n.retry),
                  ),
                ],
              ),
            ),
          ),
          data: (prices) {
            final dailyPrice = prices['daily'] ?? 0.0;
            final monthlyPrice = prices['monthly'] ?? 0.0;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Business Name & Logo Header Card
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isDark
                          ? const Color(0xFF2C2C2C)
                          : Colors.indigo.shade50,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.indigo.shade200),
                    ),
                    child: Row(
                      children: [
                        VerifiedBadgeAvatar(
                          logoUrl: _logoUrl,
                          radius: 26,
                          shopId: _businessId,
                          shopName: _businessName,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _businessName,
                                style: const TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Business ID: $_businessId',
                                style: TextStyle(
                                    fontSize: 12, color: Colors.grey.shade600),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Account Verification Status Info Banner (Non-blocking)
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: _isVerified
                          ? Colors.green.shade50
                          : Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: _isVerified
                              ? Colors.green.shade300
                              : Colors.blue.shade300),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          _isVerified ? Icons.verified : Icons.info_outline,
                          color:
                              _isVerified ? Colors.green : Colors.blue.shade800,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _isVerified
                                ? l10n.officialVerifiedAccountSubInfo
                                : l10n.unverifiedAccountSubInfo,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: _isVerified
                                  ? Colors.green.shade900
                                  : Colors.blue.shade900,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  if (hasActiveSubscription) ...[
                    const SizedBox(height: 14),
                    SubscriptionTimerWidget(
                      subscription: activeSub,
                      compactMode: false,
                    ),
                  ],

                  const SizedBox(height: 16),

                  // 🎁 UNLIMITED PLAN BENEFITS OVERVIEW CARD
                  _buildBenefitsSection(isDark, l10n),

                  const SizedBox(height: 20),

                  // 1. PLAN 1: Daily Access Pass (Price dynamically fetched from GET /api/billing/plans/price/daily)
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFE65100), Color(0xFFF57C00)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.orange.withValues(alpha: 0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                l10n.dailyPass24Hours,
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.orange,
                                ),
                              ),
                            ),
                            const Icon(Icons.flash_on,
                                color: Colors.white, size: 28),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          l10n.dailyAccessPass,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              '₹${dailyPrice.toStringAsFixed(2)}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 32,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              l10n.perDay,
                              style: const TextStyle(
                                  color: Colors.white70, fontSize: 14),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _buildFeatureRow(l10n.dailyPassFeature1),
                        _buildFeatureRow(l10n.dailyPassFeature2),
                        _buildFeatureRow(l10n.dailyPassFeature3),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: (paymentState.isLoading ||
                                    hasActiveSubscription)
                                ? null
                                : () {
                                    ref
                                        .read(
                                            businessVerificationControllerProvider(
                                                    _businessId)
                                                .notifier)
                                        .initiateSubscriptionPlanPayment(
                                          businessId: _businessId,
                                          dashboard: widget.dashboard,
                                          amount: dailyPrice,
                                          planName:
                                              'Daily Pass (₹${dailyPrice.toStringAsFixed(0)}/day)',
                                          purpose: 'DAILY_PASS',
                                        );
                                  },
                            icon: Icon(
                              hasActiveSubscription
                                  ? Icons.check_circle
                                  : Icons.payment,
                              color: hasActiveSubscription
                                  ? Colors.grey
                                  : Colors.deepOrange,
                            ),
                            label: Text(
                              hasActiveSubscription
                                  ? l10n.subscriptionActiveUntil(
                                      activeSub.endDate ?? '')
                                  : l10n.payAndActivateDailyPass(
                                      dailyPrice.toStringAsFixed(2)),
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: hasActiveSubscription
                                    ? Colors.grey
                                    : Colors.deepOrange,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // 2. PLAN 2: Monthly Unlimited Subscription (Price dynamically fetched from GET /api/billing/plans/price/monthly)
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF1A237E), Color(0xFF283593)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blue.withValues(alpha: 0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.amber,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                l10n.mostPopularBestValue,
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                            const Icon(Icons.workspace_premium,
                                color: Colors.amber, size: 28),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          l10n.monthlySubscription,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              '₹${monthlyPrice.toStringAsFixed(2)}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 32,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              l10n.perMonth,
                              style: const TextStyle(
                                  color: Colors.white70, fontSize: 14),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _buildFeatureRow(l10n.monthlyPassFeature1),
                        _buildFeatureRow(l10n.monthlyPassFeature2),
                        _buildFeatureRow(l10n.monthlyPassFeature3),
                        _buildFeatureRow(l10n.monthlyPassFeature4),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: AutoSemantics(
                            label: 'subscribe_299_button',
                            isButton: true,
                            child: ElevatedButton.icon(
                              onPressed: (paymentState.isLoading ||
                                      hasActiveSubscription)
                                  ? null
                                  : () {
                                      ref
                                          .read(
                                              businessVerificationControllerProvider(
                                                      _businessId)
                                                  .notifier)
                                          .initiateSubscriptionPlanPayment(
                                            businessId: _businessId,
                                            dashboard: widget.dashboard,
                                            amount: monthlyPrice,
                                            planName:
                                                'Monthly Subscription (₹${monthlyPrice.toStringAsFixed(0)}/mo)',
                                            purpose: 'MONTHLY_SUBSCRIPTION',
                                          );
                                    },
                              icon: Icon(
                                hasActiveSubscription
                                    ? Icons.check_circle
                                    : Icons.payment,
                                color: Colors.black87,
                              ),
                              label: Text(
                                hasActiveSubscription
                                    ? l10n.subscriptionActiveUntil(
                                        activeSub.endDate ?? '')
                                    : l10n.payAndSubscribeMonthly(
                                        monthlyPrice.toStringAsFixed(2)),
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.amber,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12)),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildFeatureRow(String text, {bool isDark = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Icon(
            Icons.check_circle,
            size: 16,
            color: isDark ? Colors.indigo.shade300 : Colors.amberAccent,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 12,
                color: isDark
                    ? Colors.white70
                    : Colors.white.withValues(alpha: 0.9),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBenefitsSection(bool isDark, dynamic l10n) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark
            ? const Color(0xFF252525)
            : Colors.amber.shade50.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.amber.shade400, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.amber.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  color: Colors.amber,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.workspace_premium,
                    color: Colors.black87, size: 20),
              ),
              const SizedBox(width: 10),
              Text(
                l10n.unlimitedPlanBenefits,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _buildBenefitTile(
            icon: Icons.inventory_2_outlined,
            color: Colors.blue,
            title: l10n.unlimitedProductCreation,
            subtitle: l10n.unlimitedProductCreationSub,
          ),
          _buildBenefitTile(
            icon: Icons.home_repair_service_outlined,
            color: Colors.purple,
            title: l10n.unlimitedServiceCreation,
            subtitle: l10n.unlimitedServiceCreationSub,
          ),
          _buildBenefitTile(
            icon: Icons.video_library_outlined,
            color: Colors.pink,
            title: l10n.unlimitedReelPosting,
            subtitle: l10n.unlimitedReelPostingSub,
          ),
          _buildBenefitTile(
            icon: Icons.shopping_bag_outlined,
            color: Colors.green,
            title: l10n.unlimitedOrderCreation,
            subtitle: l10n.unlimitedOrderCreationSub,
          ),
          _buildBenefitTile(
            icon: Icons.receipt_long_outlined,
            color: Colors.orange,
            title: l10n.unlimitedReceiptCreation,
            subtitle: l10n.unlimitedReceiptCreationSub,
          ),
        ],
      ),
    );
  }

  Widget _buildBenefitTile({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Helper Modal Class for Backward Compatibility
class SubscriptionPlansModal {
  static void show(BuildContext context,
      {required Map<String, dynamic> dashboard}) {
    context.pushNamed(
      'subscription-plans',
      extra: dashboard,
    );
  }
}
