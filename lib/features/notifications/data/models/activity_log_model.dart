class ActivityLogModel {
  final String logId;
  final String userId;
  final String activity;
  final String? details;
  final DateTime createdAt;

  ActivityLogModel({
    required this.logId,
    required this.userId,
    required this.activity,
    this.details,
    required this.createdAt,
  });

  factory ActivityLogModel.fromJson(Map<String, dynamic> json) {
    return ActivityLogModel(
      logId: json['logId']?.toString() ?? '',
      userId: json['userId']?.toString() ?? '',
      activity: json['activity']?.toString() ?? '',
      details: json['details']?.toString(),
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt']) 
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
    'logId': logId,
    'userId': userId,
    'activity': activity,
    'details': details,
    'createdAt': createdAt.toIso8601String(),
  };

  ActivityLogModel copyWith({
    String? logId,
    String? userId,
    String? activity,
    String? details,
    DateTime? createdAt,
  }) {
    return ActivityLogModel(
      logId: logId ?? this.logId,
      userId: userId ?? this.userId,
      activity: activity ?? this.activity,
      details: details ?? this.details,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
