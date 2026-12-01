import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/api/page_response.dart';
import 'package:locato/features/shop/data/dto/follow_shop_response.dart';
import 'package:locato/features/shop/data/services/shop_follow_service.dart';
import 'package:locato/features/shop/domain/entities/shop.dart';
import 'package:locato/features/shop/domain/entities/customer_profile.dart';
import 'package:locato/features/shop/domain/repositories/shop_repository.dart';
import 'package:locato/core/widgets/common_network_image.dart';

class _CacheEntry<T> {
  final T data;
  final DateTime expiry;
  _CacheEntry(this.data, {Duration ttl = const Duration(minutes: 5)})
      : expiry = DateTime.now().add(ttl);

  bool get isExpired => DateTime.now().isAfter(expiry);
}

class ShopRepositoryImpl implements ShopRepository {
  final Dio _dio;
  final ShopFollowService _followService;
  ShopRepositoryImpl(this._dio, this._followService);

  // ⚡ IN-MEMORY CACHES (5-minute TTL) TO DRASTICALLY REDUCE API HITS
  static final Map<String, _CacheEntry<Map<String, dynamic>>> _shopDetailCache = {};
  static final Map<String, _CacheEntry<Shop>> _publicShopCache = {};
  static final Map<String, _CacheEntry<Map<String, dynamic>>> _userShopCache = {};

  // ⚡ ACCESS STATE CACHE (10-minute TTL)
  static final Map<String, _CacheEntry<Map<String, dynamic>>> _accessStateCache = {};

  static void invalidateShopCache(String id) {
    _shopDetailCache.remove(id);
    _publicShopCache.remove(id);
    _accessStateCache.remove(id);
    _userShopCache.removeWhere((_, v) =>
        v.data['shopId'] == id || v.data['businessId'] == id);
  }

  static double? lastMatchedShopRadius;

  static void cacheShopData(String id, Map<String, dynamic> data) {
    _shopDetailCache[id] = _CacheEntry(Map<String, dynamic>.from(data));
  }

  static Map<String, dynamic>? getCachedShop(String id) {
    if (id.isEmpty || id == 'null') return null;
    final entry = _shopDetailCache[id];
    if (entry != null && !entry.isExpired) {
      return entry.data;
    }
    for (final e in _shopDetailCache.values) {
      if (!e.isExpired && (e.data['userId'] == id || e.data['businessId'] == id || e.data['shopId'] == id)) {
        return e.data;
      }
    }
    return null;
  }

  static void cacheAccessState(String businessId, Map<String, dynamic> state) {
    _accessStateCache[businessId] = _CacheEntry(
      Map<String, dynamic>.from(state),
      ttl: const Duration(minutes: 10),
    );
  }

  static Map<String, dynamic>? getCachedAccessState(String businessId) {
    final entry = _accessStateCache[businessId];
    if (entry != null && !entry.isExpired) {
      return entry.data;
    }
    return null;
  }

  String _norm(String? u) {
    if (u == null || u.trim().isEmpty || u == 'null') return '';
    if (u.contains('assets/')) return u;
    final cleaned = CommonNetworkImage.cleanUrl(u);
    return cleaned ?? '';
  }

  num _n(dynamic v) => v is num ? v : (num.tryParse(v?.toString() ?? '0') ?? 0);

  Map<String, dynamic> _cast(Map m) => m.map((k, v) => MapEntry(k.toString(), v is Map ? _cast(v) : (v is List ? v.map((e) => e is Map ? _cast(e) : e).toList() : v)));

  Map<String, dynamic> _mapItem(Map m, String type) {
    final d = _cast(m);
    final id = (d['${type}Id'] ?? d['id'] ?? '').toString();
    final sid = (d['businessId'] ?? d['shopId'] ?? d['shop']?['businessId'] ?? d['shop']?['shopId'] ?? '').toString();
    final imgs = (d['productImages'] ?? d['images'] ?? []) as List;
    final vids = (d['serviceVideos'] ?? d['videos'] ?? []) as List;
    final resolvedTitle = d['reelTitle'] ?? d['${type}Name'] ?? d['name'] ?? d['title'] ?? d['caption'] ?? type;
    final resolvedDesc = d['${type}Description'] ?? d['description'] ?? d['caption'] ?? '';
    final resolvedThumb = _norm(d['reelThumbnail'] ?? d['thumbnailUrl'] ?? d['thumbnail'] ?? d['imageUrl'] ?? d['image'] ?? d['firstImage']);
    final resolvedVideo = _norm(d['reelVideo'] ?? d['videoUrl'] ?? d['promoVideoUrl'] ?? (vids.isNotEmpty ? vids.first.toString() : null));
    final resolvedImage = imgs.isNotEmpty ? _norm(imgs.first.toString()) : (resolvedThumb.isNotEmpty ? resolvedThumb : _norm(d['imageUrl'] ?? d['firstImage']));
    return {
      ...d,
      'id': id,
      '${type}Id': id,
      'shopId': sid,
      'businessId': sid,
      'name': resolvedTitle,
      if (type == 'reel') 'reelTitle': resolvedTitle,
      if (type == 'reel') 'title': resolvedTitle,
      'price': _n(d['${type}Price'] ?? d['price']),
      'description': resolvedDesc,
      if (type == 'reel') 'reelDescription': resolvedDesc,
      'imageUrl': resolvedImage,
      if (resolvedThumb.isNotEmpty) 'thumbnailUrl': resolvedThumb,
      if (type == 'reel' && resolvedThumb.isNotEmpty) 'reelThumbnail': resolvedThumb,
      'media': imgs.isNotEmpty
          ? imgs.map((e) => _norm(e.toString())).toList()
          : [if (resolvedThumb.isNotEmpty) resolvedThumb else if (resolvedVideo.isNotEmpty) resolvedVideo],
      'videoUrl': resolvedVideo,
      if (type == 'reel' && resolvedVideo.isNotEmpty) 'reelVideo': resolvedVideo,
    };
  }

