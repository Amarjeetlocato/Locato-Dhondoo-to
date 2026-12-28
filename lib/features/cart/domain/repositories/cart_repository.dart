import 'package:locato/features/cart/domain/entities/cart_item.dart';

abstract class CartRepository {
  Future<List<CartItem>> getCart(String customerId);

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
  });

  Future<void> updateCartItem({
    required String customerId,
    required String cartId,
    required int quantity,
  });

  Future<void> removeCartItem({
    required String customerId,
    required String cartId,
  });

  Future<void> clearCart(String customerId);
}
