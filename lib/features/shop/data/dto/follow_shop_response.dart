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
      shopId: (json['shopId'] ?? json['businessId'] ?? '').toString(),
      followersCount:
          (json['followersCount'] ?? json['followerCount'] ?? 0).toInt(),
      following: json['following'] == true,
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