  @override
  Future<Shop> getPublicShop(String slug) async {
    if (slug.trim().isEmpty || slug == 'null') {
      throw Exception('Invalid shop identifier');
    }

    // ⚡ Fast cache hit check
    final cachedShop = _publicShopCache[slug];
    if (cachedShop != null && !cachedShop.isExpired) {
      return cachedShop.data;
    }

    // Helper to map detail map to Shop model
    Shop mapDetailToShop(Map<String, dynamic> detailMap) {
      final bid = (detailMap['shopId'] ?? detailMap['businessId'] ?? slug).toString();
      final bName = (detailMap['shopName'] ?? detailMap['businessName'] ?? 'Business').toString();
      final status = (detailMap['status'] ?? detailMap['businessStatus'] ?? 'OPEN').toString();
      final lat = detailMap['latitude'] ?? detailMap['lat'] ?? detailMap['location']?['latitude'];
      final lon = detailMap['longitude'] ?? detailMap['lng'] ?? detailMap['lon'] ?? detailMap['location']?['longitude'];
      return Shop(
        id: bid,
        userId: detailMap['userId']?.toString(),
        name: bName,
        description: (detailMap['address'] ?? detailMap['description'] ?? '').toString(),
        imageUrl: _norm(detailMap['logoUrl'] ?? detailMap['imageUrl'] ?? 'assets/images/default_logo.png'),
        bannerUrl: _norm(detailMap['bannerUrl'] ?? 'assets/images/default_banner.png'),
        address: (detailMap['address'] ?? '').toString(),
        rating: (detailMap['rating'] ?? 0.0).toDouble(),
        followerCount: (detailMap['followerCount'] ?? 0).toInt(),
        distanceKm: (detailMap['distance'] ?? detailMap['distanceKm'] ?? 0.0).toDouble(),
        latitude: lat is num ? lat.toDouble() : double.tryParse(lat?.toString() ?? ''),
        longitude: lon is num ? lon.toDouble() : double.tryParse(lon?.toString() ?? ''),
        isOpen: status == 'OPEN' || status == 'ACTIVE',
        status: status,
        isVerified: detailMap['isVerified'] == true ||
            detailMap['verified'] == true ||
            detailMap['verificationStatus']?.toString().toUpperCase() == 'VERIFICATION_APPROVED' ||
            detailMap['verificationStatus']?.toString().toUpperCase() == 'APPROVED',
        phone: detailMap['mobileNumber']?.toString() ?? detailMap['phone']?.toString(),
        upiId: (detailMap['upiId'] ?? detailMap['upi_id'])?.toString(),
        upiId2: (detailMap['upiId2'] ?? detailMap['upi_id_2'])?.toString(),
        paymentQrCode1Url: (detailMap['paymentQrCode1Url'] ?? detailMap['payment_qr_code1_url'])?.toString(),
        paymentQrCode2Url: (detailMap['paymentQrCode2Url'] ?? detailMap['payment_qr_code2_url'])?.toString(),
        paymentNotes: (detailMap['paymentNotes'] ?? detailMap['payment_notes'])?.toString(),
      );
    }

    // Check if shop detail cache already has this shop
    final cachedDetail = _shopDetailCache[slug];
    if (cachedDetail != null && !cachedDetail.isExpired) {
      final shop = mapDetailToShop(cachedDetail.data);
      _publicShopCache[slug] = _CacheEntry(shop);
      return shop;
    }

    Shop saveAndReturn(Shop shop) {
      _publicShopCache[slug] = _CacheEntry(shop);
      if (shop.id.isNotEmpty && shop.id != slug) {
        _publicShopCache[shop.id] = _CacheEntry(shop);
      }
      return shop;
    }

    // If identifier starts with BUSINESS_ or SHOP_, it's a business ID, try getShopDetail first
    final isBusinessId = slug.startsWith('BUSINESS_') || slug.startsWith('SHOP_') || slug.contains('-');
    if (isBusinessId) {
      try {
        final detailMap = await getShopDetail(slug);
        if (detailMap['shopId'] != null || detailMap['businessId'] != null) {
          return saveAndReturn(mapDetailToShop(detailMap));
        }
      } catch (_) {}
    }

    try {
      final res = await _dio.get('/api/public/businesses/$slug');
      return saveAndReturn(Shop.fromJson(_cast(res.data)));
    } catch (_) {
      try {
        final res = await _dio.get('/api/public/shops/$slug');
        return saveAndReturn(Shop.fromJson(_cast(res.data)));
      } catch (_) {
        try {
          final res = await _dio.get('/api/businesses/$slug');
          return saveAndReturn(Shop.fromJson(_cast(res.data)));
        } catch (_) {
          try {
            final res = await _dio.get('/api/shops/$slug');
            return saveAndReturn(Shop.fromJson(_cast(res.data)));
          } catch (_) {
            try {
              final detailMap = await getShopDetail(slug);
              return saveAndReturn(mapDetailToShop(detailMap));
            } catch (_) {
              return saveAndReturn(Shop(
                id: slug,
                name: 'Business',
                description: '',
                imageUrl: 'assets/images/default_logo.png',
                bannerUrl: 'assets/images/default_banner.png',
                address: '',
                rating: 0.0,
                followerCount: 0,
                distanceKm: 0.0,
                isOpen: true,
                status: 'OPEN',
                isVerified: false,
              ));
            }
          }
        }
      }
    }
  }

  @override
  Future<PageResponse<Map<String, dynamic>>> getPublicProducts(String slug, {int page = 0, int size = 20}) async {
    try {
      final res = await _dio.get('/api/public/businesses/$slug/products', queryParameters: {'page': page, 'size': size});
      return PageResponse.fromJson(_cast(res.data), (m) => _mapItem(m, 'product'));
    } catch (_) {
      try {
        final res = await _dio.get('/api/public/shops/$slug/products', queryParameters: {'page': page, 'size': size});
        return PageResponse.fromJson(_cast(res.data), (m) => _mapItem(m, 'product'));
      } catch (_) {
        try {
          final items = await getProducts(channelEmail: slug);
          final mapped = items.map((e) => _cast(e)).toList();
          return PageResponse(content: mapped, number: page, size: size, totalElements: mapped.length, totalPages: 1, first: page == 0, last: true);
        } catch (_) {
          return PageResponse(content: [], number: page, size: size, totalElements: 0, totalPages: 0, first: page == 0, last: true);
        }
      }
    }
  }

