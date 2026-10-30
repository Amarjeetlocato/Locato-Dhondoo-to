import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/config/environment_config.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/features/billing/presentation/controllers/billing_controller.dart';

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
      final status = (widget.dashboard['verificationStatus'] ?? '').toString().toUpperCase();
      if (status.isNotEmpty &&
          status != 'NOT_STARTED' &&
          status != 'VERIFICATION_STARTED' &&
          status != 'PAYMENT_INITIATED') {
        debugPrint('🔄 [VERIFICATION INFO] Payment already completed ($status). Auto-redirecting to Dashboard...');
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

    final paymentState = ref.watch(
      businessVerificationControllerProvider(widget.businessId),
    );

    final paymentController = ref.read(
      businessVerificationControllerProvider(widget.businessId).notifier,
    );

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text(
          'Business Verification',
          style: TextStyle(fontWeight: FontWeight.bold),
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
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark ? Colors.grey[900] : Colors.blue.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.blue.shade300, width: 1.5),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.blue,
                    radius: 22,
                    child: const Icon(Icons.store, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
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
                        const SizedBox(height: 2),
                        Text(
                          'Business ID: ${widget.businessId}',
                          style: TextStyle(
                            fontSize: 12,
                            color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.amber.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Unverified',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Colors.amber,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Verification Fee Banner Card
            Container(
              padding: const EdgeInsets.all(20),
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
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Verification Fee',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Icon(Icons.verified, color: Colors.amber, size: 24),
                    ],
                  ),
                  SizedBox(height: 8),
                  Text(
                    '₹149.00',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'One-time verification processing fee',
                    style: TextStyle(color: Colors.white60, fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Benefits of Verification Section
            Text(
              'Benefits of Verification',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 12),
            _buildBenefitTile(
              icon: Icons.badge_outlined,
              title: 'Verified Business Status',
              subtitle: 'Gain official verified merchant status after successful admin approval.',
            ),
            _buildBenefitTile(
              icon: Icons.verified_user_outlined,
              title: 'Identity & Evidence Validation',
              subtitle: 'Authenticates your business registration, address proof, and shop video.',
            ),
            _buildBenefitTile(
              icon: Icons.workspace_premium_outlined,
              title: 'Subscription Eligibility',
              subtitle: 'Verified businesses become eligible to purchase a subscription for premium features.',
            ),
            const SizedBox(height: 12),

            // Important Distinction Alert Card
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: isDark ? Colors.amber.shade900.withValues(alpha: 0.3) : Colors.amber.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.amber.shade700, width: 1),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline, color: Colors.amber.shade800, size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Verification establishes your business’s verified status after admin approval. '
                      'Verification alone does not unlock unlimited usage or delivery. An eligible verified '
                      'business with an active subscription can access unlimited products, reels, services, and delivery features.',
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark ? Colors.amber.shade100 : Colors.amber.shade900,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Verification Process Steps
            Text(
              'Verification Process',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 12),
            _buildStepTile(number: '1', title: 'Review guidelines and accept terms.'),
            _buildStepTile(number: '2', title: 'Pay the ₹149.00 verification processing fee via Razorpay.'),
            _buildStepTile(number: '3', title: 'Submit business documents (GST/Registration/ID proof).'),
            _buildStepTile(number: '4', title: 'Once documents approved, upload 15-30s shop video.'),
            _buildStepTile(number: '5', title: 'Admin review & official business verification badge!'),
            const SizedBox(height: 24),

            // Non-Refundable Policy Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark ? Colors.red.shade900.withValues(alpha: 0.2) : Colors.red.shade50,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.red.shade300, width: 1.5),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.warning_amber_rounded, color: Colors.red.shade700, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'Non-Refundable Policy',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.red.shade700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'The ₹149 verification fee is non-refundable, even if your verification application is rejected. '
                    'If the admin requests corrected or additional evidence, you may be able to resubmit it according to the verification rules.',
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark ? Colors.red.shade100 : Colors.red.shade900,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Mandatory Guidelines Checkbox
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: isDark ? Colors.grey[900] : Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: paymentState.isGuidelinesAccepted
                      ? Colors.blue
                      : Colors.grey.shade400,
                  width: paymentState.isGuidelinesAccepted ? 2 : 1,
                ),
              ),
              child: CheckboxListTile(
                value: paymentState.isGuidelinesAccepted,
                onChanged: (val) {
                  paymentController.toggleGuidelinesAcceptance(val == true);
                },
                activeColor: Colors.blue,
                title: const Text(
                  'I have read and understood the verification guidelines. '
                  'I understand that the ₹149 verification fee is non-refundable, even if my application is not approved.',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, height: 1.4),
                ),
                controlAffinity: ListTileControlAffinity.leading,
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
                        style: const TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.bold),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, size: 18, color: Colors.red),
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
              // Pay ₹149 Action Button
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
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                      )
                    : const Icon(Icons.payment),
                label: Text(
                  paymentState.isLoading
                      ? 'Processing Billing Transaction...'
                      : 'Pay ₹149.00 & Continue',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  backgroundColor: Colors.blue.shade800,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: Colors.grey.shade400,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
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
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.black87),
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

  Widget _buildSuccessCard(BuildContext context, BusinessVerificationPaymentState paymentState) {
    final payment = paymentState.payment;
    final transaction = paymentState.transaction;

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
          const Text(
            'Payment Initiation Verified',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green),
          ),
          const SizedBox(height: 8),
          Text(
            'Transaction ID: ${transaction?.id ?? 'Created'}',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12, color: Colors.black87, fontWeight: FontWeight.w600),
          ),
          if (payment?.gatewayOrderId != null)
            Text(
              'Gateway Order ID: ${payment!.gatewayOrderId}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
          const SizedBox(height: 12),
          const Text(
            '₹149.00 payment initiated. In the next verification phase, you will submit your business documents and video evidence for admin review.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: Colors.black87),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {
              context.push(
                '${AppRoutes.account}/${AppRoutes.verificationDashboard}',
                extra: widget.dashboard,
              );
            },
            icon: const Icon(Icons.verified_user),
            label: const Text('Continue to Verification Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              backgroundColor: Colors.green.shade800,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Back to Business Management', style: TextStyle(color: Colors.black54)),
          ),
        ],
      ),
    );
  }
}
