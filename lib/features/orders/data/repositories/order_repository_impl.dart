import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/orders/domain/entities/order.dart';
import 'package:locato/features/orders/domain/repositories/order_repository.dart';

final orderRepositoryProvider = Provider<OrderRepository>((ref) {
  return OrderRepositoryImpl(ref.watch(dioProvider));
});

class OrderRepositoryImpl implements OrderRepository {
  final Dio _dio;

  OrderRepositoryImpl(this._dio);

  @override
  Future<List<Order>> placeOrder({
    required String customerId,
    required String deliveryAddress,
    required String fulfillmentType,
    double? deliveryFee,
    String? customerNote,
    double? customerLat,
    double? customerLng,
    String? customerPhone,
  }) async {
    final payload = {
      'deliveryAddress': deliveryAddress,
      'fulfillmentType': fulfillmentType,
      if (deliveryFee != null) 'deliveryFee': deliveryFee,
      if (customerNote != null && customerNote.isNotEmpty)
        'customerNote': customerNote,
      if (customerLat != null) 'customerLat': customerLat,
      if (customerLng != null) 'customerLng': customerLng,
      if (customerPhone != null && customerPhone.isNotEmpty)
        'customerPhone': customerPhone,
    };

    final response = await _dio.post(
      '/api/orders/place',
      data: payload,
      queryParameters: {'customerId': customerId},
    );

    final raw = response.data;
    final List list = raw is List
        ? raw
        : (raw is Map && raw['data'] is List ? raw['data'] : []);

    return list
        .whereType<Map>()
        .map((e) => Order.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  @override
  Future<List<Order>> getCustomerOrders(String customerId) async {
    final response = await _dio.get(
      '/api/orders/customer',
      queryParameters: {'customerId': customerId},
    );

    final raw = response.data;
    final List list = raw is List
        ? raw
        : (raw is Map && raw['data'] is List ? raw['data'] : []);

    return list
        .whereType<Map>()
        .map((e) => Order.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  @override
  Future<Order> getOrderDetails({
    required String orderId,
    required String customerId,
    String? businessId,
  }) async {
    final params = <String, dynamic>{'customerId': customerId};
    if (businessId != null && businessId.isNotEmpty) {
      params['businessId'] = businessId;
      params['shopId'] = businessId;
    }

    final response = await _dio.get(
      '/api/orders/$orderId',
      queryParameters: params,
    );

    final data = response.data is Map
        ? (response.data['data'] ?? response.data)
        : response.data;
    return Order.fromJson(Map<String, dynamic>.from(data as Map));
  }

  @override
  Future<List<Order>> getBusinessOrders(String businessId) async {
    final response = await _dio.get(
      '/api/orders/business/orders',
      queryParameters: {'businessId': businessId, 'shopId': businessId},
    );

    final raw = response.data;
    final List list = raw is List
        ? raw
        : (raw is Map && raw['data'] is List ? raw['data'] : []);

    return list
        .whereType<Map>()
        .map((e) => Order.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  @override
  Future<Order> updateOrderStatus({
    required String orderId,
    required String status,
    required String businessId,
    String? dispatchApiUrl,
    String? deliveryPartner,
    String? trackingId,
  }) async {
    final payload = <String, dynamic>{
      'status': status,
      if (dispatchApiUrl != null && dispatchApiUrl.isNotEmpty)
        'dispatchApiUrl': dispatchApiUrl,
      if (deliveryPartner != null && deliveryPartner.isNotEmpty)
        'deliveryPartner': deliveryPartner,
      if (trackingId != null && trackingId.isNotEmpty) 'trackingId': trackingId,
    };

    final response = await _dio.put(
      '/api/orders/business/orders/status/$orderId',
      data: payload,
      queryParameters: {'businessId': businessId},
    );

    final data = response.data is Map
        ? (response.data['data'] ?? response.data)
        : response.data;
    return Order.fromJson(Map<String, dynamic>.from(data as Map));
  }

  @override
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

    final response = await _dio.post(
      '/api/orders/business/create-receipt',
      data: payload,
      queryParameters: {'businessId': businessId},
    );

    final raw = response.data;
    final map = raw is Map && raw.containsKey('data') && raw['data'] is Map
        ? Map<String, dynamic>.from(raw['data'] as Map)
        : Map<String, dynamic>.from(raw as Map);

    return Order.fromJson(map);
  }

  @override
  Future<Order> updateOrderDetails({
    required String orderId,
    required String businessId,
    required Map<String, dynamic> updateDetails,
  }) async {
    final response = await _dio.put(
      '/api/orders/$orderId/update-order-details',
      data: updateDetails,
      queryParameters: {'businessId': businessId},
    );

    final data = response.data is Map
        ? (response.data['data'] ?? response.data)
        : response.data;
    return Order.fromJson(Map<String, dynamic>.from(data as Map));
  }

  @override
  Future<Order> updateDeliveryLocation({
    required String orderId,
    required double deliveryBoyLat,
    required double deliveryBoyLng,
  }) async {
    final response = await _dio.put(
      '/api/orders/$orderId/delivery-location',
      data: {
        'deliveryBoyLat': deliveryBoyLat,
        'deliveryBoyLng': deliveryBoyLng,
      },
    );

    final data = response.data is Map
        ? (response.data['data'] ?? response.data)
        : response.data;
    return Order.fromJson(Map<String, dynamic>.from(data as Map));
  }
}
