import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/orders/domain/entities/order.dart';
import 'package:locato/features/orders/data/repositories/order_repository_impl.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/shop/data/repositories/shop_repository_impl.dart';

class OrderController extends AsyncNotifier<List<Order>> {
  final String endpoint;
  final String idParamName;

  OrderController(this.endpoint, this.idParamName);

  @override
  FutureOr<List<Order>> build() async {
    final isLoggedIn = ref.watch(isLoggedInProvider);
    if (!isLoggedIn) return [];

    final user = ref.watch(authControllerProvider).value;
    if (user == null || user.userId == null || user.userId!.isEmpty) return [];

    final String userId = user.userId!;
    List<String> targetIds = [userId];

    if (idParamName == 'shopId' || idParamName == 'businessId') {
      final userChannel = ref.read(userChannelControllerProvider).value;
      final dashboard = ref.read(shopkeeperDashboardControllerProvider).value;

      final bId1 = (userChannel?['businessId'] ?? userChannel?['shopId'] ?? userChannel?['id'])?.toString();
      final bId2 = (dashboard?['businessId'] ?? dashboard?['shopId'] ?? dashboard?['id'])?.toString();

      if (bId1 != null && bId1.isNotEmpty && bId1 != 'null') targetIds.add(bId1);
      if (bId2 != null && bId2.isNotEmpty && bId2 != 'null') targetIds.add(bId2);

      targetIds = targetIds.toSet().toList();

      void scheduleIfNewBusinessId(String? nextId) {
        if (nextId != null && nextId.isNotEmpty && nextId != 'null' && !targetIds.contains(nextId)) {
          Future.microtask(() {
            if (ref.mounted) ref.invalidateSelf();
          });
        }
      }

      ref.listen(userChannelControllerProvider, (_, next) {
        final map = next.value;
        scheduleIfNewBusinessId((map?['businessId'] ?? map?['shopId'] ?? map?['id'])?.toString());
      });
      ref.listen(shopkeeperDashboardControllerProvider, (_, next) {
        final map = next.value;
        scheduleIfNewBusinessId((map?['businessId'] ?? map?['shopId'] ?? map?['id'])?.toString());
      });
    }

    final timer = Timer.periodic(const Duration(seconds: 15), (_) => fetchOrders(isBackground: true));
    ref.onDispose(() => timer.cancel());

    return _fetchAll(targetIds);
  }

  Future<List<Order>> _fetchAll(List<String> targetIds) async {
    final List<Order> allOrders = [];
    for (final id in targetIds) {
      if (id.isEmpty || id == 'null') continue;
      final fetched = await _fetch(id);
      allOrders.addAll(fetched);
    }
    final Map<String, Order> uniqueMap = {};
    for (final order in allOrders) {
      uniqueMap[order.orderId] = order;
    }
    final result = uniqueMap.values.toList();
    result.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return result;
  }

  Future<List<Order>> _fetch(String targetId) async {
    try {
      final repo = ref.watch(orderRepositoryProvider);
      final List<Order> orders;
      if (idParamName == 'shopId' || idParamName == 'businessId') {
        orders = await repo.getBusinessOrders(targetId);
      } else {
        orders = await repo.getCustomerOrders(targetId);
      }

      final enriched = orders.map((order) {
        final sId = order.businessId.isNotEmpty ? order.businessId : order.shopId;
        if (sId.isNotEmpty) {
          final cached = ShopRepositoryImpl.getCachedShop(sId);
          if (cached != null) {
            final json = order.toJson();
            json['businessName'] ??= cached['shopName'] ?? cached['businessName'];
            json['businessLogo'] ??= cached['logoUrl'];
            json['businessBanner'] ??= cached['bannerUrl'];
            json['businessAddress'] ??= cached['address'];
            json['businessPhone'] ??= cached['phone'] ?? cached['mobileNumber'];
            json['businessLat'] ??= cached['latitude'];
            json['businessLng'] ??= cached['longitude'];
            return Order.fromJson(json);
          }
        }
        return order;
      }).toList();

      enriched.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return enriched;
    } catch (e) {
      debugPrint('⚠️ [ORDER CTRL] Fetch failed for $targetId: $e');
      return [];
    }
  }

  Future<void> fetchOrders({bool isBackground = false}) async {
    if (!isBackground) {
      state = const AsyncValue.loading();
    }
    state = await AsyncValue.guard(() async {
      final user = ref.read(authControllerProvider).value;
      if (user == null || user.userId == null) return [];

      final String userId = user.userId!;
      List<String> targetIds = [userId];

      if (idParamName == 'shopId' || idParamName == 'businessId') {
        final userChannel = ref.read(userChannelControllerProvider).value;
        final dashboard = ref.read(shopkeeperDashboardControllerProvider).value;

        final bId1 = (userChannel?['businessId'] ?? userChannel?['shopId'] ?? userChannel?['id'])?.toString();
        final bId2 = (dashboard?['businessId'] ?? dashboard?['shopId'] ?? dashboard?['id'])?.toString();

        if (bId1 != null && bId1.isNotEmpty && bId1 != 'null') targetIds.add(bId1);
        if (bId2 != null && bId2.isNotEmpty && bId2 != 'null') targetIds.add(bId2);

        targetIds = targetIds.toSet().toList();
      }

      return _fetchAll(targetIds);
    });
  }

