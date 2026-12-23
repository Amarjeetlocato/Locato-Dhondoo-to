class DeviceTokenModel {
  final String? id;
  final String userId;
  final String deviceToken;
  final String deviceType; // ANDROID, IOS, WEB
  final bool isActive;

  const DeviceTokenModel({
    this.id,
    required this.userId,
    required this.deviceToken,
    required this.deviceType,
    this.isActive = true,
  });

  factory DeviceTokenModel.fromJson(Map<String, dynamic> json) {
    return DeviceTokenModel(
      id: json['id']?.toString(),
      userId: json['userId']?.toString() ?? '',
      deviceToken: json['deviceToken']?.toString() ?? '',
      deviceType: json['deviceType']?.toString() ?? 'ANDROID',
      isActive: json['isActive'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'deviceToken': deviceToken,
      'deviceType': deviceType,
      'isActive': isActive,
    };
  }

  DeviceTokenModel copyWith({
    String? id,
    String? userId,
    String? deviceToken,
    String? deviceType,
    bool? isActive,
  }) {
    return DeviceTokenModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      deviceToken: deviceToken ?? this.deviceToken,
      deviceType: deviceType ?? this.deviceType,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DeviceTokenModel &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          userId == other.userId &&
          deviceToken == other.deviceToken &&
          deviceType == other.deviceType &&
          isActive == other.isActive;

  @override
  int get hashCode =>
      id.hashCode ^
      userId.hashCode ^
      deviceToken.hashCode ^
      deviceType.hashCode ^
      isActive.hashCode;
}

class DeviceTokenSyncResponseModel {
  final String? deviceTokenId;
  final String userId;
  final String deviceToken;
  final String deviceType;
  final bool isRegistered;
  final bool isActive;
  final String? lastSyncedAt;
  final String? message;

  const DeviceTokenSyncResponseModel({
    this.deviceTokenId,
    required this.userId,
    required this.deviceToken,
    required this.deviceType,
    this.isRegistered = true,
    this.isActive = true,
    this.lastSyncedAt,
    this.message,
  });

  factory DeviceTokenSyncResponseModel.fromJson(Map<String, dynamic> json) {
    return DeviceTokenSyncResponseModel(
      deviceTokenId: (json['deviceTokenId'] ?? json['id'])?.toString(),
      userId: json['userId']?.toString() ?? '',
      deviceToken: json['deviceToken']?.toString() ?? '',
      deviceType: json['deviceType']?.toString() ?? 'ANDROID',
      isRegistered: json['isRegistered'] == true,
      isActive: json['isActive'] == true,
      lastSyncedAt: json['lastSyncedAt']?.toString(),
      message: json['message']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'deviceTokenId': deviceTokenId,
      'userId': userId,
      'deviceToken': deviceToken,
      'deviceType': deviceType,
      'isRegistered': isRegistered,
      'isActive': isActive,
      'lastSyncedAt': lastSyncedAt,
      'message': message,
    };
  }
}
