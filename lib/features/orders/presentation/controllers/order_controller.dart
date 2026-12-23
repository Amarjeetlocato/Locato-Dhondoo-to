import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/orders/domain/entities/order.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/shop/data/repositories/shop_repository_impl.dart';
import 'package:dio/dio.dart';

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
    final dio = ref.watch(dioProvider);
    Response response;
    try {
      response = await dio.get(
        endpoint,
        queryParameters: {idParamName: targetId},
      );
    } on DioException catch (e) {
      debugPrint('⚠️ [ORDER CTRL] Fetch failed on $endpoint (${e.response?.statusCode}): ${e.message}');
      if ((idParamName == 'businessId' || idParamName == 'shopId') && (e.response?.statusCode == 500 || e.response?.statusCode == 404)) {
        try {
          final altParam = idParamName == 'businessId' ? 'shopId' : 'businessId';
          response = await dio.get(
            endpoint,
            queryParameters: {altParam: targetId},
          );
        } catch (_) {
          return [];
        }
      } else {
        return [];
      }
    } catch (e) {
      debugPrint('⚠️ [ORDER CTRL] General error fetching orders: $e');
      return [];
    }
    
    final dynamic responseData = response.data;
    List data = [];
    
    if (responseData is List) {
      data = responseData;
    } else if (responseData is Map && responseData['data'] is List) {
      data = responseData['data'];
    } else if (responseData is Map && responseData['orders'] is List) {
      data = responseData['orders'];
    }
    
    final orders = data.whereType<Map>().map((e) {
      final map = Map<String, dynamic>.from(e);
      final sId = (map['businessId'] ?? map['business_id'] ?? map['shopId'] ?? map['shop_id'])?.toString();
      // ⚡ Modular enrichment from local shop cache if order snapshot is incomplete
      if (sId != null && sId.isNotEmpty) {
        final cached = ShopRepositoryImpl.getCachedShop(sId);
        if (cached != null) {
          map['businessName'] ??= cached['shopName'] ?? cached['businessName'];
          map['businessLogo'] ??= cached['logoUrl'];
          map['businessBanner'] ??= cached['bannerUrl'];
          map['businessAddress'] ??= cached['address'];
          map['businessPhone'] ??= cached['phone'] ?? cached['mobileNumber'];
          map['businessLat'] ??= cached['latitude'];
          map['businessLng'] ??= cached['longitude'];
        }
      }
      return Order.fromJson(map);
    }).toList();
    orders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return orders;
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

      final payload = <String, dynamic>{
        'status': status,
        if (dispatchApiUrl != null && dispatchApiUrl.isNotEmpty) 'dispatchApiUrl': dispatchApiUrl,
        if (deliveryPartner != null && deliveryPartner.isNotEmpty) 'deliveryPartner': deliveryPartner,
        if (trackingId != null && trackingId.isNotEmpty) 'trackingId': trackingId,
      };

      final dio = ref.read(dioProvider);
      try {
        await dio.put(
          '/api/orders/business/orders/status/$orderId',
          data: payload,
          queryParameters: {'businessId': targetShopId, 'shopId': targetShopId},
        );
      } catch (_) {
        await dio.put(
          '/api/orders/shop/orders/status/$orderId',
          data: payload,
          queryParameters: {'shopId': targetShopId, 'businessId': targetShopId},
        );
      }
      await fetchOrders(isBackground: true);
    } catch (e) {
      rethrow;
    }
  }
  
  Future<void> cancelOrder(String orderId, {String? shopId}) async {
    await updateOrderStatus(orderId, 'CANCELLED', shopId: shopId);
  }

  Future<void> cancelCourier(String orderId, String shopId) async {
    final dio = ref.read(dioProvider);
    try {
      await dio.post(
        '/api/orders/$orderId/cancel-parcel',
        queryParameters: {'businessId': shopId, 'shopId': shopId},
      );
    } catch (_) {
      try {
        await dio.post(
          '/api/orders/$orderId/cancel-dispatch',
          queryParameters: {'businessId': shopId, 'shopId': shopId},
        );
      } catch (_) {
        await dio.put(
          '/api/orders/business/orders/status/$orderId',
          data: {'status': 'ACCEPTED', 'deliveryPartner': null, 'dispatchApiUrl': null, 'trackingId': null},
          queryParameters: {'businessId': shopId, 'shopId': shopId},
        );
      }
    }
    await fetchOrders(isBackground: true);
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
    final dio = ref.read(dioProvider);
    final payload = <String, dynamic>{
      'businessId': businessId,
      'customerName': customerName.trim(),
      'customerPhone': customerPhone.trim(),
      'fulfillmentType': fulfillmentType,
      'deliveryFee': deliveryFee,
      'status': status,
      'items': items,
      if (deliveryAddress != null && deliveryAddress.trim().isNotEmpty)
        'deliveryAddress': deliveryAddress.trim(),
      if (note != null && note.trim().isNotEmpty) 'note': note.trim(),
      if (businessName != null && businessName.trim().isNotEmpty)
        'businessName': businessName.trim(),
      if (businessLogo != null && businessLogo.trim().isNotEmpty)
        'businessLogo': businessLogo.trim(),
      if (businessBanner != null && businessBanner.trim().isNotEmpty)
        'businessBanner': businessBanner.trim(),
      if (businessPhone != null && businessPhone.trim().isNotEmpty)
        'businessPhone': businessPhone.trim(),
      if (businessAddress != null && businessAddress.trim().isNotEmpty)
        'businessAddress': businessAddress.trim(),
    };

    final response = await dio.post(
      '/api/orders/business/create-receipt',
      data: payload,
      queryParameters: {'businessId': businessId},
    );

    final raw = response.data;
    final map = raw is Map && raw.containsKey('data') && raw['data'] is Map
        ? Map<String, dynamic>.from(raw['data'] as Map)
        : Map<String, dynamic>.from(raw as Map);
    final createdOrder = Order.fromJson(map);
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
  final dio = ref.watch(dioProvider);
  final user = ref.watch(authControllerProvider).value;
  return OrderActions(dio, ref, user?.userId);
});

