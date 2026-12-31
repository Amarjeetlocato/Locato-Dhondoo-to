import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/api/page_response.dart';
import 'package:locato/features/shop/domain/entities/shop.dart';
import 'package:locato/features/shop/domain/repositories/public_shop_repository.dart';

final publicShopRepositoryProvider = Provider<PublicShopRepository>((ref) {
  return PublicShopRepositoryImpl(ref.watch(dioProvider));
});

class PublicShopRepositoryImpl implements PublicShopRepository {
  final Dio _dio;
  PublicShopRepositoryImpl(this._dio);

  Map<String, dynamic> _cast(Map m) => m.map((k, v) => MapEntry(
      k.toString(),
      v is Map
          ? _cast(v)
          : (v is List ? v.map((e) => e is Map ? _cast(e) : e).toList() : v)));

  Map<String, dynamic> _mapItem(Map m, String type) {
    final d = _cast(m);
    final id = (d['${type}Id'] ?? d['id'] ?? '').toString();
    final sid = (d['businessId'] ?? d['shopId'] ?? '').toString();
    final imgs = (d['productImages'] ?? d['images'] ?? []) as List;
    final resolvedTitle = (d['productName'] ??
            d['serviceName'] ??
            d['reelTitle'] ??
            d['name'] ??
            d['title'] ??
            type)
        .toString();
    final resolvedDesc = (d['productDescription'] ??
            d['serviceDescription'] ??
            d['reelDescription'] ??
            d['description'] ??
            '')
        .toString();
    final resolvedThumb =
        (d['reelThumbnail'] ?? d['thumbnailUrl'] ?? d['imageUrl'] ?? '')
            .toString();
    final resolvedVideo =
        (d['reelVideo'] ?? d['videoUrl'] ?? d['promoVideoUrl'] ?? '')
            .toString();
    final resolvedImage =
        imgs.isNotEmpty ? imgs.first.toString() : resolvedThumb;
    return {
      ...d,
      'id': id,
      '${type}Id': id,
      'shopId': sid,
      'businessId': sid,
      'name': resolvedTitle,
      'price': d['productPrice'] ?? d['price'] ?? 0.0,
      'description': resolvedDesc,
      'imageUrl': resolvedImage,
      'thumbnailUrl': resolvedThumb.isNotEmpty ? resolvedThumb : resolvedImage,
      'reelThumbnail': resolvedThumb.isNotEmpty ? resolvedThumb : resolvedImage,
      'videoUrl': resolvedVideo,
      'reelVideo': resolvedVideo,
    };
  }

  @override
  Future<Shop> getPublicShop(String slug) async {
    if (slug.trim().isEmpty || slug == 'null') {
      throw Exception('Invalid shop identifier');
    }
    try {
      final res = await _dio.get('/api/public/businesses/$slug');
      return Shop.fromJson(_cast(res.data));
    } catch (_) {
      try {
        final res = await _dio.get('/api/public/shops/$slug');
        return Shop.fromJson(_cast(res.data));
      } catch (_) {
        final res = await _dio.get('/api/businesses/$slug');
        return Shop.fromJson(_cast(res.data));
      }
    }
  }

  @override
  Future<PageResponse<Map<String, dynamic>>> getPublicProducts(String slug,
      {int page = 0, int size = 20}) async {
    try {
      final res = await _dio.get('/api/public/businesses/$slug/products',
          queryParameters: {'page': page, 'size': size});
      return PageResponse.fromJson(
          _cast(res.data), (m) => _mapItem(m, 'product'));
    } catch (_) {
      try {
        final res = await _dio.get('/api/public/shops/$slug/products',
            queryParameters: {'page': page, 'size': size});
        return PageResponse.fromJson(
            _cast(res.data), (m) => _mapItem(m, 'product'));
      } catch (_) {
        return PageResponse(
            content: [],
            number: page,
            size: size,
            totalElements: 0,
            totalPages: 0,
            first: page == 0,
            last: true);
      }
    }
  }

  @override
  Future<PageResponse<Map<String, dynamic>>> getPublicServices(String slug,
      {int page = 0, int size = 20}) async {
    try {
      final res = await _dio.get('/api/public/businesses/$slug/services',
          queryParameters: {'page': page, 'size': size});
      return PageResponse.fromJson(
          _cast(res.data), (m) => _mapItem(m, 'service'));
    } catch (_) {
      try {
        final res = await _dio.get('/api/public/shops/$slug/services',
            queryParameters: {'page': page, 'size': size});
        return PageResponse.fromJson(
            _cast(res.data), (m) => _mapItem(m, 'service'));
      } catch (_) {
        return PageResponse(
            content: [],
            number: page,
            size: size,
            totalElements: 0,
            totalPages: 0,
            first: page == 0,
            last: true);
      }
    }
  }

  @override
  Future<PageResponse<Map<String, dynamic>>> getPublicReels(String slug,
      {int page = 0, int size = 20}) async {
    try {
      final res = await _dio.get('/api/public/businesses/$slug/reels',
          queryParameters: {'page': page, 'size': size});
      return PageResponse.fromJson(_cast(res.data), (m) => _mapItem(m, 'reel'));
    } catch (_) {
      try {
        final res = await _dio.get('/api/public/shops/$slug/reels',
            queryParameters: {'page': page, 'size': size});
        return PageResponse.fromJson(
            _cast(res.data), (m) => _mapItem(m, 'reel'));
      } catch (_) {
        return PageResponse(
            content: [],
            number: page,
            size: size,
            totalElements: 0,
            totalPages: 0,
            first: page == 0,
            last: true);
      }
    }
  }

  @override
  Future<PageResponse<Map<String, dynamic>>> getPublicReviews(String slug,
      {int page = 0, int size = 20}) async {
    try {
      final res = await _dio.get('/api/public/businesses/$slug/reviews',
          queryParameters: {'page': page, 'size': size});
      return PageResponse.fromJson(_cast(res.data), (m) => _cast(m));
    } catch (_) {
      try {
        final res = await _dio.get('/api/public/shops/$slug/reviews',
            queryParameters: {'page': page, 'size': size});
        return PageResponse.fromJson(_cast(res.data), (m) => _cast(m));
      } catch (_) {
        return PageResponse(
            content: [],
            number: page,
            size: size,
            totalElements: 0,
            totalPages: 0,
            first: page == 0,
            last: true);
      }
    }
  }
}
