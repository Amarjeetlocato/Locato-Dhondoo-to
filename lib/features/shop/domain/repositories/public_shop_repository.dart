import 'package:locato/features/shop/domain/entities/shop.dart';
import 'package:locato/core/api/page_response.dart';

abstract class PublicShopRepository {
  Future<Shop> getPublicShop(String slug);
  Future<PageResponse<Map<String, dynamic>>> getPublicProducts(String slug,
      {int page = 0, int size = 20});
  Future<PageResponse<Map<String, dynamic>>> getPublicServices(String slug,
      {int page = 0, int size = 20});
  Future<PageResponse<Map<String, dynamic>>> getPublicReels(String slug,
      {int page = 0, int size = 20});
  Future<PageResponse<Map<String, dynamic>>> getPublicReviews(String slug,
      {int page = 0, int size = 20});
}
