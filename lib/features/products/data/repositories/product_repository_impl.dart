import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/products/domain/entities/product.dart';
import 'package:locato/features/products/domain/repositories/product_repository.dart';

final productRepositoryProvider = Provider<ProductRepository>((ref) {
  return ProductRepositoryImpl(ref.watch(dioProvider));
});

class ProductRepositoryImpl implements ProductRepository {
  final Dio _dio;

  ProductRepositoryImpl(this._dio);

  @override
  Future<List<Product>> getProducts({
    String? businessId,
    double? lat,
    double? lon,
    double? radiusKm,
    String? query,
  }) async {
    final String url;
    final Map<String, dynamic> params = {};

    if (query != null && query.trim().isNotEmpty) {
      url = '/api/products/search/query';
      params['query'] = query.trim();
    } else if (businessId != null && businessId.isNotEmpty) {
      url = '/api/products/business/$businessId';
    } else if (lat != null && lon != null) {
      url = '/api/nearby/products';
      params['latitude'] = lat;
      params['longitude'] = lon;
      params['radiusKm'] = radiusKm ?? 1.0;
      params['limit'] = 50;
    } else {
      // Hyperlocal integrity: Do not fetch global catalog fallback when location is missing
      debugPrint(
          '📍 [PRODUCT REPO] Coordinates null & no search query; returning [] to preserve local integrity');
      return [];
    }

    final res =
        await _dio.get(url, queryParameters: params.isNotEmpty ? params : null);
    final list = res.data is List ? res.data : (res.data['data'] ?? []);
    if (list is List) {
      return list
          .map((item) =>
              Product.fromJson(Map<String, dynamic>.from(item as Map)))
          .toList();
    }
    return [];
  }

  @override
  Future<Product> getProductDetail(String productId) async {
    final res = await _dio.get('/api/products/$productId');
    final data = res.data is Map ? (res.data['data'] ?? res.data) : {};
    return Product.fromJson(Map<String, dynamic>.from(data as Map));
  }

  @override
  Future<void> addProduct(Map<String, dynamic> productData) async {
    await _dio.post('/api/products/create', data: productData);
  }

  @override
  Future<void> updateProduct(
      String productId, Map<String, dynamic> productData) async {
    await _dio.put('/api/products/$productId', data: productData);
  }

  @override
  Future<void> deleteProduct(String productId) async {
    await _dio.delete('/api/products/$productId');
  }
}
