class Reel {
  final String? id;
  final String? businessId;
  final String? userId;
  final String? title;
  final String? videoUrl;
  final String? thumbnailUrl;
  final CreatorInfo? creator;
  final ShopInfo? shop;
  final ProductInfo? featuredProduct;
  final String? description;
  final String? caption;
  final ReelMetrics? metrics;
  final double ratings;
  final int reelLikes;
  final String? reelReviews;
  final bool isLiked;
  final bool isFollowing;
  final String? originalLanguage;
  final String? englishCaption;
  final String? englishDescription;

  Reel({
    this.id,
    this.businessId,
    this.userId,
    this.title,
    this.videoUrl,
    this.thumbnailUrl,
    this.creator,
    this.shop,
    this.featuredProduct,
    this.description,
    this.caption,
    this.metrics,
    this.ratings = 0.0,
    this.reelLikes = 0,
    this.reelReviews,
    this.isLiked = false,
    this.isFollowing = false,
    this.originalLanguage,
    this.englishCaption,
    this.englishDescription,
  });

  factory Reel.fromJson(Map<String, dynamic> json) {
    Map<String, dynamic>? shopData;
    if (json['channel'] is Map)
      shopData = Map<String, dynamic>.from(json['channel']);
    if (shopData == null && json['shop'] is Map)
      shopData = Map<String, dynamic>.from(json['shop']);

    // Extract shop/business ID from various places
    String? extractedShopId = json['businessId']?.toString() ??
        json['shopId']?.toString() ??
        shopData?['businessId']?.toString() ??
        shopData?['id']?.toString() ??
        shopData?['shopId']?.toString() ??
        shopData?['email']?.toString();

    // If no shop object but we have an ID, create a minimal shop object
    if (shopData == null &&
        extractedShopId != null &&
        extractedShopId != 'null' &&
        extractedShopId.isNotEmpty) {
      shopData = {'id': extractedShopId};
    } else if (shopData != null &&
        (shopData['id'] == null || shopData['id'] == 'null')) {
      shopData['id'] = extractedShopId;
    }

    final resolvedId = json['reelId']?.toString() ?? json['id']?.toString();
    final resolvedTitle = json['reelTitle']?.toString() ??
        json['title']?.toString() ??
        json['name']?.toString();
    final resolvedDesc =
        json['reelDescription']?.toString() ?? json['description']?.toString();
    final resolvedVideo =
        json['reelVideo']?.toString() ?? json['videoUrl']?.toString();
    final resolvedThumb = json['reelThumbnail']?.toString() ??
        json['thumbnailUrl']?.toString() ??
        json['imageUrl']?.toString();
    final rawRatings = json['ratings'];
    final parsedRatings = rawRatings is num
        ? rawRatings.toDouble()
        : (double.tryParse(rawRatings?.toString() ?? '') ?? 0.0);
    final rawLikes = json['reelLikes'] ?? json['metrics']?['likes'];
    final parsedLikes = rawLikes is num
        ? rawLikes.toInt()
        : (int.tryParse(rawLikes?.toString() ?? '') ?? 0);

    return Reel(
      id: resolvedId,
      businessId: (extractedShopId != null && extractedShopId != 'null')
          ? extractedShopId
          : null,
      userId: json['userId']?.toString() ??
          json['creatorId']?.toString() ??
          extractedShopId,
      title: resolvedTitle,
      videoUrl: resolvedVideo,
      thumbnailUrl: resolvedThumb,
      creator: json['creator'] != null
          ? CreatorInfo.fromJson(json['creator'])
          : null,
      shop: (shopData != null &&
              shopData['id'] != null &&
              shopData['id'] != 'null')
          ? ShopInfo.fromJson(shopData)
          : null,
      featuredProduct: json['featuredProduct'] != null
          ? ProductInfo.fromJson(json['featuredProduct'])
          : null,
      description: resolvedDesc,
      caption: json['caption']?.toString() ?? resolvedTitle ?? resolvedDesc,
      metrics: json['metrics'] != null
          ? ReelMetrics.fromJson(json['metrics'])
          : null,
      ratings: parsedRatings,
      reelLikes: parsedLikes,
      reelReviews: json['reelReviews']?.toString(),
      isLiked: json['isLiked'] ?? false,
      isFollowing: json['isFollowing'] ?? false,
      originalLanguage: json['originalLanguage']?.toString(),
      englishCaption: json['englishCaption']?.toString(),
      englishDescription: json['englishDescription']?.toString(),
    );
  }

