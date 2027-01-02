import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:locato/core/api/page_response.dart';
import 'package:locato/features/shop/data/dto/follow_shop_response.dart';
import 'package:locato/features/shop/data/services/shop_follow_service.dart';
import 'package:locato/features/shop/domain/entities/shop.dart';
import 'package:locato/features/customer_profile/domain/entities/customer_profile.dart';
import 'package:locato/features/shop/domain/repositories/shop_repository.dart';

import 'nearby_shop_repository.dart';
import 'public_shop_repository.dart';
import 'merchant_shop_repository.dart';
import 'shop_follow_repository.dart';

class _CacheEntry<T> {
  final T data;
  final DateTime expiry;
  _CacheEntry(this.data, {Duration ttl = const Duration(minutes: 5)})
      : expiry = DateTime.now().add(ttl);

  bool get isExpired => DateTime.now().isAfter(expiry);
}

class ShopRepositoryImpl implements ShopRepository {
  final Dio _dio;

  final NearbyShopRepository _nearbyRepo;
  final PublicShopRepository _publicRepo;
  final MerchantShopRepository _merchantRepo;
  final ShopFollowRepository _followRepo;

  ShopRepositoryImpl(this._dio, ShopFollowService followService)
      : _nearbyRepo = NearbyShopRepository(_dio),
        _publicRepo = PublicShopRepository(_dio),
        _merchantRepo = MerchantShopRepository(_dio),
        _followRepo = ShopFollowRepository(followService);

  // ⚡ IN-MEMORY CACHES (5-minute TTL) TO DRASTICALLY REDUCE API HITS
  static final Map<String, _CacheEntry<Map<String, dynamic>>> _shopDetailCache =
      {};
  static final Map<String, _CacheEntry<Shop>> _publicShopCache = {};
  static final Map<String, _CacheEntry<Map<String, dynamic>>> _userShopCache =
      {};
  static final Map<String, _CacheEntry<Map<String, dynamic>>>
      _accessStateCache = {};

  static double? lastMatchedShopRadius;

  static void invalidateShopCache(String id) {
    _shopDetailCache.remove(id);
    _shopDetailCache.removeWhere((k, v) =>
        k == id ||
        v.data['shopId'] == id ||
        v.data['businessId'] == id ||
        v.data['id'] == id);
    _publicShopCache.remove(id);
    _publicShopCache.removeWhere(
        (k, v) => k == id || v.data.id == id || v.data.userId == id);
    _accessStateCache.remove(id);
    _userShopCache.clear();
  }