  @override
  Future<PageResponse<Map<String, dynamic>>> getPublicServices(String slug, {int page = 0, int size = 20}) async {
    try {
      final res = await _dio.get('/api/public/businesses/$slug/services', queryParameters: {'page': page, 'size': size});
      return PageResponse.fromJson(_cast(res.data), (m) => _mapItem(m, 'service'));
    } catch (_) {
      try {
        final res = await _dio.get('/api/public/shops/$slug/services', queryParameters: {'page': page, 'size': size});
        return PageResponse.fromJson(_cast(res.data), (m) => _mapItem(m, 'service'));
      } catch (_) {
        try {
          final items = await getServices(channelEmail: slug);
          final mapped = items.map((e) => _cast(e)).toList();
          return PageResponse(content: mapped, number: page, size: size, totalElements: mapped.length, totalPages: 1, first: page == 0, last: true);
        } catch (_) {
          return PageResponse(content: [], number: page, size: size, totalElements: 0, totalPages: 0, first: page == 0, last: true);
        }
      }
    }
  }

  @override
  Future<PageResponse<Map<String, dynamic>>> getPublicReels(String slug, {int page = 0, int size = 20}) async {
    try {
      final res = await _dio.get('/api/public/businesses/$slug/reels', queryParameters: {'page': page, 'size': size});
      return PageResponse.fromJson(_cast(res.data), (m) => _mapItem(m, 'reel'));
    } catch (_) {
      try {
        final res = await _dio.get('/api/public/shops/$slug/reels', queryParameters: {'page': page, 'size': size});
        return PageResponse.fromJson(_cast(res.data), (m) => _mapItem(m, 'reel'));
      } catch (_) {
        try {
          final items = await getReels(channelEmail: slug);
          final mapped = items.map((e) => _cast(e)).toList();
          return PageResponse(content: mapped, number: page, size: size, totalElements: mapped.length, totalPages: 1, first: page == 0, last: true);
        } catch (_) {
          return PageResponse(content: [], number: page, size: size, totalElements: 0, totalPages: 0, first: page == 0, last: true);
        }
      }
    }
  }

  @override
  Future<PageResponse<Map<String, dynamic>>> getPublicReviews(String slug, {int page = 0, int size = 20}) async {
    try {
      final res = await _dio.get('/api/public/businesses/$slug/reviews', queryParameters: {'page': page, 'size': size});
      return PageResponse.fromJson(_cast(res.data), (m) => _cast(m));
    } catch (_) {
      try {
        final res = await _dio.get('/api/public/shops/$slug/reviews', queryParameters: {'page': page, 'size': size});
        return PageResponse.fromJson(_cast(res.data), (m) => _cast(m));
      } catch (_) {
        return PageResponse(content: [], number: page, size: size, totalElements: 0, totalPages: 0, first: page == 0, last: true);
      }
    }
  }

