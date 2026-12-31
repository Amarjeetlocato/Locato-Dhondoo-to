import 'package:flutter/material.dart';
import 'package:locato/features/business_verification/domain/models/business_verification.dart';

class VerificationProgressTracker extends StatelessWidget {
  final BusinessVerification? verification;
  final bool isDocApproved;

  const VerificationProgressTracker({
    super.key,
    required this.verification,
    this.isDocApproved = false,
  });

  int _getStepIndex(String status) {
    final s = status.toUpperCase();
    if (isDocApproved &&
        s != 'VIDEO_ADMIN_UNDER_REVIEW' &&
        s != 'VIDEO_UPLOADED' &&
        s != 'VERIFICATION_APPROVED' &&
        s != 'APPROVED') {
      return 3;
    }
    switch (s) {
      case 'VERIFICATION_APPROVED':
      case 'APPROVED':
        return 5;
      case 'VIDEO_ADMIN_UNDER_REVIEW':
      case 'VIDEO_UPLOADED':
        return 4;
      case 'DOCUMENT_APPROVED':
      case 'VIDEO_UPLOAD_REQUIRED':
        return 3;
      case 'DOCUMENT_UPLOADED':
      case 'ADMIN_UNDER_REVIEW':
        return 2;
      case 'PAYMENT_COMPLETED':
      case 'DOCUMENT_UPLOAD_REQUIRED':
        return 1;
      case 'VERIFICATION_STARTED':
      case 'NOT_STARTED':
      case 'PAYMENT_INITIATED':
      default:
        return 0;
    }
  }

