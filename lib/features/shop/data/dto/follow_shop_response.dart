class FollowShopResponse {
  final String shopId;
  final int followersCount;
  final bool following;

  FollowShopResponse({
    required this.shopId,
    required this.followersCount,
    required this.following,
  });

  factory FollowShopResponse.fromJson(Map<String, dynamic> json) {
    return FollowShopResponse(
      shopId: json['shopId'] as String,
      followersCount: (json['followersCount'] ?? json['followerCount'] ?? 0) as int,
      following: json['following'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'shopId': shopId,
      'followersCount': followersCount,
      'following': following,
    };
  }
}
