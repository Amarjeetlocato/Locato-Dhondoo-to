class ReelLike {
  final String reelId;
  final int totalLikes;
  final bool likedByCurrentUser;

  const ReelLike({
    required this.reelId,
    required this.totalLikes,
    required this.likedByCurrentUser,
  });

  factory ReelLike.fromJson(Map<String, dynamic> json) {
    return ReelLike(
      reelId: (json['reelId'] ?? '').toString(),
      totalLikes: (json['totalLikes'] as num?)?.toInt() ?? 0,
      likedByCurrentUser: json['likedByCurrentUser'] == true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'reelId': reelId,
      'totalLikes': totalLikes,
      'likedByCurrentUser': likedByCurrentUser,
    };
  }

  ReelLike copyWith({
    String? reelId,
    int? totalLikes,
    bool? likedByCurrentUser,
  }) {
    return ReelLike(
      reelId: reelId ?? this.reelId,
      totalLikes: totalLikes ?? this.totalLikes,
      likedByCurrentUser: likedByCurrentUser ?? this.likedByCurrentUser,
    );
  }
}
