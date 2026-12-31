import 'package:locato/core/widgets/common_network_image.dart';

enum FeedItemType {
  reel,
  product,
  service,
  dailyStatus,
  unknown;

  static FeedItemType fromString(String? raw) {
    switch ((raw ?? '').trim().toUpperCase()) {
      case 'REEL':
        return FeedItemType.reel;
      case 'PRODUCT':
        return FeedItemType.product;
      case 'SERVICE':
        return FeedItemType.service;
      case 'DAILY_STATUS':
      case 'STATUS':
        return FeedItemType.dailyStatus;
      default:
        return FeedItemType.unknown;
    }
  }

  String get categoryKey {
    switch (this) {
      case FeedItemType.product:
        return 'products';
      case FeedItemType.service:
        return 'services';
      case FeedItemType.reel:
        return 'reels';
      case FeedItemType.dailyStatus:
        return 'status';
      case FeedItemType.unknown:
        return 'all';
    }
  }
}

class FeedItem {
  final String feedItemId;
  final FeedItemType itemType;
  final String rawItemType;
  final String businessId;
  final String? businessName;
  final String? businessLogoUrl;
  final double? distanceKm;
  final DateTime? createdAt;
  final Map<String, dynamic> payload;

  const FeedItem({
    required this.feedItemId,
    required this.itemType,
    required this.rawItemType,
    required this.businessId,
    this.businessName,
    this.businessLogoUrl,
    this.distanceKm,
    this.createdAt,
    required this.payload,
  });

  static Map<String, dynamic> _castMap(Map m) => m.map(
        (k, v) => MapEntry(
          k.toString(),
          v is Map
              ? _castMap(v)
              : (v is List
                  ? v.map((e) => e is Map ? _castMap(e) : e).toList()
                  : v),
        ),
      );

  static String? _cleanStr(dynamic value) {
    if (value == null) return null;
    final s = value.toString().trim();
    if (s.isEmpty || s == 'null' || s == 'undefined') return null;
    return s;
  }

  static String? _cleanUrl(dynamic value) {
    final s = _cleanStr(value);
    if (s == null) return null;
    if (s.contains('assets/')) return s;
    return CommonNetworkImage.cleanUrl(s) ?? s;
  }

  factory FeedItem.fromJson(Map<String, dynamic> json) {
    final rawType = (json['itemType'] ?? json['type'] ?? '').toString();
    final rawPayload = json['payload'];
    final Map<String, dynamic> parsedPayload = rawPayload is Map
        ? _castMap(rawPayload)
        : (rawPayload != null
            ? {'text': rawPayload.toString()}
            : <String, dynamic>{});

    final distRaw = json['distanceKm'] ??
        json['distance'] ??
        parsedPayload['distanceKm'] ??
        parsedPayload['distance'];
    final double? dist = distRaw is num
        ? distRaw.toDouble()
        : double.tryParse(distRaw?.toString() ?? '');

    final createdAtRaw = json['createdAt'] ?? parsedPayload['createdAt'];
    DateTime? parsedCreatedAt;
    if (createdAtRaw != null) {
      parsedCreatedAt = DateTime.tryParse(createdAtRaw.toString());
    }

    return FeedItem(
      feedItemId: (json['feedItemId'] ?? json['id'] ?? '').toString(),
      itemType: FeedItemType.fromString(rawType),
      rawItemType: rawType,
      businessId: _cleanStr(json['businessId'] ??
              parsedPayload['businessId'] ??
              parsedPayload['shopId']) ??
          '',
      businessName: _cleanStr(json['businessName'] ??
          parsedPayload['businessName'] ??
          parsedPayload['shopName']),
      businessLogoUrl: _cleanUrl(json['businessLogoUrl'] ??
          json['logoUrl'] ??
          parsedPayload['businessLogoUrl'] ??
          parsedPayload['logoUrl']),
      distanceKm: dist,
      createdAt: parsedCreatedAt,
      payload: parsedPayload,
    );
  }

