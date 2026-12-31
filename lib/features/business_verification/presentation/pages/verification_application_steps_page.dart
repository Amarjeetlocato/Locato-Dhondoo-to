import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/theme/app_theme.dart';
import 'package:locato/features/business_verification/presentation/controllers/verification_controller.dart';
import 'package:locato/features/business_verification/presentation/widgets/verification_progress_tracker.dart';

/// 📄 PAGE 2: In-Progress Application & Live Steps Tracker
/// Shown to merchants who HAVE ALREADY PAID and are tracking their application progress.
class VerificationApplicationStepsPage extends ConsumerStatefulWidget {
  final String businessId;
  final String businessName;
  final Map<String, dynamic>? dashboard;
  final String? paymentId;

  const VerificationApplicationStepsPage({
    super.key,
    required this.businessId,
    required this.businessName,
    this.dashboard,
    this.paymentId,
  });

  @override
  ConsumerState<VerificationApplicationStepsPage> createState() =>
      _VerificationApplicationStepsPageState();
}

class _VerificationApplicationStepsPageState
    extends ConsumerState<VerificationApplicationStepsPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(verificationDashboardControllerProvider(widget.businessId)
              .notifier)
          .loadOrInitDashboard(
            businessId: widget.businessId,
          );
    });
  }

  void _showAddDocumentDialog(
    BuildContext context,
    String businessId,
    String applicationId,
  ) {
    String selectedType = 'BUSINESS_REGISTRATION';
    final nameCtrl = TextEditingController();
    final numberCtrl = TextEditingController();

    final docTypes = [
      {
        'key': 'BUSINESS_REGISTRATION',
        'label': 'Business Registration / License'
      },
      {'key': 'TAX_CERTIFICATE', 'label': 'Tax / GST Certificate'},
      {'key': 'IDENTITY_PROOF', 'label': 'Government Identity Proof'},
      {'key': 'ADDRESS_PROOF', 'label': 'Business Address Proof'},
      {'key': 'TRADE_LICENSE', 'label': 'Trade / FSSAI License'},
      {'key': 'OTHER', 'label': 'Other Supporting Document'},
    ];

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Add Business Document',
              style: TextStyle(fontWeight: FontWeight.bold)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Select Document Type:',
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                const SizedBox(height: 6),
                DropdownButtonFormField<String>(
                  initialValue: selectedType,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                  items: docTypes
                      .map((t) => DropdownMenuItem(
                            value: t['key'],
                            child: Text(t['label']!,
                                style: const TextStyle(fontSize: 13)),
                          ))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) setDialogState(() => selectedType = val);
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Document Name (Optional)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: numberCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Document Number / ID (Optional)',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(context.l10n.cancel),
            ),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(dialogContext);
                ref
                    .read(verificationDashboardControllerProvider(
                            widget.businessId)
                        .notifier)
                    .uploadDocument(
                      businessId: businessId,
                      applicationId: applicationId,
                      documentType: selectedType,
                      documentName: nameCtrl.text.trim().isNotEmpty
                          ? nameCtrl.text.trim()
                          : selectedType,
                      documentNumber: numberCtrl.text.trim(),
                    );
              },
              icon: const Icon(Icons.upload_file, size: 18),
              label: const Text('Upload Document'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state =
        ref.watch(verificationDashboardControllerProvider(widget.businessId));

    if (state.isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Verification Application Steps'),
          centerTitle: true,
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (state.errorMessage != null && state.verification == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Verification Application Steps'),
          centerTitle: true,
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 48, color: Colors.red),
                const SizedBox(height: 12),
                Text('Failed to load application status: ${state.errorMessage}',
                    textAlign: TextAlign.center),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    ref
                        .read(verificationDashboardControllerProvider(
                                widget.businessId)
                            .notifier)
                        .loadOrInitDashboard(businessId: widget.businessId);
                  },
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final verif = state.verification;
    final app = state.application;
    final docs = state.documents;
    final appId =
        (verif?.applicationId != null && verif!.applicationId.isNotEmpty)
            ? verif.applicationId
            : ((app?.applicationId != null && app!.applicationId.isNotEmpty)
                ? app.applicationId
                : (widget.paymentId != null && widget.paymentId!.isNotEmpty
                    ? widget.paymentId!
                    : 'APP_${widget.businessId}'));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Verification Application Steps'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh Status',
            onPressed: () {
              ref
                  .read(
                      verificationDashboardControllerProvider(widget.businessId)
                          .notifier)
                  .loadOrInitDashboard(
                    businessId: widget.businessId,
                  );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Application Received Header Card (Payment Verified Badge)
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: Colors.green.shade300, width: 1.2),
                ),
                color: Colors.green.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.green.shade600,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.check_circle,
                            color: Colors.white, size: 28),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Row(
                              children: [
                                Text(
                                  'Payment Received & Verified',
                                  style: TextStyle(
                                    color: Colors.green,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                                SizedBox(width: 4),
                                Icon(Icons.verified_user,
                                    color: Colors.green, size: 16),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Application ID: $appId',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey.shade800,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Merchant: ${widget.businessName}',
                              style: TextStyle(
                                  fontSize: 11, color: Colors.grey.shade700),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // 2. Live Application Step Pipeline Tracker
              const Text(
                'Application Status Pipeline',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              if (verif != null)
                VerificationProgressTracker(
                  verification: verif,
                ),

              const SizedBox(height: 20),

              // 3. Supporting Documents Card
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: const BorderSide(color: AppTheme.borderColor),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Supporting Business Documents',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 15),
                              ),
                              Text(
                                'GST, License, ID Proof (Speeds up admin review)',
                                style:
                                    TextStyle(fontSize: 11, color: Colors.grey),
                              ),
                            ],
                          ),
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.primaryColor,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 6),
                              visualDensity: VisualDensity.compact,
                            ),
                            onPressed: () => _showAddDocumentDialog(
                                context, widget.businessId, appId),
                            icon: const Icon(Icons.add, size: 16),
                            label: const Text('Add Doc',
                                style: TextStyle(fontSize: 12)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      if (docs.isEmpty)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            'No optional documents uploaded yet. (Video & Premises review is active)',
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                            textAlign: TextAlign.center,
                          ),
                        )
                      else
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: docs.length,
                          separatorBuilder: (_, __) =>
                              const Divider(height: 12),
                          itemBuilder: (context, idx) {
                            final doc = docs[idx];
                            return ListTile(
                              dense: true,
                              contentPadding: EdgeInsets.zero,
                              leading: const Icon(Icons.description_outlined,
                                  color: AppTheme.primaryColor),
                              title: Text(doc.documentName ?? doc.documentType,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)),
                              subtitle: Text(
                                  'Type: ${doc.documentType} • ID: ${doc.documentNumber ?? "N/A"}'),
                              trailing: Icon(
                                doc.isApproved
                                    ? Icons.check_circle
                                    : Icons.hourglass_top,
                                color: doc.isApproved
                                    ? Colors.green
                                    : Colors.orange,
                                size: 18,
                              ),
                            );
                          },
                        ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // 4. Admin Review Info Notice
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.blue.shade200),
                ),
                child: Row(
                  children: [
                    Icon(Icons.info_outline,
                        color: Colors.blue.shade700, size: 22),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Our verification team is reviewing your physical premises video. '
                        'Once approved, your Official Verified Badge will automatically activate across search, explore, and reels!',
                        style: TextStyle(
                            fontSize: 12, color: Colors.blue.shade900),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
