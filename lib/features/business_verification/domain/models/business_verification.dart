class BusinessVerification {
  final String verificationId;
  final String businessId;
  final String applicationId;
  final String verificationStatus;
  final String? verificationVideoUrl;
  final String? verificationVideoPublicId;
  final double? recordingLatitude;
  final double? recordingLongitude;
  final bool? locationVerified;
  final double? distanceMeters;
  final String? reviewerComment;
  final String? reviewedBy;
  final String? startedAt;
  final String? submittedAt;
  final String? reviewedAt;
  final String? approvedAt;
  final String? rejectedAt;
  final String? expiresAt;
  final String? createdAt;
  final String? updatedAt;

  const BusinessVerification({
    required this.verificationId,
    required this.businessId,
    required this.applicationId,
    required this.verificationStatus,
    this.verificationVideoUrl,
    this.verificationVideoPublicId,
    this.recordingLatitude,
    this.recordingLongitude,
    this.locationVerified,
    this.distanceMeters,
    this.reviewerComment,
    this.reviewedBy,
    this.startedAt,
    this.submittedAt,
    this.reviewedAt,
    this.approvedAt,
    this.rejectedAt,
    this.expiresAt,
    this.createdAt,
    this.updatedAt,
  });

  bool get isApproved =>
      verificationStatus.toUpperCase() == 'VERIFICATION_APPROVED' ||
      verificationStatus.toUpperCase() == 'APPROVED';

  bool get isRejected => verificationStatus.toUpperCase() == 'REJECTED';

  bool get isReuploadRequired =>
      verificationStatus.toUpperCase() == 'REUPLOAD_REQUIRED';

  bool get isExpired => verificationStatus.toUpperCase() == 'EXPIRED';

  bool get isUnderReview =>
      verificationStatus.toUpperCase() == 'VIDEO_ADMIN_UNDER_REVIEW' ||
      verificationStatus.toUpperCase() == 'ADMIN_UNDER_REVIEW' ||
      verificationStatus.toUpperCase() == 'UNDER_REVIEW' ||
      verificationStatus.toUpperCase() == 'PENDING';

  bool get canSubmitVideo =>
      verificationStatus.toUpperCase() == 'VERIFICATION_STARTED' ||
      verificationStatus.toUpperCase() == 'VIDEO_UPLOAD_REQUIRED' ||
      verificationStatus.toUpperCase() == 'DOCUMENT_APPROVED' ||
      verificationStatus.toUpperCase() == 'NOT_STARTED' ||
      verificationStatus.toUpperCase() == 'REUPLOAD_REQUIRED';

  factory BusinessVerification.fromJson(Map<String, dynamic> json) {
    return BusinessVerification(
      verificationId: (json['verificationId'] ?? json['id'] ?? '').toString(),
      businessId: (json['businessId'] ?? '').toString(),
      applicationId: (json['applicationId'] ?? '').toString(),
      verificationStatus: (json['verificationStatus'] ??
              json['status'] ??
              'VERIFICATION_STARTED')
          .toString(),
      verificationVideoUrl: json['verificationVideoUrl']?.toString(),
      verificationVideoPublicId: json['verificationVideoPublicId']?.toString(),
      recordingLatitude: (json['recordingLatitude'] as num?)?.toDouble(),
      recordingLongitude: (json['recordingLongitude'] as num?)?.toDouble(),
      locationVerified: json['locationVerified'] as bool?,
      distanceMeters: (json['distanceMeters'] as num?)?.toDouble(),
      reviewerComment: json['reviewerComment']?.toString() ??
          json['rejectionReason']?.toString(),
      reviewedBy: json['reviewedBy']?.toString(),
      startedAt: json['startedAt']?.toString(),
      submittedAt: json['submittedAt']?.toString(),
      reviewedAt: json['reviewedAt']?.toString(),
      approvedAt: json['approvedAt']?.toString(),
      rejectedAt: json['rejectedAt']?.toString(),
      expiresAt: json['expiresAt']?.toString(),
      createdAt: json['createdAt']?.toString(),
      updatedAt: json['updatedAt']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'verificationId': verificationId,
      'businessId': businessId,
      'applicationId': applicationId,
      'verificationStatus': verificationStatus,
      if (verificationVideoUrl != null)
        'verificationVideoUrl': verificationVideoUrl,
      if (verificationVideoPublicId != null)
        'verificationVideoPublicId': verificationVideoPublicId,
      if (recordingLatitude != null) 'recordingLatitude': recordingLatitude,
      if (recordingLongitude != null) 'recordingLongitude': recordingLongitude,
      if (locationVerified != null) 'locationVerified': locationVerified,
      if (distanceMeters != null) 'distanceMeters': distanceMeters,
      if (reviewerComment != null) 'reviewerComment': reviewerComment,
      if (reviewedBy != null) 'reviewedBy': reviewedBy,
      if (startedAt != null) 'startedAt': startedAt,
      if (submittedAt != null) 'submittedAt': submittedAt,
      if (reviewedAt != null) 'reviewedAt': reviewedAt,
      if (approvedAt != null) 'approvedAt': approvedAt,
      if (rejectedAt != null) 'rejectedAt': rejectedAt,
      if (expiresAt != null) 'expiresAt': expiresAt,
      if (createdAt != null) 'createdAt': createdAt,
      if (updatedAt != null) 'updatedAt': updatedAt,
    };
  }
}
