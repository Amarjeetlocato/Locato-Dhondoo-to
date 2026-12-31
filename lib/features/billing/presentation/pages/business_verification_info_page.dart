import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/config/environment_config.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/core/utils/auto_semantics.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/features/billing/presentation/controllers/billing_controller.dart';
import 'package:locato/features/billing/presentation/controllers/billing_plan_price_controller.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';

class BusinessVerificationInfoPage extends ConsumerStatefulWidget {
  final String businessId;
  final String businessName;
  final Map<String, dynamic> dashboard;

  const BusinessVerificationInfoPage({
    super.key,
    required this.businessId,
    required this.businessName,
    required this.dashboard,
  });

  @override
  ConsumerState<BusinessVerificationInfoPage> createState() =>
      _BusinessVerificationInfoPageState();
}

class _BusinessVerificationInfoPageState
    extends ConsumerState<BusinessVerificationInfoPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final status = (widget.dashboard['verificationStatus'] ?? '')
          .toString()
          .toUpperCase();
      if (status.isNotEmpty &&
          status != 'NOT_STARTED' &&
          status != 'VERIFICATION_STARTED' &&
          status != 'PAYMENT_INITIATED') {
        debugPrint(
            '🔄 [VERIFICATION INFO] Payment already completed ($status). Auto-redirecting to Dashboard...');
        if (mounted) {
          context.pushReplacementNamed(
            AppRoutes.verificationDashboard,
            extra: {
              'businessId': widget.businessId,
              'businessName': widget.businessName,
            },
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = context.l10n;

    final paymentState = ref.watch(
      businessVerificationControllerProvider(widget.businessId),
    );

    final paymentController = ref.read(
      businessVerificationControllerProvider(widget.businessId).notifier,
    );

    final prices = ref.watch(billingPlanPricesProvider).value ?? const {};
    final verificationPrice = prices['verification'] ?? 149.0;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          l10n.businessVerificationPlan,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: theme.scaffoldBackgroundColor,
        foregroundColor: theme.colorScheme.onSurface,
        elevation: 0,
        actions: [
          PageGuideIconButton(
            youtubeUrl: EnvironmentConfig.youtubeMyShopGuide,
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Business Header Badge
            Builder(
              builder: (context) {
                final cachedShop = ref
                    .watch(resolvedShopProfileProvider(widget.businessId))
                    .value;
                final custProfile =
                    ref.watch(customerProfileControllerProvider).value;
                final logoUrl = cachedShop?['logoUrl']?.toString() ??
                    cachedShop?['logo_url']?.toString() ??
                    custProfile?.logoUrl ??
                    widget.dashboard['logoUrl']?.toString();

                final appId = widget.dashboard['applicationId']?.toString() ??
                    widget.dashboard['appId']?.toString() ??
                    widget.businessId;

                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.grey[900] : Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.blue.shade300, width: 1.5),
                  ),
                  child: Row(
                    children: [
                      if (logoUrl != null &&
                          logoUrl.trim().isNotEmpty &&
                          logoUrl != 'null')
                        ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: SizedBox(
                            width: 48,
                            height: 48,
                            child: CommonNetworkImage(
                              imageUrl: logoUrl,
                              width: 48,
                              height: 48,
                              fit: BoxFit.cover,
                              errorWidget: Container(
                                color: Colors.blue.shade100,
                                child: const Icon(Icons.store,
                                    color: Colors.blue, size: 26),
                              ),
                            ),
                          ),
                        )
                      else
                        const CircleAvatar(
                          backgroundColor: Colors.blue,
                          radius: 24,
                          child:
                              Icon(Icons.store, color: Colors.white, size: 26),
                        ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.businessName,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'App ID: $appId',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: theme.colorScheme.onSurface
                                    .withValues(alpha: 0.7),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.amber.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          l10n.unverifiedBadge,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: Colors.amber,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 20),

            // Plan Selection Header
            Text(
              l10n.businessVerificationPlan,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 12),

            // Business Verification Plan Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1E3A8A), Color(0xFF3B82F6)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withValues(alpha: 0.3),
                    blurRadius: 12,
                    spreadRadius: 2,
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
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          l10n.officialVerificationBadge,
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 10,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      const Icon(Icons.verified, color: Colors.amber, size: 28),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '₹${verificationPrice.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.businessVerificationPlan,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    l10n.officialVerificationFeatures,
                    style: const TextStyle(
                      fontSize: 12,
                      height: 1.5,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Benefits of Verification Section
            Text(
              l10n.benefitsOfVerification,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 12),
            _buildBenefitTile(
              icon: Icons.badge_outlined,
              title: l10n.verifiedBusinessStatus,
              subtitle: l10n.verifiedBusinessStatusSub,
            ),
            _buildBenefitTile(
              icon: Icons.verified_user_outlined,
              title: l10n.identityEvidenceValidation,
              subtitle: l10n.identityEvidenceValidationSub,
            ),
            _buildBenefitTile(
              icon: Icons.workspace_premium_outlined,
              title: l10n.trustCustomerConversion,
              subtitle: l10n.trustCustomerConversionSub,
            ),
            const SizedBox(height: 12),

            // Policy Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color:
                    isDark ? const Color(0xFF1E293B) : const Color(0xFFEFF6FF),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.blue.shade300, width: 1.5),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.info_outline,
                          color: Colors.blue.shade700, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        l10n.verificationProcessingPolicy,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.verificationPolicySub(
                        verificationPrice.toStringAsFixed(0)),
                    style: TextStyle(
                      fontSize: 12,
                      color:
                          isDark ? Colors.blue.shade100 : Colors.blue.shade900,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Verification Process Steps
            Text(
              l10n.verificationProcessTitle,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 12),
            _buildStepTile(number: '1', title: l10n.verificationStep1),
            _buildStepTile(
              number: '2',
              title:
                  l10n.verificationStep2(verificationPrice.toStringAsFixed(2)),
            ),
            _buildStepTile(number: '3', title: l10n.verificationStep3),
            _buildStepTile(number: '4', title: l10n.verificationStep4),
            _buildStepTile(number: '5', title: l10n.verificationStep5),
            const SizedBox(height: 24),

            // Mandatory Guidelines Checkbox
            Material(
              color: isDark ? Colors.grey[900] : Colors.grey[100],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(
                  color: paymentState.isGuidelinesAccepted
                      ? Colors.blue
                      : Colors.grey.shade400,
                  width: paymentState.isGuidelinesAccepted ? 2 : 1,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: CheckboxListTile(
                  value: paymentState.isGuidelinesAccepted,
                  onChanged: (val) {
                    paymentController.toggleGuidelinesAcceptance(val == true);
                  },
                  activeColor: Colors.blue,
                  title: Text(
                    l10n.verificationGuidelinesAgreement,
                    style: const TextStyle(
                        fontSize: 12, fontWeight: FontWeight.w600, height: 1.4),
                  ),
                  controlAffinity: ListTileControlAffinity.leading,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Error Display if failed
            if (paymentState.errorMessage != null)
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.error_outline, color: Colors.red),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        paymentState.errorMessage!,
                        style: const TextStyle(
                            color: Colors.red,
                            fontSize: 12,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    IconButton(
                      icon:
                          const Icon(Icons.close, size: 18, color: Colors.red),
                      onPressed: paymentController.resetError,
                    ),
                  ],
                ),
              ),

            // Success Confirmation View
            if (paymentState.step == VerificationPaymentStep.paymentSuccess ||
                paymentState.step == VerificationPaymentStep.paymentCreated)
              _buildSuccessCard(context, paymentState)
            else
              // Pay Action Button
              ElevatedButton.icon(
                onPressed: paymentState.canInitiatePayment
                    ? () {
                        paymentController.initiateVerificationPayment(
                          businessId: widget.businessId,
                          dashboard: widget.dashboard,
                        );
                      }
                    : null,
                icon: paymentState.isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2),
                      )
                    : const Icon(Icons.payment),
                label: Text(
                  paymentState.isLoading
                      ? l10n.processingBillingTransaction
                      : l10n.payAndContinueVerification(
                          verificationPrice.toStringAsFixed(2)),
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  backgroundColor: Colors.blue.shade800,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: Colors.grey.shade400,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  elevation: 0,
                ),
              ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildBenefitTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Colors.blue.shade800, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepTile({required String number, required String title}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 12,
            backgroundColor: Colors.grey.shade300,
            child: Text(
              number,
              style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessCard(
      BuildContext context, BusinessVerificationPaymentState paymentState) {
    final payment = paymentState.payment;
    final transaction = paymentState.transaction;
    final l10n = context.l10n;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.green, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Icon(Icons.check_circle, color: Colors.green, size: 50),
          const SizedBox(height: 12),
          Text(
            l10n.paymentInitiationVerified,
            textAlign: TextAlign.center,
            style: const TextStyle(
                fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green),
          ),
          const SizedBox(height: 8),
          Text(
            'Transaction ID: ${transaction?.id ?? 'Created'}',
            textAlign: TextAlign.center,
            style: const TextStyle(
                fontSize: 12,
                color: Colors.black87,
                fontWeight: FontWeight.w600),
          ),
          if (payment?.gatewayOrderId != null)
            Text(
              'Gateway Order ID: ${payment!.gatewayOrderId}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
          const SizedBox(height: 12),
          Text(
            '₹${(payment?.amount ?? transaction?.amount ?? 0.0).toStringAsFixed(2)} payment completed. In the next verification phase, you will submit your business documents and video evidence for admin review.',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12, color: Colors.black87),
          ),
          const SizedBox(height: 16),
          AutoSemantics(
            label: 'continue_to_verification_dashboard_button',
            isButton: true,
            child: ElevatedButton.icon(
              onPressed: () {
                context.pushNamed(
                  AppRoutes.verificationDashboard,
                  extra: {
                    'businessId': widget.businessId,
                    'businessName': widget.businessName,
                    'dashboard': widget.dashboard,
                  },
                );
              },
              icon: const Icon(Icons.verified_user),
              label: Text(l10n.continueToVerificationDashboard,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                backgroundColor: Colors.green.shade800,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.backToBusinessManagement,
                style: const TextStyle(color: Colors.black54)),
          ),
        ],
      ),
    );
  }
}
