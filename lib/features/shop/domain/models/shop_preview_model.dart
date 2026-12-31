import '../entities/shop.dart';

class ShopPreviewModel {
  final String shopId;
  final String? userId;
  final String shopName;
  final String logoUrl;
  final String? bannerUrl;
  final double rating;
  final int followersCount;
  final double distance;
  final double? latitude;
  final double? longitude;
  final String? address;
  final bool isOpen;
  final bool isVerified;
  final String? verificationVideoUrl;
  final String? dailyStatus;

  ShopPreviewModel({
    required this.shopId,
    this.userId,
    required this.shopName,
    required this.logoUrl,
    this.bannerUrl,
    required this.rating,
    required this.followersCount,
    required this.distance,
    this.latitude,
    this.longitude,
    this.address,
    required this.isOpen,
    required this.isVerified,
    this.verificationVideoUrl,
    this.dailyStatus,
  });

  factory ShopPreviewModel.fromShop(Shop shop) {
    return ShopPreviewModel(
      shopId: shop.id,
      userId: shop.userId,
      shopName: shop.name,
      logoUrl: shop.imageUrl,
      bannerUrl: shop.bannerUrl,
      rating: shop.rating,
      followersCount: shop.followerCount,
      distance: shop.distanceKm,
      latitude: shop.latitude,
      longitude: shop.longitude,
      address: shop.address,
      isOpen: shop.isOpen,
      isVerified: shop.isVerified,
    );
  }

  static double _parseNum(dynamic value) {
    if (value == null) return 0.0;
    if (value is num) return value.toDouble();
    if (value is String) {
      final clean = value.replaceAll(RegExp(r'[^0-9.]'), '');
      return double.tryParse(clean) ?? 0.0;
    }
    return 0.0;
  }

  static int _parseInt(dynamic value) {
    if (value == null) return 0;
    if (value is num) return value.toInt();
    if (value is String) {
      final clean = value.replaceAll(RegExp(r'[^0-9]'), '');
      return int.tryParse(clean) ?? 0;
    }
    return 0;
  }

  static bool _parseBool(dynamic isOpenVal, dynamic statusVal) {
    if (isOpenVal is bool) return isOpenVal;
    if (isOpenVal is String) {
      final s = isOpenVal.toUpperCase();
      if (s == 'TRUE' || s == 'OPEN' || s == 'ACTIVE') return true;
      if (s == 'FALSE' || s == 'CLOSED' || s == 'INACTIVE') return false;
    }
    if (statusVal != null) {
      final s = statusVal.toString().toUpperCase();
      return s == 'OPEN' || s == 'ACTIVE' || s == 'TRUE';
    }
    return true;
  }

  factory ShopPreviewModel.fromJson(Map<String, dynamic> json) {
    final businessId =
        (json['businessId'] ?? json['shopId'] ?? json['id'] ?? '').toString();
    final businessName =
        (json['businessName'] ?? json['shopName'] ?? json['name'] ?? 'Business')
            .toString();
    final lat = json['latitude'] ?? json['lat'];
    final lon = json['longitude'] ?? json['lng'];
    final addr = json['address']?.toString();
    final logo = (json['businessLogoUrl'] ?? json['logoUrl'] ?? '').toString();
    final banner = (json['bannerUrl'] ?? '').toString();
    final cleanLogo = (logo == 'null' || logo == 'undefined') ? '' : logo;
    final cleanBanner =
        (banner == 'null' || banner == 'undefined' || banner.trim().isEmpty)
            ? null
            : banner;

    return ShopPreviewModel(
      shopId: businessId,
      userId: json['userId']?.toString(),
      shopName: businessName,
      logoUrl: cleanLogo,
      bannerUrl: cleanBanner,
      rating: _parseNum(json['averageRating'] ?? json['rating']),
      followersCount: _parseInt(json['followers'] ?? json['followerCount']),
      distance: _parseNum(json['distance'] ?? json['distanceKm']),
      latitude:
          lat is num ? lat.toDouble() : double.tryParse(lat?.toString() ?? ''),
      longitude:
          lon is num ? lon.toDouble() : double.tryParse(lon?.toString() ?? ''),
      address: addr,
      isOpen:
          _parseBool(json['isOpen'], json['businessStatus'] ?? json['status']),
      isVerified: json['verified'] == true || json['isVerified'] == true,
      verificationVideoUrl: json['verificationVideoUrl']?.toString(),
      dailyStatus: json['dailyStatus']?.toString(),
    );
  }
}
