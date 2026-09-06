class UnreadCountModel {
  final int unreadCount;
  final int totalCount;

  UnreadCountModel({
    required this.unreadCount,
    required this.totalCount,
  });

  factory UnreadCountModel.fromJson(Map<String, dynamic> json) =>
      UnreadCountModel(
        unreadCount: json['unreadCount'] ?? 0,
        totalCount: json['totalCount'] ?? 0,
      );

  Map<String, dynamic> toJson() => {
    'unreadCount': unreadCount,
    'totalCount': totalCount,
  };
}
