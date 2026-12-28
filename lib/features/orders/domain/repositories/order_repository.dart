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
    String? customerPhone,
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
    String? dispatchApiUrl,
    String? deliveryPartner,
    String? trackingId,
  });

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
  });

  Future<Order> updateOrderDetails({
    required String orderId,
    required String businessId,
    required Map<String, dynamic> updateDetails,
  });

  Future<Order> updateDeliveryLocation({
    required String orderId,
    required double deliveryBoyLat,
    required double deliveryBoyLng,
  });
}
