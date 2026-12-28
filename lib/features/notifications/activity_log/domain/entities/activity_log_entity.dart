class ActivityLogEntity {
  final String activityId;
  final String userId;
  final String title;
  final String? description;
  final DateTime createdAt;

  const ActivityLogEntity({
    required this.activityId,
    required this.userId,
    required this.title,
    this.description,
    required this.createdAt,
  });

  factory ActivityLogEntity.fromJson(Map<String, dynamic> json) {
    return ActivityLogEntity(
      activityId: (json['activityId'] ?? json['id'] ?? '').toString(),
      userId: (json['userId'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      description: json['description']?.toString(),
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'].toString()) ?? DateTime.now()
          : DateTime.now(),
    );
  }
}
