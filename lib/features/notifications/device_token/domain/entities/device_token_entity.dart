class DeviceTokenEntity {
  final String deviceTokenId;
  final String userId;
  final String deviceToken;
  final String? deviceType;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  const DeviceTokenEntity({
    required this.deviceTokenId,
    required this.userId,
    required this.deviceToken,
    this.deviceType,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory DeviceTokenEntity.fromJson(Map<String, dynamic> json) {
    return DeviceTokenEntity(
      deviceTokenId: (json['deviceTokenId'] ?? json['id'] ?? '').toString(),
      userId: (json['userId'] ?? '').toString(),
      deviceToken: (json['deviceToken'] ?? json['token'] ?? '').toString(),
      deviceType: json['deviceType']?.toString(),
      isActive: json['isActive'] ?? true,
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'].toString()) ?? DateTime.now()
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt'].toString()) ?? DateTime.now()
          : DateTime.now(),
    );
  }
}

class DeviceTokenSyncResponseEntity {
  final String status;
  final bool isNewToken;
  final String deviceTokenId;

  const DeviceTokenSyncResponseEntity({
    required this.status,
    required this.isNewToken,
    required this.deviceTokenId,
  });

  factory DeviceTokenSyncResponseEntity.fromJson(Map<String, dynamic> json) {
    return DeviceTokenSyncResponseEntity(
      status: (json['status'] ?? json['message'] ?? 'SUCCESS').toString(),
      isNewToken: json['isNewToken'] == true || json['newToken'] == true,
      deviceTokenId: (json['deviceTokenId'] ?? json['id'] ?? '').toString(),
    );
  }
}
