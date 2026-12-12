import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/utils/auto_semantics.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/billing/presentation/controllers/billing_controller.dart';

class SubscriptionPlansModal extends ConsumerStatefulWidget {
  final Map<String, dynamic> dashboard;

  const SubscriptionPlansModal({
    super.key,
    required this.dashboard,
  });

  static void show(BuildContext context, {required Map<String, dynamic> dashboard}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => SubscriptionPlansModal(dashboard: dashboard),
    );
  }

  @override
  ConsumerState<SubscriptionPlansModal> createState() => _SubscriptionPlansModalState();
}

class _SubscriptionPlansModalState extends ConsumerState<SubscriptionPlansModal> {
  String get _businessId =>
      (widget.dashboard['businessId'] ?? widget.dashboard['shopId'] ?? '').toString();

  String get _businessName =>
      (widget.dashboard['businessName'] ?? widget.dashboard['shopName'] ?? 'Your Business').toString();

  bool get _isVerified =>
      widget.dashboard['isVerified'] == true ||
      widget.dashboard['verified'] == true ||
      widget.dashboard['verificationStatus']?.toString().toUpperCase() == 'VERIFICATION_APPROVED' ||
      widget.dashboard['verificationStatus']?.toString().toUpperCase() == 'APPROVED';

  void _showEnterpriseAppointmentForm(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final nameCtrl = TextEditingController(
      text: (widget.dashboard['ownerName'] ?? widget.dashboard['contactName'] ?? '').toString(),
    );
    final phoneCtrl = TextEditingController(
      text: (widget.dashboard['mobileNumber'] ?? widget.dashboard['phone'] ?? '').toString(),
    );
    final emailCtrl = TextEditingController(
      text: (widget.dashboard['email'] ?? '').toString(),
    );
    final dateCtrl = TextEditingController(
      text: 'Tomorrow at 2:00 PM',
    );
    final notesCtrl = TextEditingController();

    bool isSubmitting = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (formContext) => StatefulBuilder(
        builder: (context, setFormState) => Container(
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 16,
            bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Icon(Icons.business_center, color: Colors.indigo, size: 28),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Request Enterprise Appointment',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            _businessName,
                            style: const TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(formContext),
                    ),
                  ],
                ),
                const Divider(height: 24),
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Contact Person Name *',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: phoneCtrl,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Mobile / Phone Number *',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.phone_outlined),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email Address',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: dateCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Preferred Meeting Date & Time',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.calendar_today_outlined),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: notesCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Business Size & Special Requirements',
                    border: OutlineInputBorder(),
                    hintText: 'e.g. 5 store chain integration, ERP setup',
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: isSubmitting
                      ? null
                      : () async {
                          if (nameCtrl.text.isEmpty || phoneCtrl.text.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(context.l10n.pleaseFillNameAndPhone)),
                            );
                            return;
                          }

                          setFormState(() => isSubmitting = true);

                          try {
                            final dio = ref.read(dioProvider);
                            final payload = {
                              'businessId': _businessId,
                              'businessName': _businessName,
                              'contactPersonName': nameCtrl.text,
                              'phone': phoneCtrl.text,
                              'email': emailCtrl.text,
                              'preferredDateTime': dateCtrl.text,
                              'notes': notesCtrl.text,
                            };

                            await dio.post(
                              '/api/business-operations/enterprise-appointments',
                              data: payload,
                            );

                            if (mounted) {
                              Navigator.pop(formContext);
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: Row(
                                    children: [
                                      Icon(Icons.check_circle, color: Colors.green),
                                      const SizedBox(width: 8),
                                      Text(context.l10n.appointmentRequested),
                                    ],
                                  ),
                                  content: const Text(
                                    'Your enterprise appointment request has been submitted successfully. '
                                    'Our enterprise account team will contact you shortly.',
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: Text(context.l10n.ok),
                                    ),
                                  ],
                                ),
                              );
                            }
                          } catch (e) {
                            if (mounted) {
                              setFormState(() => isSubmitting = false);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(context.l10n.submissionFailed(e.toString()))),
                              );
                            }
                          }
                        },
                  icon: isSubmitting
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                        )
                      : const Icon(Icons.send),
                  label: Text(
                    isSubmitting ? 'Submitting Request...' : 'Submit Appointment Request',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Subscription Plans',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        _businessName,
                        style: const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Verification Prerequisite Gate Check
              if (!_isVerified)
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.amber.shade50,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: Colors.amber.shade700, width: 2),
                  ),
                  child: Column(
                    children: [
                      Icon(Icons.verified_user_outlined, color: Colors.amber.shade900, size: 50),
                      const SizedBox(height: 12),
                      Text(
                        'Business Verification Required 🛡️',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.amber.shade900,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Your business identity must be officially verified before you can purchase or activate a subscription plan.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 13, color: Colors.black87, height: 1.4),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.pop(context);
                            final verifStatus = (widget.dashboard['verificationStatus'] ?? '').toString().toUpperCase();
                            final isPaymentCompleted = verifStatus.isNotEmpty &&
                                verifStatus != 'NOT_STARTED' &&
                                verifStatus != 'VERIFICATION_STARTED' &&
                                verifStatus != 'PAYMENT_INITIATED';

                            if (isPaymentCompleted) {
                              context.pushNamed(
                                AppRoutes.verificationDashboard,
                                extra: {
                                  'businessId': _businessId,
                                  'businessName': _businessName,
                                },
                              );
                            } else {
                              context.pushNamed(
                                AppRoutes.verifyBusiness,
                                extra: {
                                  'businessId': _businessId,
                                  'businessName': _businessName,
                                  'dashboard': widget.dashboard,
                                },
                              );
                            }
                          },
                          icon: const Icon(Icons.verified),
                          label: const Text(
                            'Go to Business Verification',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.amber.shade800,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              else ...[
                // Plan 1: Premium Plan (₹299/month)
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
                              'MOST POPULAR',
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
                        'Premium Plan',
                        style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      const Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            '₹299.00',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 32,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          SizedBox(width: 4),
                          Text(
                            '/ month',
                            style: TextStyle(color: Colors.white70, fontSize: 14),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _buildFeatureRow('Unlimited Product, Service & Reel Listings'),
                      _buildFeatureRow('Priority GPS Search & Verified Merchant Badge'),
                      _buildFeatureRow('Advanced Analytics & Direct Customer Orders'),
                      _buildFeatureRow('24/7 Priority Support'),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: AutoSemantics(
                          label: 'subscribe_299_button',
                          isButton: true,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              Navigator.pop(context);
                              ref
                                  .read(businessVerificationControllerProvider(_businessId).notifier)
                                  .toggleGuidelinesAcceptance(true);

                              ref
                                  .read(businessVerificationControllerProvider(_businessId).notifier)
                                  .initiateVerificationPayment(
                                    businessId: _businessId,
                                    dashboard: widget.dashboard,
                                  );
                            },
                            icon: const Icon(Icons.payment, color: Colors.black87),
                            label: const Text(
                              'Subscribe for ₹299.00 / month',
                              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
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
                const SizedBox(height: 16),

                // Plan 2: Enterprise Plan (Custom Appointment)
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.grey[900] : Colors.grey[100],
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.indigo.shade300, width: 2),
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
                              color: Colors.indigo.shade100,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'ENTERPRISE',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: Colors.indigo.shade900,
                              ),
                            ),
                          ),
                          const Icon(Icons.business_center, color: Colors.indigo, size: 28),
                        ],
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Enterprise Plan',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Custom Multi-Store Pricing',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.indigo),
                      ),
                      const SizedBox(height: 12),
                      _buildFeatureRow('Multi-Store & Chain Business Management', isDark: isDark, isWhiteText: false),
                      _buildFeatureRow('Dedicated Account Manager & Custom Onboarding', isDark: isDark, isWhiteText: false),
                      _buildFeatureRow('Custom API, ERP & Billing System Integration', isDark: isDark, isWhiteText: false),
                      _buildFeatureRow('Tailored Marketing & Local Campaigns', isDark: isDark, isWhiteText: false),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: AutoSemantics(
                          label: 'request_enterprise_appointment_button',
                          isButton: true,
                          child: OutlinedButton.icon(
                            onPressed: () => _showEnterpriseAppointmentForm(context),
                            icon: const Icon(Icons.calendar_month),
                            label: const Text(
                              'Request Enterprise Appointment',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              side: const BorderSide(color: Colors.indigo, width: 2),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureRow(String text, {bool isDark = false, bool isWhiteText = true}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.green, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 12,
                color: isWhiteText
                    ? Colors.white70
                    : (isDark ? Colors.white70 : Colors.black87),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
