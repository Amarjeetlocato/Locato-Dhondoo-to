import 'package:locato/features/business_verification/domain/models/business_verification.dart';
import 'package:locato/features/business_verification/domain/models/business_document.dart';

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

  Future<Map<String, dynamic>?> getBusinessAccessState(String businessId);
}
