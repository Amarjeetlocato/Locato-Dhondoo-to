import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/media/models/media_file.dart';
import 'package:locato/core/media/widgets/media_source_bottom_sheet.dart';
import 'package:locato/core/services/media_service.dart';
import 'package:locato/features/business_verification/data/repositories/verification_repository_impl.dart';
export 'package:locato/features/business_verification/data/repositories/verification_repository_impl.dart';
import 'package:locato/features/business_verification/domain/models/business_application.dart';
import 'package:locato/features/business_verification/domain/models/business_verification.dart';
import 'package:locato/features/business_verification/domain/models/business_document.dart';

class BusinessVerificationDashboardState {
  final bool isLoading;
  final bool isUploadingDocument;
  final bool isUploadingVideo;
  final bool isSubmittingVideo;
  final double uploadProgress;
  final BusinessApplication? application;
  final BusinessVerification? verification;
  final List<BusinessDocument> documents;
  final List<BusinessVerification> history;
  final String? errorMessage;
  final String? successMessage;
  final String? cachedVideoUrl;
  final String? cachedVideoPublicId;

  const BusinessVerificationDashboardState({
    this.isLoading = false,
    this.isUploadingDocument = false,
    this.isUploadingVideo = false,
    this.isSubmittingVideo = false,
    this.uploadProgress = 0.0,
    this.application,
    this.verification,
    this.documents = const [],
    this.history = const [],
    this.errorMessage,
    this.successMessage,
    this.cachedVideoUrl,
    this.cachedVideoPublicId,
  });

  BusinessVerificationDashboardState copyWith({
    bool? isLoading,
    bool? isUploadingDocument,
    bool? isUploadingVideo,
    bool? isSubmittingVideo,
    double? uploadProgress,
    BusinessApplication? application,
    BusinessVerification? verification,
    List<BusinessDocument>? documents,
    List<BusinessVerification>? history,
    String? errorMessage,
    String? successMessage,
    String? cachedVideoUrl,
    String? cachedVideoPublicId,
  }) {
    return BusinessVerificationDashboardState(
      isLoading: isLoading ?? this.isLoading,
      isUploadingDocument: isUploadingDocument ?? this.isUploadingDocument,
      isUploadingVideo: isUploadingVideo ?? this.isUploadingVideo,
      isSubmittingVideo: isSubmittingVideo ?? this.isSubmittingVideo,
      uploadProgress: uploadProgress ?? this.uploadProgress,
      application: application ?? this.application,
      verification: verification ?? this.verification,
      documents: documents ?? this.documents,
      history: history ?? this.history,
      errorMessage: errorMessage ?? this.errorMessage,
      successMessage: successMessage ?? this.successMessage,
      cachedVideoUrl: cachedVideoUrl ?? this.cachedVideoUrl,
      cachedVideoPublicId: cachedVideoPublicId ?? this.cachedVideoPublicId,
    );
  }
}

final verificationDashboardControllerProvider = NotifierProvider.family<
    VerificationDashboardController,
    BusinessVerificationDashboardState,
    String>(
  (arg) => VerificationDashboardController(arg),
);