  /// Canonical payload matching Spring Boot `CreateReelRequestDTO` & `Reel` entity
  Map<String, dynamic> toBackendPayload() => {
        if (id != null && id!.isNotEmpty) 'reelId': id,
        if (businessId != null && businessId!.isNotEmpty)
          'businessId': businessId,
        'reelTitle': title ?? caption ?? '',
        'reelDescription': description ?? caption ?? '',
        'reelVideo': videoUrl ?? '',
        'reelThumbnail': thumbnailUrl ?? '',
        if (reelReviews != null && reelReviews!.isNotEmpty)
          'reelReviews': reelReviews,
      };

  Map<String, dynamic> toJson() => {
        'id': id,
        'reelId': id,
        'businessId': businessId,
        'userId': userId,
        'title': title,
        'reelTitle': title,
        'videoUrl': videoUrl,
        'reelVideo': videoUrl,
        'thumbnailUrl': thumbnailUrl,
        'reelThumbnail': thumbnailUrl,
        'creator': creator?.toJson(),
        'channel': shop?.toJson(),
        'description': description,
        'reelDescription': description,
        'caption': caption ?? title ?? description,
        'featuredProduct': featuredProduct?.toJson(),
        'metrics': metrics?.toJson(),
        'ratings': ratings,
        'reelLikes': reelLikes,
        if (reelReviews != null) 'reelReviews': reelReviews,
        'isLiked': isLiked,
        'isFollowing': isFollowing,
        'originalLanguage': originalLanguage,
        'englishCaption': englishCaption,
        'englishDescription': englishDescription,
      };

  Reel copyWith({
    String? id,
    String? businessId,
    String? title,
    String? videoUrl,
    String? thumbnailUrl,
    CreatorInfo? creator,
    ShopInfo? shop,
    ProductInfo? featuredProduct,
    String? description,
    String? caption,
    ReelMetrics? metrics,
    double? ratings,
    int? reelLikes,
    String? reelReviews,
    bool? isLiked,
    bool? isFollowing,
  }) {
    return Reel(
      id: id ?? this.id,
      businessId: businessId ?? this.businessId,
      userId: userId,
      title: title ?? this.title,
      videoUrl: videoUrl ?? this.videoUrl,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      creator: creator ?? this.creator,
      shop: shop ?? this.shop,
      featuredProduct: featuredProduct ?? this.featuredProduct,
      description: description ?? this.description,
      caption: caption ?? this.caption,
      metrics: metrics ?? this.metrics,
      ratings: ratings ?? this.ratings,
      reelLikes: reelLikes ?? this.reelLikes,
      reelReviews: reelReviews ?? this.reelReviews,
      isLiked: isLiked ?? this.isLiked,
      isFollowing: isFollowing ?? this.isFollowing,
    );
  }
}

class CreatorInfo {
  final String? id;
  final String? name;
  final String? avatarUrl;
  final bool isVerified;

  CreatorInfo({this.id, this.name, this.avatarUrl, this.isVerified = false});

