import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/customer_profile/domain/entities/customer_profile.dart';
import 'package:locato/features/customer_profile/domain/repositories/customer_profile_repository.dart';

final customerProfileRepositoryProvider =
    Provider<CustomerProfileRepository>((ref) {
  return CustomerProfileRepositoryImpl(ref.watch(dioProvider));
});

class CustomerProfileRepositoryImpl implements CustomerProfileRepository {
  final Dio _dio;
  CustomerProfileRepositoryImpl(this._dio);

  @override
  Future<CustomerProfile?> getCustomerProfileByUserId(String userId) async {
    if (userId.isEmpty || userId == 'null') return null;
    try {
      final res = await _dio.get('/api/customer-profiles/user/$userId');
      final raw = res.data;
      if (raw != null) {
        final data = raw is List
            ? (raw.isNotEmpty ? raw[0] : null)
            : (raw['data'] ?? raw);
        if (data != null && data is Map) {
          return CustomerProfile.fromJson(Map<String, dynamic>.from(data));
        }
      }
    } catch (e) {
      debugPrint(
          '⚠️ [CUSTOMER PROFILE REPO] Fetch profile error for $userId: $e');
    }
    return null;
  }

  @override
  Future<CustomerProfile?> updateCustomerProfile(
      String customerId, CustomerProfile profile) async {
    try {
      final res = await _dio.put('/api/customer-profiles/$customerId',
          data: profile.toJson());
      final raw = res.data;
      if (raw is Map) {
        final data = raw['data'] is Map
            ? Map<String, dynamic>.from(raw['data'] as Map)
            : Map<String, dynamic>.from(raw);
        return CustomerProfile.fromJson(data);
      }
    } catch (e) {
      debugPrint('❌ [CUSTOMER PROFILE REPO] updateCustomerProfile Error: $e');
    }
    return null;
  }
}
