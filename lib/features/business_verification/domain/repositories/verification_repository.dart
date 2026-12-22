import 'package:locato/features/business_verification/domain/models/business_application.dart';
import 'package:locato/features/business_verification/domain/models/business_verification.dart';
import 'package:locato/features/business_verification/domain/models/business_document.dart';

/// 📜 Dedicated Business Verification Repository Contract
/// Strictly ordered according to Business Verification Workflow:
/// Step 1: Get Application details by businessId
/// Step 2: Create Verification Process
/// Step 3: Upload Document
/// Step 4: Delete Document
/// Step 5: Check Documents & Document Status
/// Step 6: Check Verification Status
/// Step 7: Upload Verification Video (With GPS Check)
/// Step 8: Re-check Verification Status
/// Step 9: Get Verification History
abstract class VerificationRepository {
  /// 1️⃣ Step 1: GET /api/business-operations/applications/{businessId}
  Future<BusinessApplication?> getApplication(String businessId);

  /// 2️⃣ Step 2: POST /api/business-operations/verifications?businessId={id}&applicationId={id}
  Future<BusinessVerification> createVerification({
    required String businessId,
    required String applicationId,
  });

  /// 3️⃣ Step 3: POST /api/business-operations/documents
  Future<BusinessDocument> uploadDocument({
    required String businessId,
    required String verificationId,
    required String documentType,
    required String documentUrl,
    String? documentName,
    String? documentNumber,
    String? expiryDate,
    String? applicationId,
  });

  /// 4️⃣ Step 4: DELETE /api/business-operations/documents/{documentId}
  Future<void> deleteDocument(String documentId);

  /// 5️⃣ Step 5: GET /api/business-operations/documents/business/{businessId}
  Future<List<BusinessDocument>> getDocuments(String businessId);

  /// 6️⃣ Step 6: GET /api/business-operations/verifications/{businessId}
  Future<BusinessVerification?> getVerification(String businessId);

  /// 7️⃣ Step 7: POST /api/business-operations/verifications/video
  Future<BusinessVerification> submitVerificationVideo({
    required String businessId,
    required String applicationId,
    required String videoUrl,
    required String videoPublicId,
    double? latitude,
    double? longitude,
  });

  /// 8️⃣ Step 8: GET /api/business-operations/verifications/{businessId} (Verification Status recheck)
  Future<BusinessVerification?> getVerificationStatus(String businessId);

  /// 9️⃣ Step 9: GET /api/business-operations/verifications/{businessId}/history
  Future<List<BusinessVerification>> getVerificationHistory(String businessId);

  /// Extra Operations Helpers
  Future<BusinessVerification?> markPaymentCompleted(String businessId);

  Future<Map<String, dynamic>?> getBusinessAccessState(String businessId);
}