  factory CreatorInfo.fromJson(Map<String, dynamic> json) {
    return CreatorInfo(
      id: json['id']?.toString(),
      name: json['name']?.toString(),
      avatarUrl: json['avatarUrl']?.toString(),
      isVerified: json['isVerified'] ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'avatarUrl': avatarUrl,
        'isVerified': isVerified,
      };
}

class ShopInfo {
  final String? id;
  final String? name;
  final String? shopName;
  final String? fullName;
  final String? logoUrl;
  final String? bannerUrl;
  final double? rating;
  final int? reviewCount;
  final int followerCount;
  final double distanceKm;
  final bool isVerified;
  final bool isFollowing;
  final String? originalLanguage;
  final String? englishName;

  ShopInfo({
    this.id,
    this.name,
    this.shopName,
    this.fullName,
    this.logoUrl,
    this.bannerUrl,
    this.rating,
    this.reviewCount,
    this.followerCount = 0,
    this.distanceKm = 0.0,
    this.isVerified = false,
    this.isFollowing = false,
    this.originalLanguage,
    this.englishName,
  });

  String get displayName => fullName ?? name ?? shopName ?? 'Shop';

  factory ShopInfo.fromJson(Map<String, dynamic> json) {
    return ShopInfo(
      id: json['id']?.toString() ??
          json['shopId']?.toString() ??
          json['businessId']?.toString() ??
          json['email']?.toString(),
      name: json['name']?.toString() ??
          json['shopName']?.toString() ??
          json['businessName']?.toString(),
      shopName:
          json['shopName']?.toString() ?? json['businessName']?.toString(),
      fullName:
          json['fullName']?.toString() ?? json['businessName']?.toString(),
      logoUrl: json['logoUrl']?.toString() ??
          json['logo_url']?.toString() ??
          json['customerLogo']?.toString() ??
          json['imageUrl']?.toString() ??
          json['logo']?.toString(),
      bannerUrl: json['bannerUrl']?.toString() ??
          json['banner_url']?.toString() ??
          json['customerBanner']?.toString() ??
          json['banner']?.toString(),
      rating: (json['rating'] as num?)?.toDouble(),
      reviewCount: json['reviewCount'] as int?,
      followerCount: json['followerCount'] ?? 0,
      distanceKm: (json['distanceKm'] as num?)?.toDouble() ?? 0.0,
      isVerified: json['isVerified'] ?? false,
      isFollowing: json['isFollowing'] ?? false,
      originalLanguage: json['originalLanguage']?.toString(),
      englishName: json['englishName']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'shopName': shopName,
        'fullName': fullName,
        'logoUrl': logoUrl,
        'bannerUrl': bannerUrl,
        'rating': rating,
        'reviewCount': reviewCount,
        'followerCount': followerCount,
        'distanceKm': distanceKm,
        'isVerified': isVerified,
        'isFollowing': isFollowing,
        'originalLanguage': originalLanguage,
        'englishName': englishName,
      };
}

class ProductInfo {
  final String? id;
  final String? name;
  final double? price;
  final String? currency;
  final String? originalLanguage;
  final String? englishName;

  ProductInfo(
      {this.id,
      this.name,
      this.price,
      this.currency,
      this.originalLanguage,
      this.englishName});

  factory ProductInfo.fromJson(Map<String, dynamic> json) {
    return ProductInfo(
      id: json['id']?.toString(),
      name: json['name']?.toString(),
      price: (json['price'] as num?)?.toDouble(),
      currency: json['currency']?.toString(),
      originalLanguage: json['originalLanguage']?.toString(),
      englishName: json['englishName']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'price': price,
        'currency': currency,
        'originalLanguage': originalLanguage,
        'englishName': englishName,
      };
}

class ReelMetrics {
  final int? likes;
  final int? comments;
  final int? shares;

  ReelMetrics({this.likes, this.comments, this.shares});

  factory ReelMetrics.fromJson(Map<String, dynamic> json) {
    return ReelMetrics(
      likes: json['likes'] as int?,
      comments: json['comments'] as int?,
      shares: json['shares'] as int?,
    );
  }

  Map<String, dynamic> toJson() => {
        'likes': likes,
        'comments': comments,
        'shares': shares,
      };
}
