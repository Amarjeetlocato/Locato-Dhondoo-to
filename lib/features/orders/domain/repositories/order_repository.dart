import 'package:locato/features/orders/domain/entities/order.dart';

abstract class OrderRepository {
  Future<List<Order>> placeOrder({
    required String customerId,
    required String deliveryAddress,
    required String fulfillmentType,
    double? deliveryFee,
    String? customerNote,
    double? customerLat,
    double? customerLng,
  });

  Future<List<Order>> getCustomerOrders(String customerId);

  Future<Order> getOrderDetails({
    required String orderId,
    required String customerId,
    String? businessId,
  });

  Future<List<Order>> getBusinessOrders(String businessId);

  Future<Order> updateOrderStatus({
    required String orderId,
    required String status,
    required String businessId,
  });

  Future<Order> updateOrderDetails({
    required String orderId,
    required Map<String, dynamic> updateDetails,
  });

  Future<Order> updateDeliveryLocation({
    required String orderId,
    required double deliveryBoyLat,
    required double deliveryBoyLng,
  });
}
