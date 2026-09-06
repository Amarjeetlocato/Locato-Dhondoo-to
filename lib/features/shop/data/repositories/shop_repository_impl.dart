import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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
    if (u == null || u.isEmpty || u.contains('assets/')) return u ?? '';
    // Centralize all internal routing through the Gateway URL from config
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
    final imgs = (d['productImages'] ?? d['images'] ?? d['serviceVideos'] ?? []) as List;
    return {
      ...d, 'id': id, '${type}Id': id, 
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
    final res = await _dio.get('/api/public/shops/$slug');
    return Shop.fromJson(_cast(res.data));
  }

  @override
  Future<PageResponse<Map<String, dynamic>>> getPublicProducts(String slug, {int page = 0, int size = 20}) async {
    final res = await _dio.get('/api/public/shops/$slug/products', queryParameters: {'page': page, 'size': size});
    return PageResponse.fromJson(_cast(res.data), (m) => _mapItem(m, 'product'));
  }

  @override
  Future<PageResponse<Map<String, dynamic>>> getPublicServices(String slug, {int page = 0, int size = 20}) async {
    final res = await _dio.get('/api/public/shops/$slug/services', queryParameters: {'page': page, 'size': size});
    return PageResponse.fromJson(_cast(res.data), (m) => _mapItem(m, 'service'));
  }

  @override
  Future<PageResponse<Map<String, dynamic>>> getPublicReels(String slug, {int page = 0, int size = 20}) async {
    final res = await _dio.get('/api/public/shops/$slug/reels', queryParameters: {'page': page, 'size': size});
    return PageResponse.fromJson(_cast(res.data), (m) => _mapItem(m, 'reel'));
  }

  @override
  Future<PageResponse<Map<String, dynamic>>> getPublicReviews(String slug, {int page = 0, int size = 20}) async {
    final res = await _dio.get('/api/public/shops/$slug/reviews', queryParameters: {'page': page, 'size': size});
    return PageResponse.fromJson(_cast(res.data), (m) => _cast(m));
  }

  @override
  Future<List<Shop>> getNearbyShops({double? lat, double? lon, String? query, String? userId}) async {
    final isSearching = query != null && query.isNotEmpty;
    final url = isSearching 
            ? '/api/shops/search/query' 
            : (userId != null ? '/api/nearby/shops' : '/api/shops');
    
    debugPrint('🌐 [SHOP REPO] GET $url (userId: $userId, query: $query)');
    
    try {
      var res = await _dio.get(
        url, 
        queryParameters: isSearching 
            ? {'query': query} 
            : (userId != null ? {'userId': userId, 'radiusKm': 10, 'limit': 50} : null)
      );
      
      dynamic rawData = res.data;
      List dataList = _extractDataList(rawData);
      
      // FALLBACK LOGIC: If nearby is empty but it's not a search, try the global list
      if (dataList.isEmpty && userId != null && !isSearching) {
        debugPrint('⚠️ [SHOP REPO] Nearby returned empty, falling back to global /api/shops');
        final fallbackRes = await _dio.get('/api/shops');
        dataList = _extractDataList(fallbackRes.data);
      }
      
      debugPrint('📦 [SHOP REPO] Mapping ${dataList.length} shops');
      return dataList.map((j) {
        try {
          final map = _cast(j as Map);
          return Shop(
            id: (map['shopId'] ?? map['id'] ?? map['email'] ?? map['userId'] ?? '').toString(),
            userId: map['userId']?.toString(),
            name: map['shopName'] ?? map['name'] ?? map['fullName'] ?? 'Shop',
            description: map['address'] ?? map['description'] ?? '',
            imageUrl: _norm(map['logoUrl'] ?? map['imageUrl'] ?? 'assets/images/default_logo.png'),
            bannerUrl: _norm(map['bannerUrl'] ?? 'assets/images/default_banner.png'),
            address: map['address'] ?? '',
            rating: (map['rating'] ?? 4.5).toDouble(),
            followerCount: (map['followerCount'] ?? 0).toInt(),
            distanceKm: (map['distance'] ?? map['distanceKm'] ?? 0.0).toDouble(),
            isOpen: map['status'] == 'ACTIVE' || map['activity'] == 'ACTIVE' || map['status'] == 'OPEN',
            isVerified: true,
            isFollowing: map['isFollowing'] ?? false,
          );
        } catch (e) {
          return null;
        }
      }).whereType<Shop>().toList();
    } catch (e) { 
      debugPrint('❌ [SHOP REPO] Request Failed: ${getDioError(e)}');
      return []; 
    }
  }

  List _extractDataList(dynamic rawData) {
    if (rawData is List) return rawData;
    if (rawData is Map) {
      return rawData['data'] ?? rawData['content'] ?? rawData['shops'] ?? rawData['items'] ?? [];
    }
    return [];
  }

  @override
  Future<List<dynamic>> getProducts({double? lat, double? lon, String? category, String? query, String? channelEmail, String? userId}) async {
    final isSearching = query != null && query.isNotEmpty;
    final url = isSearching ? '/api/products/search/query' : (channelEmail != null ? '/api/products/shop/$channelEmail' : (userId != null ? '/api/nearby/products' : '/api/products'));
    debugPrint('🌐 [SHOP REPO] GET $url');
    try {
      final res = await _dio.get(
        url, 
        queryParameters: query != null && query.isNotEmpty 
            ? {'query': query} 
            : (userId != null ? {'userId': userId, 'radiusKm': 10, 'limit': 20} : null)
      );
      List data = _extractDataList(res.data);
      
      if (data.isEmpty && userId != null && !isSearching && channelEmail == null) {
        debugPrint('⚠️ [SHOP REPO] Nearby products empty, trying global');
        final fb = await _dio.get('/api/products');
        data = _extractDataList(fb.data);
      }

      return data.map((j) => _mapItem(j as Map, 'product')).where((m) => m.containsKey('id') && m['id'] != '').toList();
    } catch (e) { return []; }
  }

  @override
  Future<List<dynamic>> getReels({double? lat, double? lon, String? category, String? query, String? channelEmail, String? userId}) async {
    final isSearching = query != null && query.isNotEmpty;
    final url = isSearching ? '/api/reels/search/query' : (channelEmail != null ? '/api/reels/shop/$channelEmail' : (userId != null ? '/api/nearby/reels' : '/api/reels'));
    try {
      final res = await _dio.get(
        url, 
        queryParameters: query != null && query.isNotEmpty 
            ? {'query': query} 
            : (userId != null ? {'userId': userId, 'radiusKm': 10, 'limit': 20} : null)
      );
      List data = _extractDataList(res.data);

      if (data.isEmpty && userId != null && !isSearching && channelEmail == null) {
        final fb = await _dio.get('/api/reels');
        data = _extractDataList(fb.data);
      }

      return data.map((j) => _mapItem(j as Map, 'reel')).where((m) => m.containsKey('id') && m['id'] != '').toList();
    } catch (e) { return []; }
  }

  @override
  Future<List<dynamic>> getServices({double? lat, double? lon, String? category, String? query, String? channelEmail, String? userId}) async {
    final isSearching = query != null && query.isNotEmpty;
    final url = isSearching ? '/api/services/search/query' : (channelEmail != null ? '/api/services/shop/$channelEmail' : (userId != null ? '/api/nearby/services' : '/api/services'));
    try {
      final res = await _dio.get(
        url, 
        queryParameters: query != null && query.isNotEmpty 
            ? {'query': query} 
            : (userId != null ? {'userId': userId, 'radiusKm': 10, 'limit': 20} : null)
      );
      List data = _extractDataList(res.data);

      if (data.isEmpty && userId != null && !isSearching && channelEmail == null) {
        final fb = await _dio.get('/api/services');
        data = _extractDataList(fb.data);
      }

      return data.map((j) => _mapItem(j as Map, 'service')).where((m) => m.containsKey('id') && m['id'] != '').toList();
    } catch (e) { return []; }
  }

  @override
  Future<Map<String, dynamic>> getShopDetail(String shopId, {String? userEmail}) async {
    debugPrint('🌐 [SHOP REPO] GET /api/shops/$shopId');
    try {
      final res = await _dio.get('/api/shops/$shopId');
      final d = _cast(res.data);
      
      String? logoUrl = _norm(d['logoUrl'] ?? d['imageUrl']);
      String? bannerUrl = _norm(d['bannerUrl']);
      final userId = d['userId']?.toString();

      // If images are missing and we have a userId, try to fetch from profile
      if ((logoUrl == null || logoUrl.isEmpty || logoUrl == 'null') && userId != null) {
        try {
          final profileRes = await _dio.get('/api/customer-profiles/user/$userId');
          final profileData = profileRes.data;
          final p = profileData is List ? (profileData.isNotEmpty ? profileData[0] : null) : (profileData['data'] ?? profileData);
          if (p != null) {
            logoUrl = _norm(p['logoUrl'] ?? p['imageUrl']);
            if (bannerUrl == null || bannerUrl.isEmpty || bannerUrl == 'null') {
              bannerUrl = _norm(p['bannerUrl']);
            }
          }
        } catch (_) {}
      }

      return { 
        'shopId': d['shopId'] ?? shopId,
        'userId': userId, 
        'shopName': d['shopName'] ?? d['fullName'] ?? 'Shop', 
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
        'status': d['status'] ?? d['shopStatus'] ?? 'OPEN',
        'activity': d['activity'] ?? 'ACTIVE',
        'products': await getProducts(channelEmail: shopId), 
        'shorts': await getReels(channelEmail: shopId), 
        'services': await getServices(channelEmail: shopId) 
      };
    } catch (e) { 
      debugPrint('❌ [SHOP REPO] getShopDetail Error: $e');
      return { 'shopName': 'Error', 'email': shopId, 'products': [], 'shorts': [], 'services': [] }; 
    }
  }

  @override
  Future<Map<String, dynamic>> getShopkeeperDashboard(String userId, {String? userEmail}) async {
    try {
      final res = await _dio.get('/api/shops/user/$userId');
      final list = res.data is List ? res.data : (res.data['data'] ?? []);
      if (list.isNotEmpty) {
        final d = _cast(list[0]);
        final sid = d['shopId'];
        return { 
          'shopId': sid, 
          'userId': userId,
          'shopName': d['shopName'] ?? 'Your Shop', 
          'logoUrl': _norm(d['logoUrl'] ?? d['imageUrl']), 
          'bannerUrl': _norm(d['bannerUrl']), 
          'email': userEmail ?? d['email'] ?? '', 
          'phone': d['mobileNumber'], 
          'address': d['address'], 
          'status': d['status'] ?? 'OPEN',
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
        'shopName': 'Your Shop', 
        'email': userEmail ?? '', 
        'userId': userId,
        'status': 'OPEN',
        'products': [], 
        'shorts': [], 
        'services': [] 
      }; 
    }
  }

  @override Future<void> patchShop(String id, Map<String, dynamic> d) async => await _dio.patch('/api/shops/$id', data: d);
  @override Future<void> updateShopStatus(String id, String s) async => await _dio.patch('/api/shops/$id/status', data: {'shopStatus': s});
  @override Future<void> updateShopDetails(Map<String, dynamic> d) async => d['shopId'] != null ? await _dio.put('/api/shops/${d['shopId']}', data: d) : await _dio.post('/api/shops', data: d);
  @override
  Future<FollowShopResponse> followShop(String shopId, String userId) => _followService.followShop(shopId, userId);

  @override
  Future<FollowShopResponse> unfollowShop(String shopId, String userId) => _followService.unfollowShop(shopId, userId);

  @override
  Future<FollowShopResponse> getFollowStatus(String shopId, String userId) => _followService.getFollowStatus(shopId, userId);

  @override Future<void> submitReview(String id, double r, String c, {String? userEmail}) async => await _dio.post('/api/shops/$id/reviews', queryParameters: userEmail != null ? {'userEmail': userEmail} : null, data: { 'rating': r, 'comment': c });
  @override Future<List<dynamic>> getReviews(String id) async {
    final res = await _dio.get('/api/shops/$id/reviews');
    final raw = res.data;
    List list = [];
    if (raw is List) {
      list = raw;
    } else if (raw is Map) {
      list = raw['data'] ?? raw['content'] ?? raw['reviews'] ?? [];
    }
    return list.map((e) => _cast(e as Map)).toList();
  }
  @override Future<void> updateProduct(String id, Map<String, dynamic> d) async => await _dio.put('/api/products/$id', data: d);
  @override Future<void> deleteProduct(String id) async => await _dio.delete('/api/products/$id');
  @override Future<void> updateService(String id, Map<String, dynamic> d) async => await _dio.put('/api/services/$id', data: d);
  @override Future<void> deleteService(String id) async => await _dio.delete('/api/services/$id');
  @override Future<void> updateReel(String id, Map<String, dynamic> d) async => await _dio.put('/api/reels/$id', data: d);
  @override Future<void> deleteReel(String id) async => await _dio.delete('/api/reels/$id');
  @override Future<bool> checkShopExists(String id) async => (await _dio.get('/api/shops/$id')).data?['data'] == true;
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
      debugPrint('❌ [SHOP REPO] updateCustomerProfile Error: $e');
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
