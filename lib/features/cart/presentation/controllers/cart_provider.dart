import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/cart/domain/entities/cart_item.dart';
import 'package:locato/features/cart/data/repositories/cart_repository_impl.dart';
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

final cartUpdatingItemsProvider =
    NotifierProvider<CartUpdatingNotifier, Set<String>>(
        CartUpdatingNotifier.new);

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
      final repo = ref.watch(cartRepositoryProvider);
      return await repo.getCart(customerId);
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
    String? businessName,
    String? businessLogo,
  }) async {
    final updater = ref.read(cartUpdatingItemsProvider.notifier);
    if (updater.isUpdating(productId)) return;
    updater.startUpdating(productId);

    final currentList = state.value ?? [];

    try {
      final customerId = _resolveCustomerId();
      if (customerId.isEmpty) throw Exception('User not authenticated');

      final existingIndex =
          currentList.indexWhere((i) => i.productId == productId);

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
          businessName: businessName,
          businessLogo: businessLogo,
          price: price,
          quantity: quantity,
        );
        state = AsyncValue.data([...currentList, newItem]);
      }

      final repo = ref.read(cartRepositoryProvider);
      await repo.addToCart(
        customerId: customerId,
        businessId: shopId,
        productId: productId,
        productName: productName,
        price: price,
        quantity: quantity,
        imageUrl: imageUrl,
        businessName: businessName,
        businessLogo: businessLogo,
      );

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

      final cartItem = currentList
          .where((i) =>
              i.id == itemId ||
              i.productId == itemId ||
              i.productId == targetProductId)
          .firstOrNull;

      final pId = productId ?? cartItem?.productId ?? itemId;
      final sId = shopId ?? cartItem?.shopId ?? '';
      final pName = productName ?? cartItem?.productName ?? '';
      final imgUrl = imageUrl ?? cartItem?.imageUrl ?? '';
      final pr = price ?? cartItem?.price ?? 0.0;
      final currentQty = cartItem?.quantity ?? 1;
      final delta = newQuantity - currentQty;

      var realCartId =
          (cartItem != null && cartItem.id.isNotEmpty) ? cartItem.id : itemId;

      // Optimistic UI update
      if (newQuantity <= 0) {
        state = AsyncValue.data(currentList
            .where((i) => i.id != itemId && i.productId != pId)
            .toList());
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

      final repo = ref.read(cartRepositoryProvider);

      if (!realCartId.startsWith('CART_')) {
        final serverList = await repo.getCart(customerId);
        final serverItem = serverList
            .where((i) => i.productId == pId || i.id == itemId)
            .firstOrNull;
        if (serverItem != null && serverItem.id.isNotEmpty) {
          realCartId = serverItem.id;
        }
      }

      if (realCartId.startsWith('CART_')) {
        await repo.updateCartItem(
          customerId: customerId,
          cartId: realCartId,
          quantity: newQuantity,
        );
      } else {
        if (delta != 0) {
          await repo.addToCart(
            customerId: customerId,
            businessId: sId,
            productId: pId,
            productName: pName,
            price: pr,
            quantity: delta,
            imageUrl: imgUrl,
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

      final cartItem = currentList
          .where((i) =>
              i.id == itemId ||
              i.productId == itemId ||
              i.productId == targetProductId)
          .firstOrNull;
      var realCartId =
          (cartItem != null && cartItem.id.isNotEmpty) ? cartItem.id : itemId;

      // Optimistic UI update
      state = AsyncValue.data(currentList
          .where((i) => i.id != itemId && i.productId != targetProductId)
          .toList());

      final repo = ref.read(cartRepositoryProvider);

      if (!realCartId.startsWith('CART_')) {
        final serverList = await repo.getCart(customerId);
        final serverItem = serverList
            .where((i) => i.productId == targetProductId || i.id == itemId)
            .firstOrNull;
        if (serverItem != null && serverItem.id.isNotEmpty) {
          realCartId = serverItem.id;
        }
      }

      if (realCartId.startsWith('CART_')) {
        await repo.removeCartItem(
          customerId: customerId,
          cartId: realCartId,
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

    final repo = ref.read(cartRepositoryProvider);
    await repo.clearCart(customerId);
    await fetchCart(isBackground: true);
  }

  int getItemQuantity(String productId) {
    final items = state.value ?? [];
    final item = items.where((i) => i.productId == productId).firstOrNull;
    return item?.quantity ?? 0;
  }
}

final cartControllerProvider =
    AsyncNotifierProvider<CartController, List<CartItem>>(CartController.new);