  @override
  Future<List<Shop>> getNearbyShops({double? lat, double? lon, double? radiusKm, String? query, String? userId}) async {
    final isSearching = query != null && query.isNotEmpty;
    final hasCoords = lat != null && lon != null;
    final url = isSearching 
        ? '/api/businesses/search/query' 
        : (hasCoords ? '/api/nearby/shops' : '/api/businesses');
    
    debugPrint('🌐 [BUSINESS REPO] GET $url (lat: $lat, lon: $lon, radiusKm: $radiusKm, query: $query)');
    
    try {
      final initialRadius = radiusKm ?? 1.0;
      final queryParams = isSearching 
          ? {'query': query} 
          : (hasCoords 
              ? {
                  'latitude': lat,
                  'longitude': lon,
                  'radiusKm': initialRadius,
                  'limit': 50,
                }
              : {'limit': 50});

      var res = await _dio.get(url, queryParameters: queryParams);
      
      dynamic rawData = res.data;
      List dataList = _extractDataList(rawData);

      // Progressive Radius Fallback: 1km -> 2km -> 3km -> 5km -> 10km -> 100km
      if (dataList.isEmpty && !isSearching && hasCoords && (radiusKm == null || radiusKm <= 1.0)) {
        const tiers = [2.0, 3.0, 5.0, 10.0, 100.0];
        for (final tier in tiers) {
          try {
            final tierRes = await _dio.get(url, queryParameters: {
              'latitude': lat,
              'longitude': lon,
              'radiusKm': tier,
              'limit': 50,
            });
            final tierList = _extractDataList(tierRes.data);
            if (tierList.isNotEmpty) {
              dataList = tierList;
              lastMatchedShopRadius = tier;
              debugPrint('📍 [SHOP PROGRESSIVE RADIUS] Found ${tierList.length} shops at ${tier}km');
              break;
            }
          } catch (_) {}
        }
      } else if (dataList.isNotEmpty) {
        lastMatchedShopRadius = initialRadius;
      }
      
      // Fallback only if user explicitly searches or requests nationwide/unbounded (>50km)
      if (dataList.isEmpty && !isSearching && (radiusKm != null && radiusKm >= 100.0)) {
        try {
          final fallbackRes = await _dio.get('/api/businesses');
          dataList = _extractDataList(fallbackRes.data);
        } catch (_) {}
      }
      
      return dataList.map((j) {
        try {
          final map = _cast(j as Map);
          final id = (map['businessId'] ?? map['shopId'] ?? map['id'] ?? map['email'] ?? map['userId'] ?? '').toString();
          final name = (map['businessName'] ?? map['shopName'] ?? map['name'] ?? map['fullName'] ?? 'Business').toString();
          final status = (map['businessStatus'] ?? map['status'] ?? map['activity'] ?? 'OPEN').toString();
          final lat = map['latitude'] ?? map['lat'] ?? map['location']?['latitude'];
          final lon = map['longitude'] ?? map['lng'] ?? map['lon'] ?? map['location']?['longitude'];
          final phone = map['mobileNumber']?.toString() ?? map['phone']?.toString();

          final shop = Shop(
            id: id,
            userId: map['userId']?.toString(),
            name: name,
            description: map['address'] ?? map['description'] ?? '',
            imageUrl: _norm(map['logoUrl'] ?? map['imageUrl'] ?? 'assets/images/default_logo.png'),
            bannerUrl: _norm(map['bannerUrl'] ?? 'assets/images/default_banner.png'),
            address: map['address'] ?? '',
            phone: phone,
            rating: (map['rating'] ?? 0.0).toDouble(),
            followerCount: (map['followerCount'] ?? 0).toInt(),
            distanceKm: (map['distance'] ?? map['distanceKm'] ?? 0.0).toDouble(),
            latitude: lat is num ? lat.toDouble() : double.tryParse(lat?.toString() ?? ''),
            longitude: lon is num ? lon.toDouble() : double.tryParse(lon?.toString() ?? ''),
            isOpen: status == 'ACTIVE' || status == 'OPEN',
            status: status,
            isVerified: map['isVerified'] == true ||
                map['verified'] == true ||
                map['verificationStatus']?.toString().toUpperCase() == 'VERIFICATION_APPROVED' ||
                map['verificationStatus']?.toString().toUpperCase() == 'APPROVED',
            isFollowing: map['isFollowing'] ?? false,
          );

          // ⚡ Hydrate cache immediately so opening cards/directions/chat uses 0 extra API hits
          if (id.isNotEmpty) {
            _publicShopCache[id] = _CacheEntry(shop);
            if (!_shopDetailCache.containsKey(id) || _shopDetailCache[id]!.isExpired) {
              _shopDetailCache[id] = _CacheEntry({
                'shopId': id,
                'businessId': id,
                'userId': shop.userId,
                'shopName': shop.name,
                'businessName': shop.name,
                'bannerUrl': shop.bannerUrl,
                'logoUrl': shop.imageUrl,
                'email': map['email'] ?? id,
                'phone': shop.phone,
                'address': shop.address,
                'latitude': shop.latitude ?? 0.0,
                'longitude': shop.longitude ?? 0.0,
                'distance': shop.distanceKm,
                'followerCount': shop.followerCount,
                'isFollowing': shop.isFollowing,
                'rating': shop.rating,
                'status': shop.status,
                'activity': map['activity'] ?? 'ACTIVE',
                'isOpen': shop.isOpen,
                'upiId': map['upiId'] ?? map['upi_id'],
                'upiId2': map['upiId2'] ?? map['upi_id_2'],
                'paymentQrCode1Url': map['paymentQrCode1Url'] ?? map['payment_qr_code1_url'],
                'paymentQrCode2Url': map['paymentQrCode2Url'] ?? map['payment_qr_code2_url'],
                'paymentNotes': map['paymentNotes'] ?? map['payment_notes'],
                'socialLinks': map['socialLinks'] ?? map['social_links'],
                'products': <dynamic>[],
                'shorts': <dynamic>[],
                'services': <dynamic>[],
              });
            }
          }

          return shop;
        } catch (e) {
          return null;
        }
      }).whereType<Shop>().toList();
    } catch (e) { 
      debugPrint('❌ [BUSINESS REPO] Request Failed: ${getDioError(e)}');
      return []; 
    }
  }

  List _extractDataList(dynamic rawData) {
    if (rawData is List) return rawData;
    if (rawData is Map) {
      return rawData['data'] ?? rawData['content'] ?? rawData['businesses'] ?? rawData['shops'] ?? rawData['items'] ?? [];
    }
    return [];
  }

  @override
  Future<List<dynamic>> getProducts({double? lat, double? lon, double? radiusKm, String? category, String? query, String? channelEmail, String? userId}) async {
    final isSearching = query != null && query.isNotEmpty;
    final hasCoords = lat != null && lon != null;
    final url = isSearching 
        ? '/api/products/search/query' 
        : (channelEmail != null ? '/api/products/business/$channelEmail' : (hasCoords ? '/api/nearby/products' : '/api/products'));
    try {
      final initialRadius = radiusKm ?? 1.0;
      final res = await _dio.get(
        url, 
        queryParameters: isSearching 
            ? {'query': query} 
            : (channelEmail != null ? null : (hasCoords ? {
                'latitude': lat,
                'longitude': lon,
                'radiusKm': initialRadius,
                'limit': 20,
              } : {'limit': 20}))
      );
      List data = _extractDataList(res.data);

      // Progressive Radius Fallback: 1km -> 2km -> 3km -> 5km -> 10km -> 100km
      if (data.isEmpty && !isSearching && channelEmail == null && hasCoords && (radiusKm == null || radiusKm <= 1.0)) {
        const tiers = [2.0, 3.0, 5.0, 10.0, 100.0];
        for (final tier in tiers) {
          try {
            final tierRes = await _dio.get(url, queryParameters: {
              'latitude': lat,
              'longitude': lon,
              'radiusKm': tier,
              'limit': 20,
            });
            final tierList = _extractDataList(tierRes.data);
            if (tierList.isNotEmpty) {
              data = tierList;
              break;
            }
          } catch (_) {}
        }
      }
      
      if (data.isEmpty && !isSearching && channelEmail == null && (radiusKm != null && radiusKm >= 100.0)) {
        try {
          final fb = await _dio.get('/api/products');
          data = _extractDataList(fb.data);
        } catch (_) {}
      }

      if (channelEmail != null && channelEmail.isNotEmpty) {
        data = data.where((item) {
          final m = item is Map ? item : {};
          final bId = (m['businessId'] ?? m['shopId'] ?? '').toString();
          return bId == channelEmail || bId.isEmpty;
        }).toList();
      }

      return data.map((j) => _mapItem(j as Map, 'product')).where((m) => m.containsKey('id') && m['id'] != '').toList();
    } catch (_) {
      return [];
    }
  }