  static void clearAllCaches() {
    _shopDetailCache.clear();
    _publicShopCache.clear();
    _userShopCache.clear();
    _accessStateCache.clear();
  }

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
      if (!e.isExpired &&
          (e.data['businessId'] == id ||
              e.data['shopId'] == id ||
              e.data['id'] == id)) {
        return e.data;
      }
    }
    if (id.startsWith('USER_') || id.startsWith('user_')) {
      for (final e in _shopDetailCache.values) {
        if (!e.isExpired && e.data['userId'] == id) {
          return e.data;
        }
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

  Map<String, dynamic> _cast(Map m) => m.map((k, v) => MapEntry(
      k.toString(),
      v is Map
          ? _cast(v)
          : (v is List ? v.map((e) => e is Map ? _cast(e) : e).toList() : v)));

  // ================= NEARBY GEO-SEARCH =================

  @override
  Future<List<Shop>> getNearbyShops(
      {double? lat,
      double? lon,
      double? radiusKm,
      String? query,
      String? userId}) async {
    return _nearbyRepo.getNearbyShops(
      lat: lat,
      lon: lon,
      radiusKm: radiusKm,
      query: query,
      userId: userId,
      onShopFetched: (shop) {
        _publicShopCache[shop.id] = _CacheEntry(shop);
      },
    );
  }

  // ================= PUBLIC LANDING & TABS =================

  Future<Shop> getPublicShop(String slug) async {
    final cached = _publicShopCache[slug];
    if (cached != null && !cached.isExpired) {
      return cached.data;
    }
    final shop = await _publicRepo.getPublicShop(slug);
    _publicShopCache[slug] = _CacheEntry(shop);
    return shop;
  }

  Future<PageResponse<Map<String, dynamic>>> getPublicProducts(String slug,
          {int page = 0, int size = 20}) =>
      _publicRepo.getPublicProducts(slug, page: page, size: size);

  Future<PageResponse<Map<String, dynamic>>> getPublicServices(String slug,
          {int page = 0, int size = 20}) =>
      _publicRepo.getPublicServices(slug, page: page, size: size);

  Future<PageResponse<Map<String, dynamic>>> getPublicReels(String slug,
          {int page = 0, int size = 20}) =>
      _publicRepo.getPublicReels(slug, page: page, size: size);

  Future<PageResponse<Map<String, dynamic>>> getPublicReviews(String slug,
          {int page = 0, int size = 20}) =>
      _publicRepo.getPublicReviews(slug, page: page, size: size);

  // ================= MERCHANT MANAGEMENT & DASHBOARD =================

  @override
  Future<void> createShop(Map<String, dynamic> shopData) =>
      _merchantRepo.createShop(shopData);

  @override
  Future<void> patchShop(String shopId, Map<String, dynamic> shopDetails) =>
      _merchantRepo.patchShop(shopId, shopDetails);

  @override
  Future<void> updateShopStatus(String shopId, String status) =>
      _merchantRepo.updateShopStatus(shopId, status);

  @override
  Future<void> updateShopDetails(Map<String, dynamic> shopData) =>
      _merchantRepo.updateShopDetails(shopData);

  @override
  Future<void> submitBusinessChangeRequest(
          String businessId, Map<String, dynamic> changeDetails) =>
      _merchantRepo.submitBusinessChangeRequest(businessId, changeDetails);

  @override
  Future<void> deleteShop(String shopId) async {
    await _merchantRepo.deleteShop(shopId);
    clearCache();
  }

  @override
  Future<void> updateCustomerLocation(
          {required double latitude,
          required double longitude,
          String? userId}) =>
      _merchantRepo.updateCustomerLocation(
          latitude: latitude, longitude: longitude, userId: userId);

  @override
  Future<bool> checkShopExists(String shopId) async {
    try {
      final res = await _dio.get('/api/businesses/$shopId');
      return res.data != null;
    } catch (_) {
      try {
        final res = await _dio.get('/api/shops/$shopId');
        return res.data?['data'] == true;
      } catch (_) {
        return false;
      }
    }
  }

  // ================= FOLLOW SYSTEM =================

  @override
  Future<FollowShopResponse> followShop(String shopId, String userId) =>
      _followRepo.followShop(shopId, userId);

  @override
  Future<FollowShopResponse> unfollowShop(String shopId, String userId) =>
      _followRepo.unfollowShop(shopId, userId);

  @override
  Future<FollowShopResponse> getFollowStatus(String shopId, String userId) =>
      _followRepo.getFollowStatus(shopId, userId);

  // ================= SHOP & DASHBOARD DETAILS =================

  Future<List<Map<String, dynamic>>> _fetchBusinessItems(
      String url, String type,
      {String? fallbackUrl}) async {
    Future<List<Map<String, dynamic>>> load(String targetUrl) async {
      final res = await _dio.get(targetUrl);
      final raw = res.data;
      final List list = raw is List
          ? raw
          : (raw is Map ? (raw['data'] ?? raw['content'] ?? []) : []);
      return list
          .whereType<Map>()
          .map((e) => _publicRepo.mapItem(e, type))
          .toList();
    }

    try {
      return await load(url);
    } catch (e) {
      if (fallbackUrl != null) {
        try {
          return await load(fallbackUrl);
        } catch (fallbackErr) {
          debugPrint(
              '⚠️ [SHOP REPO] Failed to fetch $type ($url & $fallbackUrl): $fallbackErr');
        }
      } else {
        debugPrint('⚠️ [SHOP REPO] Failed to fetch $type ($url): $e');
      }
      return [];
    }
  }

  Map<String, dynamic> _normalizeShopPayload(
    Map<String, dynamic> raw, {
    required String fallbackId,
    String? userId,
    String? userEmail,
    List<Map<String, dynamic>>? products,
    List<Map<String, dynamic>>? shorts,
    List<Map<String, dynamic>>? services,
  }) {
    final resolvedId =
        (raw['businessId'] ?? raw['shopId'] ?? raw['id'] ?? fallbackId)
            .toString()
            .trim();
    final hasId = resolvedId.isNotEmpty && resolvedId != 'null';
    final resolvedName =
        (raw['businessName'] ?? raw['shopName'] ?? raw['name'] ?? 'Business')
            .toString();
    final resolvedUserId = (raw['userId'] ?? userId)?.toString();
    return {
      ...raw,
      if (hasId) ...{
        'shopId': resolvedId,
        'businessId': resolvedId,
      },
      if (resolvedUserId != null && resolvedUserId.isNotEmpty)
        'userId': resolvedUserId,
      'shopName': resolvedName,
      'businessName': resolvedName,
      if ((raw['email'] == null || raw['email'].toString().isEmpty) &&
          userEmail != null)
        'email': userEmail,
      'products': products ??
          (raw['products'] is List
              ? raw['products']
              : <Map<String, dynamic>>[]),
      'shorts': shorts ??
          (raw['shorts'] is List
              ? raw['shorts']
              : (raw['reels'] is List
                  ? raw['reels']
                  : <Map<String, dynamic>>[])),
      'services': services ??
          (raw['services'] is List
              ? raw['services']
              : <Map<String, dynamic>>[]),
    };
  }

  @override
  Future<Map<String, dynamic>> getShopDetail(String shopId,
      {String? userEmail}) async {
    if (shopId.trim().isEmpty || shopId == 'null') {
      return {
        'shopName': 'Business',
        'businessName': 'Business',
        'email': '',
        'products': [],
        'shorts': [],
        'services': []
      };
    }
    final cached = _shopDetailCache[shopId];
    if (cached != null && !cached.isExpired) {
      return cached.data;
    }

    try {
      Response res;
      try {
        res = await _dio.get('/api/businesses/$shopId');
      } catch (_) {
        if (shopId.startsWith('USER_') || shopId.startsWith('user_')) {
          try {
            res = await _dio.get('/api/businesses/user/$shopId');
            final list = res.data is List
                ? res.data
                : (res.data is Map ? (res.data['data'] ?? []) : []);
            if (list is List && list.isNotEmpty) {
              res = Response(
                  requestOptions: res.requestOptions,
                  data: list.first,
                  statusCode: 200);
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
      final raw = _cast(res.data is Map ? res.data : {});
      final sid = (raw['businessId'] ?? raw['shopId'] ?? raw['id'] ?? shopId)
          .toString()
          .trim();
      final subResults = (sid.isNotEmpty && sid != 'null')
          ? await Future.wait([
              _fetchBusinessItems('/api/products/business/$sid', 'product'),
              _fetchBusinessItems('/api/businesses/$sid/reels', 'reel',
                  fallbackUrl: '/api/reels/business/$sid'),
              _fetchBusinessItems('/api/services/business/$sid', 'service'),
            ])
          : [
              <Map<String, dynamic>>[],
              <Map<String, dynamic>>[],
              <Map<String, dynamic>>[]
            ];

      final d = _normalizeShopPayload(
        raw,
        fallbackId: shopId,
        userEmail: userEmail,
        products: subResults[0],
        shorts: subResults[1],
        services: subResults[2],
      );
      if (sid.isNotEmpty && sid != 'null') {
        _shopDetailCache[sid] = _CacheEntry(d);
      }
      _shopDetailCache[shopId] = _CacheEntry(d);
      return d;
    } catch (_) {
      return {
        'shopName': 'Business',
        'businessName': 'Business',
        'email': shopId,
        'products': [],
        'shorts': [],
        'services': []
      };
    }
  }

  @override
  Future<Map<String, dynamic>> getShopkeeperDashboard(String userId,
      {String? userEmail}) async {
    if (userId.trim().isEmpty || userId == 'null') {
      return {};
    }

    final cached = _userShopCache[userId];
    if (cached != null && !cached.isExpired) {
      return cached.data;
    }

    try {
      Response res;
      try {
        res = await _dio.get('/api/businesses/user/$userId');
      } catch (_) {
        res = await _dio.get('/api/shops/user/$userId');
      }
      final List list = res.data is List
          ? res.data
          : (res.data is Map && res.data['data'] is List
              ? res.data['data']
              : []);
      if (list.isNotEmpty) {
        final raw = _cast(list[0] as Map);
        final sid = (raw['businessId'] ?? raw['shopId'] ?? raw['id'] ?? '')
            .toString()
            .trim();
        final subResults = (sid.isNotEmpty && sid != 'null')
            ? await Future.wait([
                _fetchBusinessItems('/api/products/business/$sid', 'product'),
                _fetchBusinessItems('/api/businesses/$sid/reels', 'reel',
                    fallbackUrl: '/api/reels/business/$sid'),
                _fetchBusinessItems('/api/services/business/$sid', 'service'),
              ])
            : [
                <Map<String, dynamic>>[],
                <Map<String, dynamic>>[],
                <Map<String, dynamic>>[]
              ];

        final d = _normalizeShopPayload(
          raw,
          fallbackId: '',
          userId: userId,
          userEmail: userEmail,
          products: subResults[0],
          shorts: subResults[1],
          services: subResults[2],
        );
        _userShopCache[userId] = _CacheEntry(d);
        if (sid.isNotEmpty && sid != 'null') {
          _shopDetailCache[sid] = _CacheEntry(d);
        }
        return d;
      }
      return {};
    } catch (_) {
      return {};
    }
  }

  @override
  void clearCache() {
    _shopDetailCache.clear();
    _publicShopCache.clear();
    _userShopCache.clear();
    _accessStateCache.clear();
  }

  Future<Map<String, dynamic>> getBusinessAccessState(String businessId,
      {bool forceRefresh = false}) async {
    if (businessId.isEmpty || businessId == 'null') {
      return {
        'verified': false,
        'isVerified': false,
        'subscriptionActive': false,
        'paymentCompleted': false
      };
    }
    if (!forceRefresh) {
      final cached = getCachedAccessState(businessId);
      if (cached != null) return cached;
    }

    try {
      final res = await _dio.get(
        '/api/businesses/$businessId/access-state',
        options:
            Options(validateStatus: (status) => status != null && status < 500),
      );
      if (res.statusCode != null && res.statusCode! < 400 && res.data != null) {
        final data = Map<String, dynamic>.from(res.data as Map);
        final verifStatus =
            (data['verificationStatus'] ?? data['verification_status'] ?? '')
                .toString()
                .toUpperCase();
        final isVerified = data['verified'] == true ||
            data['isVerified'] == true ||
            verifStatus == 'VERIFICATION_APPROVED' ||
            verifStatus == 'APPROVED';

        final isSubActive = data['subscriptionActive'] == true ||
            data['subscription_active'] == true ||
            data['hasActiveSubscription'] == true;

        final isPayCompleted = data['paymentCompleted'] == true ||
            data['payment_completed'] == true ||
            verifStatus == 'PAYMENT_COMPLETED';

        final state = {
          'verified': isVerified,
          'isVerified': isVerified,
          'subscriptionActive': isSubActive,
          'paymentCompleted': isPayCompleted,
          'verificationStatus': verifStatus.isNotEmpty
              ? verifStatus
              : (isVerified ? 'VERIFICATION_APPROVED' : ''),
        };
        cacheAccessState(businessId, state);
        return state;
      }
    } catch (e) {
      debugPrint('⚠️ [SHOP REPO] getBusinessAccessState Error: $e');
    }

    return {
      'verified': false,
      'isVerified': false,
      'subscriptionActive': false,
      'paymentCompleted': false
    };
  }

  Future<CustomerProfile?> updateCustomerProfile(
      String customerId, CustomerProfile profile) async {
    try {
      final res = await _dio.put('/api/customer-profiles/$customerId',
          data: profile.toJson());
      final raw = res.data;
      if (raw is Map) {
        final data = raw['data'] is Map
            ? Map<String, dynamic>.from(raw['data'] as Map)
            : Map<String, dynamic>.from(raw);
        return CustomerProfile.fromJson(data);
      }
    } catch (e) {
      debugPrint('❌ [SHOP REPO] updateCustomerProfile Error: $e');
    }
    return null;
  }
}
