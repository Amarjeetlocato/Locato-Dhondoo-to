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
                    labelText: 'Preferred Appointment Date & Time',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.calendar_today_outlined),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: notesCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Requirements / Notes (Optional)',
                    border: OutlineInputBorder(),
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: isSubmitting
                      ? null
                      : () async {
                          if (nameCtrl.text.trim().isEmpty || phoneCtrl.text.trim().isEmpty) {
                            ScaffoldMessenger.of(formContext).showSnackBar(
                              const SnackBar(content: Text('Please fill name and phone number')),
                            );
                            return;
                          }

                          setFormState(() => isSubmitting = true);
                          try {
                            final dio = ref.read(dioProvider);
                            await dio.post(
                              '/api/business-operations/appointments',
                              data: {
                                'businessId': _businessId,
                                'contactName': nameCtrl.text.trim(),
                                'phone': phoneCtrl.text.trim(),
                                'email': emailCtrl.text.trim(),
                                'preferredDate': dateCtrl.text.trim(),
                                'notes': notesCtrl.text.trim(),
                              },
                            );

                            if (mounted) {
                              Navigator.pop(formContext);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('✅ Enterprise appointment requested! Our team will contact you.'),
                                  backgroundColor: Colors.green,
                                ),
                              );
                            }
                          } catch (e) {
                            setFormState(() => isSubmitting = false);
                            if (mounted) {
                              ScaffoldMessenger.of(formContext).showSnackBar(
                                SnackBar(content: Text('Appointment request failed: $e')),
                              );
                            }
                          }
                        },
                  icon: isSubmitting
                      ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                      : const Icon(Icons.send),
                  label: Text(isSubmitting ? 'Submitting...' : 'SUBMIT APPOINTMENT REQUEST'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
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
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Unlimited Subscription Plans',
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

            const SizedBox(height: 16),

            // Plan 1: Daily Access Pass (₹10.00 / day)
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
                  const Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        '₹10.00',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      SizedBox(width: 4),
                      Text(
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
                      onPressed: () {
                        Navigator.pop(context);
                        ref
                            .read(businessVerificationControllerProvider(_businessId).notifier)
                            .initiateSubscriptionPlanPayment(
                              businessId: _businessId,
                              dashboard: widget.dashboard,
                              amount: 10.00,
                              planName: 'Daily Pass (₹10/day)',
                              purpose: 'DAILY_PASS_10',
                            );
                      },
                      icon: const Icon(Icons.payment, color: Colors.deepOrange),
                      label: const Text(
                        'ACTIVATE DAILY PASS (₹10.00 / DAY)',
                        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.deepOrange),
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

            // Plan 2: Monthly Unlimited Subscription (₹299.00 / month)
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
                        onPressed: () {
                          Navigator.pop(context);
                          ref
                              .read(businessVerificationControllerProvider(_businessId).notifier)
                              .initiateSubscriptionPlanPayment(
                                businessId: _businessId,
                                dashboard: widget.dashboard,
                                amount: 299.00,
                                planName: 'Monthly Subscription (₹299/mo)',
                                purpose: 'MONTHLY_SUBSCRIPTION_299',
                              );
                        },
                        icon: const Icon(Icons.payment, color: Colors.black87),
                        label: const Text(
                          'SUBSCRIBE FOR ₹299.00 / MONTH',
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

            // Plan 3: Enterprise Plan (Custom Appointment)
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF2C2C2C) : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'ENTERPRISE',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Colors.indigo,
                          letterSpacing: 1,
                        ),
                      ),
                      Icon(Icons.business, color: Colors.indigo, size: 24),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Multi-Branch & Custom Setup',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Dedicated Account Manager & Bulk Management',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  const SizedBox(height: 12),
                  _buildFeatureRow('Multi-Store Branch Management', isDark: isDark),
                  _buildFeatureRow('Dedicated Account Executive', isDark: isDark),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        _showEnterpriseAppointmentForm(context);
                      },
                      icon: const Icon(Icons.calendar_today, color: Colors.indigo),
                      label: const Text(
                        'Book Enterprise Appointment',
                        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.indigo),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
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
            color: isDark ? Colors.indigo.shade300 : Colors.amber.shade400,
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
}
