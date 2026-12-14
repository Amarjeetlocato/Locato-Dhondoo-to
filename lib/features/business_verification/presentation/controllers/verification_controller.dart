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
import 'package:locato/features/business_verification/domain/models/business_verification.dart';
import 'package:locato/features/business_verification/domain/models/business_document.dart';

class BusinessVerificationDashboardState {
  final bool isLoading;
  final bool isUploadingDocument;
  final bool isUploadingVideo;
  final bool isSubmittingVideo;
  final double uploadProgress;
  final BusinessVerification? verification;
  final List<BusinessDocument> documents;
  final List<BusinessVerification> history;
  final String? errorMessage;
  final String? cachedVideoUrl;
  final String? cachedVideoPublicId;

  const BusinessVerificationDashboardState({
    this.isLoading = false,
    this.isUploadingDocument = false,
    this.isUploadingVideo = false,
    this.isSubmittingVideo = false,
    this.uploadProgress = 0.0,
    this.verification,
    this.documents = const [],
    this.history = const [],
    this.errorMessage,
    this.cachedVideoUrl,
    this.cachedVideoPublicId,
  });

  BusinessVerificationDashboardState copyWith({
    bool? isLoading,
    bool? isUploadingDocument,
    bool? isUploadingVideo,
    bool? isSubmittingVideo,
    double? uploadProgress,
    BusinessVerification? verification,
    List<BusinessDocument>? documents,
    List<BusinessVerification>? history,
    String? errorMessage,
    String? cachedVideoUrl,
    String? cachedVideoPublicId,
  }) {
    return BusinessVerificationDashboardState(
      isLoading: isLoading ?? this.isLoading,
      isUploadingDocument: isUploadingDocument ?? this.isUploadingDocument,
      isUploadingVideo: isUploadingVideo ?? this.isUploadingVideo,
      isSubmittingVideo: isSubmittingVideo ?? this.isSubmittingVideo,
      uploadProgress: uploadProgress ?? this.uploadProgress,
      verification: verification ?? this.verification,
      documents: documents ?? this.documents,
      history: history ?? this.history,
      errorMessage: errorMessage ?? this.errorMessage,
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

      // 1. Try GET verification
      BusinessVerification? verification = await repo.getVerification(businessId);

      // 2. If null, create verification
      if (verification == null) {
        final resolvedAppId = applicationId ?? 'APP_$businessId';
        verification = await repo.createVerification(
          businessId: businessId,
          applicationId: resolvedAppId,
        );
      }

      // 3. GET documents & history
      final docs = await repo.getDocuments(businessId);
      final history = await repo.getVerificationHistory(businessId);

      state = state.copyWith(
        isLoading: false,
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

      // Save document metadata to backend
      final repo = ref.read(verificationRepositoryProvider);
      await repo.uploadDocument(
        businessId: businessId,
        applicationId: applicationId,
        documentType: documentType,
        documentUrl: uploaded.url,
        documentName: documentName ?? documentType.replaceAll('_', ' '),
        documentNumber: documentNumber,
        expiryDate: expiryDate,
      );

      // Refresh documents list
      final docs = await repo.getDocuments(businessId);

      state = state.copyWith(
        isUploadingDocument: false,
        uploadProgress: 1.0,
        documents: docs,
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
        if (permission == LocationPermission.whileInUse || permission == LocationPermission.always) {
          final position = await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.high,
            timeLimit: const Duration(seconds: 10),
          );
          liveLat = position.latitude;
          liveLng = position.longitude;
          debugPrint('📍 [LIVE GPS] Verification Video recording coordinates: lat=$liveLat, lng=$liveLng');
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
        );

        final isDesktopOrWeb = kIsWeb || defaultTargetPlatform == TargetPlatform.windows || defaultTargetPlatform == TargetPlatform.macOS || defaultTargetPlatform == TargetPlatform.linux;

        CloudinaryResponse? uploadedVideo;

        if (context != null && context.mounted) {
          final MediaFile? media = await MediaSourceBottomSheet.show(context, allowVideo: true);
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

      // 3. Submit video and live location coordinates to backend
      state = state.copyWith(isSubmittingVideo: true, uploadProgress: 0.8);

      final updatedVerification = await repo.submitVerificationVideo(
        businessId: businessId,
        applicationId: applicationId,
        videoUrl: videoUrl!,
        videoPublicId: videoPublicId ?? '',
        latitude: liveLat,
        longitude: liveLng,
      );

      state = state.copyWith(
        isSubmittingVideo: false,
        uploadProgress: 1.0,
        verification: updatedVerification,
        cachedVideoUrl: null,
        cachedVideoPublicId: null,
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
}