  @override
  Future<List<dynamic>> getReels({double? lat, double? lon, double? radiusKm, String? category, String? query, String? channelEmail, String? userId}) async {
    final isSearching = query != null && query.isNotEmpty;
    final hasCoords = lat != null && lon != null;
    final url = isSearching 
        ? '/api/reels/search/query' 
        : (channelEmail != null ? '/api/reels/business/$channelEmail' : (hasCoords ? '/api/nearby/reels' : '/api/reels'));
    try {
      final initialRadius = radiusKm ?? 1.0;
      final res = await _dio.get(
        url, 
        queryParameters: isSearching 
            ? {'query': query} 
            : (channelEmail != null ? null : (hasCoords ? {
                'latitude': lat,
                'longitude': lon,
                'radiusKm': initialRadius,
                'limit': 20,
              } : {'limit': 20}))
      );
      List data = _extractDataList(res.data);

      // Progressive Radius Fallback: 1km -> 2km -> 3km -> 5km -> 10km -> 100km
      if (data.isEmpty && !isSearching && channelEmail == null && hasCoords && (radiusKm == null || radiusKm <= 1.0)) {
        const tiers = [2.0, 3.0, 5.0, 10.0, 100.0];
        for (final tier in tiers) {
          try {
            final tierRes = await _dio.get(url, queryParameters: {
              'latitude': lat,
              'longitude': lon,
              'radiusKm': tier,
              'limit': 20,
            });
            final tierList = _extractDataList(tierRes.data);
            if (tierList.isNotEmpty) {
              data = tierList;
              break;
            }
          } catch (_) {}
        }
      }

      if (data.isEmpty && !isSearching && channelEmail == null && (radiusKm != null && radiusKm >= 100.0)) {
        try {
          final fb = await _dio.get('/api/reels');
          data = _extractDataList(fb.data);
        } catch (_) {}
      }

      if (channelEmail != null && channelEmail.isNotEmpty) {
        data = data.where((item) {
          final m = item is Map ? item : {};
          final bId = (m['businessId'] ?? m['shopId'] ?? '').toString();
          return bId == channelEmail || bId.isEmpty;
        }).toList();
      }

      return data.map((j) => _mapItem(j as Map, 'reel')).where((m) => m.containsKey('id') && m['id'] != '').toList();
    } catch (_) {
      return [];
    }
  }

  @override
  Future<List<dynamic>> getServices({double? lat, double? lon, double? radiusKm, String? category, String? query, String? channelEmail, String? userId}) async {
    final isSearching = query != null && query.isNotEmpty;
    final hasCoords = lat != null && lon != null;
    final url = isSearching 
        ? '/api/services/search/query' 
        : (channelEmail != null ? '/api/services/business/$channelEmail' : (hasCoords ? '/api/nearby/services' : '/api/services'));
    try {
      final initialRadius = radiusKm ?? 1.0;
      final res = await _dio.get(
        url, 
        queryParameters: isSearching 
            ? {'query': query} 
            : (channelEmail != null ? null : (hasCoords ? {
                'latitude': lat,
                'longitude': lon,
                'radiusKm': initialRadius,
                'limit': 20,
              } : {'limit': 20}))
      );
      List data = _extractDataList(res.data);

      // Progressive Radius Fallback: 1km -> 2km -> 3km -> 5km -> 10km -> 100km
      if (data.isEmpty && !isSearching && channelEmail == null && hasCoords && (radiusKm == null || radiusKm <= 1.0)) {
        const tiers = [2.0, 3.0, 5.0, 10.0, 100.0];
        for (final tier in tiers) {
          try {
            final tierRes = await _dio.get(url, queryParameters: {
              'latitude': lat,
              'longitude': lon,
              'radiusKm': tier,
              'limit': 20,
            });
            final tierList = _extractDataList(tierRes.data);
            if (tierList.isNotEmpty) {
              data = tierList;
              break;
            }
          } catch (_) {}
        }
      }

      if (data.isEmpty && !isSearching && channelEmail == null && (radiusKm != null && radiusKm >= 100.0)) {
        try {
          final fb = await _dio.get('/api/services');
          data = _extractDataList(fb.data);
        } catch (_) {}
      }

      if (channelEmail != null && channelEmail.isNotEmpty) {
        data = data.where((item) {
          final m = item is Map ? item : {};
          final bId = (m['businessId'] ?? m['shopId'] ?? '').toString();
          return bId == channelEmail || bId.isEmpty;
        }).toList();
      }

      return data.map((j) => _mapItem(j as Map, 'service')).where((m) => m.containsKey('id') && m['id'] != '').toList();
    } catch (_) {
      return [];
    }
  }

