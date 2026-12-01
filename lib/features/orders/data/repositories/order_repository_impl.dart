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
  }) async {
    final payload = {
      'deliveryAddress': deliveryAddress,
      'fulfillmentType': fulfillmentType,
      if (deliveryFee != null) 'deliveryFee': deliveryFee,
      if (customerNote != null && customerNote.isNotEmpty) 'customerNote': customerNote,
      if (customerLat != null) 'customerLat': customerLat,
      if (customerLng != null) 'customerLng': customerLng,
    };

    final response = await _dio.post(
      '/api/orders/place',
      data: payload,
      queryParameters: {'customerId': customerId},
    );

    final raw = response.data;
    final List list = raw is List ? raw : (raw is Map && raw['data'] is List ? raw['data'] : []);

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
    final List list = raw is List ? raw : (raw is Map && raw['data'] is List ? raw['data'] : []);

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
    }

    final response = await _dio.get(
      '/api/orders/$orderId',
      queryParameters: params,
    );

    final data = response.data is Map ? (response.data['data'] ?? response.data) : response.data;
    return Order.fromJson(Map<String, dynamic>.from(data as Map));
  }

  @override
  Future<List<Order>> getBusinessOrders(String businessId) async {
    final response = await _dio.get(
      '/api/orders/business/orders',
      queryParameters: {'businessId': businessId},
    );

    final raw = response.data;
    final List list = raw is List ? raw : (raw is Map && raw['data'] is List ? raw['data'] : []);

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
  }) async {
    final response = await _dio.put(
      '/api/orders/business/orders/status/$orderId',
      data: {'status': status},
      queryParameters: {'businessId': businessId},
    );

    final data = response.data is Map ? (response.data['data'] ?? response.data) : response.data;
    return Order.fromJson(Map<String, dynamic>.from(data as Map));
  }

  @override
  Future<Order> updateOrderDetails({
    required String orderId,
    required Map<String, dynamic> updateDetails,
  }) async {
    final response = await _dio.put(
      '/api/orders/$orderId/update-details',
      data: updateDetails,
    );

    final data = response.data is Map ? (response.data['data'] ?? response.data) : response.data;
    return Order.fromJson(Map<String, dynamic>.from(data as Map));
  }

  @override
  Future<Order> updateDeliveryLocation({
    required String orderId,
    required double deliveryBoyLat,
    required double deliveryBoyLng,
  }) async {
    final response = await _dio.put(
      '/api/orders/$orderId/update-delivery-location',
      data: {
        'deliveryBoyLat': deliveryBoyLat,
        'deliveryBoyLng': deliveryBoyLng,
      },
    );

    final data = response.data is Map ? (response.data['data'] ?? response.data) : response.data;
    return Order.fromJson(Map<String, dynamic>.from(data as Map));
  }
}
