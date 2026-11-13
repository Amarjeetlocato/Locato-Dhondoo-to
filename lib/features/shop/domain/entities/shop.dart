import 'dart:convert';

class Shop {
  final String id;
  final String? userId;
  final String? slug;
  final String name;
  final String description;
  final String imageUrl;
  final String? bannerUrl;
  final String address;
  final String? phone;
  final double rating;
  final bool isOpen;
  final String status; // OPEN, CLOSED, AUTO
  final String activity; // ACTIVE, PAUSED
  final String? openingTime;
  final String? closingTime;
  final int followerCount;
  final int reviewCount;
  final int productCount;
  final int serviceCount;
  final int reelCount;
  final double distanceKm;
  final double? latitude;
  final double? longitude;
  final bool isVerified;
  final bool paymentCompleted;
  final bool subscriptionActive;
  final bool isFollowing;
  final String? originalLanguage;
  final String? englishName;
  final String? englishDescription;
  final String? translatedNameCache;
  final String? translatedDescriptionCache;
  final String? upiId;
  final String? upiId2;
  final String? paymentQrCode1Url;
  final String? paymentQrCode2Url;
  final List<String> paymentQrCodes;
  final String? paymentNotes;
  final List<Map<String, String>> socialLinks;

  const Shop({
    required this.id,
    this.userId,
    this.slug,
    required this.name,
    required this.description,
    required this.imageUrl,
    this.bannerUrl,
    required this.rating,
    required this.isOpen,
    required this.address,
    this.phone,
    this.status = 'OPEN',
    this.activity = 'ACTIVE',
    this.openingTime,
    this.closingTime,
    this.followerCount = 0,
    this.reviewCount = 0,
    this.productCount = 0,
    this.serviceCount = 0,
    this.reelCount = 0,
    this.distanceKm = 0.0,
    this.latitude,
    this.longitude,
    this.isVerified = false,
    this.paymentCompleted = false,
    this.subscriptionActive = false,
    this.isFollowing = false,
    this.originalLanguage,
    this.englishName,
    this.englishDescription,
    this.translatedNameCache,
    this.translatedDescriptionCache,
    this.upiId,
    this.upiId2,
    this.paymentQrCode1Url,
    this.paymentQrCode2Url,
    this.paymentQrCodes = const [],
    this.paymentNotes,
    this.socialLinks = const [],
  });