  @override
  Future<Map<String, dynamic>> getShopDetail(String shopId, {String? userEmail}) async {
    if (shopId.trim().isEmpty || shopId == 'null') {
      return { 'shopName': 'Business', 'businessName': 'Business', 'email': '', 'products': [], 'shorts': [], 'services': [] };
    }
    try {
      Response res;
      try {
        res = await _dio.get('/api/businesses/$shopId');
      } catch (_) {
        if (shopId.startsWith('USER_') || shopId.startsWith('user_')) {
          try {
            res = await _dio.get('/api/businesses/user/$shopId');
            if (res.data is List && (res.data as List).isNotEmpty) {
              res = Response(
                requestOptions: res.requestOptions,
                data: (res.data as List).first,
                statusCode: 200,
              );
            } else {
              res = await _dio.get('/api/shops/$shopId');
            }
          } catch (_) {
            res = await _dio.get('/api/shops/$shopId');
          }
        } else {
          res = await _dio.get('/api/shops/$shopId');
        }
      }
      final d = _cast(res.data);
      
      String? logoUrl = _norm(d['logoUrl'] ?? d['imageUrl']);
      String? bannerUrl = _norm(d['bannerUrl']);
      final userId = d['userId']?.toString();
      final businessId = (d['businessId'] ?? d['shopId'] ?? shopId).toString();
      final businessName = d['businessName'] ?? d['shopName'] ?? d['fullName'] ?? 'Business';

      // ⚡ Parallel fetch for sub-items instead of 3 sequential blocking network calls
      final subResults = await Future.wait([
        getProducts(channelEmail: shopId),
        getReels(channelEmail: shopId),
        getServices(channelEmail: shopId),
      ]);

      final detail = { 
        'shopId': businessId,
        'businessId': businessId,
        'userId': userId, 
        'shopName': businessName, 
        'businessName': businessName,
        'slug': d['slug'] ?? d['shopSlug'],
        'businessType': (d['businessType'] ?? d['type'] ?? 'RETAIL').toString().toUpperCase(),
        'bannerUrl': bannerUrl, 
        'logoUrl': logoUrl, 
        'email': d['email'] ?? shopId, 
        'mobileNumber': d['mobileNumber'] ?? d['phone'],
        'phone': d['mobileNumber'] ?? d['phone'], 
        'address': d['address'] ?? '', 
        'village': d['village'] ?? '',
        'block': d['block'] ?? '',
        'district': d['district'] ?? '',
        'state': d['state'] ?? '',
        'country': d['country'] ?? 'India',
        'pincode': d['pincode'] ?? '',
        'latitude': d['latitude'] ?? 0.0, 
        'longitude': d['longitude'] ?? 0.0, 
        'distance': d['distance'] ?? d['distanceKm'], 
        'followerCount': (d['followerCount'] ?? 0).toInt(), 
        'isFollowing': d['isFollowing'] ?? false, 
        'rating': (d['rating'] ?? 0.0).toDouble(), 
        'status': d['businessStatus'] ?? d['status'] ?? d['shopStatus'] ?? 'OPEN',
        'businessStatus': d['businessStatus'] ?? d['status'] ?? d['shopStatus'] ?? 'OPEN',
        'activity': d['activity'] ?? 'ACTIVE',
        'acceptingOrders': d['acceptingOrders'] != false,
        'hideProductsWhenClosed': d['hideProductsWhenClosed'] == true,
        'autoMode': d['autoMode'] == true,
        'openingTime': d['openingTime']?.toString(),
        'closingTime': d['closingTime']?.toString(),
        'upiId': d['upiId'] ?? d['upi_id'],
        'upiId2': d['upiId2'] ?? d['upi_id_2'],
        'paymentQrCode1Url': d['paymentQrCode1Url'] ?? d['payment_qr_code1_url'],
        'paymentQrCode2Url': d['paymentQrCode2Url'] ?? d['payment_qr_code2_url'],
        'paymentQrCodes': d['paymentQrCodes'] ?? d['payment_qr_codes'],
        'paymentNotes': d['paymentNotes'] ?? d['payment_notes'],
        'socialLinks': d['socialLinks'] ?? d['social_links'],
        'products': subResults[0], 
        'shorts': subResults[1], 
        'services': subResults[2],
        '_hasFullDetails': true,
      };

      _shopDetailCache[businessId] = _CacheEntry(detail);
      if (businessId != shopId) {
        _shopDetailCache[shopId] = _CacheEntry(detail);
      }
      return detail;
    } catch (e) { 
      return { 'shopName': 'Business', 'businessName': 'Business', 'email': shopId, 'products': [], 'shorts': [], 'services': [] }; 
    }
  }

  @override
  Future<Map<String, dynamic>> getShopkeeperDashboard(String userId, {String? userEmail}) async {
    if (userId.trim().isEmpty || userId == 'null') {
      return { 'shopName': 'Your Business', 'businessName': 'Your Business', 'email': userEmail ?? '', 'products': [], 'shorts': [], 'services': [] };
    }

    final cached = _userShopCache[userId];
    if (cached != null && !cached.isExpired && cached.data['_hasFullDetails'] == true) {
      return cached.data;
    }

    try {
      Response res;
      try {
        res = await _dio.get('/api/businesses/user/$userId');
      } catch (_) {
        res = await _dio.get('/api/shops/user/$userId');
      }
      final list = res.data is List ? res.data : (res.data['data'] ?? []);
      if (list.isNotEmpty) {
        final d = _cast(list[0]);
        final sid = (d['businessId'] ?? d['shopId']).toString();
        final bName = d['businessName'] ?? d['shopName'] ?? 'Your Business';

        // ⚡ Parallel fetch for sub-items
        final subResults = await Future.wait([
          getProducts(channelEmail: sid),
          getReels(channelEmail: sid),
          getServices(channelEmail: sid),
        ]);

        final dashboard = { 
          'shopId': sid, 
          'businessId': sid,
          'userId': userId,
          'shopName': bName, 
          'businessName': bName,
          'slug': d['slug'] ?? d['shopSlug'],
          'businessType': (d['businessType'] ?? d['type'] ?? 'RETAIL').toString().toUpperCase(),
          'logoUrl': _norm(d['logoUrl'] ?? d['imageUrl']), 
          'bannerUrl': _norm(d['bannerUrl']), 
          'email': userEmail ?? d['email'] ?? '', 
          'mobileNumber': d['mobileNumber'] ?? d['phone'],
          'phone': d['mobileNumber'] ?? d['phone'], 
          'address': d['address'], 
          'village': d['village'] ?? '',
          'block': d['block'] ?? '',
          'district': d['district'] ?? '',
          'state': d['state'] ?? '',
          'country': d['country'] ?? 'India',
          'pincode': d['pincode'] ?? '',
          'latitude': d['latitude'] ?? 0.0,
          'longitude': d['longitude'] ?? 0.0,
          'status': d['businessStatus'] ?? d['status'] ?? 'OPEN',
          'businessStatus': d['businessStatus'] ?? d['status'] ?? 'OPEN',
          'acceptingOrders': d['acceptingOrders'] != false, 
          'hideProductsWhenClosed': d['hideProductsWhenClosed'] == true,
          'autoMode': d['autoMode'] == true, 
          'openingTime': d['openingTime']?.toString(),
          'closingTime': d['closingTime']?.toString(),
          'upiId': d['upiId'] ?? d['upi_id'],
          'upiId2': d['upiId2'] ?? d['upi_id_2'],
          'paymentQrCode1Url': d['paymentQrCode1Url'] ?? d['payment_qr_code1_url'],
          'paymentQrCode2Url': d['paymentQrCode2Url'] ?? d['payment_qr_code2_url'],
          'paymentQrCodes': d['paymentQrCodes'] ?? d['payment_qr_codes'],
          'paymentNotes': d['paymentNotes'] ?? d['payment_notes'],
          'socialLinks': d['socialLinks'] ?? d['social_links'],
          'products': subResults[0], 
          'shorts': subResults[1], 
          'services': subResults[2],
          '_hasFullDetails': true,
        };

        _userShopCache[userId] = _CacheEntry(dashboard);
        _shopDetailCache[sid] = _CacheEntry(dashboard);
        return dashboard;
      }
      throw Exception();
    } catch (e) { 
      return { 
        'shopName': 'Your Business', 
        'businessName': 'Your Business',
        'email': userEmail ?? '', 
        'userId': userId,
        'status': 'OPEN',
        'products': [], 
        'shorts': [], 
        'services': [] 
      }; 
    }
  }

