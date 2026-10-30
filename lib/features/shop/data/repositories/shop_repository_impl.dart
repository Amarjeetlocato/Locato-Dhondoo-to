import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/api/page_response.dart';
import 'package:locato/features/shop/data/dto/follow_shop_response.dart';
import 'package:locato/features/shop/data/services/shop_follow_service.dart';
import 'package:locato/features/shop/domain/entities/shop.dart';
import 'package:locato/features/shop/domain/entities/customer_profile.dart';
import 'package:locato/features/shop/domain/repositories/shop_repository.dart';
import 'package:locato/core/config/environment_config.dart';

class ShopRepositoryImpl implements ShopRepository {
  final Dio _dio;
  final ShopFollowService _followService;
  ShopRepositoryImpl(this._dio, this._followService);

  String _norm(String? u) {
    if (u == null || u.trim().isEmpty || u == 'null') return '';
    if (u.contains('assets/')) return u;
    final base = EnvironmentConfig.apiUrl;
    if (u.contains(':808')) {
       return u.replaceAll(RegExp(r'http://[^:/]+:808\d'), base);
    }
    return u;
  }

  num _n(dynamic v) => v is num ? v : (num.tryParse(v?.toString() ?? '0') ?? 0);

  Map<String, dynamic> _cast(Map m) => m.map((k, v) => MapEntry(k.toString(), v is Map ? _cast(v) : (v is List ? v.map((e) => e is Map ? _cast(e) : e).toList() : v)));

  Map<String, dynamic> _mapItem(Map m, String type) {
    final d = _cast(m);
    final id = (d['${type}Id'] ?? d['id'] ?? '').toString();
    final sid = (d['businessId'] ?? d['shopId'] ?? d['shop']?['businessId'] ?? d['shop']?['shopId'] ?? '').toString();
    final imgs = (d['productImages'] ?? d['images'] ?? d['serviceVideos'] ?? []) as List;
    return {
      ...d, 'id': id, '${type}Id': id, 
      'shopId': sid, 'businessId': sid,
      'name': d['${type}Name'] ?? d['name'] ?? d['caption'] ?? type,
      'price': _n(d['${type}Price'] ?? d['price']),
      'description': d['${type}Description'] ?? d['description'] ?? d['caption'] ?? '',
      'imageUrl': imgs.isNotEmpty ? _norm(imgs.first.toString()) : _norm(d['thumbnailUrl'] ?? d['imageUrl'] ?? d['image'] ?? d['reelThumbnail']),
      'media': imgs.isNotEmpty ? imgs.map((e) => _norm(e.toString())).toList() : [_norm(d['imageUrl'] ?? d['image'] ?? d['reelVideo'] ?? d['promoVideoUrl'])],
      'videoUrl': _norm(d['reelVideo'] ?? d['videoUrl'] ?? d['promoVideoUrl']),
    };
  }