  factory Shop.fromJson(Map<String, dynamic> json) {
    final businessId = json['businessId']?.toString() ?? json['shopId']?.toString() ?? json['id']?.toString() ?? '';
    final businessName = json['businessName']?.toString() ?? json['shopName']?.toString() ?? json['name']?.toString() ?? json['fullName']?.toString() ?? '';
    final status = json['businessStatus']?.toString() ?? json['status']?.toString() ?? 'OPEN';

    List<String> parseQrList(dynamic raw) {
      if (raw is List) {
        return raw.map((e) => e.toString()).where((e) => e.trim().isNotEmpty).toList();
      } else if (raw is String && raw.trim().isNotEmpty) {
        return raw.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
      }
      return const [];
    }

    List<Map<String, String>> parseSocialLinks(dynamic raw) {
      if (raw == null) return const [];
      if (raw is String && raw.trim().isNotEmpty) {
        try {
          final decoded = jsonDecode(raw);
          if (decoded != null) {
            return parseSocialLinks(decoded);
          }
        } catch (_) {}
      }
      if (raw is List) {
        return raw.map((item) {
          if (item is Map) {
            return {
              'platform': (item['platform'] ?? item['type'] ?? 'website').toString(),
              'url': (item['url'] ?? item['link'] ?? '').toString(),
            };
          }
          return <String, String>{};
        }).where((map) => map['url'] != null && map['url']!.isNotEmpty).toList();
      } else if (raw is Map) {
        final List<Map<String, String>> list = [];
        raw.forEach((key, val) {
          if (val != null && val.toString().isNotEmpty) {
            list.add({'platform': key.toString(), 'url': val.toString()});
          }
        });
        return list;
      }
      return const [];
    }

    final rawQrList = json['paymentQrCodes'] ?? json['payment_qr_codes'] ?? json['qrCodes'] ?? json['qr_codes'];
    final rawSocialLinks = json['socialLinks'] ?? json['social_links'] ?? json['socials'];

    return Shop(
      id: businessId,
      userId: json['userId']?.toString(),
      slug: json['slug']?.toString(),
      name: businessName,
      description: json['description']?.toString() ?? json['shopDescription']?.toString() ?? '',
      imageUrl: json['imageUrl']?.toString() ?? json['logoUrl']?.toString() ?? '',
      bannerUrl: json['bannerUrl']?.toString(),
      address: json['address']?.toString() ?? '',
      phone: json['phone']?.toString() ?? json['mobileNumber']?.toString(),
      rating: (json['rating'] ?? 0.0).toDouble(),
      isOpen: json['isOpen'] ?? (status == 'OPEN' || status == 'ACTIVE'),
      status: status,
      activity: json['activity']?.toString() ?? 'ACTIVE',
      openingTime: json['openingTime']?.toString(),
      closingTime: json['closingTime']?.toString(),
      followerCount: (json['followerCount'] ?? 0).toInt(),
      reviewCount: (json['reviewCount'] ?? json['totalReviews'] ?? 0).toInt(),
      productCount: (json['productCount'] ?? json['totalProducts'] ?? 0).toInt(),
      serviceCount: (json['serviceCount'] ?? json['totalServices'] ?? 0).toInt(),
      reelCount: (json['reelCount'] ?? json['totalReels'] ?? 0).toInt(),
      distanceKm: (json['distanceKm'] ?? json['distance'] ?? 0.0).toDouble(),
      latitude: (json['latitude'] ?? json['lat'] ?? json['location']?['latitude'] as num?)?.toDouble() ??
          double.tryParse((json['latitude'] ?? json['lat'] ?? json['location']?['latitude'])?.toString() ?? ''),
      longitude: (json['longitude'] ?? json['lng'] ?? json['lon'] ?? json['location']?['longitude'] as num?)?.toDouble() ??
          double.tryParse((json['longitude'] ?? json['lng'] ?? json['lon'] ?? json['location']?['longitude'])?.toString() ?? ''),
      isVerified: json['isVerified'] == true ||
          json['verified'] == true ||
          json['verificationStatus']?.toString().toUpperCase() == 'VERIFICATION_APPROVED' ||
          json['verificationStatus']?.toString().toUpperCase() == 'APPROVED',
      paymentCompleted: json['paymentCompleted'] == true ||
          json['verificationStatus']?.toString().toUpperCase() == 'PAYMENT_COMPLETED' ||
          json['verificationStatus']?.toString().toUpperCase() == 'VIDEO_SUBMITTED' ||
          json['verificationStatus']?.toString().toUpperCase() == 'VIDEO_ADMIN_UNDER_REVIEW' ||
          json['verificationStatus']?.toString().toUpperCase() == 'ADMIN_UNDER_REVIEW',
      subscriptionActive: json['subscriptionActive'] == true,
      isFollowing: json['isFollowing'] ?? false,
      originalLanguage: json['originalLanguage']?.toString(),
      englishName: json['englishName']?.toString(),
      englishDescription: json['englishDescription']?.toString(),
      translatedNameCache: json['translatedNameCache']?.toString(),
      translatedDescriptionCache: json['translatedDescriptionCache']?.toString(),
      upiId: (json['upiId'] ?? json['upi_id'] ?? json['paymentUpiId'])?.toString(),
      upiId2: (json['upiId2'] ?? json['upi_id_2'])?.toString(),
      paymentQrCode1Url: (json['paymentQrCode1Url'] ?? json['payment_qr_code1_url'])?.toString(),
      paymentQrCode2Url: (json['paymentQrCode2Url'] ?? json['payment_qr_code2_url'])?.toString(),
      paymentQrCodes: parseQrList(rawQrList).isNotEmpty
          ? parseQrList(rawQrList)
          : [
              if (json['paymentQrCode1Url'] != null && json['paymentQrCode1Url'].toString().trim().isNotEmpty) json['paymentQrCode1Url'].toString(),
              if (json['paymentQrCode2Url'] != null && json['paymentQrCode2Url'].toString().trim().isNotEmpty) json['paymentQrCode2Url'].toString(),
            ],
      paymentNotes: (json['paymentNotes'] ?? json['payment_notes'] ?? json['upiNotes'])?.toString(),
      socialLinks: parseSocialLinks(rawSocialLinks),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'businessId': id,
      'shopId': id,
      'userId': userId,
      'slug': slug,
      'name': name,
      'businessName': name,
      'description': description,
      'imageUrl': imageUrl,
      'bannerUrl': bannerUrl,
      'address': address,
      'phone': phone,
      'rating': rating,
      'isOpen': isOpen,
      'status': status,
      'businessStatus': status,
      'activity': activity,
      'openingTime': openingTime,
      'closingTime': closingTime,
      'followerCount': followerCount,
      'reviewCount': reviewCount,
      'productCount': productCount,
      'serviceCount': serviceCount,
      'reelCount': reelCount,
      'distanceKm': distanceKm,
      'latitude': latitude,
      'longitude': longitude,
      'isVerified': isVerified,
      'paymentCompleted': paymentCompleted,
      'subscriptionActive': subscriptionActive,
      'isFollowing': isFollowing,
      'originalLanguage': originalLanguage,
      'englishName': englishName,
      'englishDescription': englishDescription,
      'translatedNameCache': translatedNameCache,
      'translatedDescriptionCache': translatedDescriptionCache,
      'upiId': upiId,
      'upiId2': upiId2,
      'paymentQrCode1Url': paymentQrCode1Url,
      'paymentQrCode2Url': paymentQrCode2Url,
      'paymentNotes': paymentNotes,
      'socialLinks': socialLinks,
    };
  }