  void _updateCachedShop(String id, Map<String, dynamic> updates) {
    if (_shopDetailCache.containsKey(id)) {
      final old = _shopDetailCache[id]!.data;
      _shopDetailCache[id] = _CacheEntry({...old, ...updates});
    }
    if (_publicShopCache.containsKey(id)) {
      final old = _publicShopCache[id]!.data;
      final status = (updates['status'] ?? updates['businessStatus'] ?? old.status).toString();
      _publicShopCache[id] = _CacheEntry(old.copyWith(
        name: (updates['name'] ?? updates['shopName'] ?? updates['businessName'] ?? old.name).toString(),
        address: (updates['address'] ?? old.address).toString(),
        phone: (updates['mobileNumber'] ?? updates['phone'] ?? old.phone)?.toString(),
        status: status,
        isOpen: updates['isOpen'] ?? (status == 'OPEN' || status == 'ACTIVE'),
        latitude: updates['latitude'] is num ? (updates['latitude'] as num).toDouble() : old.latitude,
        longitude: updates['longitude'] is num ? (updates['longitude'] as num).toDouble() : old.longitude,
      ));
    }
    _userShopCache.removeWhere((_, v) => v.data['shopId'] == id || v.data['businessId'] == id);
  }

  @override Future<void> patchShop(String id, Map<String, dynamic> d) async {
    try {
      await _dio.patch('/api/businesses/$id', data: d);
    } catch (_) {
      await _dio.patch('/api/shops/$id', data: d);
    }
    _updateCachedShop(id, d);
  }

  @override Future<void> updateShopStatus(String id, String s) async {
    try {
      await _dio.patch('/api/businesses/$id/status', data: {'businessStatus': s});
    } catch (_) {
      await _dio.patch('/api/shops/$id/status', data: {'shopStatus': s, 'status': s});
    }
    _updateCachedShop(id, {
      'status': s,
      'businessStatus': s,
      'isOpen': s == 'OPEN' || s == 'ACTIVE',
    });
  }

  @override Future<void> updateShopDetails(Map<String, dynamic> d) async {
    final bid = (d['businessId'] ?? d['shopId'])?.toString();
    if (bid != null && bid.isNotEmpty) {
      // UpdateBusinessRequestDTO strictly validates non-blank businessName & mobileNumber
      // and rejects direct changes to core fields (use submitBusinessChangeRequest for those).
      final updatePayload = <String, dynamic>{
        if (d['businessName'] != null) 'businessName': d['businessName'],
        if (d['mobileNumber'] != null) 'mobileNumber': d['mobileNumber'],
        if (d['businessType'] != null) 'businessType': d['businessType'],
        if (d['businessStatus'] != null) 'businessStatus': d['businessStatus'],
        if (d['acceptingOrders'] != null) 'acceptingOrders': d['acceptingOrders'],
        if (d['hideProductsWhenClosed'] != null) 'hideProductsWhenClosed': d['hideProductsWhenClosed'],
        if (d['autoMode'] != null) 'autoMode': d['autoMode'],
        if (d['openingTime'] != null) 'openingTime': d['openingTime'],
        if (d['closingTime'] != null) 'closingTime': d['closingTime'],
        if (d['bannerUrl'] != null) 'bannerUrl': d['bannerUrl'],
        if (d['upiId'] != null) 'upiId': d['upiId'],
        if (d['upiId2'] != null) 'upiId2': d['upiId2'],
        if (d['paymentQrCode1Url'] != null) 'paymentQrCode1Url': d['paymentQrCode1Url'],
        if (d['paymentQrCode2Url'] != null) 'paymentQrCode2Url': d['paymentQrCode2Url'],
        if (d['paymentNotes'] != null) 'paymentNotes': d['paymentNotes'],
        if (d['socialLinks'] != null) 'socialLinks': d['socialLinks'],
      };
      try {
        await _dio.patch('/api/businesses/$bid', data: updatePayload);
      } catch (e) {
        if (e is DioException && e.response?.statusCode == 404) {
          await _dio.put('/api/shops/$bid', data: updatePayload);
        } else {
          rethrow;
        }
      }
      _updateCachedShop(bid, updatePayload);
    } else {
      final createPayload = Map<String, dynamic>.from(d)
        ..remove('businessId')
        ..remove('shopId')
        ..remove('logoUrl')
        ..remove('logoUrlPublicId')
        ..remove('bannerUrlPublicId')
        ..remove('email')
        ..remove('shopName')
        ..remove('type')
        ..remove('status')
        ..remove('activity')
        ..remove('hideProductsWhenClosed');
      final res = await _dio.post('/api/businesses', data: createPayload);
      clearCache();
      final dynamic rawData = res.data;
      final dynamic newBid = rawData is Map
          ? (rawData['businessId'] ?? rawData['shopId'] ?? rawData['data']?['businessId'])
          : null;
      if (newBid != null && newBid.toString().isNotEmpty) {
        cacheAccessState(newBid.toString(), {
          'verified': false,
          'subscriptionActive': false,
          'paymentCompleted': false,
        });
      }
    }
  }

  @override
  Future<void> submitBusinessChangeRequest(String businessId, Map<String, dynamic> changeDetails) async {
    await _dio.post('/api/businesses/$businessId/change-request', data: changeDetails);
  }

  @override
  Future<FollowShopResponse> followShop(String shopId, String userId) => _followService.followShop(shopId, userId);

  @override
  Future<FollowShopResponse> unfollowShop(String shopId, String userId) => _followService.unfollowShop(shopId, userId);