  @override
  Future<Shop> getPublicShop(String slug) async {
    if (slug.trim().isEmpty || slug == 'null') {
      throw Exception('Invalid shop identifier');
    }

    // Helper to map detail map to Shop model
    Shop mapDetailToShop(Map<String, dynamic> detailMap) {
      final bid = (detailMap['shopId'] ?? detailMap['businessId'] ?? slug).toString();
      final bName = (detailMap['shopName'] ?? detailMap['businessName'] ?? 'Business').toString();
      final status = (detailMap['status'] ?? detailMap['businessStatus'] ?? 'OPEN').toString();
      return Shop(
        id: bid,
        name: bName,
        description: (detailMap['address'] ?? detailMap['description'] ?? '').toString(),
        imageUrl: _norm(detailMap['logoUrl'] ?? detailMap['imageUrl'] ?? 'assets/images/default_logo.png'),
        bannerUrl: _norm(detailMap['bannerUrl'] ?? 'assets/images/default_banner.png'),
        address: (detailMap['address'] ?? '').toString(),
        rating: (detailMap['rating'] ?? 4.5).toDouble(),
        followerCount: (detailMap['followerCount'] ?? 0).toInt(),
        distanceKm: (detailMap['distance'] ?? detailMap['distanceKm'] ?? 0.0).toDouble(),
        isOpen: status == 'OPEN' || status == 'ACTIVE',
        status: status,
        isVerified: true,
        phone: detailMap['phone']?.toString(),
      );
    }

    // If identifier starts with BUSINESS_ or SHOP_, it's a business ID, try getShopDetail first
    final isBusinessId = slug.startsWith('BUSINESS_') || slug.startsWith('SHOP_') || slug.contains('-');
    if (isBusinessId) {
      try {
        final detailMap = await getShopDetail(slug);
        if (detailMap['shopId'] != null || detailMap['businessId'] != null) {
          return mapDetailToShop(detailMap);
        }
      } catch (_) {}
    }

    try {
      final res = await _dio.get('/api/public/businesses/$slug');
      return Shop.fromJson(_cast(res.data));
    } catch (_) {
      try {
        final res = await _dio.get('/api/public/shops/$slug');
        return Shop.fromJson(_cast(res.data));
      } catch (_) {
        try {
          final res = await _dio.get('/api/businesses/$slug');
          return Shop.fromJson(_cast(res.data));
        } catch (_) {
          try {
            final res = await _dio.get('/api/shops/$slug');
            return Shop.fromJson(_cast(res.data));
          } catch (_) {
            try {
              final detailMap = await getShopDetail(slug);
              return mapDetailToShop(detailMap);
            } catch (_) {
              return Shop(
                id: slug,
                name: 'Business',
                description: '',
                imageUrl: 'assets/images/default_logo.png',
                bannerUrl: 'assets/images/default_banner.png',
                address: '',
                rating: 4.5,
                followerCount: 0,
                distanceKm: 0.0,
                isOpen: true,
                status: 'OPEN',
                isVerified: true,
              );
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
  Future<List<Shop>> getNearbyShops({double? lat, double? lon, String? query, String? userId}) async {
    final isSearching = query != null && query.isNotEmpty;
    final url = isSearching ? '/api/businesses/search/query' : '/api/nearby/shops';
    
    debugPrint('🌐 [BUSINESS REPO] GET $url (lat: $lat, lon: $lon, query: $query)');
    
    try {
      var res = await _dio.get(
        url, 
        queryParameters: isSearching 
            ? {'query': query} 
            : {'latitude': lat ?? 28.6139, 'longitude': lon ?? 77.2090, 'radiusKm': 10, 'limit': 50}
      );
      
      dynamic rawData = res.data;
      List dataList = _extractDataList(rawData);
      
      if (dataList.isEmpty && !isSearching) {
        final fallbackRes = await _dio.get('/api/businesses');
        dataList = _extractDataList(fallbackRes.data);
      }
      
      return dataList.map((j) {
        try {
          final map = _cast(j as Map);
          final id = (map['businessId'] ?? map['shopId'] ?? map['id'] ?? map['email'] ?? map['userId'] ?? '').toString();
          final name = (map['businessName'] ?? map['shopName'] ?? map['name'] ?? map['fullName'] ?? 'Business').toString();
          final status = (map['businessStatus'] ?? map['status'] ?? map['activity'] ?? 'OPEN').toString();

          return Shop(
            id: id,
            userId: map['userId']?.toString(),
            name: name,
            description: map['address'] ?? map['description'] ?? '',
            imageUrl: _norm(map['logoUrl'] ?? map['imageUrl'] ?? 'assets/images/default_logo.png'),
            bannerUrl: _norm(map['bannerUrl'] ?? 'assets/images/default_banner.png'),
            address: map['address'] ?? '',
            rating: (map['rating'] ?? 4.5).toDouble(),
            followerCount: (map['followerCount'] ?? 0).toInt(),
            distanceKm: (map['distance'] ?? map['distanceKm'] ?? 0.0).toDouble(),
            isOpen: status == 'ACTIVE' || status == 'OPEN',
            status: status,
            isVerified: true,
            isFollowing: map['isFollowing'] ?? false,
          );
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
  Future<List<dynamic>> getProducts({double? lat, double? lon, String? category, String? query, String? channelEmail, String? userId}) async {
    final isSearching = query != null && query.isNotEmpty;
    final url = isSearching 
        ? '/api/products/search/query' 
        : (channelEmail != null ? '/api/products/business/$channelEmail' : '/api/nearby/products');
    try {
      final res = await _dio.get(
        url, 
        queryParameters: isSearching 
            ? {'query': query} 
            : (channelEmail != null ? null : {'latitude': lat ?? 28.6139, 'longitude': lon ?? 77.2090, 'radiusKm': 10, 'limit': 20})
      );
      List data = _extractDataList(res.data);
      
      if (data.isEmpty && !isSearching && channelEmail == null) {
        final fb = await _dio.get('/api/products');
        data = _extractDataList(fb.data);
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
      try {
        final fb = await _dio.get('/api/products');
        List data = _extractDataList(fb.data);
        if (channelEmail != null && channelEmail.isNotEmpty) {
          data = data.where((item) {
            final m = item is Map ? item : {};
            final bId = (m['businessId'] ?? m['shopId'] ?? '').toString();
            return bId == channelEmail;
          }).toList();
        }
        return data.map((j) => _mapItem(j as Map, 'product')).where((m) => m.containsKey('id') && m['id'] != '').toList();
      } catch (_) { return []; }
    }
  }

  @override
  Future<List<dynamic>> getReels({double? lat, double? lon, String? category, String? query, String? channelEmail, String? userId}) async {
    final isSearching = query != null && query.isNotEmpty;
    final url = isSearching 
        ? '/api/reels/search/query' 
        : (channelEmail != null ? '/api/reels/business/$channelEmail' : '/api/nearby/reels');
    try {
      final res = await _dio.get(
        url, 
        queryParameters: isSearching 
            ? {'query': query} 
            : (channelEmail != null ? null : {'latitude': lat ?? 28.6139, 'longitude': lon ?? 77.2090, 'radiusKm': 10, 'limit': 20})
      );
      List data = _extractDataList(res.data);

      if (data.isEmpty && !isSearching && channelEmail == null) {
        final fb = await _dio.get('/api/reels');
        data = _extractDataList(fb.data);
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
      try {
        final fb = await _dio.get('/api/reels');
        List data = _extractDataList(fb.data);
        if (channelEmail != null && channelEmail.isNotEmpty) {
          data = data.where((item) {
            final m = item is Map ? item : {};
            final bId = (m['businessId'] ?? m['shopId'] ?? '').toString();
            return bId == channelEmail;
          }).toList();
        }
        return data.map((j) => _mapItem(j as Map, 'reel')).where((m) => m.containsKey('id') && m['id'] != '').toList();
      } catch (_) { return []; }
    }
  }

  @override
  Future<List<dynamic>> getServices({double? lat, double? lon, String? category, String? query, String? channelEmail, String? userId}) async {
    final isSearching = query != null && query.isNotEmpty;
    final url = isSearching 
        ? '/api/services/search/query' 
        : (channelEmail != null ? '/api/services/business/$channelEmail' : '/api/nearby/services');
    try {
      final res = await _dio.get(
        url, 
        queryParameters: isSearching 
            ? {'query': query} 
            : (channelEmail != null ? null : {'latitude': lat ?? 28.6139, 'longitude': lon ?? 77.2090, 'radiusKm': 10, 'limit': 20})
      );
      List data = _extractDataList(res.data);

      if (data.isEmpty && !isSearching && channelEmail == null) {
        final fb = await _dio.get('/api/services');
        data = _extractDataList(fb.data);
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
      try {
        final fb = await _dio.get('/api/services');
        List data = _extractDataList(fb.data);
        if (channelEmail != null && channelEmail.isNotEmpty) {
          data = data.where((item) {
            final m = item is Map ? item : {};
            final bId = (m['businessId'] ?? m['shopId'] ?? '').toString();
            return bId == channelEmail;
          }).toList();
        }
        return data.map((j) => _mapItem(j as Map, 'service')).where((m) => m.containsKey('id') && m['id'] != '').toList();
      } catch (_) { return []; }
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
        res = await _dio.get('/api/shops/$shopId');
      }
      final d = _cast(res.data);
      
      String? logoUrl = _norm(d['logoUrl'] ?? d['imageUrl']);
      String? bannerUrl = _norm(d['bannerUrl']);
      final userId = d['userId']?.toString();
      final businessId = d['businessId'] ?? d['shopId'] ?? shopId;
      final businessName = d['businessName'] ?? d['shopName'] ?? d['fullName'] ?? 'Business';

      return { 
        'shopId': businessId,
        'businessId': businessId,
        'userId': userId, 
        'shopName': businessName, 
        'businessName': businessName,
        'bannerUrl': bannerUrl, 
        'logoUrl': logoUrl, 
        'email': d['email'] ?? shopId, 
        'phone': d['mobileNumber'] ?? d['phone'], 
        'address': d['address'] ?? '', 
        'latitude': d['latitude'] ?? 0.0, 
        'longitude': d['longitude'] ?? 0.0, 
        'distance': d['distance'] ?? d['distanceKm'], 
        'followerCount': (d['followerCount'] ?? 0).toInt(), 
        'isFollowing': d['isFollowing'] ?? false, 
        'rating': (d['rating'] ?? 0.0).toDouble(), 
        'status': d['businessStatus'] ?? d['status'] ?? d['shopStatus'] ?? 'OPEN',
        'activity': d['activity'] ?? 'ACTIVE',
        'products': await getProducts(channelEmail: shopId), 
        'shorts': await getReels(channelEmail: shopId), 
        'services': await getServices(channelEmail: shopId) 
      };
    } catch (e) { 
      return { 'shopName': 'Business', 'businessName': 'Business', 'email': shopId, 'products': [], 'shorts': [], 'services': [] }; 
    }
  }

  @override
  Future<Map<String, dynamic>> getShopkeeperDashboard(String userId, {String? userEmail}) async {
    if (userId.trim().isEmpty || userId == 'null') {
      return { 'shopName': 'Your Business', 'businessName': 'Your Business', 'email': userEmail ?? '', 'products': [], 'shorts': [], 'services': [] };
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
        final sid = d['businessId'] ?? d['shopId'];
        final bName = d['businessName'] ?? d['shopName'] ?? 'Your Business';
        return { 
          'shopId': sid, 
          'businessId': sid,
          'userId': userId,
          'shopName': bName, 
          'businessName': bName,
          'logoUrl': _norm(d['logoUrl'] ?? d['imageUrl']), 
          'bannerUrl': _norm(d['bannerUrl']), 
          'email': userEmail ?? d['email'] ?? '', 
          'phone': d['mobileNumber'], 
          'address': d['address'], 
          'status': d['businessStatus'] ?? d['status'] ?? 'OPEN',
          'acceptingOrders': d['acceptingOrders'], 
          'autoMode': d['autoMode'], 
          'products': await getProducts(channelEmail: sid), 
          'shorts': await getReels(channelEmail: sid), 
          'services': await getServices(channelEmail: sid) 
        };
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

  @override Future<void> patchShop(String id, Map<String, dynamic> d) async {
    try {
      await _dio.patch('/api/businesses/$id', data: d);
    } catch (_) {
      await _dio.patch('/api/shops/$id', data: d);
    }
  }

  @override Future<void> updateShopStatus(String id, String s) async {
    try {
      await _dio.patch('/api/businesses/$id/status', data: {'businessStatus': s});
    } catch (_) {
      await _dio.patch('/api/shops/$id/status', data: {'shopStatus': s, 'status': s});
    }
  }

  @override Future<void> updateShopDetails(Map<String, dynamic> d) async {
    final bid = d['businessId'] ?? d['shopId'];
    if (bid != null) {
      try {
        await _dio.patch('/api/businesses/$bid', data: d);
      } catch (_) {
        await _dio.put('/api/shops/$bid', data: d);
      }
    } else {
      try {
        await _dio.post('/api/businesses', data: d);
      } catch (_) {
        await _dio.post('/api/shops', data: d);
      }
    }
  }

  @override
  Future<FollowShopResponse> followShop(String shopId, String userId) => _followService.followShop(shopId, userId);

  @override
  Future<FollowShopResponse> unfollowShop(String shopId, String userId) => _followService.unfollowShop(shopId, userId);

  @override
  Future<FollowShopResponse> getFollowStatus(String shopId, String userId) => _followService.getFollowStatus(shopId, userId);

  @override Future<void> submitReview(String id, double r, String c, {String? userEmail}) async {
    try {
      await _dio.post('/api/businesses/$id/reviews', queryParameters: userEmail != null ? {'userEmail': userEmail} : null, data: { 'rating': r, 'comment': c });
    } catch (_) {
      await _dio.post('/api/shops/$id/reviews', queryParameters: userEmail != null ? {'userEmail': userEmail} : null, data: { 'rating': r, 'comment': c });
    }
  }

  @override Future<List<dynamic>> getReviews(String id) async {
    Response? res;
    try {
      res = await _dio.get('/api/reviews', queryParameters: {'targetType': 'SHOP', 'targetId': id});
    } catch (_) {
      try {
        res = await _dio.get('/api/businesses/$id/reviews');
      } catch (_) {
        try {
          res = await _dio.get('/api/shops/$id/reviews');
        } catch (_) {}
      }
    }
    if (res == null || res.data == null) return [];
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
  @override void clearCache() {}
  @override Future<void> addProduct(Map<String, dynamic> d) async => await _dio.post('/api/products/create', data: d);
  @override Future<void> addService(Map<String, dynamic> d) async => await _dio.post('/api/services/create', data: d);
  @override Future<void> addReel(Map<String, dynamic> d) async => await _dio.post('/api/reels/create', data: d);

  @override
  Future<CustomerProfile?> updateCustomerProfile(String customerId, CustomerProfile profile) async {
    try {
      final res = await _dio.put('/api/customer-profiles/$customerId', data: profile.toJson());
      if (res.data != null) {
        return CustomerProfile.fromJson(res.data);
      }
    } catch (e) {
      debugPrint('❌ [BUSINESS REPO] updateCustomerProfile Error: $e');
    }
    return null;
  }

  @override Future<void> updateCustomerLocation({required double latitude, required double longitude, String? userId}) async { 
    if (userId == null) return;
    final data = { 'latitude': latitude, 'longitude': longitude, 'timestamp': DateTime.now().toIso8601String() };
    try {
      await _dio.put('/api/locations/$userId', data: data); 
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        try {
          await _dio.post('/api/locations/$userId', data: data);
        } catch (_) {
          await _dio.post('/api/locations', data: { 'userId': userId, ...data });
        }
      }
    } catch (_) {}
  }
}