  String _getHumanStatusLabel(String status) {
    final s = status.toUpperCase();
    switch (s) {
      case 'VERIFICATION_STARTED':
        return 'Verification Started';
      case 'PAYMENT_INITIATED':
        return 'Payment Initiated';
      case 'PAYMENT_COMPLETED':
        return 'Payment Completed';
      case 'DOCUMENT_UPLOAD_REQUIRED':
        return 'Document Upload Required';
      case 'DOCUMENT_UPLOADED':
        return 'Document Uploaded';
      case 'ADMIN_UNDER_REVIEW':
        return 'Admin Under Review';
      case 'DOCUMENT_APPROVED':
        return 'Document Approved';
      case 'VIDEO_UPLOAD_REQUIRED':
        return 'Upload Verification Video';
      case 'VIDEO_UPLOADED':
        return 'Video Submitted';
      case 'VIDEO_ADMIN_UNDER_REVIEW':
        return 'Video Under Admin Review';
      case 'VERIFICATION_APPROVED':
      case 'APPROVED':
        return 'Verification Approved';
      case 'REJECTED':
        return 'Verification Rejected';
      case 'REUPLOAD_REQUIRED':
        return 'Video Re-upload Required';
      case 'EXPIRED':
        return 'Verification Expired';
      default:
        return 'Status: $s';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final currentStatus = verification?.verificationStatus.toUpperCase() ??
        'VERIFICATION_STARTED';
    final currentStep = _getStepIndex(currentStatus);

    final isRejected = currentStatus == 'REJECTED';
    final isReupload = currentStatus == 'REUPLOAD_REQUIRED';
    final isExpired = currentStatus == 'EXPIRED';

    final steps = [
      {
        'title': '1. Verification Initiated',
        'subtitle': 'Business identity process started.',
        'icon': Icons.flag_outlined,
      },
      {
        'title': '2. Fee Paid - Upload Docs',
        'subtitle': '₹49.00 payment completed. Step 2 (Documents) unlocked.',
        'icon': Icons.payment_outlined,
      },
      {
        'title': '3. Documents Submitted',
        'subtitle': 'Documents uploaded, awaiting admin review & approval.',
        'icon': Icons.folder_shared_outlined,
      },
      {
        'title': '4. Documents Approved',
        'subtitle': 'Documents approved! Step 3 (Video) unlocked.',
        'icon': Icons.assignment_turned_in_outlined,
      },
      {
        'title': '5. Video Submitted',
        'subtitle': 'Shop video submitted, under final admin review.',
        'icon': Icons.videocam_outlined,
      },
      {
        'title': '6. Business Verified',
        'subtitle': 'Official verified merchant badge active.',
        'icon': Icons.verified_outlined,
      },
    ];

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[900] : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isRejected
              ? Colors.red.shade400
              : (isReupload ? Colors.amber.shade700 : Colors.black12),
          width: isRejected || isReupload ? 2 : 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    isRejected
                        ? Icons.cancel
                        : (isReupload
                            ? Icons.warning_amber_rounded
                            : Icons.timeline),
                    color: isRejected
                        ? Colors.red
                        : (isReupload ? Colors.amber.shade800 : Colors.blue),
                    size: 22,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Verification Progress',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ],
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: isRejected
                      ? Colors.red.shade100
                      : (isReupload
                          ? Colors.amber.shade100
                          : Colors.blue.shade50),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _getHumanStatusLabel(currentStatus),
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: isRejected
                        ? Colors.red.shade900
                        : (isReupload
                            ? Colors.amber.shade900
                            : Colors.blue.shade900),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Rejected Alert Banner
          if (isRejected)
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.red.shade300),
              ),
              child: Row(
                children: [
                  const Icon(Icons.error_outline, color: Colors.red, size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      verification?.reviewerComment ??
                          'Verification rejected by admin review. Please contact support.',
                      style: const TextStyle(
                          fontSize: 12,
                          color: Colors.red,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),

          // Re-upload Alert Banner
          if (isReupload)
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.amber.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.amber.shade400),
              ),
              child: Row(
                children: [
                  Icon(Icons.replay_circle_filled,
                      color: Colors.amber.shade900, size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      verification?.reviewerComment ??
                          'Re-upload required: Please record and submit a new verification video.',
                      style: TextStyle(
                          fontSize: 12,
                          color: Colors.amber.shade900,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),

          // Expired Alert Banner
          if (isExpired)
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.history_toggle_off,
                      color: Colors.black54, size: 20),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Verification session expired. Please refresh to restart verification.',
                      style: TextStyle(
                          fontSize: 12,
                          color: Colors.black87,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),

          // Flowchart Timeline Steps
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: steps.length,
            itemBuilder: (context, index) {
              final isCompleted = index < currentStep;
              final isCurrent = index == currentStep && !isRejected;
              final isLast = index == steps.length - 1;

              final stepTitle = steps[index]['title'] as String;
              final stepSub = steps[index]['subtitle'] as String;
              final stepIcon = steps[index]['icon'] as IconData;

              Color circleBg = Colors.grey.shade300;
              Color circleIconColor = Colors.black54;

              if (isCompleted) {
                circleBg = Colors.green;
                circleIconColor = Colors.white;
              } else if (isCurrent) {
                circleBg = isReupload ? Colors.amber.shade800 : Colors.blue;
                circleIconColor = Colors.white;
              }

              return IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Timeline Node Circle & Connector Line
                    Column(
                      children: [
                        CircleAvatar(
                          radius: 14,
                          backgroundColor: circleBg,
                          child: Icon(
                            isCompleted
                                ? Icons.check
                                : (isCurrent ? stepIcon : stepIcon),
                            size: 16,
                            color: circleIconColor,
                          ),
                        ),
                        if (!isLast)
                          Expanded(
                            child: Container(
                              width: 2,
                              margin: const EdgeInsets.symmetric(vertical: 4),
                              color: isCompleted
                                  ? Colors.green
                                  : Colors.grey.shade300,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(width: 14),

                    // Timeline Content Card
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 20.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  stepTitle,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: isCurrent || isCompleted
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                    color: isCurrent
                                        ? (isReupload
                                            ? Colors.amber.shade900
                                            : Colors.blue)
                                        : (isCompleted
                                            ? Colors.green
                                            : theme.colorScheme.onSurface),
                                  ),
                                ),
                                if (isCurrent) ...[
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: isReupload
                                          ? Colors.amber.shade100
                                          : Colors.blue.shade100,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      'You are here',
                                      style: TextStyle(
                                        fontSize: 9,
                                        fontWeight: FontWeight.bold,
                                        color: isReupload
                                            ? Colors.amber.shade900
                                            : Colors.blue.shade900,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              stepSub,
                              style: TextStyle(
                                fontSize: 11,
                                color: theme.colorScheme.onSurface
                                    .withValues(alpha: 0.6),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
