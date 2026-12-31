import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/features/business_verification/domain/models/business_application.dart';
import 'package:locato/features/business_verification/domain/models/business_verification.dart';
import 'package:locato/features/business_verification/domain/models/business_document.dart';
import 'package:locato/features/business_verification/domain/repositories/verification_repository.dart';
export 'package:locato/features/business_verification/domain/repositories/verification_repository.dart';

final verificationRepositoryProvider = Provider<VerificationRepository>((ref) {
  return VerificationRepositoryImpl(ref.watch(dioProvider));
});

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
      return data['data'] ??
          data['content'] ??
          data['documents'] ??
          data['verifications'] ??
          [];
    }
    return [];
  }

  /// 1️⃣ Step 1: GET /api/business-operations/applications/{businessId}
  @override
  Future<BusinessApplication?> getApplication(String businessId) async {
    final url = '/api/business-operations/applications/$businessId';
    debugPrint('🛡️ [VERIFICATION REPO Step 1] GET $url');
    try {
      final response = await _dio.get(
        url,
        options:
            Options(validateStatus: (status) => status != null && status < 500),
      );
      if (response.statusCode != 200) return null;
      final data = _cast(response.data);
      if (data.isEmpty || data['success'] == false) return null;
      final appId = (data['applicationId'] ?? data['id'])?.toString();
      if (appId == null || appId.trim().isEmpty) return null;
      return BusinessApplication.fromJson(data);
    } catch (e) {
      debugPrint('🛡️ [VERIFICATION REPO Step 1] getApplication note: $e');
      return null;
    }
  }

  /// 2️⃣ Step 2: POST /api/business-operations/verifications?businessId={id}&applicationId={id}
  @override
  Future<BusinessVerification> createVerification({
    required String businessId,
    required String applicationId,
  }) async {
    final url =
        '/api/business-operations/verifications?businessId=$businessId&applicationId=$applicationId';
    debugPrint('🛡️ [VERIFICATION REPO Step 2] POST $url');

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
      debugPrint(
          '🛡️ [VERIFICATION REPO Step 2] createVerification error: ${e.message}, attempting fallback getVerification...');
      final existing = await getVerification(businessId);
      if (existing != null) return existing;
      rethrow;
    } catch (e) {
      final existing = await getVerification(businessId);
      if (existing != null) return existing;
      rethrow;
    }
  }

  /// 3️⃣ Step 3: POST /api/business-operations/documents
  @override
  Future<BusinessDocument> uploadDocument({
    required String businessId,
    required String verificationId,
    required String documentType,
    required String documentUrl,
    String? documentName,
    String? documentNumber,
    String? expiryDate,
    String? applicationId,
  }) async {
    final payload = {
      'businessId': businessId,
      'verificationId': verificationId,
      if (applicationId != null && applicationId.isNotEmpty)
        'applicationId': applicationId,
      'documentType': documentType,
      'documentUrl': documentUrl,
      if (documentName != null && documentName.isNotEmpty)
        'documentName': documentName,
      if (documentNumber != null && documentNumber.isNotEmpty)
        'documentNumber': documentNumber,
      if (expiryDate != null && expiryDate.isNotEmpty) 'expiryDate': expiryDate,
    };

    debugPrint(
        '🛡️ [VERIFICATION REPO Step 3] POST /api/business-operations/documents: $payload');

    try {
      final response = await _dio.post(
        '/api/business-operations/documents',
        data: payload,
      );
      final data = _cast(response.data);
      return BusinessDocument.fromJson(data);
    } on DioException catch (e) {
      debugPrint(
          '❌ [VERIFICATION REPO Step 3] uploadDocument Error: ${e.message}');
      rethrow;
    }
  }

  /// 4️⃣ Step 4: DELETE /api/business-operations/documents/{documentId}
  @override
  Future<void> deleteDocument(String documentId) async {
    final url = '/api/business-operations/documents/$documentId';
    debugPrint('🛡️ [VERIFICATION REPO Step 4] DELETE $url');

    try {
      await _dio.delete(url);
    } on DioException catch (e) {
      debugPrint(
          '❌ [VERIFICATION REPO Step 4] deleteDocument Error: ${e.message}');
      rethrow;
    }
  }

  /// 5️⃣ Step 5: GET /api/business-operations/documents/business/{businessId}
  @override
  Future<List<BusinessDocument>> getDocuments(String businessId) async {
    final url = '/api/business-operations/documents/business/$businessId';
    debugPrint('🛡️ [VERIFICATION REPO Step 5] GET $url');

    try {
      final response = await _dio.get(
        url,
        options:
            Options(validateStatus: (status) => status != null && status < 500),
      );
      if (response.statusCode == 404) return [];
      final list = _castList(response.data);
      return list
          .map((e) => BusinessDocument.fromJson(_cast(e as Map)))
          .where(
              (doc) => doc.documentId.isNotEmpty || doc.documentUrl.isNotEmpty)
          .toList();
    } catch (e) {
      debugPrint('🛡️ [VERIFICATION REPO Step 5] getDocuments Note: $e');
      return [];
    }
  }

  /// 6️⃣ Step 6: GET /api/business-operations/verifications/{businessId}
  @override
  Future<BusinessVerification?> getVerification(String businessId) async {
    final url = '/api/business-operations/verifications/$businessId';
    debugPrint('🛡️ [VERIFICATION REPO Step 6] GET $url');

    try {
      final response = await _dio.get(
        url,
        options:
            Options(validateStatus: (status) => status != null && status < 500),
      );
      if (response.statusCode != 200) return null;
      final data = _cast(response.data);
      if (data.isEmpty || data['success'] == false) return null;
      final verifId = (data['verificationId'] ?? data['id'])?.toString();
      if (verifId == null || verifId.trim().isEmpty) return null;
      return BusinessVerification.fromJson(data);
    } catch (e) {
      debugPrint('🛡️ [VERIFICATION REPO Step 6] getVerification note: $e');
      return null;
    }
  }

  /// 7️⃣ Step 7: POST /api/business-operations/verifications/video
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

    debugPrint(
        '🛡️ [VERIFICATION REPO Step 7] POST /api/business-operations/verifications/video: $payload');

    try {
      Response response;
      try {
        response = await _dio.post(
          '/api/business-operations/verifications/video',
          data: payload,
        );
      } on DioException catch (dioErr) {
        if (dioErr.response?.statusCode == 404) {
          response = await _dio.post(
            '/api/business-operations/verifications/submit',
            data: payload,
          );
        } else {
          rethrow;
        }
      }

      final data = _cast(response.data);
      return BusinessVerification.fromJson(data);
    } on DioException catch (e) {
      debugPrint(
          '❌ [VERIFICATION REPO Step 7] submitVerificationVideo Error: ${e.message}');
      rethrow;
    }
  }

  /// 8️⃣ Step 8: GET /api/business-operations/verifications/{businessId}
  @override
  Future<BusinessVerification?> getVerificationStatus(String businessId) async {
    return getVerification(businessId);
  }

  /// 9️⃣ Step 9: GET /api/business-operations/verifications/{businessId}/history
  @override
  Future<List<BusinessVerification>> getVerificationHistory(
      String businessId) async {
    final url = '/api/business-operations/verifications/$businessId/history';
    debugPrint('🛡️ [VERIFICATION REPO Step 9] GET $url');

    try {
      final response = await _dio.get(url);
      final list = _castList(response.data);
      return list
          .map((e) => BusinessVerification.fromJson(_cast(e as Map)))
          .toList();
    } catch (_) {
      return [];
    }
  }

  /// Extra Operations Helpers
  @override
  Future<BusinessVerification?> markPaymentCompleted(String businessId) async {
    final url =
        '/api/business-operations/verifications/$businessId/payment-completed';
    debugPrint('🛡️ [VERIFICATION REPO] PUT $url');

    try {
      final response = await _dio.put(url);
      final data = _cast(response.data);
      if (data.isEmpty) return null;
      return BusinessVerification.fromJson(data);
    } on DioException catch (e) {
      debugPrint(
          '❌ [VERIFICATION REPO] markPaymentCompleted Error: ${e.message}');
      return null;
    }
  }

  @override
  Future<Map<String, dynamic>?> getBusinessAccessState(
      String businessId) async {
    final url = '/api/businesses/$businessId/access-state';
    debugPrint('🛡️ [VERIFICATION REPO] GET $url');

    try {
      final response = await _dio.get(
        url,
        options:
            Options(validateStatus: (status) => status != null && status < 500),
      );
      if (response.statusCode == 404) return null;
      return _cast(response.data);
    } catch (e) {
      debugPrint('🛡️ [VERIFICATION REPO] getBusinessAccessState note: $e');
      return null;
    }
  }
}