  Shop copyWith({
    String? id,
    String? userId,
    String? slug,
    String? name,
    String? description,
    String? imageUrl,
    String? bannerUrl,
    String? address,
    String? phone,
    double? rating,
    bool? isOpen,
    String? status,
    String? activity,
    String? openingTime,
    String? closingTime,
    int? followerCount,
    int? reviewCount,
    int? productCount,
    int? serviceCount,
    int? reelCount,
    double? distanceKm,
    double? latitude,
    double? longitude,
    bool? isVerified,
    bool? paymentCompleted,
    bool? subscriptionActive,
    bool? isFollowing,
    String? upiId,
    List<String>? paymentQrCodes,
    String? paymentNotes,
    List<Map<String, String>>? socialLinks,
  }) {
    return Shop(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      slug: slug ?? this.slug,
      name: name ?? this.name,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      bannerUrl: bannerUrl ?? this.bannerUrl,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      rating: rating ?? this.rating,
      isOpen: isOpen ?? this.isOpen,
      status: status ?? this.status,
      activity: activity ?? this.activity,
      openingTime: openingTime ?? this.openingTime,
      closingTime: closingTime ?? this.closingTime,
      followerCount: followerCount ?? this.followerCount,
      reviewCount: reviewCount ?? this.reviewCount,
      productCount: productCount ?? this.productCount,
      serviceCount: serviceCount ?? this.serviceCount,
      reelCount: reelCount ?? this.reelCount,
      distanceKm: distanceKm ?? this.distanceKm,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      isVerified: isVerified ?? this.isVerified,
      paymentCompleted: paymentCompleted ?? this.paymentCompleted,
      subscriptionActive: subscriptionActive ?? this.subscriptionActive,
      isFollowing: isFollowing ?? this.isFollowing,
      upiId: upiId ?? this.upiId,
      upiId2: upiId2 ?? this.upiId2,
      paymentQrCode1Url: paymentQrCode1Url ?? this.paymentQrCode1Url,
      paymentQrCode2Url: paymentQrCode2Url ?? this.paymentQrCode2Url,
      paymentQrCodes: paymentQrCodes ?? this.paymentQrCodes,
      paymentNotes: paymentNotes ?? this.paymentNotes,
      socialLinks: socialLinks ?? this.socialLinks,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Shop &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          slug == other.slug &&
          name == other.name &&
          description == other.description &&
          imageUrl == other.imageUrl &&
          bannerUrl == other.bannerUrl &&
          address == other.address &&
          phone == other.phone &&
          rating == other.rating &&
          isOpen == other.isOpen &&
          status == other.status &&
          activity == other.activity &&
          openingTime == other.openingTime &&
          closingTime == other.closingTime &&
          followerCount == other.followerCount &&
          reviewCount == other.reviewCount &&
          productCount == other.productCount &&
          serviceCount == other.serviceCount &&
          reelCount == other.reelCount &&
          distanceKm == other.distanceKm &&
          latitude == other.latitude &&
          longitude == other.longitude &&
          isVerified == other.isVerified &&
          isFollowing == other.isFollowing;

  @override
  int get hashCode =>
      id.hashCode ^
      slug.hashCode ^
      name.hashCode ^
      description.hashCode ^
      imageUrl.hashCode ^
      bannerUrl.hashCode ^
      address.hashCode ^
      phone.hashCode ^
      rating.hashCode ^
      isOpen.hashCode ^
      status.hashCode ^
      activity.hashCode ^
      openingTime.hashCode ^
      closingTime.hashCode ^
      followerCount.hashCode ^
      reviewCount.hashCode ^
      productCount.hashCode ^
      serviceCount.hashCode ^
      reelCount.hashCode ^
      distanceKm.hashCode ^
      isVerified.hashCode ^
      isFollowing.hashCode;
}
