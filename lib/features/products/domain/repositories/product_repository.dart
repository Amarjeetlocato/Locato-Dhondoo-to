import 'package:locato/features/products/domain/entities/product.dart';

abstract class ProductRepository {
  Future<List<Product>> getProducts(
      {String? businessId,
      double? lat,
      double? lon,
      double? radiusKm,
      String? query});
  Future<Product> getProductDetail(String productId);
  Future<void> addProduct(Map<String, dynamic> productData);
  Future<void> updateProduct(
      String productId, Map<String, dynamic> productData);
  Future<void> deleteProduct(String productId);
}
