import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/orders/domain/entities/order.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:dio/dio.dart';

class OrderController extends AsyncNotifier<List<Order>> {
  final String endpoint;
  final String idParamName;

  OrderController(this.endpoint, this.idParamName);

  @override
  FutureOr<List<Order>> build() async {
    final user = ref.watch(isLoggedInProvider) ? ref.watch(authControllerProvider).value : null;
    if (user == null || user.id == null) {
      return [];
    }

    String resolvedId = user.id!;

    // If this is for shop orders, we need the actual shopId, not the userId
    if (idParamName == 'shopId') {
      final userChannel = ref.watch(userChannelControllerProvider).value;
      if (userChannel == null) {
        debugPrint('⚠️ [ORDER CTRL] ShopOrders requested but userChannel is null');
        return [];
      }
      resolvedId = (userChannel['shopId'] ?? userChannel['id'] ?? '').toString();
      debugPrint('📦 [ORDER CTRL] Resolved ShopId: $resolvedId');
      if (resolvedId.isEmpty) return [];
    } else {
      debugPrint('👤 [ORDER CTRL] Resolved CustomerId: $resolvedId');
    }

    final timer = Timer.periodic(const Duration(seconds: 15), (_) => fetchOrders(isBackground: true));
    ref.onDispose(() => timer.cancel());

    return _fetch(resolvedId);
  }

  Future<List<Order>> _fetch(String targetId) async {
    final dio = ref.watch(dioProvider);
    final response = await dio.get(
      endpoint,
      queryParameters: {idParamName: targetId},
    );
    
    final dynamic responseData = response.data;
    List data = [];
    
    if (responseData is List) {
      data = responseData;
    } else if (responseData is Map && responseData['data'] is List) {
      data = responseData['data'];
    }
    
    final orders = data.map((e) => Order.fromJson(Map<String, dynamic>.from(e as Map))).toList();
    orders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return orders;
  }

  Future<void> fetchOrders({bool isBackground = false}) async {
    if (!isBackground) {
      state = const AsyncValue.loading();
    }
    state = await AsyncValue.guard(() async {
      final user = ref.read(authControllerProvider).value;
      if (user == null || user.id == null) return [];
      
      String resolvedId = user.id!;
      if (idParamName == 'shopId') {
        final userChannel = ref.read(userChannelControllerProvider).value;
        resolvedId = (userChannel?['shopId'] ?? userChannel?['id'] ?? '').toString();
        if (resolvedId.isEmpty) return [];
      }
      
      return _fetch(resolvedId);
    });
  }

  Future<void> updateOrderStatus(String orderId, String status, {String? shopId}) async {
    try {
      String? targetShopId = shopId;
      
      if (targetShopId == null && idParamName == 'shopId') {
        final userChannel = ref.read(userChannelControllerProvider).value;
        targetShopId = (userChannel?['shopId'] ?? userChannel?['id']).toString();
      }
      
      if (targetShopId == null || targetShopId == 'null') {
        throw Exception('shopId is required to update order status');
      }

      final dio = ref.read(dioProvider);
      await dio.put(
        '/api/orders/shop/orders/status/$orderId', 
        data: { 'status': status },
        queryParameters: {'shopId': targetShopId},
      );
      await fetchOrders(isBackground: true);
    } catch (e) {
      rethrow;
    }
  }
  
  Future<void> cancelOrder(String orderId, {String? shopId}) async {
    await updateOrderStatus(orderId, 'CANCELLED', shopId: shopId);
  }
}

final customerOrdersProvider = AsyncNotifierProvider<OrderController, List<Order>>(() {
  return OrderController('/api/orders/customer', 'customerId');
});

final shopOrdersProvider = AsyncNotifierProvider<OrderController, List<Order>>(() {
  return OrderController('/api/orders/shop/orders', 'shopId');
});

final orderActionProvider = Provider((ref) {
  final dio = ref.watch(dioProvider);
  final user = ref.watch(authControllerProvider).value;
  return OrderActions(dio, ref, user?.id);
});

class OrderActions {
  final Dio _dio;
  final Ref _ref;
  final String? _userId;

  OrderActions(this._dio, this._ref, this._userId);

  Future<List<Order>> placeOrder({
    required List<Map<String, dynamic>> items,
    required String deliveryAddress,
    String? customerNote,
  }) async {
    if (_userId == null) throw Exception('User not logged in');

    final response = await _dio.post(
      '/api/orders/place', 
      data: {
        'items': items,
        'deliveryAddress': deliveryAddress,
        'customerNote': customerNote,
      },
      queryParameters: {'customerId': _userId},
    );

    final dynamic responseData = response.data;
    List data = [];
    
    if (responseData is List) {
      data = responseData;
    } else if (responseData is Map && responseData['data'] is List) {
      data = responseData['data'];
    }
    
    final orders = data.map((e) => Order.fromJson(Map<String, dynamic>.from(e as Map))).toList();

    _ref.read(customerOrdersProvider.notifier).fetchOrders(isBackground: true);
    _ref.read(shopOrdersProvider.notifier).fetchOrders(isBackground: true);

    return orders;
  }

  Future<Order> getOrderDetails(String orderId, {String? shopId}) async {
    final response = await _dio.get(
      '/api/orders/$orderId',
      queryParameters: {
        'customerId': _userId,
        if (shopId != null) 'shopId': shopId,
      },
    );
    
    final dynamic responseData = response.data;
    if (responseData is Map) {
      final orderData = responseData.containsKey('data') ? responseData['data'] : responseData;
      return Order.fromJson(Map<String, dynamic>.from(orderData as Map));
    }
    throw Exception('Invalid response format');
  }

  Future<void> updateOrderStatus(String orderId, String status, String shopId) async {
    await _dio.put(
      '/api/orders/shop/orders/status/$orderId', 
      data: {'status': status},
      queryParameters: {'shopId': shopId},
    );
    _ref.read(customerOrdersProvider.notifier).fetchOrders(isBackground: true);
    _ref.read(shopOrdersProvider.notifier).fetchOrders(isBackground: true);
  }

  Future<void> cancelOrder(String orderId, String shopId) async {
    await updateOrderStatus(orderId, 'CANCELLED', shopId);
  }
}
