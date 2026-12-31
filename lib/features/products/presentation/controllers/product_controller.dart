import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/products/domain/entities/product.dart';
import 'package:locato/features/products/data/repositories/product_repository_impl.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';

// ================= READ (GET BY ID) =================
// Matches Backend ProductController GET /api/products/{productId}
final productDetailProvider =
    FutureProvider.family<Map<String, dynamic>, String>((ref, id) async {
  final product =
      await ref.watch(productRepositoryProvider).getProductDetail(id);
  return product?.toJson() ?? {};
});

final productEntityProvider =
    FutureProvider.family<Product?, String>((ref, id) async {
  return ref.watch(productRepositoryProvider).getProductDetail(id);
});

// ================= READ (GET BY BUSINESS) =================
// Matches Backend ProductController GET /api/products/business/{businessId}
final businessProductsProvider =
    FutureProvider.family<List<Product>, String>((ref, businessId) async {
  return ref
      .watch(productRepositoryProvider)
      .getProducts(businessId: businessId);
});

// ================= SEARCH =================
// Matches Backend ProductController GET /api/products/search/query?query={query}
final searchProductsProvider =
    FutureProvider.family<List<Product>, String>((ref, query) async {
  return ref.watch(productRepositoryProvider).getProducts(query: query);
});

// ================= CRUD CONTROLLER =================
// Matches Backend ProductController POST / PUT / DELETE /api/products
final productControllerProvider =
    NotifierProvider<ProductController, AsyncValue<void>>(
        ProductController.new);

class ProductController extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() => const AsyncValue.data(null);

  // CREATE (POST /api/products)
  Future<void> createProduct({
    required String name,
    required double price,
    required List<String> imageUrls,
    String? description,
    int? quantity,
    String? stockStatus,
    String? quality,
    String? orderType,
    String? shopId,
    String? visibility,
    dynamic badges,
    String? category,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(productRepositoryProvider).addProduct({
        'businessId': shopId,
        'name': name,
        'price': price,
        'images': imageUrls,
        'description': description ?? '',
        'quantity': quantity ?? 1,
        'stockStatus': stockStatus ?? 'AVAILABLE',
        'stock': stockStatus ?? 'AVAILABLE',
        'quality': quality ?? 'NEW',
        'orderType': orderType ?? 'STANDARD',
        'visibility': visibility ?? 'PUBLIC',
        'badges': badges is List
            ? badges.join(',')
            : (badges?.toString() ?? 'REGULAR'),
        'category': category ?? 'General',
      });
      _invalidateRelatedProviders(shopId);
    });
  }

  // UPDATE (PUT /api/products/{productId})
  Future<void> updateProduct({
    required String id,
    required String name,
    required double price,
    required List<String> imageUrls,
    String? description,
    int? quantity,
    String? stockStatus,
    String? quality,
    String? orderType,
    String? shopId,
    String? visibility,
    dynamic badges,
    String? category,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(productRepositoryProvider).updateProduct(id, {
        'productId': id,
        'businessId': shopId,
        'name': name,
        'price': price,
        'images': imageUrls,
        'description': description ?? '',
        'quantity': quantity ?? 1,
        'stockStatus': stockStatus ?? 'AVAILABLE',
        'stock': stockStatus ?? 'AVAILABLE',
        'quality': quality ?? 'NEW',
        'orderType': orderType ?? 'STANDARD',
        'visibility': visibility ?? 'PUBLIC',
        'badges': badges is List
            ? badges.join(',')
            : (badges?.toString() ?? 'REGULAR'),
        'category': category ?? 'General',
      });
      _invalidateRelatedProviders(shopId, productId: id);
    });
  }

  // DELETE (DELETE /api/products/{productId})
  Future<void> deleteProduct(String productId, {String? shopId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(productRepositoryProvider).deleteProduct(productId);
      _invalidateRelatedProviders(shopId, productId: productId);
    });
  }

  void _invalidateRelatedProviders(String? shopId, {String? productId}) {
    ref.invalidate(nearbyProductsControllerProvider);
    ref.invalidate(shopkeeperDashboardControllerProvider);
    ref.invalidate(shopControllerProvider);
    if (shopId != null && shopId.isNotEmpty) {
      ref.invalidate(businessProductsProvider(shopId));
      ref.invalidate(shopDetailControllerProvider(shopId));
    }
    if (productId != null && productId.isNotEmpty) {
      ref.invalidate(productDetailProvider(productId));
      ref.invalidate(productEntityProvider(productId));
    }
  }
}
