class BusinessApplication {
  final String applicationId;
  final String businessId;
  final String ownerUserId;
  final String businessType;
  final String businessName;
  final String? description;
  final String phone;
  final String email;
  final String address;
  final double? latitude;
  final double? longitude;
  final String applicationStatus;
  final String operationalStatus;
  final String? submittedAt;
  final String? approvedAt;
  final String? rejectedAt;
  final String? suspendedAt;
  final String? createdAt;
  final String? updatedAt;

  const BusinessApplication({
    required this.applicationId,
    required this.businessId,
    required this.ownerUserId,
    required this.businessType,
    required this.businessName,
    this.description,
    required this.phone,
    required this.email,
    required this.address,
    this.latitude,
    this.longitude,
    required this.applicationStatus,
    required this.operationalStatus,
    this.submittedAt,
    this.approvedAt,
    this.rejectedAt,
    this.suspendedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory BusinessApplication.fromJson(Map<String, dynamic> json) {
    return BusinessApplication(
      applicationId: (json['applicationId'] ?? json['id'] ?? '').toString(),
      businessId: (json['businessId'] ?? '').toString(),
      ownerUserId: (json['ownerUserId'] ?? json['userId'] ?? '').toString(),
      businessType: (json['businessType'] ?? '').toString(),
      businessName: (json['businessName'] ?? json['name'] ?? '').toString(),
      description: json['description']?.toString(),
      phone: (json['phone'] ?? json['mobileNumber'] ?? '').toString(),
      email: (json['email'] ?? '').toString(),
      address: (json['address'] ?? '').toString(),
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      applicationStatus:
          (json['applicationStatus'] ?? json['status'] ?? 'PENDING').toString(),
      operationalStatus: (json['operationalStatus'] ?? 'PENDING').toString(),
      submittedAt: json['submittedAt']?.toString(),
      approvedAt: json['approvedAt']?.toString(),
      rejectedAt: json['rejectedAt']?.toString(),
      suspendedAt: json['suspendedAt']?.toString(),
      createdAt: json['createdAt']?.toString(),
      updatedAt: json['updatedAt']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'applicationId': applicationId,
      'businessId': businessId,
      'ownerUserId': ownerUserId,
      'businessType': businessType,
      'businessName': businessName,
      if (description != null) 'description': description,
      'phone': phone,
      'email': email,
      'address': address,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      'applicationStatus': applicationStatus,
      'operationalStatus': operationalStatus,
      if (submittedAt != null) 'submittedAt': submittedAt,
      if (approvedAt != null) 'approvedAt': approvedAt,
      if (rejectedAt != null) 'rejectedAt': rejectedAt,
      if (suspendedAt != null) 'suspendedAt': suspendedAt,
      if (createdAt != null) 'createdAt': createdAt,
      if (updatedAt != null) 'updatedAt': updatedAt,
    };
  }
}
