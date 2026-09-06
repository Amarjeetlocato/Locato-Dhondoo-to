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
