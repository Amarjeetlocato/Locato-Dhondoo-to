import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/shop/domain/repositories/business_access_state_repository.dart';

final businessAccessStateRepositoryProvider =
    Provider<BusinessAccessStateRepository>((ref) {
  return BusinessAccessStateRepositoryImpl(ref.watch(dioProvider));
});

class _CacheEntry<T> {
  final T data;
  final DateTime expiry;
  _CacheEntry(this.data, {Duration ttl = const Duration(minutes: 10)})
      : expiry = DateTime.now().add(ttl);
  bool get isExpired => DateTime.now().isAfter(expiry);
}

class BusinessAccessStateRepositoryImpl
    implements BusinessAccessStateRepository {
  final Dio _dio;
  BusinessAccessStateRepositoryImpl(this._dio);

  static final Map<String, _CacheEntry<Map<String, dynamic>>>
      _accessStateCache = {};

  @override
  void clearCache() {
    _accessStateCache.clear();
  }

  @override
  Future<Map<String, dynamic>> getBusinessAccessState(String businessId,
      {bool forceRefresh = false}) async {
    if (businessId.isEmpty || businessId == 'null') {
      return {
        'verified': false,
        'isVerified': false,
        'subscriptionActive': false,
        'paymentCompleted': false
      };
    }
    if (!forceRefresh) {
      final cached = _accessStateCache[businessId];
      if (cached != null && !cached.isExpired) return cached.data;
    }

    try {
      Response? res;
      try {
        res = await _dio.get(
          '/api/businesses/$businessId/access-state',
          options: Options(
              validateStatus: (status) => status != null && status < 500),
        );
      } catch (_) {}

      if (res == null || res.statusCode == 404 || res.statusCode! >= 400) {
        try {
          res = await _dio.get(
            '/internal/businesses/$businessId/access-state',
            options: Options(
                validateStatus: (status) => status != null && status < 500),
          );
        } catch (_) {}
      }

      if (res != null &&
          res.statusCode != null &&
          res.statusCode! < 400 &&
          res.data != null) {
        final data = Map<String, dynamic>.from(res.data as Map);
        final verifStatus =
            (data['verificationStatus'] ?? data['verification_status'] ?? '')
                .toString()
                .toUpperCase();
        final isVerified = data['verified'] == true ||
            data['isVerified'] == true ||
            data['is_verified'] == true ||
            verifStatus == 'VERIFICATION_APPROVED' ||
            verifStatus == 'APPROVED' ||
            verifStatus == 'VERIFIED';

        final isSubActive = data['subscriptionActive'] == true ||
            data['subscription_active'] == true ||
            data['hasActiveSubscription'] == true ||
            data['activeSubscription'] == true ||
            data['active'] == true;

        final isPayCompleted = data['paymentCompleted'] == true ||
            data['payment_completed'] == true ||
            verifStatus == 'PAYMENT_COMPLETED' ||
            verifStatus == 'VIDEO_SUBMITTED' ||
            verifStatus == 'VIDEO_ADMIN_UNDER_REVIEW' ||
            verifStatus == 'ADMIN_UNDER_REVIEW';

        final state = {
          'verified': isVerified,
          'isVerified': isVerified,
          'subscriptionActive': isSubActive,
          'paymentCompleted': isPayCompleted,
          'verificationStatus': verifStatus.isNotEmpty
              ? verifStatus
              : (isVerified ? 'VERIFICATION_APPROVED' : ''),
        };
        _accessStateCache[businessId] = _CacheEntry(state);
        return state;
      }
    } catch (e) {
      debugPrint('⚠️ [ACCESS STATE REPO] Error: $e');
    }

    return {
      'verified': false,
      'isVerified': false,
      'subscriptionActive': false,
      'paymentCompleted': false,
    };
  }
}
