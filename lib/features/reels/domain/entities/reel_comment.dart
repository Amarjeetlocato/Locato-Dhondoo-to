class ReelComment {
  final String commentId;
  final String reelId;
  final String userId;
  final String comment;
  final String status;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? userName;
  final String? userAvatar;

  const ReelComment({
    required this.commentId,
    required this.reelId,
    required this.userId,
    required this.comment,
    required this.status,
    this.createdAt,
    this.updatedAt,
    this.userName,
    this.userAvatar,
  });

  factory ReelComment.fromJson(Map<String, dynamic> json) {
    return ReelComment(
      commentId: (json['commentId'] ?? json['id'] ?? '').toString(),
      reelId: (json['reelId'] ?? '').toString(),
      userId: (json['userId'] ?? '').toString(),
      comment: json['comment']?.toString() ?? '',
      status: json['status']?.toString() ?? 'APPROVED',
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'].toString())
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt'].toString())
          : null,
      userName: json['userName']?.toString() ?? json['user']?['fullName'],
      userAvatar: json['userAvatar']?.toString() ?? json['user']?['logoUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'commentId': commentId,
      'reelId': reelId,
      'userId': userId,
      'comment': comment,
      'status': status,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'userName': userName,
      'userAvatar': userAvatar,
    };
  }

  ReelComment copyWith({
    String? commentId,
    String? reelId,
    String? userId,
    String? comment,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? userName,
    String? userAvatar,
  }) {
    return ReelComment(
      commentId: commentId ?? this.commentId,
      reelId: reelId ?? this.reelId,
      userId: userId ?? this.userId,
      comment: comment ?? this.comment,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      userName: userName ?? this.userName,
      userAvatar: userAvatar ?? this.userAvatar,
    );
  }
}
