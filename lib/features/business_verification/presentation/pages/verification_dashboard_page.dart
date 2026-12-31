import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/config/environment_config.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/features/business_verification/domain/models/business_verification.dart';
import 'package:locato/features/business_verification/domain/models/business_document.dart';
import 'package:locato/features/business_verification/presentation/controllers/verification_controller.dart';
import 'package:locato/features/business_verification/presentation/widgets/verification_progress_tracker.dart';
import 'package:locato/features/billing/presentation/controllers/billing_controller.dart';
import 'package:locato/features/billing/presentation/controllers/billing_plan_price_controller.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';

class VerificationDashboardPage extends ConsumerStatefulWidget {
  final String businessId;
  final String businessName;
  final String? applicationId;

  const VerificationDashboardPage({
    super.key,
    required this.businessId,
    required this.businessName,
    this.applicationId,
  });

  @override
  ConsumerState<VerificationDashboardPage> createState() =>
      _VerificationDashboardPageState();
}

class _VerificationDashboardPageState
    extends ConsumerState<VerificationDashboardPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(verificationDashboardControllerProvider(widget.businessId)
              .notifier)
          .loadOrInitDashboard(
            businessId: widget.businessId,
            applicationId: widget.applicationId,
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
                      documentName:
                          nameCtrl.text.isNotEmpty ? nameCtrl.text : null,
                      documentNumber:
                          numberCtrl.text.isNotEmpty ? numberCtrl.text : null,
                    );
              },
              icon: const Icon(Icons.upload_file),
              label: Text(context.l10n.selectFileAndUpload),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final verificationPrice =
        ref.watch(billingPlanPricesProvider).value?['verification'] ?? 49.0;

    // Auto-listen to payment state to auto-reload dashboard on payment success!
    ref.listen<BusinessVerificationPaymentState>(
      businessVerificationControllerProvider(widget.businessId),
      (previous, next) {
        if (next.step == VerificationPaymentStep.paymentSuccess &&
            previous?.step != VerificationPaymentStep.paymentSuccess) {
          debugPrint(
              '🔄 [DASHBOARD] Payment success detected! Auto-reloading verification dashboard...');
          ref
              .read(verificationDashboardControllerProvider(widget.businessId)
                  .notifier)
              .loadOrInitDashboard(
                businessId: widget.businessId,
                applicationId: widget.applicationId,
              );
        }
      },
    );

    final dashState = ref.watch(
      verificationDashboardControllerProvider(widget.businessId),
    );

    final controller = ref.read(
      verificationDashboardControllerProvider(widget.businessId).notifier,
    );

    final verification = dashState.verification;
    final application = dashState.application;
    final String? appId = (verification?.applicationId != null &&
            verification!.applicationId.isNotEmpty)
        ? verification.applicationId
        : ((application?.applicationId != null &&
                application!.applicationId.isNotEmpty)
            ? application.applicationId
            : (widget.applicationId != null && widget.applicationId!.isNotEmpty
                ? widget.applicationId
                : null));

    if (!dashState.isLoading && appId == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Business Verification')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.warning_amber_rounded,
                    size: 54, color: Colors.amber),
                const SizedBox(height: 16),
                const Text(
                  'No Application Found',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'A valid business application is required before proceeding to verification. Please submit a business application first.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13, color: Colors.grey),
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Go Back'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final statusUpper = verification?.verificationStatus.toUpperCase() ??
        'VERIFICATION_STARTED';

    final isPaid = statusUpper != 'VERIFICATION_STARTED' &&
        statusUpper != 'NOT_STARTED' &&
        statusUpper != 'PAYMENT_INITIATED';

    final hasApprovedDoc = dashState.documents.any(
      (doc) => doc.documentStatus.toUpperCase() == 'APPROVED',
    );

    final isDocApproved = hasApprovedDoc ||
        statusUpper == 'DOCUMENT_APPROVED' ||
        statusUpper == 'VIDEO_UPLOAD_REQUIRED' ||
        statusUpper == 'VIDEO_UPLOADED' ||
        statusUpper == 'VIDEO_ADMIN_UNDER_REVIEW' ||
        statusUpper == 'VERIFICATION_APPROVED' ||
        statusUpper == 'APPROVED';

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Verification Dashboard',
            style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: theme.scaffoldBackgroundColor,
        foregroundColor: theme.colorScheme.onSurface,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh Status',
            onPressed: () => controller.loadOrInitDashboard(
              businessId: widget.businessId,
              applicationId: widget.applicationId,
            ),
          ),
          PageGuideIconButton(youtubeUrl: EnvironmentConfig.youtubeMyShopGuide),
          const SizedBox(width: 8),
        ],
      ),
      body: dashState.isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: () => controller.loadOrInitDashboard(
                businessId: widget.businessId,
                applicationId: widget.applicationId,
              ),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Business & Application Badge Card
                    Builder(
                      builder: (context) {
                        final cachedShop = ref
                            .watch(
                                resolvedShopProfileProvider(widget.businessId))
                            .value;
                        final custProfile =
                            ref.watch(customerProfileControllerProvider).value;
                        final logoUrl = cachedShop?['logoUrl']?.toString() ??
                            cachedShop?['logo_url']?.toString() ??
                            custProfile?.logoUrl;

                        return Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color:
                                isDark ? Colors.grey[900] : Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                                color: Colors.blue.shade200, width: 1.5),
                          ),
                          child: Row(
                            children: [
                              if (logoUrl != null &&
                                  logoUrl.trim().isNotEmpty &&
                                  logoUrl != 'null')
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(25),
                                  child: SizedBox(
                                    width: 50,
                                    height: 50,
                                    child: CommonNetworkImage(
                                      imageUrl: logoUrl,
                                      width: 50,
                                      height: 50,
                                      fit: BoxFit.cover,
                                      errorWidget: Container(
                                        color: Colors.blue.shade100,
                                        child: const Icon(Icons.store,
                                            color: Colors.blue, size: 28),
                                      ),
                                    ),
                                  ),
                                )
                              else
                                const CircleAvatar(
                                  radius: 25,
                                  backgroundColor: Colors.blue,
                                  child: Icon(Icons.store,
                                      color: Colors.white, size: 28),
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
                                          fontWeight: FontWeight.bold),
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
                            ],
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 16),

                    // Verification Progress Flowchart Tracker
                    VerificationProgressTracker(
                      verification: verification,
                      isDocApproved: isDocApproved,
                    ),
                    const SizedBox(height: 20),

                    // Verification Status Banner Card
                    _buildStatusBanner(context, verification),
                    const SizedBox(height: 20),

                    // Step 1: Verification Fee Banner (if unpaid status)
                    if (verification?.verificationStatus.toUpperCase() ==
                            'VERIFICATION_STARTED' ||
                        verification?.verificationStatus.toUpperCase() ==
                            'NOT_STARTED' ||
                        verification?.verificationStatus.toUpperCase() ==
                            'PAYMENT_INITIATED')
                      Container(
                        margin: const EdgeInsets.only(bottom: 20),
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF1A237E), Color(0xFF283593)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.withValues(alpha: 0.2),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Step 1: Verification Fee',
                                  style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold),
                                ),
                                Icon(Icons.workspace_premium,
                                    color: Colors.amber, size: 22),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '₹${verificationPrice.toStringAsFixed(2)} One-time Fee',
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w900),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Pay the ₹${verificationPrice.toStringAsFixed(0)} processing fee to unlock business document upload & video verification.',
                              style: const TextStyle(
                                  color: Colors.white70, fontSize: 12),
                            ),
                            const SizedBox(height: 14),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                onPressed: () async {
                                  final billingCtrl = ref.read(
                                    businessVerificationControllerProvider(
                                            widget.businessId)
                                        .notifier,
                                  );
                                  billingCtrl.toggleGuidelinesAcceptance(true);
                                  await billingCtrl.initiateVerificationPayment(
                                    businessId: widget.businessId,
                                    dashboard: {
                                      'businessId': widget.businessId,
                                      'businessName': widget.businessName
                                    },
                                  );
                                  // Refresh dashboard status
                                  await controller.loadOrInitDashboard(
                                    businessId: widget.businessId,
                                    applicationId: widget.applicationId,
                                  );
                                },
                                icon: const Icon(Icons.payment,
                                    color: Colors.black87),
                                label: Text(
                                  'Pay ₹${verificationPrice.toStringAsFixed(2)} via Razorpay',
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
                          ],
                        ),
                      ),

                    // Reviewer Comment Card (if rejected or re-upload required)
                    if (verification?.reviewerComment != null &&
                        verification!.reviewerComment!.isNotEmpty)
                      Container(
                        margin: const EdgeInsets.only(bottom: 20),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: isDark
                              ? Colors.amber.shade900.withValues(alpha: 0.2)
                              : Colors.amber.shade50,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                              color: Colors.amber.shade600, width: 1.5),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Row(
                              children: [
                                Icon(Icons.rate_review,
                                    color: Colors.amber, size: 20),
                                SizedBox(width: 8),
                                Text(
                                  'Reviewer Feedback',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                      color: Colors.amber),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              verification.reviewerComment!,
                              style: TextStyle(
                                  fontSize: 13,
                                  color: theme.colorScheme.onSurface),
                            ),
                          ],
                        ),
                      ),

                    // Success Banner
                    if (dashState.successMessage != null)
                      Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.green.shade100,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.green.shade400),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.check_circle, color: Colors.green),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                dashState.successMessage!,
                                style: const TextStyle(
                                    color: Colors.green,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.close,
                                  size: 18, color: Colors.green),
                              onPressed: controller.resetSuccess,
                            ),
                          ],
                        ),
                      ),

                    // Error Banner
                    if (dashState.errorMessage != null)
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
                                dashState.errorMessage!,
                                style: const TextStyle(
                                    color: Colors.red,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.close,
                                  size: 18, color: Colors.red),
                              onPressed: controller.resetError,
                            ),
                          ],
                        ),
                      ),

                    // Upload Progress Bar
                    if (dashState.isUploadingDocument ||
                        dashState.isUploadingVideo ||
                        dashState.isSubmittingVideo)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 20.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              dashState.isUploadingVideo ||
                                      dashState.isSubmittingVideo
                                  ? 'Uploading Verification Video...'
                                  : 'Uploading Document File...',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 12),
                            ),
                            const SizedBox(height: 6),
                            LinearProgressIndicator(
                              value: dashState.uploadProgress > 0
                                  ? dashState.uploadProgress
                                  : null,
                              backgroundColor: Colors.grey.shade200,
                              valueColor:
                                  const AlwaysStoppedAnimation(Colors.blue),
                            ),
                          ],
                        ),
                      ),

                    // Section 1: Business Documents
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Step 2: Business Documents',
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        if (verification?.isApproved != true &&
                            verification?.verificationStatus.toUpperCase() !=
                                'VERIFICATION_STARTED' &&
                            verification?.verificationStatus.toUpperCase() !=
                                'NOT_STARTED' &&
                            verification?.verificationStatus.toUpperCase() !=
                                'PAYMENT_INITIATED')
                          IconButton(
                            icon: const Icon(Icons.add_circle,
                                color: Colors.blue),
                            tooltip: 'Add Document',
                            onPressed: () => _showAddDocumentDialog(
                                context, widget.businessId, appId!),
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    if (verification?.verificationStatus.toUpperCase() ==
                            'VERIFICATION_STARTED' ||
                        verification?.verificationStatus.toUpperCase() ==
                            'NOT_STARTED' ||
                        verification?.verificationStatus.toUpperCase() ==
                            'PAYMENT_INITIATED')
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: isDark ? Colors.grey[900] : Colors.grey[100],
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.lock_outline,
                                color: Colors.amber, size: 22),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Step 2 Locked: Pay the ₹${verificationPrice.toStringAsFixed(0)} verification fee in Step 1 to unlock document upload.',
                                style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87),
                              ),
                            ),
                          ],
                        ),
                      )
                    else if (dashState.documents.isEmpty)
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: isDark ? Colors.grey[900] : Colors.grey[100],
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Column(
                          children: [
                            const Icon(Icons.folder_open,
                                size: 40, color: Colors.grey),
                            const SizedBox(height: 8),
                            const Text(
                              'No documents uploaded yet.',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey),
                            ),
                            const SizedBox(height: 12),
                            OutlinedButton.icon(
                              onPressed: () => _showAddDocumentDialog(
                                  context, widget.businessId, appId!),
                              icon: const Icon(Icons.upload_file),
                              label: Text(context.l10n.uploadDocumentBtn),
                            ),
                          ],
                        ),
                      )
                    else ...[
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: dashState.documents.length,
                        itemBuilder: (context, index) {
                          final doc = dashState.documents[index];
                          return _buildDocumentTile(context, doc);
                        },
                      ),
                      if (!isDocApproved) ...[
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.amber.shade50,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.amber.shade300),
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.hourglass_bottom,
                                  color: Colors.amber, size: 20),
                              SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  '📄 Document uploaded successfully. Admin approval required before video verification step unlocks.',
                                  style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],

                    const SizedBox(height: 28),

                    // Section 2: Verification Video
                    const Text(
                      'Step 3: Verification Video',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isDark ? Colors.grey[900] : Colors.grey[50],
                        borderRadius: BorderRadius.circular(16),
                        border:
                            Border.all(color: Colors.grey.shade300, width: 1.5),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.videocam_outlined,
                                  color: Colors.red, size: 24),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  verification?.verificationVideoUrl != null
                                      ? 'Verification Video Uploaded'
                                      : 'Record/Select 15-30s Shop Video',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Show your physical shop front, store name banner, and store owner/premises in the video.',
                            style: TextStyle(
                                fontSize: 12,
                                color: theme.colorScheme.onSurface
                                    .withValues(alpha: 0.6)),
                          ),
                          const SizedBox(height: 16),
                          if (!isPaid)
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.lock,
                                      size: 18, color: Colors.grey),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      'Step 3 Locked: Pay ₹${verificationPrice.toStringAsFixed(0)} verification fee in Step 1 first.',
                                      style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.grey),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          else if (!isDocApproved)
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.amber.shade50,
                                borderRadius: BorderRadius.circular(10),
                                border:
                                    Border.all(color: Colors.amber.shade300),
                              ),
                              child: const Row(
                                children: [
                                  Icon(Icons.lock_clock,
                                      size: 18, color: Colors.amber),
                                  SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      'Step 3 Locked: Upload required business documents in Step 2 above and wait for admin document approval to unlock video verification.',
                                      style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black87),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          else if (verification?.isApproved == true ||
                              statusUpper == 'VERIFICATION_APPROVED' ||
                              statusUpper == 'APPROVED')
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: isDark
                                    ? Colors.green.shade900
                                        .withValues(alpha: 0.3)
                                    : Colors.green.shade50,
                                borderRadius: BorderRadius.circular(10),
                                border:
                                    Border.all(color: Colors.green.shade400),
                              ),
                              child: const Row(
                                children: [
                                  Icon(Icons.verified,
                                      size: 22, color: Colors.green),
                                  SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      'Verification Complete & Approved 🛡️ No further video or document uploads required.',
                                      style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.green),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          else if (statusUpper == 'VIDEO_UPLOADED' ||
                              statusUpper == 'VIDEO_ADMIN_UNDER_REVIEW')
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.blue.shade50,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Colors.blue.shade300),
                              ),
                              child: const Row(
                                children: [
                                  Icon(Icons.hourglass_top,
                                      size: 18, color: Colors.blue),
                                  SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      'Video submitted and under admin review. You will be notified once verified.',
                                      style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.blue),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          else
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                onPressed: dashState.isUploadingVideo ||
                                        dashState.isSubmittingVideo
                                    ? null
                                    : () {
                                        controller.uploadAndSubmitVideo(
                                          businessId: widget.businessId,
                                          applicationId: appId!,
                                          context: context,
                                        );
                                      },
                                icon: const Icon(Icons.videocam),
                                label: Text(
                                  verification?.verificationVideoUrl != null
                                      ? 'Re-record Live Shop Video & Submit'
                                      : '🎥 Record 15-30s Live Shop Video',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                ),
                                style: ElevatedButton.styleFrom(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 14),
                                  backgroundColor: Colors.red.shade700,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12)),
                                ),
                              ),
                            ),
                          if (verification?.verificationVideoUrl != null &&
                              verification!
                                  .verificationVideoUrl!.isNotEmpty) ...[
                            const SizedBox(height: 16),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: isDark
                                    ? Colors.blueGrey.shade900
                                    : Colors.blue.shade50,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.blue.shade300),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Row(
                                    children: [
                                      Icon(Icons.video_library,
                                          color: Colors.blue, size: 20),
                                      SizedBox(width: 8),
                                      Text(
                                        'Uploaded Verification Video URL:',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 13),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  SelectableText(
                                    verification.verificationVideoUrl!,
                                    style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.blue,
                                        decoration: TextDecoration.underline),
                                  ),
                                  const SizedBox(height: 10),
                                  Row(
                                    children: [
                                      ElevatedButton.icon(
                                        onPressed: () {
                                          Clipboard.setData(ClipboardData(
                                              text: verification
                                                  .verificationVideoUrl!));
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            const SnackBar(
                                                content: Text(
                                                    'Video URL copied to clipboard! 📋')),
                                          );
                                        },
                                        icon: const Icon(Icons.copy, size: 16),
                                        label: const Text('Copy URL',
                                            style: TextStyle(fontSize: 12)),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.blue.shade700,
                                          foregroundColor: Colors.white,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 8),
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      OutlinedButton.icon(
                                        onPressed: () async {
                                          final url = Uri.parse(verification
                                              .verificationVideoUrl!);
                                          if (await canLaunchUrl(url)) {
                                            await launchUrl(url,
                                                mode: LaunchMode
                                                    .externalApplication);
                                          }
                                        },
                                        icon: const Icon(Icons.open_in_new,
                                            size: 16),
                                        label: const Text('Preview / Open',
                                            style: TextStyle(fontSize: 12)),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildStatusBanner(
      BuildContext context, BusinessVerification? verification) {
    final status =
        verification?.verificationStatus.toUpperCase() ?? 'NOT_STARTED';

    Color bg;
    Color border;
    IconData icon;
    String title;
    String desc;

    switch (status) {
      case 'VERIFICATION_APPROVED':
      case 'APPROVED':
        bg = Colors.green.shade50;
        border = Colors.green;
        icon = Icons.verified;
        title = 'Verification Approved';
        desc =
            'Congratulations! Your business identity has been officially verified.';
        break;
      case 'REJECTED':
        bg = Colors.red.shade50;
        border = Colors.red;
        icon = Icons.cancel;
        title = 'Verification Rejected';
        desc =
            'Your verification request was rejected. Please review feedback below.';
        break;
      case 'REUPLOAD_REQUIRED':
        bg = Colors.amber.shade50;
        border = Colors.amber.shade800;
        icon = Icons.error_outline;
        title = 'Video Re-upload Required';
        desc = 'Reviewer requested a new verification video.';
        break;
      case 'VIDEO_ADMIN_UNDER_REVIEW':
      case 'ADMIN_UNDER_REVIEW':
      case 'VIDEO_VERIFICATION':
      case 'DOCUMENT_VERIFICATION':
      case 'UNDER_REVIEW':
      case 'PENDING':
        bg = Colors.blue.shade50;
        border = Colors.blue;
        icon = Icons.hourglass_top;
        title = 'Video Under Admin Review';
        desc = 'Your video submission is currently under review by admin.';
        break;
      case 'VIDEO_UPLOADED':
        bg = Colors.blue.shade50;
        border = Colors.blue.shade800;
        icon = Icons.file_upload;
        title = 'Video Submitted';
        desc =
            'Verification video successfully submitted. Awaiting admin review.';
        break;
      case 'VIDEO_UPLOAD_REQUIRED':
        bg = Colors.amber.shade50;
        border = Colors.amber.shade800;
        icon = Icons.videocam;
        title = 'Upload Verification Video';
        desc = 'Please record and submit a 15-30s shop video below.';
        break;
      case 'EXPIRED':
        bg = Colors.grey.shade200;
        border = Colors.grey.shade700;
        icon = Icons.history_toggle_off;
        title = 'Verification Expired';
        desc = 'Your verification session expired. Please refresh to restart.';
        break;
      case 'VERIFICATION_STARTED':
      case 'NOT_STARTED':
      default:
        bg = Colors.grey.shade100;
        border = Colors.grey.shade600;
        icon = Icons.info_outline;
        title = 'Verification Started';
        desc = 'Verification started. Record and submit your shop video below.';
        break;
    }

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: border, width: 2),
      ),
      child: Row(
        children: [
          Icon(icon, color: border, size: 36),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold, color: border),
                ),
                const SizedBox(height: 4),
                Text(
                  desc,
                  style: const TextStyle(
                      fontSize: 12, color: Colors.black87, height: 1.3),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentTile(BuildContext context, BusinessDocument doc) {
    final status = doc.documentStatus.toUpperCase();

    Color statusColor = Colors.grey;
    if (status == 'APPROVED') statusColor = Colors.green;
    if (status == 'REJECTED' || status == 'REUPLOAD_REQUIRED')
      statusColor = Colors.red;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          const Icon(Icons.description, color: Colors.blue),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  doc.documentName ?? doc.documentType.replaceAll('_', ' '),
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 13),
                ),
                Text(
                  'Type: ${doc.documentType}',
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
                if (doc.rejectionReason != null &&
                    doc.rejectionReason!.isNotEmpty)
                  Text(
                    'Rejection Reason: ${doc.rejectionReason}',
                    style: const TextStyle(
                        fontSize: 11,
                        color: Colors.red,
                        fontWeight: FontWeight.bold),
                  ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              status,
              style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: statusColor),
            ),
          ),
          if (doc.documentId.isNotEmpty && status != 'APPROVED') ...[
            const SizedBox(width: 4),
            IconButton(
              icon:
                  const Icon(Icons.delete_outline, size: 20, color: Colors.red),
              tooltip: 'Delete Document',
              onPressed: () {
                ref
                    .read(verificationDashboardControllerProvider(
                            widget.businessId)
                        .notifier)
                    .deleteDocument(
                        documentId: doc.documentId,
                        businessId: widget.businessId);
              },
            ),
          ],
        ],
      ),
    );
  }
}
