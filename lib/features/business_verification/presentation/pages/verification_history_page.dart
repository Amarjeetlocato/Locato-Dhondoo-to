import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/theme/app_theme.dart';
import 'package:locato/features/shop/presentation/widgets/verified_badge_avatar.dart';
import 'package:locato/features/business_verification/presentation/controllers/verification_controller.dart';

/// 📄 PAGE 4: Step 4 - Approved Verification & Official Certificate Page
/// Shown to merchants whose business is APPROVED / VERIFIED.
class VerificationHistoryPage extends ConsumerStatefulWidget {
  final String businessId;
  final String businessName;
  final Map<String, dynamic>? dashboard;

  const VerificationHistoryPage({
    super.key,
    required this.businessId,
    required this.businessName,
    this.dashboard,
  });

  @override
  ConsumerState<VerificationHistoryPage> createState() =>
      _VerificationHistoryPageState();
}

class _VerificationHistoryPageState
    extends ConsumerState<VerificationHistoryPage> {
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

  @override
  Widget build(BuildContext context) {
    final state =
        ref.watch(verificationDashboardControllerProvider(widget.businessId));

    if (state.isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Official Verified Certificate'),
          centerTitle: true,
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    final verif = state.verification;
    final logoUrl =
        widget.dashboard?['logoUrl'] ?? widget.dashboard?['imageUrl'];
    final certNo = 'CERT-${widget.businessId.substring(0, 8).toUpperCase()}';
    final approvedDate = verif?.updatedAt != null
        ? verif!.updatedAt!.split('T')[0]
        : '2026-12-14';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Official Verified Certificate'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Official Verified Certificate Header Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.green.shade800,
                      Colors.teal.shade700,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.green.shade800.withValues(alpha: 0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.verified,
                        size: 52,
                        color: Colors.blue.shade700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'OFFICIAL VERIFIED MERCHANT',
                      style: TextStyle(
                        color: Colors.amberAccent,
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.businessName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'Certificate No: $certNo',
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // 2. Verified Avatar Live Customer View
              const Text(
                'Live Customer View',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: const BorderSide(color: AppTheme.borderColor),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      VerifiedBadgeAvatar(
                        logoUrl: logoUrl,
                        radius: 32,
                        isVerified: true,
                        shopName: widget.businessName,
                        shopId: widget.businessId,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  widget.businessName,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16),
                                ),
                                const SizedBox(width: 4),
                                Icon(Icons.verified,
                                    color: Colors.blue.shade700, size: 18),
                              ],
                            ),
                            const SizedBox(height: 2),
                            const Text(
                              'Official Blue Badge active on Search, Explore & Reels',
                              style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.green,
                                  fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // 3. Verification Details & Validity Card
              const Text(
                'Verification Details & Validity',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: const BorderSide(color: AppTheme.borderColor),
                ),
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.event_available,
                          color: Colors.green),
                      title: const Text('Approved Date',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 13)),
                      trailing: Text(approvedDate,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading:
                          const Icon(Icons.verified_user, color: Colors.blue),
                      title: const Text('Validity Period',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 13)),
                      trailing: const Text('1 Year (Active)',
                          style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.bold)),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.videocam_outlined,
                          color: Colors.purple),
                      title: const Text('360° Premises Video',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 13)),
                      trailing: const Text('Archived & Verified ✓',
                          style: TextStyle(
                              color: Colors.green,
                              fontSize: 12,
                              fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // 4. Download Tax Invoice & Certificate Button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    side: const BorderSide(color: AppTheme.primaryColor),
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text(
                              'Downloading Tax Invoice & Verified Certificate...')),
                    );
                  },
                  icon:
                      const Icon(Icons.download, color: AppTheme.primaryColor),
                  label: const Text(
                    'DOWNLOAD TAX INVOICE & CERTIFICATE',
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryColor),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