  /// Normalizes [payload] so existing discovery cards (`DiscoveryProductCard`,
  /// `DiscoveryServiceCard`, `DiscoveryReelCard`) and detail pages receive
  /// consistent keys along with outer [FeedItemDTO] metadata.
  Map<String, dynamic> toNormalizedPayload() {
    final d = Map<String, dynamic>.from(payload);
    final typeKey = itemType == FeedItemType.product
        ? 'product'
        : itemType == FeedItemType.service
            ? 'service'
            : itemType == FeedItemType.reel
                ? 'reel'
                : 'status';

    String fallbackId = '';
    if (feedItemId.contains('_')) {
      final parts = feedItemId.split('_');
      if (parts.length > 1) {
        fallbackId = parts.sublist(1).join('_');
      }
    }

    final resolvedId =
        _cleanStr(d['${typeKey}Id'] ?? d['id'] ?? fallbackId) ?? feedItemId;
    final resolvedBusinessId =
        _cleanStr(d['businessId'] ?? d['shopId']) ?? businessId;
    final resolvedBusinessName =
        _cleanStr(d['businessName'] ?? d['shopName']) ?? businessName;
    final resolvedLogo =
        _cleanUrl(d['businessLogoUrl'] ?? d['logoUrl']) ?? businessLogoUrl;

    final resolvedTitle = _cleanStr(
      d['${typeKey}Name'] ??
          d['name'] ??
          d['title'] ??
          d['reelTitle'] ??
          d['productName'] ??
          d['serviceName'],
    );
    final resolvedPrice =
        d['price'] ?? d['productPrice'] ?? d['servicePrice'] ?? 0;

    final rawImgs = (d['productImages'] is List)
        ? (d['productImages'] as List)
        : (d['images'] is List ? (d['images'] as List) : const []);
    final cleanImgs =
        rawImgs.map((e) => _cleanUrl(e)).whereType<String>().toList();

    final resolvedThumb = _cleanUrl(
          d['reelThumbnail'] ??
              d['thumbnailUrl'] ??
              d['thumbnail'] ??
              d['imageUrl'] ??
              d['firstImage'],
        ) ??
        (cleanImgs.isNotEmpty ? cleanImgs.first : null);
    final resolvedVideo =
        _cleanUrl(d['reelVideo'] ?? d['videoUrl'] ?? d['promoVideoUrl']);
    final resolvedImage =
        cleanImgs.isNotEmpty ? cleanImgs.first : resolvedThumb;

    return {
      ...d,
      'feedItemId': feedItemId,
      'itemType': rawItemType,
      'id': resolvedId,
      '${typeKey}Id': resolvedId,
      if (resolvedTitle != null) ...{
        'name': resolvedTitle,
        'title': resolvedTitle,
        '${typeKey}Name': resolvedTitle,
      },
      'price': resolvedPrice,
      'productPrice': resolvedPrice,
      if (resolvedBusinessId.isNotEmpty) ...{
        'businessId': resolvedBusinessId,
        'shopId': resolvedBusinessId,
      },
      if (resolvedBusinessName != null) ...{
        'businessName': resolvedBusinessName,
        'shopName': resolvedBusinessName,
      },
      if (resolvedLogo != null) ...{
        'businessLogoUrl': resolvedLogo,
        'logoUrl': resolvedLogo,
      },
      if (distanceKm != null) ...{
        'distanceKm': distanceKm,
        'distance': distanceKm,
      },
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
      if (resolvedImage != null) 'imageUrl': resolvedImage,
      if (resolvedThumb != null) ...{
        'thumbnailUrl': resolvedThumb,
        'reelThumbnail': resolvedThumb,
      },
      if (resolvedVideo != null) ...{
        'videoUrl': resolvedVideo,
        'reelVideo': resolvedVideo,
      },
      if (cleanImgs.isNotEmpty) ...{
        'productImages': cleanImgs,
        'images': cleanImgs,
      },
    };
  }
}
