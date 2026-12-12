import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/config/environment_config.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/core/utils/auto_semantics.dart';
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

            // Plan Selection Header
            Text(
              'Select Verification Plan',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 12),

            // Offer Option 1: Combo Bundle (Verification + 1 Month Subscription)
            InkWell(
              onTap: () => paymentController.selectPlan(isCombo: true),
              borderRadius: BorderRadius.circular(18),
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: paymentState.isComboSelected
                      ? const LinearGradient(
                          colors: [Color(0xFF1E3A8A), Color(0xFF3B82F6)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        )
                      : null,
                  color: paymentState.isComboSelected
                      ? null
                      : (isDark ? Colors.grey[900] : Colors.white),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: paymentState.isComboSelected
                        ? Colors.blue.shade400
                        : Colors.grey.shade400,
                    width: paymentState.isComboSelected ? 2.5 : 1,
                  ),
                  boxShadow: paymentState.isComboSelected
                      ? [
                          BoxShadow(
                            color: Colors.blue.withValues(alpha: 0.3),
                            blurRadius: 12,
                            spreadRadius: 2,
                            offset: const Offset(0, 4),
                          ),
                        ]
                      : null,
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
                            color: paymentState.isComboSelected
                                ? Colors.amber
                                : Colors.amber.shade700,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'RECOMMENDED • SAVE ₹49',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 11,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                        Icon(
                          paymentState.isComboSelected
                              ? Icons.radio_button_checked
                              : Icons.radio_button_off,
                          color: paymentState.isComboSelected
                              ? Colors.white
                              : Colors.grey,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          '₹399.00',
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w900,
                            color: paymentState.isComboSelected
                                ? Colors.white
                                : theme.colorScheme.onSurface,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '₹448.00',
                          style: TextStyle(
                            fontSize: 15,
                            decoration: TextDecoration.lineThrough,
                            color: paymentState.isComboSelected
                                ? Colors.white70
                                : Colors.grey,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Verification + 1-Month Subscription Combo',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: paymentState.isComboSelected
                            ? Colors.white
                            : theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '• Official Verification Badge review\n'
                      '• 1 Month Full Access: Unlimited products, reels & delivery\n'
                      '• Refund Policy: ₹250.00 returned upon cancellation (₹149 verification fee retained)',
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.4,
                        color: paymentState.isComboSelected
                            ? Colors.white.withValues(alpha: 0.9)
                            : theme.colorScheme.onSurface.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),

            // Offer Option 2: Verification Only
            InkWell(
              onTap: () => paymentController.selectPlan(isCombo: false),
              borderRadius: BorderRadius.circular(18),
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: !paymentState.isComboSelected
                      ? const LinearGradient(
                          colors: [Color(0xFF374151), Color(0xFF1F2937)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        )
                      : null,
                  color: !paymentState.isComboSelected
                      ? null
                      : (isDark ? Colors.grey[900] : Colors.white),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: !paymentState.isComboSelected
                        ? Colors.blue.shade400
                        : Colors.grey.shade400,
                    width: !paymentState.isComboSelected ? 2.5 : 1,
                  ),
                  boxShadow: !paymentState.isComboSelected
                      ? [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.2),
                            blurRadius: 10,
                            spreadRadius: 2,
                            offset: const Offset(0, 4),
                          ),
                        ]
                      : null,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'STANDARD',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                            color: Colors.grey,
                          ),
                        ),
                        Icon(
                          !paymentState.isComboSelected
                              ? Icons.radio_button_checked
                              : Icons.radio_button_off,
                          color: !paymentState.isComboSelected
                              ? Colors.white
                              : Colors.grey,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '₹149.00',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w900,
                        color: !paymentState.isComboSelected
                            ? Colors.white
                            : theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Verification Only',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: !paymentState.isComboSelected
                            ? Colors.white
                            : theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '• One-time verification processing fee\n'
                      '• Admin review for verified badge\n'
                      '• Strictly non-refundable',
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.4,
                        color: !paymentState.isComboSelected
                            ? Colors.white.withValues(alpha: 0.9)
                            : theme.colorScheme.onSurface.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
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
              title: 'Subscription & Growth',
              subtitle: 'Access unlimited products, reels, and delivery capabilities.',
            ),
            const SizedBox(height: 12),

            // Dynamic Refund Policy Card based on selected plan
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: paymentState.isComboSelected
                    ? (isDark ? const Color(0xFF1E293B) : const Color(0xFFEFF6FF))
                    : (isDark ? Colors.red.shade900.withValues(alpha: 0.2) : Colors.red.shade50),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: paymentState.isComboSelected ? Colors.blue.shade300 : Colors.red.shade300,
                  width: 1.5,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        paymentState.isComboSelected ? Icons.verified_user : Icons.warning_amber_rounded,
                        color: paymentState.isComboSelected ? Colors.blue.shade700 : Colors.red.shade700,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        paymentState.isComboSelected
                            ? 'Combo Offer Refund Policy'
                            : 'Non-Refundable Policy',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: paymentState.isComboSelected ? Colors.blue.shade800 : Colors.red.shade700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    paymentState.isComboSelected
                        ? 'If you cancel the subscription plan, ₹250.00 is refunded to your payment method. The ₹149 verification processing fee is non-refundable and will be retained.'
                        : 'The ₹149 verification fee is non-refundable, even if your verification application is rejected. If the admin requests corrected evidence, you may resubmit without extra charge.',
                    style: TextStyle(
                      fontSize: 12,
                      color: paymentState.isComboSelected
                          ? (isDark ? Colors.blue.shade100 : Colors.blue.shade900)
                          : (isDark ? Colors.red.shade100 : Colors.red.shade900),
                      height: 1.4,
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
            _buildStepTile(number: '1', title: 'Review guidelines and select your plan.'),
            _buildStepTile(
              number: '2',
              title: paymentState.isComboSelected
                  ? 'Pay ₹399.00 (Verification + 1 Month Subscription) via Razorpay.'
                  : 'Pay ₹149.00 verification fee via Razorpay.',
            ),
            _buildStepTile(number: '3', title: 'Submit business documents (GST/Registration/ID proof).'),
            _buildStepTile(number: '4', title: 'Once documents approved, upload 15-30s shop video.'),
            _buildStepTile(number: '5', title: 'Admin review & official business verification badge!'),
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
                    paymentState.isComboSelected
                        ? 'I have read and agree to the guidelines. I understand that out of ₹399, ₹250 is refundable if subscription is cancelled, while ₹149 verification fee is non-refundable.'
                        : 'I have read and understood the verification guidelines. I understand that the ₹149 verification fee is non-refundable, even if my application is not approved.',
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, height: 1.4),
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
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                      )
                    : const Icon(Icons.payment),
                label: Text(
                  paymentState.isLoading
                      ? 'Processing Billing Transaction...'
                      : (paymentState.isComboSelected
                          ? 'Pay ₹399.00 & Continue'
                          : 'Pay ₹149.00 & Continue'),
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
          Text(
            '₹${(transaction?.amount ?? (paymentState.isComboSelected ? 399.00 : 149.00)).toStringAsFixed(2)} payment initiated. In the next verification phase, you will submit your business documents and video evidence for admin review.',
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
              label: const Text('Continue to Verification Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                backgroundColor: Colors.green.shade800,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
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
