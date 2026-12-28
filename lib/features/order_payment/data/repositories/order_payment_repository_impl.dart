import 'package:dio/dio.dart';
import 'package:locato/features/shop/data/repositories/shop_repository_impl.dart';
import '../../domain/entities/order_payment_details.dart';
import '../../domain/repositories/order_payment_repository.dart';

class OrderPaymentRepositoryImpl implements OrderPaymentRepository {
  final Dio _dio;

  OrderPaymentRepositoryImpl(this._dio);

  @override
  OrderPaymentDetails? getCachedPaymentDetails(String shopId) {
    final cached = ShopRepositoryImpl.getCachedShop(shopId);
    if (cached == null) return null;

    final mapData = Map<String, dynamic>.from(cached);
    return OrderPaymentDetails.fromJson(mapData);
  }

  @override
  Future<OrderPaymentDetails?> fetchShopPaymentDetails(String shopId) async {
    try {
      dynamic res;
      try {
        res = await _dio.get('/api/businesses/$shopId/payment-methods');
      } catch (_) {
        res = await _dio.get('/api/businesses/$shopId');
      }

      final data = res.data is Map ? (res.data['data'] ?? res.data) : res.data;

      if (data is Map) {
        final mapData = Map<String, dynamic>.from(data);
        return OrderPaymentDetails.fromJson(mapData);
      }
    } catch (_) {
      // Fallback to cached details on error
      return getCachedPaymentDetails(shopId);
    }
    return null;
  }
}
