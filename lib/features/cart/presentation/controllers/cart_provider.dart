import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/cart/domain/entities/cart_item.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';

class CartUpdatingNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() => <String>{};

  void startUpdating(String id1, [String? id2]) {
    final newSet = Set<String>.from(state)..add(id1);
    if (id2 != null && id2.isNotEmpty) newSet.add(id2);
    state = newSet;
  }

  void stopUpdating(String id1, [String? id2]) {
    final newSet = Set<String>.from(state)..remove(id1);
    if (id2 != null && id2.isNotEmpty) newSet.remove(id2);
    state = newSet;
  }

  bool isUpdating(String id1, [String? id2]) {
    return state.contains(id1) || (id2 != null && state.contains(id2));
  }
}

final cartUpdatingItemsProvider = NotifierProvider<CartUpdatingNotifier, Set<String>>(CartUpdatingNotifier.new);

class CartController extends AsyncNotifier<List<CartItem>> {
  String _resolveCustomerId() {
    final user = ref.read(authControllerProvider).value;
    if (user == null) return '';
    final uid = user.userId?.trim();
    if (uid != null && uid.isNotEmpty && uid != 'null') return uid;
    return user.email.trim();
  }

  @override
  FutureOr<List<CartItem>> build() async {
    final isLoggedIn = ref.watch(isLoggedInProvider);
    if (!isLoggedIn) return [];
    
    final customerId = _resolveCustomerId();
    if (customerId.isEmpty) return [];
    
    try {
      final dio = ref.watch(dioProvider);
      final response = await dio.get('/api/cart', queryParameters: {'customerId': customerId});
      final List data = response.data is List ? response.data : (response.data?['data'] is List ? response.data['data'] : []);
      return data.map((e) => CartItem.fromJson(Map<String, dynamic>.from(e as Map))).toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> fetchCart({bool isBackground = false}) async {
    if (!isBackground) {
      state = const AsyncValue.loading();
    }
    try {
      final items = await build();
      state = AsyncValue.data(items);
    } catch (e, st) {
      if (!isBackground) {
        state = AsyncValue.error(e, st);
      }
    }
  }

  Future<void> addItem({
    required String productId,
    required String shopId,
    required String productName,
    required String imageUrl,
    required double price,
    int quantity = 1,
  }) async {
    final updater = ref.read(cartUpdatingItemsProvider.notifier);
    if (updater.isUpdating(productId)) return;
    updater.startUpdating(productId);

    final currentList = state.value ?? [];

    try {
      final customerId = _resolveCustomerId();
      if (customerId.isEmpty) throw Exception('User not authenticated');
      
      final existingIndex = currentList.indexWhere((i) => i.productId == productId);
      
      // Optimistic UI update
      if (existingIndex != -1) {
        final existing = currentList[existingIndex];
        final newQty = existing.quantity + quantity;
        final updatedList = List<CartItem>.from(currentList);
        updatedList[existingIndex] = existing.copyWith(quantity: newQty);
        state = AsyncValue.data(updatedList);
      } else {
        final newItem = CartItem(
          id: productId,
          productId: productId,
          productName: productName,
          shopId: shopId,
          imageUrl: imageUrl,
          price: price,
          quantity: quantity,
        );
        state = AsyncValue.data([...currentList, newItem]);
      }

      final dio = ref.read(dioProvider);
      final payload = {
        'customerId': customerId,
        'userId': customerId,
        'productId': productId,
        'businessId': shopId,
        'shopId': shopId,
        'productName': productName,
        'productNameSnapshot': productName,
        'imageUrl': imageUrl,
        'imageSnapshot': imageUrl,
        'price': price,
        'priceSnapshot': price,
        'quantity': quantity,
        'totalPrice': price * quantity,
      };

      try {
        await dio.post(
          '/api/cart/add', 
          data: payload,
          queryParameters: {'customerId': customerId, 'userId': customerId},
        );
      } catch (e) {
        try {
          await dio.post(
            '/api/cart',
            data: payload,
            queryParameters: {'customerId': customerId, 'userId': customerId},
          );
        } catch (innerErr) {
          // Revert optimistic UI on backend failure so UI never lies to user
          state = AsyncValue.data(currentList);
          rethrow;
        }
      }
      
      await fetchCart(isBackground: true);
    } catch (e) {
      state = AsyncValue.data(currentList);
      rethrow;
    } finally {
      updater.stopUpdating(productId);
    }
  }

  Future<void> updateQuantity(
    String itemId, 
    int newQuantity, {
    String? productId, 
    String? shopId, 
    String? productName, 
    String? imageUrl, 
    double? price,
  }) async {
    final targetProductId = productId ?? itemId;
    final updater = ref.read(cartUpdatingItemsProvider.notifier);
    if (updater.isUpdating(itemId, targetProductId)) return;
    updater.startUpdating(itemId, targetProductId);

    final currentList = state.value ?? [];

    try {
      final customerId = _resolveCustomerId();
      if (customerId.isEmpty) return;
      
      final cartItem = currentList.where((i) => i.id == itemId || i.productId == itemId || i.productId == targetProductId).firstOrNull;

      final pId = productId ?? cartItem?.productId ?? itemId;
      final sId = shopId ?? cartItem?.shopId ?? '';
      final pName = productName ?? cartItem?.productName ?? '';
      final imgUrl = imageUrl ?? cartItem?.imageUrl ?? '';
      final pr = price ?? cartItem?.price ?? 0.0;
      final currentQty = cartItem?.quantity ?? 1;
      final delta = newQuantity - currentQty;

      var realCartId = (cartItem != null && cartItem.id.isNotEmpty) ? cartItem.id : itemId;

      // Optimistic UI update
      if (newQuantity <= 0) {
        state = AsyncValue.data(currentList.where((i) => i.id != itemId && i.productId != pId).toList());
        await removeItem(realCartId, productId: pId);
        return;
      } else {
        final updatedList = currentList.map((i) {
          if (i.id == itemId || i.productId == pId) {
            return i.copyWith(quantity: newQuantity);
          }
          return i;
        }).toList();
        state = AsyncValue.data(updatedList);
      }

      final dio = ref.read(dioProvider);

      if (!realCartId.startsWith('CART_')) {
        final serverList = await build();
        final serverItem = serverList.where((i) => i.productId == pId || i.id == itemId).firstOrNull;
        if (serverItem != null && serverItem.id.isNotEmpty) {
          realCartId = serverItem.id;
        }
      }

      if (realCartId.startsWith('CART_')) {
        await dio.put(
          '/api/cart/update', 
          data: {
            'id': realCartId,
            'quantity': newQuantity,
          },
          queryParameters: {'customerId': customerId},
        );
      } else {
        if (delta != 0) {
          await dio.post(
            '/api/cart/add',
            data: {
              'shopId': sId,
              'businessId': sId,
              'productId': pId,
              'productName': pName,
              'imageUrl': imgUrl,
              'price': pr,
              'quantity': delta,
            },
            queryParameters: {'customerId': customerId},
          );
        }
      }

      await fetchCart(isBackground: true);
    } catch (e) {
      state = AsyncValue.data(currentList);
      rethrow;
    } finally {
      updater.stopUpdating(itemId, targetProductId);
    }
  }

  Future<void> removeItem(String itemId, {String? productId}) async {
    final targetProductId = productId ?? itemId;
    final updater = ref.read(cartUpdatingItemsProvider.notifier);
    if (updater.isUpdating(itemId, targetProductId)) return;
    updater.startUpdating(itemId, targetProductId);

    final currentList = state.value ?? [];

    try {
      final customerId = _resolveCustomerId();
      if (customerId.isEmpty) return;
      
      final cartItem = currentList.where((i) => i.id == itemId || i.productId == itemId || i.productId == targetProductId).firstOrNull;
      var realCartId = (cartItem != null && cartItem.id.isNotEmpty) ? cartItem.id : itemId;

      // Optimistic UI update
      state = AsyncValue.data(currentList.where((i) => i.id != itemId && i.productId != targetProductId).toList());

      if (!realCartId.startsWith('CART_')) {
        final serverList = await build();
        final serverItem = serverList.where((i) => i.productId == targetProductId || i.id == itemId).firstOrNull;
        if (serverItem != null && serverItem.id.isNotEmpty) {
          realCartId = serverItem.id;
        }
      }

      if (realCartId.startsWith('CART_')) {
        final dio = ref.read(dioProvider);
        await dio.delete(
          '/api/cart/remove/$realCartId',
          queryParameters: {'customerId': customerId},
        );
      }

      await fetchCart(isBackground: true);
    } catch (e) {
      state = AsyncValue.data(currentList);
      rethrow;
    } finally {
      updater.stopUpdating(itemId, targetProductId);
    }
  }

  Future<void> clearCart() async {
    final customerId = _resolveCustomerId();
    if (customerId.isEmpty) return;
    
    state = const AsyncValue.data([]);

    final dio = ref.read(dioProvider);
    await dio.delete(
      '/api/cart/clear',
      queryParameters: {'customerId': customerId},
    );
    await fetchCart(isBackground: true);
  }

  int getItemQuantity(String productId) {
    final items = state.value ?? [];
    final item = items.where((i) => i.productId == productId).firstOrNull;
    return item?.quantity ?? 0;
  }
}

final cartControllerProvider = AsyncNotifierProvider<CartController, List<CartItem>>(CartController.new);
