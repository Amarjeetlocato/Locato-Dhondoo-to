enum ReviewTargetType { PRODUCT, SERVICE }

enum VerificationType { NONE, PURCHASE, BOOKING }

class Review {
  final String id;
  final String userId;
  final String? userName;
  final String? userImageUrl;
  final ReviewTargetType targetType;
  final String targetId;
  final double rating;
  final String reviewText;
  final VerificationType verificationType;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Review({
    required this.id,
    required this.userId,
    this.userName,
    this.userImageUrl,
    required this.targetType,
    required this.targetId,
    required this.rating,
    required this.reviewText,
    this.verificationType = VerificationType.NONE,
    this.createdAt,
    this.updatedAt,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    final user = json['user'] is Map
        ? Map<String, dynamic>.from(json['user'] as Map)
        : null;

    return Review(
      id: (json['id'] ?? json['reviewId'] ?? '').toString(),
      userId:
          (json['userId'] ?? user?['id'] ?? user?['userId'] ?? '').toString(),
      userName: json['userName'] ??
          json['username'] ??
          user?['fullName'] ??
          user?['username'] ??
          user?['name'] ??
          'User',
      userImageUrl: json['userImageUrl'] ??
          json['logoUrl'] ??
          json['imageUrl'] ??
          user?['imageUrl'] ??
          user?['logoUrl'] ??
          user?['image'] ??
          '',
      targetType: json['targetType'] == 'SERVICE'
          ? ReviewTargetType.SERVICE
          : ReviewTargetType.PRODUCT,
      targetId: (json['targetId'] ?? '').toString(),
      rating: (json['rating'] ?? 0.0).toDouble(),
      reviewText: json['reviewText'] ?? json['comment'] ?? '',
      verificationType: _parseVerificationType(json['verificationType']),
      createdAt:
          json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
      updatedAt:
          json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
    );
  }

  static VerificationType _parseVerificationType(dynamic value) {
    if (value == 'PURCHASE') return VerificationType.PURCHASE;
    if (value == 'BOOKING') return VerificationType.BOOKING;
    return VerificationType.NONE;
  }

  Map<String, dynamic> toJson() {
    return {
      'targetType': targetType.name,
      'targetId': targetId,
      'rating': rating,
      'reviewText': reviewText,
    };
  }
}

class ReviewStats {
  final double averageRating;
  final int totalReviews;

  ReviewStats({required this.averageRating, required this.totalReviews});

  factory ReviewStats.fromJson(Map<String, dynamic> json) {
    return ReviewStats(
      averageRating: (json['averageRating'] ?? 0.0).toDouble(),
      totalReviews: (json['totalReviews'] ?? 0).toInt(),
    );
  }
}
