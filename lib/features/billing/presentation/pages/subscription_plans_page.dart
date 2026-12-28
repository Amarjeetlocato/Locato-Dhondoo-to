import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/utils/auto_semantics.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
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
  ConsumerState<SubscriptionPlansPage> createState() => _SubscriptionPlansPageState();
}

class _SubscriptionPlansPageState extends ConsumerState<SubscriptionPlansPage> {
  String get _businessId {
    final explicit = (widget.dashboard['businessId'] ?? widget.dashboard['shopId'] ?? widget.dashboard['id'] ?? '').toString();
    if (explicit.isNotEmpty && explicit != 'null') return explicit;
    final dashboard = ref.watch(shopkeeperDashboardControllerProvider).value;
    final bId = (dashboard?['businessId'] ?? dashboard?['shopId'] ?? dashboard?['id'])?.toString();
    if (bId != null && bId.isNotEmpty && bId != 'null') return bId;
    final userChannel = ref.watch(userChannelControllerProvider).value;
    final cId = (userChannel?['businessId'] ?? userChannel?['shopId'] ?? userChannel?['id'])?.toString();
    if (cId != null && cId.isNotEmpty && cId != 'null') return cId;
    return '';
  }

  String get _businessName {
    final explicit = (widget.dashboard['businessName'] ?? widget.dashboard['shopName'] ?? widget.dashboard['name'] ?? '').toString();
    if (explicit.isNotEmpty && explicit != 'null') return explicit;
    final dashboard = ref.watch(shopkeeperDashboardControllerProvider).value;
    final bName = (dashboard?['businessName'] ?? dashboard?['shopName'] ?? dashboard?['name'])?.toString();
    if (bName != null && bName.isNotEmpty && bName != 'null') return bName;
    return 'Your Business';
  }

  bool get _isVerified =>
      widget.dashboard['isVerified'] == true ||
      widget.dashboard['verified'] == true ||
      widget.dashboard['verificationStatus']?.toString().toUpperCase() == 'VERIFICATION_APPROVED' ||
      widget.dashboard['verificationStatus']?.toString().toUpperCase() == 'APPROVED';

  String? get _logoUrl {
    final logo = (widget.dashboard['logoUrl'] ??
            widget.dashboard['customerLogo'] ??
            widget.dashboard['imageUrl'] ??
            '')
        .toString()
        .trim();
    if (logo.isNotEmpty && logo != 'null') return logo;
    final dashboard = ref.watch(shopkeeperDashboardControllerProvider).value;
    final dLogo = (dashboard?['logoUrl'] ?? dashboard?['customerLogo'] ?? dashboard?['imageUrl'])?.toString().trim();
    if (dLogo != null && dLogo.isNotEmpty && dLogo != 'null') return dLogo;
    return null;
  }

  String get _customerId =>
      (widget.dashboard['ownerUserId'] ??
              widget.dashboard['customerId'] ??
              widget.dashboard['userId'] ??
              'USER_$_businessId')
          .toString();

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