class VerificationDashboardController
    extends Notifier<BusinessVerificationDashboardState> {
  final String businessId;

  VerificationDashboardController(this.businessId);

  @override
  BusinessVerificationDashboardState build() {
    return const BusinessVerificationDashboardState();
  }

  Future<void> loadOrInitDashboard({
    required String businessId,
    String? applicationId,
  }) async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      final repo = ref.read(verificationRepositoryProvider);

      // 1️⃣ Step 1: GET /api/business-operations/applications/{businessId}
      BusinessApplication? application = await repo.getApplication(businessId);
      final resolvedAppId = (application?.applicationId != null &&
              application!.applicationId.isNotEmpty)
          ? application.applicationId
          : (applicationId != null && applicationId.isNotEmpty
              ? applicationId
              : null);

      if (resolvedAppId == null) {
        state = state.copyWith(
          isLoading: false,
          errorMessage: 'No valid business application found for this shop.',
        );
        return;
      }

      // 2️⃣ Step 2: GET /api/business-operations/verifications/{businessId} (Check if verification exists)
      BusinessVerification? verification =
          await repo.getVerification(businessId);

      // 3️⃣ Step 3: GET /api/business-operations/documents/business/{businessId} (Check documentStatus if verification or application exists)
      List<BusinessDocument> docs = [];
      if (verification != null || application != null) {
        docs = await repo.getDocuments(businessId);
      }

      // 4️⃣ Step 4: GET /verifications/{id}/history
      final history = await repo.getVerificationHistory(businessId);

      state = state.copyWith(
        isLoading: false,
        application: application,
        verification: verification,
        documents: docs,
        history: history,
        errorMessage: null,
      );
    } catch (e) {
      debugPrint('❌ [VERIFICATION CTRL] Error loading dashboard: $e');
      state = state.copyWith(
        isLoading: false,
        errorMessage: getDioError(e),
      );
    }
  }

  /// 3️⃣ Step 3: Upload Document
  Future<void> uploadDocument({
    required String businessId,
    required String applicationId,
    required String documentType,
    String? documentName,
    String? documentNumber,
    String? expiryDate,
  }) async {
    if (state.isUploadingDocument) return;

    state = state.copyWith(
      isUploadingDocument: true,
      uploadProgress: 0.1,
      errorMessage: null,
      successMessage: null,
    );

    try {
      final mediaService = ref.read(mediaServiceProvider);

      // Pick file / image for document
      final uploaded = await mediaService.uploadMedia(
        folder: 'document',
      );

      if (uploaded == null || uploaded.url.isEmpty) {
        state = state.copyWith(isUploadingDocument: false);
        return;
      }

      state = state.copyWith(uploadProgress: 0.7);

      final repo = ref.read(verificationRepositoryProvider);
      final verificationId =
          state.verification?.verificationId ?? 'VERIFICATION_$businessId';

      await repo.uploadDocument(
        businessId: businessId,
        verificationId: verificationId,
        applicationId: applicationId,
        documentType: documentType,
        documentUrl: uploaded.url,
        documentName: documentName ?? documentType.replaceAll('_', ' '),
        documentNumber: documentNumber,
        expiryDate: expiryDate,
      );

      // Step 5: Refresh documents list & verification status
      final docs = await repo.getDocuments(businessId);
      final updatedVerif = await repo.getVerificationStatus(businessId);

      state = state.copyWith(
        isUploadingDocument: false,
        uploadProgress: 1.0,
        documents: docs,
        verification: updatedVerif ?? state.verification,
        successMessage:
            'Document uploaded successfully! Waiting for admin document approval.',
        errorMessage: null,
      );
    } catch (e) {
      debugPrint('❌ [VERIFICATION CTRL] Upload document error: $e');
      state = state.copyWith(
        isUploadingDocument: false,
        errorMessage: 'Document upload failed: ${getDioError(e)}',
      );
    }
  }

  /// 4️⃣ Step 4: Delete Document
  Future<void> deleteDocument({
    required String documentId,
    required String businessId,
  }) async {
    state = state.copyWith(
        isUploadingDocument: true, errorMessage: null, successMessage: null);

    try {
      final repo = ref.read(verificationRepositoryProvider);
      await repo.deleteDocument(documentId);

      // Step 5: Refresh documents list
      final docs = await repo.getDocuments(businessId);

      state = state.copyWith(
        isUploadingDocument: false,
        documents: docs,
        errorMessage: null,
      );
    } catch (e) {
      debugPrint('❌ [VERIFICATION CTRL] Delete document error: $e');
      state = state.copyWith(
        isUploadingDocument: false,
        errorMessage: 'Failed to delete document: ${getDioError(e)}',
      );
    }
  }

  /// 7️⃣ Step 7: Upload Verification Video (With GPS Check)
  Future<void> uploadAndSubmitVideo({
    required String businessId,
    required String applicationId,
    BuildContext? context,
  }) async {
    if (state.isUploadingVideo || state.isSubmittingVideo) return;

    final repo = ref.read(verificationRepositoryProvider);
    final mediaService = ref.read(mediaServiceProvider);

    String? videoUrl = state.cachedVideoUrl;
    String? videoPublicId = state.cachedVideoPublicId;

    double? liveLat;
    double? liveLng;

    try {
      // 1. Get Live GPS Coordinates
      try {
        LocationPermission permission = await Geolocator.checkPermission();
        if (permission == LocationPermission.denied) {
          permission = await Geolocator.requestPermission();
        }
        if (permission == LocationPermission.whileInUse ||
            permission == LocationPermission.always) {
          final position = await Geolocator.getCurrentPosition(
            locationSettings: const LocationSettings(
              accuracy: LocationAccuracy.high,
              timeLimit: Duration(seconds: 10),
            ),
          );
          liveLat = position.latitude;
          liveLng = position.longitude;
          debugPrint(
              '📍 [LIVE GPS] Verification Video recording coordinates: lat=$liveLat, lng=$liveLng');
        }
      } catch (locErr) {
        debugPrint('⚠️ [LIVE GPS] Could not fetch GPS position: $locErr');
      }

      // 2. Select / Record Video for Verification (Supports Web, Desktop & Mobile)
      if (videoUrl == null || videoUrl.isEmpty) {
        state = state.copyWith(
          isUploadingVideo: true,
          uploadProgress: 0.1,
          errorMessage: null,
          successMessage: null,
        );

        final isDesktopOrWeb = kIsWeb ||
            defaultTargetPlatform == TargetPlatform.windows ||
            defaultTargetPlatform == TargetPlatform.macOS ||
            defaultTargetPlatform == TargetPlatform.linux;

        CloudinaryResponse? uploadedVideo;

        if (context != null && context.mounted) {
          final MediaFile? media =
              await MediaSourceBottomSheet.show(context, allowVideo: true);
          if (media != null) {
            uploadedVideo = await mediaService.uploadXFile(
              XFile(media.path),
              folder: 'verification_video',
            );
          }
        } else {
          uploadedVideo = await mediaService.uploadMedia(
            folder: 'verification_video',
            isVideo: true,
            source: isDesktopOrWeb ? ImageSource.gallery : ImageSource.camera,
            context: (context != null && context.mounted) ? context : null,
          );
        }

        if (uploadedVideo == null || uploadedVideo.url.isEmpty) {
          state = state.copyWith(isUploadingVideo: false);
          return;
        }

        videoUrl = uploadedVideo.url;
        videoPublicId = uploadedVideo.publicId;

        state = state.copyWith(
          isUploadingVideo: false,
          cachedVideoUrl: videoUrl,
          cachedVideoPublicId: videoPublicId,
          uploadProgress: 0.6,
        );
      }

      // 3. Submit video and live location coordinates to backend (Step 7)
      state = state.copyWith(isSubmittingVideo: true, uploadProgress: 0.8);

      final updatedVerification = await repo.submitVerificationVideo(
        businessId: businessId,
        applicationId: applicationId,
        videoUrl: videoUrl,
        videoPublicId: videoPublicId ?? '',
        latitude: liveLat ?? 0.0,
        longitude: liveLng ?? 0.0,
      );

      // Step 8 & 9: Refresh verification status & history
      final history = await repo.getVerificationHistory(businessId);

      state = state.copyWith(
        isSubmittingVideo: false,
        uploadProgress: 1.0,
        verification: updatedVerification,
        history: history,
        cachedVideoUrl: null,
        cachedVideoPublicId: null,
        successMessage:
            'Verification video uploaded successfully! Under admin review.',
        errorMessage: null,
      );
    } catch (e) {
      debugPrint('❌ [VERIFICATION CTRL] Submit video error: $e');
      state = state.copyWith(
        isUploadingVideo: false,
        isSubmittingVideo: false,
        errorMessage: 'Video submission failed: ${getDioError(e)}',
      );
    }
  }

  void resetError() {
    state = state.copyWith(errorMessage: null);
  }

  void resetSuccess() {
    state = state.copyWith(successMessage: null);
  }
}
