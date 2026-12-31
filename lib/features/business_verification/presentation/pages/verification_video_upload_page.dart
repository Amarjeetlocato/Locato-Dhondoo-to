import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/theme/app_theme.dart';
import 'package:locato/features/business_verification/presentation/controllers/verification_controller.dart';

/// 📄 PAGE 2: Step 2 - 360° Premises Video Recording & Upload
/// Shown to merchants who HAVE PAID and need to record or upload their shop premises video.
class VerificationVideoUploadPage extends ConsumerStatefulWidget {
  final String businessId;
  final String businessName;
  final Map<String, dynamic>? dashboard;

  const VerificationVideoUploadPage({
    super.key,
    required this.businessId,
    required this.businessName,
    this.dashboard,
  });

  @override
  ConsumerState<VerificationVideoUploadPage> createState() =>
      _VerificationVideoUploadPageState();
}

class _VerificationVideoUploadPageState
    extends ConsumerState<VerificationVideoUploadPage> {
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

  Future<void> _recordAndSubmitVideo(BuildContext context) async {
    final controller = ref.read(
      verificationDashboardControllerProvider(widget.businessId).notifier,
    );

    await controller.uploadAndSubmitVideo(
      businessId: widget.businessId,
      applicationId: 'APP-${widget.businessId.substring(0, 8)}',
      context: context,
    );

    final state =
        ref.read(verificationDashboardControllerProvider(widget.businessId));
    if (state.verification?.verificationVideoUrl != null &&
        state.verification!.verificationVideoUrl!.isNotEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
                '✅ 360° Premises Video Submitted! Moving to admin review.'),
            backgroundColor: Colors.green,
          ),
        );

        // Advance directly to Page 3: Application Steps Tracker
        context.pushReplacementNamed(
          'application-steps',
          extra: {
            'businessId': widget.businessId,
            'businessName': widget.businessName,
          },
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final state =
        ref.watch(verificationDashboardControllerProvider(widget.businessId));
    final isUploading = state.isUploadingVideo || state.isSubmittingVideo;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Step 2: Record Premises Video'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Step Header Badge
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.amber.shade100,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.amber.shade700),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.video_camera_back,
                        color: Colors.amber.shade900, size: 18),
                    const SizedBox(width: 6),
                    Text(
                      'STEP 2 OF 4: PREMISES VIDEO SUBMISSION',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                        color: Colors.amber.shade900,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              Text(
                'Record 360° Video of ${widget.businessName}',
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Text(
                'Payment received! To complete verification, record a quick 15-30 second video showing your shop storefront and inner premises.',
                style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
              ),

              const SizedBox(height: 24),

              // 2. Video Guidelines Card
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
                      const Text(
                        'Video Guidelines for Instant Approval:',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                      const SizedBox(height: 12),
                      _buildGuideLine(
                        icon: Icons.storefront,
                        title: '1. Store Frontboard',
                        subtitle:
                            'Start video facing your outer shop signboard / name banner.',
                      ),
                      const Divider(height: 16),
                      _buildGuideLine(
                        icon: Icons.rotate_90_degrees_ccw,
                        title: '2. 360° Walkthrough',
                        subtitle:
                            'Walk inside and scan your counters, product shelves or service area.',
                      ),
                      const Divider(height: 16),
                      _buildGuideLine(
                        icon: Icons.timer,
                        title: '3. Duration 15–30 Seconds',
                        subtitle:
                            'Keep it clear, steady, and under 30 seconds.',
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 28),

              // 3. Current Video Status Preview / Record Button
              if (state.cachedVideoUrl != null &&
                  state.cachedVideoUrl!.isNotEmpty) ...[
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.green.shade300),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.check_circle, color: Colors.green, size: 24),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Video Recorded & Uploaded! Ready for submission.',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, color: Colors.green),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ],

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange.shade800,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed:
                      isUploading ? null : () => _recordAndSubmitVideo(context),
                  icon: isUploading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                              color: Colors.white, strokeWidth: 2),
                        )
                      : const Icon(Icons.videocam),
                  label: Text(
                    isUploading
                        ? 'Uploading Video...'
                        : 'RECORD / UPLOAD 360° VIDEO',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGuideLine({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AppTheme.primaryColor, size: 20),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 13)),
              const SizedBox(height: 2),
              Text(subtitle,
                  style: const TextStyle(fontSize: 11, color: Colors.grey)),
            ],
          ),
        ),
      ],
    );
  }
}