    final activeBusinessId = _businessId;
    if (activeBusinessId.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Merchant Subscriptions', style: TextStyle(fontWeight: FontWeight.bold)),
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
                  child: Icon(Icons.storefront_rounded, size: 56, color: Colors.amber.shade900),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Merchant Feature Only',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Subscription plans are designed for Shopkeepers & Business Owners to post unlimited products, reels, and services.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 13, height: 1.4),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: () => context.push('${AppRoutes.account}/${AppRoutes.createShop}'),
                  icon: const Icon(Icons.add_business_rounded),
                  label: const Text('Create Business / Register Shop', style: TextStyle(fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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
    final subscriptionsAsync = ref.watch(customerSubscriptionsProvider(_customerId));
    final activeSub = _findActiveSubscription(subscriptionsAsync.value ?? const []);
    final hasActiveSubscription = activeSub != null;
    final paymentState = ref.watch(businessVerificationControllerProvider(_businessId));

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
              title: const Row(
                children: [
                  Icon(Icons.check_circle, color: Colors.green),
                  SizedBox(width: 8),
                  Expanded(child: Text('Subscription Activated!')),
                ],
              ),
              content: Text(
                'Your payment succeeded and your subscription is now ACTIVE.'
                '${next.payment?.id != null ? '\n\nPayment ID: ${next.payment!.id}' : ''}',
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  child: const Text('OK'),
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
              title: const Row(
                children: [
                  Icon(Icons.error_outline, color: Colors.red),
                  SizedBox(width: 8),
                  Expanded(child: Text('Payment Not Processed')),
                ],
              ),
              content: Text(next.errorMessage!),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  child: const Text('OK'),
                ),
              ],
            ),
          );
        }
      },
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Unlimited Subscription Plans', style: TextStyle(fontWeight: FontWeight.bold)),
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
                  const Icon(Icons.info_outline, color: Colors.orange, size: 52),
                  const SizedBox(height: 14),
                  const Text(
                    'We are unable to fetch plan prices from server. Please try again later.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, height: 1.4),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () => ref.invalidate(billingPlanPricesProvider),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Retry'),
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
                      color: isDark ? const Color(0xFF2C2C2C) : Colors.indigo.shade50,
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
                                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Business ID: $_businessId',
                                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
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
                      color: _isVerified ? Colors.green.shade50 : Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: _isVerified ? Colors.green.shade300 : Colors.blue.shade300),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          _isVerified ? Icons.verified : Icons.info_outline,
                          color: _isVerified ? Colors.green : Colors.blue.shade800,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _isVerified
                                ? 'Official Verified Account: Subscription unlocks unlimited creation.'
                                : 'Unverified Account: Activate a subscription below to post beyond free limits!',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: _isVerified ? Colors.green.shade900 : Colors.blue.shade900,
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
                  _buildBenefitsSection(isDark),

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
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text(
                                'DAILY PASS • 24 HOURS UNLIMITED',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.orange,
                                ),
                              ),
                            ),
                            const Icon(Icons.flash_on, color: Colors.white, size: 28),
                          ],
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Daily Access Pass',
                          style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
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
                            const Text(
                              '/ day',
                              style: TextStyle(color: Colors.white70, fontSize: 14),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _buildFeatureRow('24 Hours Unlimited Product, Service & Reel Posting'),
                        _buildFeatureRow('Post beyond free tier limits immediately'),
                        _buildFeatureRow('No long-term commitment required'),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: (paymentState.isLoading || hasActiveSubscription)
                                ? null
                                : () {
                                    ref
                                        .read(businessVerificationControllerProvider(_businessId).notifier)
                                        .initiateSubscriptionPlanPayment(
                                          businessId: _businessId,
                                          dashboard: widget.dashboard,
                                          amount: dailyPrice,
                                          planName: 'Daily Pass (₹${dailyPrice.toStringAsFixed(0)}/day)',
                                          purpose: 'DAILY_PASS',
                                        );
                                  },
                            icon: Icon(
                              hasActiveSubscription ? Icons.check_circle : Icons.payment,
                              color: hasActiveSubscription ? Colors.grey : Colors.deepOrange,
                            ),
                            label: Text(
                              hasActiveSubscription
                                  ? 'SUBSCRIPTION ACTIVE${activeSub.endDate != null ? ' (UNTIL ${activeSub.endDate})' : ''}'
                                  : 'PAY & ACTIVATE DAILY PASS (₹${dailyPrice.toStringAsFixed(2)} / DAY)',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: hasActiveSubscription ? Colors.grey : Colors.deepOrange,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.amber,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text(
                                'MOST POPULAR • BEST VALUE',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                            const Icon(Icons.workspace_premium, color: Colors.amber, size: 28),
                          ],
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Monthly Subscription',
                          style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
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
                            const Text(
                              '/ month',
                              style: TextStyle(color: Colors.white70, fontSize: 14),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _buildFeatureRow('30 Days Unlimited Product, Service & Reel Posting'),
                        _buildFeatureRow('Create beyond free limits for 30 full days'),
                        _buildFeatureRow('Priority GPS Search & Feed placement'),
                        _buildFeatureRow('Direct Customer Order Management'),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: AutoSemantics(
                            label: 'subscribe_299_button',
                            isButton: true,
                            child: ElevatedButton.icon(
                              onPressed: (paymentState.isLoading || hasActiveSubscription)
                                  ? null
                                  : () {
                                      ref
                                          .read(businessVerificationControllerProvider(_businessId).notifier)
                                          .initiateSubscriptionPlanPayment(
                                            businessId: _businessId,
                                            dashboard: widget.dashboard,
                                            amount: monthlyPrice,
                                            planName: 'Monthly Subscription (₹${monthlyPrice.toStringAsFixed(0)}/mo)',
                                            purpose: 'MONTHLY_SUBSCRIPTION',
                                          );
                                    },
                              icon: Icon(
                                hasActiveSubscription ? Icons.check_circle : Icons.payment,
                                color: Colors.black87,
                              ),
                              label: Text(
                                hasActiveSubscription
                                    ? 'SUBSCRIPTION ACTIVE${activeSub.endDate != null ? ' (UNTIL ${activeSub.endDate})' : ''}'
                                    : 'PAY & SUBSCRIBE FOR ₹${monthlyPrice.toStringAsFixed(2)} / MONTH',
                                style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.amber,
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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
                color: isDark ? Colors.white70 : Colors.white.withValues(alpha: 0.9),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBenefitsSection(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF252525) : Colors.amber.shade50.withValues(alpha: 0.6),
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
                child: const Icon(Icons.workspace_premium, color: Colors.black87, size: 20),
              ),
              const SizedBox(width: 10),
              const Text(
                'UNLIMITED PLAN BENEFITS',
                style: TextStyle(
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
            title: 'Unlimited Product Creation',
            subtitle: 'Add & showcase unlimited products on your storefront without limits.',
          ),
          _buildBenefitTile(
            icon: Icons.home_repair_service_outlined,
            color: Colors.purple,
            title: 'Unlimited Service Creation',
            subtitle: 'Create and offer unlimited business services to local customers.',
          ),
          _buildBenefitTile(
            icon: Icons.video_library_outlined,
            color: Colors.pink,
            title: 'Unlimited Reel Posting',
            subtitle: 'Post unlimited promotional video reels to engage customers.',
          ),
          _buildBenefitTile(
            icon: Icons.shopping_bag_outlined,
            color: Colors.green,
            title: 'Unlimited Order Creation',
            subtitle: 'Accept and manage unlimited customer orders seamlessly.',
          ),
          _buildBenefitTile(
            icon: Icons.receipt_long_outlined,
            color: Colors.orange,
            title: 'Unlimited Receipt Creation',
            subtitle: 'Generate & share unlimited GST / digital sales receipts.',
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
  static void show(BuildContext context, {required Map<String, dynamic> dashboard}) {
    context.pushNamed(
      'subscription-plans',
      extra: dashboard,
    );
  }
}
