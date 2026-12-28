import '../entities/order_payment_details.dart';

abstract class OrderPaymentRepository {
  OrderPaymentDetails? getCachedPaymentDetails(String shopId);
  Future<OrderPaymentDetails?> fetchShopPaymentDetails(String shopId);
}
