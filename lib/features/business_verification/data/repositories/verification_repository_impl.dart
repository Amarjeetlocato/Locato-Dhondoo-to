import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/business_verification/domain/models/business_verification.dart';
import 'package:locato/features/business_verification/domain/models/business_document.dart';

final verificationRepositoryProvider = Provider<VerificationRepository>((ref) {
  return VerificationRepositoryImpl(ref.watch(dioProvider));
});

abstract class VerificationRepository {
  Future<BusinessVerification?> getVerification(String businessId);

  Future<BusinessVerification> createVerification({
    required String businessId,
    required String applicationId,
  });

  Future<BusinessVerification> submitVerificationVideo({
    required String businessId,
    required String applicationId,
    required String videoUrl,
    required String videoPublicId,
    double? latitude,
    double? longitude,
  });

  Future<BusinessDocument> uploadDocument({
    required String businessId,
    required String applicationId,
    required String documentType,
    required String documentUrl,
    String? documentName,
    String? documentNumber,
    String? expiryDate,
  });

  Future<List<BusinessDocument>> getDocuments(String businessId);
  Future<List<BusinessVerification>> getVerificationHistory(String businessId);
  Future<BusinessVerification?> markPaymentCompleted(String businessId);
}

class VerificationRepositoryImpl implements VerificationRepository {
  final Dio _dio;

  VerificationRepositoryImpl(this._dio);

  Map<String, dynamic> _cast(dynamic data) {
    if (data is Map) {
      final map = data.map((k, v) => MapEntry(k.toString(), v));
      if (map.containsKey('data') && map['data'] is Map) {
        return (map['data'] as Map).map((k, v) => MapEntry(k.toString(), v));
      }
      return map;
    }
    return {};
  }

  List _castList(dynamic data) {
    if (data is List) return data;
    if (data is Map) {
      return data['data'] ?? data['content'] ?? data['documents'] ?? data['verifications'] ?? [];
    }
    return [];
  }

  @override
  Future<BusinessVerification?> getVerification(String businessId) async {
    debugPrint('🛡️ [VERIFICATION REPO] GET /api/business-operations/verifications/$businessId');
    try {
      final response = await _dio.get(
        '/api/business-operations/verifications/$businessId',
        options: Options(validateStatus: (status) => status != null && status < 500),
      );
      if (response.statusCode == 404) return null;
      final data = _cast(response.data);
      if (data.isEmpty) return null;
      return BusinessVerification.fromJson(data);
    } catch (e) {
      debugPrint('🛡️ [VERIFICATION REPO] getVerification note: $e');
      return null;
    }
  }

  @override
  @override
  Future<BusinessVerification> createVerification({
    required String businessId,
    required String applicationId,
  }) async {
    final url = '/api/business-operations/verifications?businessId=$businessId&applicationId=$applicationId';
    debugPrint('🛡️ [VERIFICATION REPO] POST $url');

    try {
      final response = await _dio.post(url);
      final data = _cast(response.data);
      if (data.isNotEmpty) {
        return BusinessVerification.fromJson(data);
      }
      final existing = await getVerification(businessId);
      if (existing != null) return existing;
      throw Exception('Failed to create or retrieve verification');
    } on DioException catch (e) {
      debugPrint('🛡️ [VERIFICATION REPO] createVerification status=${e.response?.statusCode}, attempting fallback getVerification...');
      final existing = await getVerification(businessId);
      if (existing != null) return existing;
      debugPrint('❌ [VERIFICATION REPO] createVerification Error: ${e.message}');
      rethrow;
    } catch (e) {
      final existing = await getVerification(businessId);
      if (existing != null) return existing;
      rethrow;
    }
  }

  @override
  Future<BusinessVerification> submitVerificationVideo({
    required String businessId,
    required String applicationId,
    required String videoUrl,
    required String videoPublicId,
    double? latitude,
    double? longitude,
  }) async {
    final payload = {
      'businessId': businessId,
      'applicationId': applicationId,
      'verificationVideoUrl': videoUrl,
      'verificationVideoPublicId': videoPublicId,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
    };

    debugPrint('🛡️ [VERIFICATION REPO] POST /api/business-operations/verifications/submit: $payload');

    try {
      final response = await _dio.post(
        '/api/business-operations/verifications/submit',
        data: payload,
      );
      final data = _cast(response.data);
      return BusinessVerification.fromJson(data);
    } on DioException catch (e) {
      debugPrint('❌ [VERIFICATION REPO] submitVerificationVideo Error: ${e.message}');
      rethrow;
    }
  }

  @override
  Future<BusinessDocument> uploadDocument({
    required String businessId,
    required String applicationId,
    required String documentType,
    required String documentUrl,
    String? documentName,
    String? documentNumber,
    String? expiryDate,
  }) async {
    final payload = {
      'businessId': businessId,
      'applicationId': applicationId,
      'documentType': documentType,
      'documentUrl': documentUrl,
      if (documentName != null && documentName.isNotEmpty) 'documentName': documentName,
      if (documentNumber != null && documentNumber.isNotEmpty) 'documentNumber': documentNumber,
      if (expiryDate != null && expiryDate.isNotEmpty) 'expiryDate': expiryDate,
    };

    debugPrint('🛡️ [VERIFICATION REPO] POST /api/business-operations/documents: $payload');

    try {
      final response = await _dio.post(
        '/api/business-operations/documents',
        data: payload,
      );
      final data = _cast(response.data);
      return BusinessDocument.fromJson(data);
    } on DioException catch (e) {
      debugPrint('❌ [VERIFICATION REPO] uploadDocument Error: ${e.message}');
      rethrow;
    }
  }

  @override
  Future<List<BusinessDocument>> getDocuments(String businessId) async {
    final url = '/api/business-operations/documents/business/$businessId';
    debugPrint('🛡️ [VERIFICATION REPO] GET $url');

    try {
      final response = await _dio.get(
        url,
        options: Options(validateStatus: (status) => status != null && status < 500),
      );
      if (response.statusCode == 404) return [];
      final list = _castList(response.data);
      return list
          .map((e) => BusinessDocument.fromJson(_cast(e as Map)))
          .where((doc) => doc.documentId.isNotEmpty || doc.documentUrl.isNotEmpty)
          .toList();
    } catch (e) {
      debugPrint('🛡️ [VERIFICATION REPO] getDocuments Note: $e');
      return [];
    }
  }

  @override
  Future<List<BusinessVerification>> getVerificationHistory(String businessId) async {
    final url = '/api/business-operations/verifications/$businessId/history';
    debugPrint('🛡️ [VERIFICATION REPO] GET $url');

    try {
      final response = await _dio.get(url);
      final list = _castList(response.data);
      return list.map((e) => BusinessVerification.fromJson(_cast(e as Map))).toList();
    } catch (_) {
      return [];
    }
  }

  @override
  Future<BusinessVerification?> markPaymentCompleted(String businessId) async {
    final url = '/api/business-operations/verifications/$businessId/payment-completed';
    debugPrint('🛡️ [VERIFICATION REPO] PUT $url');

    try {
      final response = await _dio.put(url);
      final data = _cast(response.data);
      if (data.isEmpty) return null;
      return BusinessVerification.fromJson(data);
    } on DioException catch (e) {
      debugPrint('❌ [VERIFICATION REPO] markPaymentCompleted Error: ${e.message}');
      return null;
    }
  }
}