  @override
  Future<FollowShopResponse> getFollowStatus(String shopId, String userId) => _followService.getFollowStatus(shopId, userId);

  @override Future<void> submitReview(String id, double r, String c, {String? userEmail, String? userId}) async {
    final uid = userId?.trim();
    if (uid == null || uid.isEmpty) {
      throw Exception('User ID is required to submit a review');
    }
    await _dio.post(
      '/api/users/$uid/reviews',
      data: {
        'targetType': 'SHOP',
        'targetId': id,
        'rating': r.round().clamp(1, 5),
        'reviewText': c,
      },
    );
  }

  @override Future<List<dynamic>> getReviews(String id) async {
    try {
      final res = await _dio.get('/api/reviews', queryParameters: {'targetType': 'SHOP', 'targetId': id});
      if (res.data == null) return [];
      final raw = res.data;
      List list = [];
      if (raw is List) {
        list = raw;
      } else if (raw is Map) {
        final d = raw['data'] ?? raw['content'] ?? raw['reviews'];
        if (d is List) {
          list = d;
        } else if (d is Map && d['content'] is List) {
          list = d['content'];
        }
      }
      return list.map((e) => _cast(e as Map)).toList();
    } catch (_) {
      return [];
    }
  }

  @override
  Future<void> deleteShop(String id) async {
    try {
      await _dio.delete('/api/businesses/$id');
    } catch (_) {
      await _dio.delete('/api/shops/$id');
    }
    clearCache();
  }

  @override Future<void> updateProduct(String id, Map<String, dynamic> d) async => await _dio.put('/api/products/$id', data: d);
  @override Future<void> deleteProduct(String id) async => await _dio.delete('/api/products/$id');
  @override Future<void> updateService(String id, Map<String, dynamic> d) async => await _dio.put('/api/services/$id', data: d);
  @override Future<void> deleteService(String id) async => await _dio.delete('/api/services/$id');
  @override Future<void> updateReel(String id, Map<String, dynamic> d) async => await _dio.put('/api/reels/$id', data: d);
  @override Future<void> deleteReel(String id) async => await _dio.delete('/api/reels/$id');
  @override Future<bool> checkShopExists(String id) async {
    try {
      final res = await _dio.get('/api/businesses/$id');
      return res.data != null;
    } catch (_) {
      return (await _dio.get('/api/shops/$id')).data?['data'] == true;
    }
  }

  @override Future<Map<String, dynamic>> getProductDetail(String id) async => _mapItem((await _dio.get('/api/products/$id')).data?['data'] ?? (await _dio.get('/api/products/$id')).data ?? {}, 'product');
  @override Future<Map<String, dynamic>> getServiceDetail(String id) async => _mapItem((await _dio.get('/api/services/$id')).data?['data'] ?? (await _dio.get('/api/services/$id')).data ?? {}, 'service');
  @override Future<Map<String, dynamic>> getReelDetail(String id) async => _mapItem((await _dio.get('/api/reels/$id')).data?['data'] ?? (await _dio.get('/api/reels/$id')).data ?? {}, 'reel');
  @override
  void clearCache() {
    _shopDetailCache.clear();
    _publicShopCache.clear();
    _userShopCache.clear();
    _accessStateCache.clear();
  }

  @override
  Future<Map<String, dynamic>> getBusinessAccessState(String businessId) async {
    if (businessId.isEmpty || businessId == 'null') {
      return {'verified': false, 'subscriptionActive': false, 'paymentCompleted': false};
    }
    final cached = getCachedAccessState(businessId);
    if (cached != null) return cached;

    try {
      Response? res;
      try {
        res = await _dio.get(
          '/api/businesses/$businessId/access-state',
          options: Options(validateStatus: (status) => status != null && status < 500),
        );
      } catch (_) {}

      if (res == null || res.statusCode == 404) {
        try {
          res = await _dio.get(
            '/internal/businesses/$businessId/access-state',
            options: Options(validateStatus: (status) => status != null && status < 500),
          );
        } catch (_) {}
      }

      if (res != null && res.statusCode != 404 && res.data != null) {
        final data = Map<String, dynamic>.from(res.data as Map);
        final state = {
          'verified': data['verified'] == true,
          'subscriptionActive': data['subscriptionActive'] == true,
          'paymentCompleted': data['paymentCompleted'] == true,
        };
        cacheAccessState(businessId, state);
        return state;
      }
    } catch (_) {}

    final defaultState = {
      'verified': false,
      'subscriptionActive': false,
      'paymentCompleted': false,
    };
    cacheAccessState(businessId, defaultState);
    return defaultState;
  }
  @override Future<void> addProduct(Map<String, dynamic> d) async => await _dio.post('/api/products/create', data: d);
  @override Future<void> addService(Map<String, dynamic> d) async => await _dio.post('/api/services/create', data: d);
  @override Future<void> addReel(Map<String, dynamic> d) async => await _dio.post('/api/reels/create', data: d);

  @override
  Future<CustomerProfile?> updateCustomerProfile(String customerId, CustomerProfile profile) async {
    try {
      final res = await _dio.put('/api/customer-profiles/$customerId', data: profile.toJson());
      final raw = res.data;
      if (raw is Map) {
        final data = raw['data'] is Map ? Map<String, dynamic>.from(raw['data'] as Map) : Map<String, dynamic>.from(raw);
        return CustomerProfile.fromJson(data);
      }
    } catch (e) {
      debugPrint('❌ [BUSINESS REPO] updateCustomerProfile Error: $e');
    }
    return null;
  }

  @override Future<void> updateCustomerLocation({required double latitude, required double longitude, String? userId}) async { 
    if (userId == null || userId.trim().isEmpty) return;
    final data = {
      'userId': userId,
      'latitude': latitude,
      'longitude': longitude,
      'timestamp': DateTime.now().toIso8601String(),
    };
    try {
      await _dio.put('/api/locations/user/$userId', data: data);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404 || e.response?.statusCode == 405) {
        try {
          await _dio.post('/api/locations', data: data);
        } catch (_) {}
      }
    } catch (_) {}
  }
}