class OrderActions {
  final Dio _dio;
  final Ref _ref;
  final String? _userId;

  OrderActions(this._dio, this._ref, this._userId);

  List<Order> _parseOrdersResponse(dynamic responseData) {
    List data = [];
    if (responseData is List) {
      data = responseData;
    } else if (responseData is Map && responseData['data'] is List) {
      data = responseData['data'];
    } else if (responseData is Map && responseData['orders'] is List) {
      data = responseData['orders'];
    } else if (responseData is Map) {
      return [Order.fromJson(Map<String, dynamic>.from(responseData))];
    }
    return data.whereType<Map>().map((e) => Order.fromJson(Map<String, dynamic>.from(e))).toList();
  }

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

    final payload = {
      'deliveryAddress': deliveryAddress,
      'customerNote': customerNote ?? '',
      'fulfillmentType': fulfillmentType,
      'deliveryFee': deliveryFee,
      if (latitude != null) 'customerLat': latitude,
      if (longitude != null) 'customerLng': longitude,
      if (phone.isNotEmpty) 'customerPhone': phone,
    };

    final response = await _dio.post(
      '/api/orders/place', 
      data: payload,
      queryParameters: {'customerId': _userId},
    );

    final orders = _parseOrdersResponse(response.data);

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
        if (shopId != null) 'businessId': shopId,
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
    try {
      await _dio.put(
        '/api/orders/business/orders/status/$orderId', 
        data: {'status': status},
        queryParameters: {'businessId': shopId, 'shopId': shopId},
      );
    } catch (_) {
      await _dio.put(
        '/api/orders/shop/orders/status/$orderId', 
        data: {'status': status},
        queryParameters: {'shopId': shopId, 'businessId': shopId},
      );
    }
    _ref.read(customerOrdersProvider.notifier).fetchOrders(isBackground: true);
    _ref.read(shopOrdersProvider.notifier).fetchOrders(isBackground: true);
  }

  Future<void> cancelOrder(String orderId, String shopId) async {
    await updateOrderStatus(orderId, 'CANCELLED', shopId);
  }
}
