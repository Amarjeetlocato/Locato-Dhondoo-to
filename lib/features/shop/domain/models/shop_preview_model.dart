import '../entities/shop.dart';

class ShopPreviewModel {
  final String shopId;
  final String? userId;
  final String shopName;
  final String logoUrl;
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
    final businessId = (json['businessId'] ?? json['shopId'] ?? json['id'] ?? '').toString();
    final businessName = (json['businessName'] ?? json['shopName'] ?? json['name'] ?? 'Business').toString();
    final lat = json['latitude'] ?? json['lat'] ?? json['location']?['latitude'];
    final lon = json['longitude'] ?? json['lng'] ?? json['lon'] ?? json['location']?['longitude'];
    final addr = (json['address'] ?? json['fullAddress'] ?? json['location']?['address'])?.toString();

    return ShopPreviewModel(
      shopId: businessId,
      userId: json['userId']?.toString(),
      shopName: businessName,
      logoUrl: (json['logoUrl'] ?? json['imageUrl'] ?? '').toString(),
      rating: _parseNum(json['rating']),
      followersCount: _parseInt(json['followerCount'] ?? json['followersCount']),
      distance: _parseNum(json['distance'] ?? json['distanceKm']),
      latitude: lat is num ? lat.toDouble() : double.tryParse(lat?.toString() ?? ''),
      longitude: lon is num ? lon.toDouble() : double.tryParse(lon?.toString() ?? ''),
      address: addr,
      isOpen: _parseBool(json['isOpen'], json['status'] ?? json['businessStatus']),
      isVerified: json['isVerified'] == true ||
          json['verified'] == true ||
          json['verificationStatus']?.toString().toUpperCase() == 'VERIFICATION_APPROVED' ||
          json['verificationStatus']?.toString().toUpperCase() == 'APPROVED',
      verificationVideoUrl: json['verificationVideoUrl']?.toString() ??
          json['videoUrl']?.toString() ??
          json['video']?.toString() ??
          json['verificationVideo']?.toString(),
      dailyStatus: (json['dailyStatus'] ?? json['statusText'] ?? json['dailyStatusText'])?.toString(),
    );
  }
}
