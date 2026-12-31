class BusinessCapabilityModel {
  final String capabilityId;
  final String businessId;
  final String capabilityType;
  final String capabilityStatus;
  final String? enabledBy;
  final String? disabledBy;
  final String? reason;
  final String? enabledAt;
  final String? disabledAt;
  final String? createdAt;
  final String? updatedAt;

  const BusinessCapabilityModel({
    required this.capabilityId,
    required this.businessId,
    required this.capabilityType,
    required this.capabilityStatus,
    this.enabledBy,
    this.disabledBy,
    this.reason,
    this.enabledAt,
    this.disabledAt,
    this.createdAt,
    this.updatedAt,
  });

  bool get isEnabled =>
      capabilityStatus.toUpperCase() == 'ENABLED' ||
      capabilityStatus.toUpperCase() == 'ACTIVE';

  factory BusinessCapabilityModel.fromJson(Map<String, dynamic> json) {
    return BusinessCapabilityModel(
      capabilityId: (json['capabilityId'] ?? json['id'] ?? '').toString(),
      businessId: (json['businessId'] ?? '').toString(),
      capabilityType: (json['capabilityType'] ?? '').toString(),
      capabilityStatus:
          (json['capabilityStatus'] ?? json['status'] ?? 'DISABLED').toString(),
      enabledBy: json['enabledBy']?.toString(),
      disabledBy: json['disabledBy']?.toString(),
      reason: json['reason']?.toString(),
      enabledAt: json['enabledAt']?.toString(),
      disabledAt: json['disabledAt']?.toString(),
      createdAt: json['createdAt']?.toString(),
      updatedAt: json['updatedAt']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'capabilityId': capabilityId,
      'businessId': businessId,
      'capabilityType': capabilityType,
      'capabilityStatus': capabilityStatus,
      if (enabledBy != null) 'enabledBy': enabledBy,
      if (disabledBy != null) 'disabledBy': disabledBy,
      if (reason != null) 'reason': reason,
      if (enabledAt != null) 'enabledAt': enabledAt,
      if (disabledAt != null) 'disabledAt': disabledAt,
      if (createdAt != null) 'createdAt': createdAt,
      if (updatedAt != null) 'updatedAt': updatedAt,
    };
  }
}
