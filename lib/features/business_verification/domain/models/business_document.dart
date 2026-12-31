class BusinessDocument {
  final String documentId;
  final String? businessId;
  final String? applicationId;
  final String documentType;
  final String documentUrl;
  final String? documentName;
  final String? documentNumber;
  final String documentStatus;
  final String? rejectionReason;
  final String? submittedAt;
  final String? reviewedAt;
  final String? expiryDate;

  const BusinessDocument({
    required this.documentId,
    this.businessId,
    this.applicationId,
    required this.documentType,
    required this.documentUrl,
    this.documentName,
    this.documentNumber,
    required this.documentStatus,
    this.rejectionReason,
    this.submittedAt,
    this.reviewedAt,
    this.expiryDate,
  });

  bool get isApproved => documentStatus.toUpperCase() == 'APPROVED';
  bool get isRejected => documentStatus.toUpperCase() == 'REJECTED';
  bool get isReuploadRequired =>
      documentStatus.toUpperCase() == 'REUPLOAD_REQUIRED';

  factory BusinessDocument.fromJson(Map<String, dynamic> json) {
    return BusinessDocument(
      documentId: (json['documentId'] ?? json['id'] ?? '').toString(),
      businessId: json['businessId']?.toString(),
      applicationId: json['applicationId']?.toString(),
      documentType:
          (json['documentType'] ?? json['type'] ?? 'BUSINESS_REGISTRATION')
              .toString(),
      documentUrl: (json['documentUrl'] ?? json['url'] ?? '').toString(),
      documentName:
          json['documentName']?.toString() ?? json['name']?.toString(),
      documentNumber: json['documentNumber']?.toString(),
      documentStatus:
          (json['documentStatus'] ?? json['status'] ?? 'PENDING').toString(),
      rejectionReason: json['rejectionReason']?.toString() ??
          json['reviewerComment']?.toString(),
      submittedAt:
          json['submittedAt']?.toString() ?? json['createdAt']?.toString(),
      reviewedAt: json['reviewedAt']?.toString(),
      expiryDate: json['expiryDate']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'documentId': documentId,
      if (businessId != null) 'businessId': businessId,
      if (applicationId != null) 'applicationId': applicationId,
      'documentType': documentType,
      'documentUrl': documentUrl,
      if (documentName != null) 'documentName': documentName,
      if (documentNumber != null) 'documentNumber': documentNumber,
      'documentStatus': documentStatus,
      if (rejectionReason != null) 'rejectionReason': rejectionReason,
      if (submittedAt != null) 'submittedAt': submittedAt,
      if (reviewedAt != null) 'reviewedAt': reviewedAt,
      if (expiryDate != null) 'expiryDate': expiryDate,
    };
  }
}
