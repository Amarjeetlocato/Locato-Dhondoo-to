import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class MerchantShopRepository {
  final Dio _dio;
  MerchantShopRepository(this._dio);

  Future<void> createShop(Map<String, dynamic> shopData) async {
    await _dio.post('/api/businesses', data: shopData);
  }

  Future<void> patchShop(
      String shopId, Map<String, dynamic> shopDetails) async {
    await _dio.patch('/api/businesses/$shopId', data: shopDetails);
  }

  Future<void> updateShopStatus(String shopId, String status) async {
    await _dio.patch('/api/businesses/$shopId/status',
        data: {'businessStatus': status});
  }

  Future<void> updateShopDetails(Map<String, dynamic> shopData) async {
    final id = (shopData['shopId'] ?? shopData['businessId'] ?? shopData['id'])
        ?.toString();
    if (id == null || id.isEmpty) {
      throw Exception('Shop ID required for update');
    }
    await patchShop(id, shopData);
  }

  Future<void> submitBusinessChangeRequest(
      String businessId, Map<String, dynamic> changeDetails) async {
    try {
      await _dio.post('/api/businesses/$businessId/change-request',
          data: changeDetails);
    } catch (e) {
      debugPrint('⚠️ [MERCHANT REPO] submitBusinessChangeRequest Error: $e');
      rethrow;
    }
  }

  Future<void> deleteShop(String shopId) async {
    await _dio.delete('/api/businesses/$shopId');
  }

  Future<void> updateCustomerLocation({
    required double latitude,
    required double longitude,
    String? userId,
  }) async {
    try {
      final data = {
        'latitude': latitude,
        'longitude': longitude,
        if (userId != null && userId.isNotEmpty) 'userId': userId,
      };
      await _dio.put('/api/customer-profiles/location', data: data);
    } catch (e) {
      debugPrint('⚠️ [MERCHANT REPO] Failed to update customer location: $e');
    }
  }
}