  Future<void> updateOrderStatus(
    String orderId,
    String status, {
    String? shopId,
    String? dispatchApiUrl,
    String? deliveryPartner,
    String? trackingId,
  }) async {
    try {
      String? targetShopId = shopId;

      if (targetShopId == null && (idParamName == 'shopId' || idParamName == 'businessId')) {
        final userChannel = ref.read(userChannelControllerProvider).value;
        final dashboard = ref.read(shopkeeperDashboardControllerProvider).value;
        targetShopId = (userChannel?['shopId'] ?? userChannel?['id'] ?? dashboard?['shopId'] ?? dashboard?['businessId']).toString();
      }

      if (targetShopId == null || targetShopId == 'null' || targetShopId.isEmpty) {
        throw Exception('shopId is required to update order status');
      }

      final repo = ref.read(orderRepositoryProvider);
      await repo.updateOrderStatus(
        orderId: orderId,
        status: status,
        businessId: targetShopId,
        dispatchApiUrl: dispatchApiUrl,
        deliveryPartner: deliveryPartner,
        trackingId: trackingId,
      );

      await fetchOrders(isBackground: true);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> cancelOrder(String orderId, {String? shopId}) async {
    await updateOrderStatus(orderId, 'CANCELLED', shopId: shopId);
  }

  Future<Order> createReceiptOrder({
    required String businessId,
    required String customerName,
    required String customerPhone,
    required List<Map<String, dynamic>> items,
    required String fulfillmentType,
    String? deliveryAddress,
    double deliveryFee = 0.0,
    String status = 'DELIVERED',
    String? note,
    String? businessName,
    String? businessLogo,
    String? businessBanner,
    String? businessPhone,
    String? businessAddress,
  }) async {
    final repo = ref.read(orderRepositoryProvider);
    final createdOrder = await repo.createReceiptOrder(
      businessId: businessId,
      customerName: customerName,
      customerPhone: customerPhone,
      items: items,
      fulfillmentType: fulfillmentType,
      deliveryAddress: deliveryAddress,
      deliveryFee: deliveryFee,
      status: status,
      note: note,
      businessName: businessName,
      businessLogo: businessLogo,
      businessBanner: businessBanner,
      businessPhone: businessPhone,
      businessAddress: businessAddress,
    );

    await fetchOrders(isBackground: true);
    return createdOrder;
  }
}

final customerOrdersProvider = AsyncNotifierProvider<OrderController, List<Order>>(() {
  return OrderController('/api/orders/customer', 'customerId');
});

final shopOrdersProvider = AsyncNotifierProvider<OrderController, List<Order>>(() {
  return OrderController('/api/orders/business/orders', 'businessId');
});

final orderActionProvider = Provider((ref) {
  final user = ref.watch(authControllerProvider).value;
  return OrderActions(ref, user?.userId);
});

class OrderActions {
  final Ref _ref;
  final String? _userId;

  OrderActions(this._ref, this._userId);

  String _resolveCustomerPhone(String? explicitPhone) {
    if (explicitPhone != null && explicitPhone.trim().isNotEmpty) {
      return explicitPhone.trim();
    }
    final userChannel = _ref.read(userChannelControllerProvider).value;
    final dashboard = _ref.read(shopkeeperDashboardControllerProvider).value;

    final candidates = [
      userChannel?['mobileNumber'],
      userChannel?['phone'],
      dashboard?['mobileNumber'],
      dashboard?['phone'],
    ];

    for (final c in candidates) {
      if (c != null) {
        final s = c.toString().trim();
        if (s.isNotEmpty && s != 'null') return s;
      }
    }
    return '';
  }

  Future<List<Order>> placeOrder({
    required String deliveryAddress,
    String? customerNote,
    double? latitude,
    double? longitude,
    String fulfillmentType = 'HOME_DELIVERY',
    double deliveryFee = 0.0,
    String? customerPhone,
  }) async {
    if (_userId == null) throw Exception('User not logged in');

    final phone = _resolveCustomerPhone(customerPhone);
    final repo = _ref.read(orderRepositoryProvider);

    final orders = await repo.placeOrder(
      customerId: _userId,
      deliveryAddress: deliveryAddress,
      fulfillmentType: fulfillmentType,
      deliveryFee: deliveryFee,
      customerNote: customerNote,
      customerLat: latitude,
      customerLng: longitude,
      customerPhone: phone,
    );

    _ref.read(customerOrdersProvider.notifier).fetchOrders(isBackground: true);
    _ref.read(shopOrdersProvider.notifier).fetchOrders(isBackground: true);

    return orders;
  }

  Future<Order> getOrderDetails(String orderId, {String? shopId}) async {
    if (_userId == null) throw Exception('User not logged in');
    final repo = _ref.read(orderRepositoryProvider);
    return await repo.getOrderDetails(
      orderId: orderId,
      customerId: _userId,
      businessId: shopId,
    );
  }

  Future<void> updateOrderStatus(String orderId, String status, String shopId) async {
    final repo = _ref.read(orderRepositoryProvider);
    await repo.updateOrderStatus(
      orderId: orderId,
      status: status,
      businessId: shopId,
    );
    _ref.read(customerOrdersProvider.notifier).fetchOrders(isBackground: true);
    _ref.read(shopOrdersProvider.notifier).fetchOrders(isBackground: true);
  }

  Future<void> cancelOrder(String orderId, String shopId) async {
    await updateOrderStatus(orderId, 'CANCELLED', shopId);
  }
}
