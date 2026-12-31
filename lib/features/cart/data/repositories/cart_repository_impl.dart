import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/cart/domain/entities/cart_item.dart';
import 'package:locato/features/cart/domain/repositories/cart_repository.dart';

final cartRepositoryProvider = Provider<CartRepository>((ref) {
  return CartRepositoryImpl(ref.watch(dioProvider));
});

class CartRepositoryImpl implements CartRepository {
  final Dio _dio;

  CartRepositoryImpl(this._dio);

  @override
  Future<List<CartItem>> getCart(String customerId) async {
    final response = await _dio.get(
      '/api/cart',
      queryParameters: {'customerId': customerId},
    );

    final raw = response.data;
    final List list = raw is List
        ? raw
        : (raw is Map && raw['data'] is List ? raw['data'] : []);

    return list
        .map((e) => CartItem.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
  }

  @override
  Future<CartItem> addToCart({
    required String customerId,
    required String businessId,
    required String productId,
    required String productName,
    required double price,
    required int quantity,
    String? imageUrl,
    String? businessName,
    String? businessLogo,
  }) async {
    final payload = {
      'businessId': businessId,
      'shopId': businessId,
      'productId': productId,
      'productName': productName,
      if (imageUrl != null && imageUrl.isNotEmpty) 'imageUrl': imageUrl,
      if (businessName != null && businessName.isNotEmpty)
        'businessNameSnapshot': businessName,
      if (businessLogo != null && businessLogo.isNotEmpty)
        'businessLogoSnapshot': businessLogo,
      'price': price,
      'quantity': quantity,
    };

    final response = await _dio.post(
      '/api/cart/add',
      data: payload,
      queryParameters: {'customerId': customerId},
    );

    final data = response.data is Map
        ? (response.data['data'] ?? response.data)
        : response.data;
    return CartItem.fromJson(Map<String, dynamic>.from(data as Map));
  }

  @override
  Future<void> updateCartItem({
    required String customerId,
    required String cartId,
    required int quantity,
  }) async {
    await _dio.put(
      '/api/cart/update',
      data: {
        'id': cartId,
        'cartId': cartId,
        'quantity': quantity,
      },
      queryParameters: {'customerId': customerId},
    );
  }

  @override
  Future<void> removeCartItem({
    required String customerId,
    required String cartId,
  }) async {
    await _dio.delete(
      '/api/cart/remove/$cartId',
      queryParameters: {'customerId': customerId},
    );
  }

  @override
  Future<void> clearCart(String customerId) async {
    await _dio.delete(
      '/api/cart/clear',
      queryParameters: {'customerId': customerId},
    );
  }
}
