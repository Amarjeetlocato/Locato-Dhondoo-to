import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/cart/domain/entities/cart_item.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';

class CartController extends AsyncNotifier<List<CartItem>> {
  @override
  FutureOr<List<CartItem>> build() async {
    final isLoggedIn = ref.watch(isLoggedInProvider);
    if (!isLoggedIn) return [];
    
    final user = ref.watch(authControllerProvider).value;
    if (user == null || user.id == null) return [];
    
    final dio = ref.watch(dioProvider);
    final response = await dio.get('/api/cart', queryParameters: {'customerId': user.id});
    
    final List data = response.data is List ? response.data : [];
    return data.map((e) => CartItem.fromJson(Map<String, dynamic>.from(e as Map))).toList();
  }

  Future<void> fetchCart() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async => await build());
  }

  Future<void> addItem({
    required String productId,
    required String shopId,
    required String productName,
    required String imageUrl,
    required double price,
    int quantity = 1,
  }) async {
    final user = ref.read(authControllerProvider).value;
    if (user == null || user.id == null) throw Exception('User not authenticated');
    
    final dio = ref.read(dioProvider);
    await dio.post(
      '/api/cart/add', 
      data: {
        'productId': productId,
        'shopId': shopId,
        'productName': productName,
        'imageUrl': imageUrl,
        'price': price,
        'quantity': quantity,
      },
      queryParameters: {'customerId': user.id},
    );
    
    ref.invalidateSelf();
  }

  Future<void> updateQuantity(String itemId, int newQuantity) async {
    final user = ref.read(authControllerProvider).value;
    if (user == null || user.id == null) return;
    
    if (newQuantity <= 0) {
      await removeItem(itemId);
      return;
    }

    final dio = ref.read(dioProvider);
    await dio.put(
      '/api/cart/update', 
      data: {
        'id': int.tryParse(itemId) ?? itemId, 
        'quantity': newQuantity,
      },
      queryParameters: {'customerId': user.id},
    );
    ref.invalidateSelf();
  }

  Future<void> removeItem(String itemId) async {
    final user = ref.read(authControllerProvider).value;
    if (user == null || user.id == null) return;
    
    final dio = ref.read(dioProvider);
    await dio.delete(
      '/api/cart/remove/$itemId',
      queryParameters: {'customerId': user.id},
    );
    ref.invalidateSelf();
  }

  Future<void> clearCart() async {
    final user = ref.read(authControllerProvider).value;
    if (user == null || user.id == null) return;
    
    final dio = ref.read(dioProvider);
    await dio.delete(
      '/api/cart/clear',
      queryParameters: {'customerId': user.id},
    );
    ref.invalidateSelf();
  }

  int getItemQuantity(String productId) {
    final items = state.value ?? [];
    final item = items.where((i) => i.productId == productId).firstOrNull;
    return item?.quantity ?? 0;
  }
}

final cartControllerProvider = AsyncNotifierProvider<CartController, List<CartItem>>(CartController.new);
