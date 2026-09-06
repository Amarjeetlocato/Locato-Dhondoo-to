import '../entities/shop.dart';

class ShopPreviewModel {
  final String shopId;
  final String? userId;
  final String shopName;
  final String logoUrl;
  final double rating;
  final int followersCount;
  final double distance;
  final bool isOpen;
  final bool isVerified;

  ShopPreviewModel({
    required this.shopId,
    this.userId,
    required this.shopName,
    required this.logoUrl,
    required this.rating,
    required this.followersCount,
    required this.distance,
    required this.isOpen,
    required this.isVerified,
  });

  factory ShopPreviewModel.fromShop(Shop shop) {
    return ShopPreviewModel(
      shopId: shop.id,
      userId: shop.userId,
      shopName: shop.name,
      logoUrl: shop.imageUrl,
      rating: shop.rating,
      followersCount: shop.followerCount,
      distance: shop.distanceKm,
      isOpen: shop.isOpen,
      isVerified: shop.isVerified,
    );
  }

  factory ShopPreviewModel.fromJson(Map<String, dynamic> json) {
    return ShopPreviewModel(
      shopId: (json['shopId'] ?? json['id'] ?? '').toString(),
      userId: json['userId']?.toString(),
      shopName: (json['shopName'] ?? json['name'] ?? 'Shop').toString(),
      logoUrl: (json['logoUrl'] ?? json['imageUrl'] ?? '').toString(),
      rating: (json['rating'] ?? 0.0).toDouble(),
      followersCount: (json['followerCount'] ?? json['followersCount'] ?? 0).toInt(),
      distance: (json['distance'] ?? json['distanceKm'] ?? 0.0).toDouble(),
      isOpen: json['isOpen'] ?? (json['status'] == 'OPEN' || json['status'] == 'ACTIVE'),
      isVerified: json['isVerified'] ?? false,
    );
  }
}
