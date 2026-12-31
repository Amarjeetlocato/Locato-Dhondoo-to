import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:video_compress/video_compress.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:locato/core/config/environment_config.dart';
import 'package:locato/core/router/app_router.dart';
import 'package:locato/core/media/services/media_picker_service.dart';

class CloudinaryResponse {
  final String url;
  final String publicId;
  final String provider; // 'cloudflare' or 'cloudinary'

  CloudinaryResponse({
    required this.url,
    required this.publicId,
    this.provider = 'cloudflare',
  });
}

typedef MediaUploadResponse = CloudinaryResponse;

class MediaService {
  final ImagePicker _picker = ImagePicker();
  final Dio _dio = Dio();

  // Cloudinary fallback credentials
  final String _cloudName = 'djgic5a4h';
  final String _uploadPreset = 'ml_default';

  /// Normalizes folder names to exact Cloudflare R2 bucket folder names:
  /// 'Banner', 'Document', 'Logo', 'Product', 'QR Code', 'Reel', 'Service', 'Verification_Video'
  static String normalizeFolder(String folder) {
    final f = folder.toLowerCase().trim();
    switch (f) {
      case 'banners':
      case 'banner':
        return 'Banner';
      case 'logos':
      case 'logo':
        return 'Logo';
      case 'products':
      case 'product':
        return 'Product';
      case 'services':
      case 'service':
        return 'Service';
      case 'reels':
      case 'reel':
        return 'Reel';
      case 'qr':
      case 'qrs':
      case 'qr code':
      case 'qr_code':
      case 'payment_qr':
        return 'QR Code';
      case 'document':
      case 'documents':
      case 'business_documents':
      case 'doc':
        return 'Document';
      case 'verification_video':
      case 'verification_videos':
      case 'verification':
      case 'verfication_video':
      case 'verfication_videos':
        return 'Verification_Video';
      default:
        const validFolders = [
          'Banner',
          'Document',
          'Logo',
          'Product',
          'QR Code',
          'Reel',
          'Service',
          'Verification_Video',
        ];
        for (final v in validFolders) {
          if (v.toLowerCase() == f) return v;
        }
        return 'Product';
    }
  }

  /// Picks and uploads media to Cloudflare R2 (with Cloudinary fallback)
  Future<CloudinaryResponse?> uploadMedia({
    required String folder,
    bool isVideo = false,
    bool isAudio = false,
    ImageSource source = ImageSource.gallery,
    BuildContext? context,
    CropStyle? cropStyle,
    CropAspectRatio? aspectRatio,
  }) async {
    try {
      XFile? pickedXFile;

      if (isAudio) {
        final result = await FilePicker.pickFiles(
          type: FileType.audio,
          withData: kIsWeb,
        );

        if (result == null || result.files.isEmpty) return null;
        final platformFile = result.files.first;

        if (kIsWeb) {
          if (platformFile.bytes == null) return null;
          pickedXFile =
              XFile.fromData(platformFile.bytes!, name: platformFile.name);
        } else {
          if (platformFile.path == null) return null;
          pickedXFile = XFile(platformFile.path!, name: platformFile.name);
        }
      } else if (source == ImageSource.camera && !kIsWeb) {
        final effectiveContext = context ?? rootNavigatorKey.currentContext;
        if (effectiveContext != null) {
          final media = isVideo
              ? await MediaPickerService.pickVideoFromCamera(effectiveContext)
              : await MediaPickerService.pickImageFromCamera(effectiveContext);
          if (media == null) return null;
          pickedXFile = XFile(media.path, name: media.fileName);
        } else {
          pickedXFile = isVideo
              ? await _picker.pickVideo(
                  source: source, maxDuration: const Duration(minutes: 1))
              : await _picker.pickImage(
                  source: source,
                  maxWidth: 1280,
                  maxHeight: 1280,
                  imageQuality: 75,
                );
        }
      } else {
        pickedXFile = isVideo
            ? await _picker.pickVideo(
                source: source, maxDuration: const Duration(minutes: 1))
            : await _picker.pickImage(
                source: source,
                maxWidth: 1280,
                maxHeight: 1280,
                imageQuality: 75,
              );
      }

      if (pickedXFile == null) return null;

      // CROP FLOW
      if (!isVideo && !isAudio && cropStyle != null && !kIsWeb) {
        final croppedPath = await cropImage(
          pickedXFile.path,
          cropStyle: cropStyle,
          aspectRatio: aspectRatio,
        );
        if (croppedPath == null) return null; // User cancelled crop
        pickedXFile = XFile(croppedPath, name: pickedXFile.name);
      }

      return await uploadXFile(
        pickedXFile,
        folder: folder,
        isVideo: isVideo,
        isAudio: isAudio,
      );
    } catch (e) {
      rethrow;
    }
  }

  /// Uploads an XFile directly to Cloudflare R2 (via Worker API) with Cloudinary fallback
  Future<CloudinaryResponse?> uploadXFile(
    XFile xFile, {
    required String folder,
    bool isVideo = false,
    bool isAudio = false,
    void Function(double)? onProgress,
  }) async {
    final normalizedFolder = normalizeFolder(folder);
    debugPrint('🚀 [MEDIA_SERVICE] Upload started for: ${xFile.name}');
    debugPrint('🚀 [MEDIA_SERVICE] Path: ${xFile.path}');
    debugPrint(
        '🚀 [MEDIA_SERVICE] Target Folder: $normalizedFolder (raw: $folder)');

    try {
      String fileName = xFile.name;
      List<int>? fileBytes;
      String? localFilePath;

      // VALIDATION & COMPRESSION FLOW
      if (!kIsWeb) {
        debugPrint('🚀 [MEDIA_SERVICE] Processing file for Mobile/Desktop...');
        File? file;
        if (xFile.path.isNotEmpty) {
          final candidate = File(xFile.path);
          if (await candidate.exists()) {
            file = candidate;
          }
        }

        // Materialize in-memory XFile.fromData(...) or non-file URIs to a temp file
        if (file == null) {
          debugPrint(
              '🚀 [MEDIA_SERVICE] Materializing in-memory XFile to temp file...');
          final bytes = await xFile.readAsBytes();
          final tempDir = await getTemporaryDirectory();
          if (!await tempDir.exists()) {
            await tempDir.create(recursive: true);
          }
          final ext = isVideo ? 'mp4' : (isAudio ? 'mp3' : 'png');
          final rawName = fileName.isNotEmpty
              ? p.basename(fileName).replaceAll(RegExp(r'[^a-zA-Z0-9._-]'), '_')
              : 'upload_${DateTime.now().millisecondsSinceEpoch}.$ext';
          final safeFileName =
              p.extension(rawName).isEmpty ? '$rawName.$ext' : rawName;
          final tempFile = File(p.join(
            tempDir.path,
            '${DateTime.now().millisecondsSinceEpoch}_$safeFileName',
          ));
          await tempFile.writeAsBytes(bytes, flush: true);
          file = tempFile;
        }

        if (isVideo) {
          debugPrint('🚀 [MEDIA_SERVICE] Compressing video...');
          file = await _processVideo(file);
        } else if (!isAudio) {
          debugPrint('🚀 [MEDIA_SERVICE] Compressing image...');
          file = await _processImage(file);
        }
        fileName = p.basename(file.path);
        localFilePath = file.path;
        debugPrint('🚀 [MEDIA_SERVICE] Final filename: $fileName');
      } else {
        debugPrint('🚀 [MEDIA_SERVICE] Processing file for Web...');
        // On Web, read bytes directly as File(path) doesn't exist
        fileBytes = await xFile.readAsBytes();
        debugPrint('🚀 [MEDIA_SERVICE] Read ${fileBytes.length} bytes');

        // Fallback filename if empty or blob URL
        if (fileName.isEmpty || fileName.contains('blob:')) {
          final ext = isVideo ? 'mp4' : (isAudio ? 'mp3' : 'jpg');
          fileName = 'upload_${DateTime.now().millisecondsSinceEpoch}.$ext';
          debugPrint('🚀 [MEDIA_SERVICE] Generated filename: $fileName');
        }
      }

      final lowerExt = p.extension(fileName).toLowerCase();
      final mediaMimeType = isVideo
          ? 'video/mp4'
          : (isAudio
              ? 'audio/mpeg'
              : (lowerExt == '.png'
                  ? 'image/png'
                  : (lowerExt == '.webp' ? 'image/webp' : 'image/jpeg')));

      // Helper to generate a fresh MultipartFile
      Future<MultipartFile> createMultipartFile() async {
        if (kIsWeb || fileBytes != null) {
          return MultipartFile.fromBytes(
            fileBytes!,
            filename: fileName,
            contentType: DioMediaType.parse(mediaMimeType),
          );
        } else {
          return await MultipartFile.fromFile(
            localFilePath!,
            filename: fileName,
            contentType: DioMediaType.parse(mediaMimeType),
          );
        }
      }

      // --- 1. ATTEMPT CLOUDFLARE R2 WORKER UPLOAD ---
      final workerBaseUrl =
          EnvironmentConfig.mediaApiUrl.trim().replaceAll(RegExp(r'/+$'), '');
      if (workerBaseUrl.isNotEmpty) {
        try {
          final workerUploadUrl =
              '$workerBaseUrl/upload?folder=$normalizedFolder';
          debugPrint(
              '⚡ [R2_WORKER] Uploading to Cloudflare R2 Worker: $workerUploadUrl');

          final r2Multipart = await createMultipartFile();
          final r2FormData = FormData.fromMap({
            'file': r2Multipart,
          });

          final headers = <String, dynamic>{};
          if (EnvironmentConfig.mediaApiToken.isNotEmpty) {
            headers['Authorization'] =
                'Bearer ${EnvironmentConfig.mediaApiToken}';
          }

          final response = await _dio.post(
            workerUploadUrl,
            data: r2FormData,
            options: Options(
              headers: headers,
              sendTimeout: const Duration(seconds: 90),
              receiveTimeout: const Duration(seconds: 90),
            ),
            onSendProgress: (sent, total) {
              if (onProgress != null && total > 0) {
                final progress = sent / total;
                debugPrint(
                    '⚡ [R2_WORKER] Progress: ${(progress * 100).toStringAsFixed(1)}%');
                onProgress(progress);
              }
            },
          );

          debugPrint('⚡ [R2_WORKER] Response status: ${response.statusCode}');
          if (response.statusCode == 200 && response.data != null) {
            final data = response.data;
            if (data is Map && data['success'] == true && data['url'] != null) {
              final String uploadedUrl = data['url'];
              final String key = data['key'] ?? uploadedUrl;
              debugPrint(
                  '✅ [R2_WORKER] Upload success! Public URL: $uploadedUrl, Key: $key');
              return CloudinaryResponse(
                url: uploadedUrl,
                publicId: key,
                provider: 'cloudflare',
              );
            }
          }
        } catch (r2Error) {
          debugPrint(
              '⚠️ [R2_WORKER] Cloudflare Worker upload failed: $r2Error');
          debugPrint('⚠️ [R2_WORKER] Falling back to Cloudinary...');
        }
      }

      // --- 2. FALLBACK TO CLOUDINARY ---
      debugPrint('☁️ [CLOUDINARY] Uploading to fallback Cloudinary...');
      final String resourceType = (isVideo || isAudio) ? 'video' : 'image';
      final String uploadUrl =
          'https://api.cloudinary.com/v1_1/$_cloudName/$resourceType/upload';

      final fallbackMultipart = await createMultipartFile();
      final formData = FormData.fromMap({
        'file': fallbackMultipart,
        'upload_preset': _uploadPreset,
        'folder': normalizedFolder,
      });

      final response = await _dio.post(
        uploadUrl,
        data: formData,
        onSendProgress: (sent, total) {
          if (onProgress != null && total > 0) {
            final progress = sent / total;
            debugPrint(
                '☁️ [CLOUDINARY] Progress: ${(progress * 100).toStringAsFixed(1)}%');
            onProgress(progress);
          }
        },
      );

      debugPrint('☁️ [CLOUDINARY] Response status: ${response.statusCode}');
      if (response.statusCode == 200) {
        debugPrint(
            '☁️ [CLOUDINARY] Upload success: ${response.data['secure_url']}');
        return CloudinaryResponse(
          url: response.data['secure_url'],
          publicId: response.data['public_id'],
          provider: 'cloudinary',
        );
      }
      debugPrint(
          '☁️ [CLOUDINARY] Upload failed with status ${response.statusCode}');
      return null;
    } catch (e, stack) {
      debugPrint('❌ [MEDIA_SERVICE] ERROR: $e');
      debugPrint('❌ [MEDIA_SERVICE] STACK: $stack');
      rethrow;
    }
  }

  /// Deletes a file from Cloudflare R2 bucket via the Worker API
  Future<bool> deleteMedia(String mediaUrlOrKey) async {
    final workerBaseUrl =
        EnvironmentConfig.mediaApiUrl.trim().replaceAll(RegExp(r'/+$'), '');
    if (workerBaseUrl.isEmpty || mediaUrlOrKey.isEmpty) return false;

    // Clean key if a full URL was passed
    String key = mediaUrlOrKey.trim();
    final cdn = EnvironmentConfig.mediaCdnUrl.replaceAll(RegExp(r'/+$'), '');
    if (key.startsWith(cdn)) {
      key = key.substring(cdn.length);
    } else if (key.startsWith('https://media.dhondooto.com')) {
      key = key.substring('https://media.dhondooto.com'.length);
    } else if (key.startsWith('http://media.dhondooto.com')) {
      key = key.substring('http://media.dhondooto.com'.length);
    }
    key = key.replaceAll(RegExp(r'^/+'), '');

    debugPrint(
        '🗑️ [R2_WORKER] Deleting file from R2. Key: $key (Raw: $mediaUrlOrKey)');
    try {
      final deleteUrl =
          '$workerBaseUrl/delete?key=${Uri.encodeQueryComponent(key)}';
      final headers = <String, dynamic>{};
      if (EnvironmentConfig.mediaApiToken.isNotEmpty) {
        headers['Authorization'] = 'Bearer ${EnvironmentConfig.mediaApiToken}';
      }

      final response = await _dio.delete(
        deleteUrl,
        options: Options(
          headers: headers,
          sendTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
        ),
      );

      debugPrint(
          '🗑️ [R2_WORKER] Delete response status: ${response.statusCode}, data: ${response.data}');
      if (response.statusCode == 200 && response.data != null) {
        final data = response.data;
        final bool success = data is Map && data['success'] == true;
        return success;
      }
      return false;
    } catch (e) {
      debugPrint('❌ [R2_WORKER] Delete error for $key: $e');
      return false;
    }
  }

  /// Legacy support for File based uploads (proxies to uploadXFile)
  Future<CloudinaryResponse?> uploadFile(
    File file, {
    required String folder,
    bool isVideo = false,
    bool isAudio = false,
    String? fileName,
  }) async {
    return uploadXFile(
      XFile(file.path, name: fileName),
      folder: folder,
      isVideo: isVideo,
      isAudio: isAudio,
    );
  }

  /// Generates a thumbnail image file from a video file
  Future<XFile?> getVideoThumbnail(XFile videoFile) async {
    if (kIsWeb) return null; // video_compress doesn't support web
    try {
      final thumbnailFile = await VideoCompress.getFileThumbnail(
        videoFile.path,
        quality: 50,
      );
      return XFile(thumbnailFile.path);
    } catch (e) {
      return null;
    }
  }

  // Specialized Upload Helpers
  Future<CloudinaryResponse?> uploadLogo() => uploadMedia(folder: 'logo');
  Future<CloudinaryResponse?> uploadBanner() => uploadMedia(folder: 'banner');
  Future<CloudinaryResponse?> uploadProductImage() =>
      uploadMedia(folder: 'product');
  Future<CloudinaryResponse?> uploadServiceImage() =>
      uploadMedia(folder: 'service');

  Future<String?> cropImage(
    String path, {
    CropStyle cropStyle = CropStyle.rectangle,
    CropAspectRatio? aspectRatio,
    String title = 'Edit Image',
  }) async {
    final croppedFile = await ImageCropper().cropImage(
      sourcePath: path,
      aspectRatio: aspectRatio,
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: title,
          toolbarColor: const Color(0xFF311B92),
          toolbarWidgetColor: Colors.white,
          activeControlsWidgetColor: const Color(0xFF311B92),
          dimmedLayerColor: Colors.black.withValues(alpha: 0.8),
          cropFrameColor: Colors.white,
          cropGridColor: Colors.white70,
          initAspectRatio: aspectRatio != null
              ? CropAspectRatioPreset.square
              : CropAspectRatioPreset.original,
          lockAspectRatio: aspectRatio != null,
          cropStyle: cropStyle,
          showCropGrid: true,
          hideBottomControls: false,
        ),
        IOSUiSettings(
          title: title,
          cropStyle: cropStyle,
          aspectRatioLockEnabled: aspectRatio != null,
          resetAspectRatioEnabled: false,
        ),
      ],
    );
    return croppedFile?.path;
  }

  Future<File> _processImage(File file) async {
    const int targetMaxFileSize = 2 * 1024 * 1024; // 2 MB
    int fileSize = await file.length();

    if (fileSize > targetMaxFileSize) {
      // Auto compress
      final String dir = (await getTemporaryDirectory()).path;
      final String targetPath = p.join(
          dir, "${DateTime.now().millisecondsSinceEpoch}_compressed.jpg");

      final XFile? compressedFile =
          await FlutterImageCompress.compressAndGetFile(
        file.absolute.path,
        targetPath,
        quality: 80,
        minWidth: 1440,
        minHeight: 1440,
      );

      if (compressedFile != null) {
        file = File(compressedFile.path);
      }
    }
    return file;
  }

  Future<File> _processVideo(File file) async {
    const int maxVideoSize = 50 * 1024 * 1024; // 50 MB
    int fileSize = await file.length();

    if (fileSize > maxVideoSize) {
      // Auto compress
      final MediaInfo? info = await VideoCompress.compressVideo(
        file.path,
        quality: VideoQuality.MediumQuality,
        deleteOrigin: false,
      );

      if (info == null || info.file == null)
        throw Exception("Failed to compress video");

      file = info.file!;
      fileSize = await file.length();

      if (fileSize > maxVideoSize) {
        throw Exception(
            "Video size must be less than 50 MB even after compression.");
      }
    }
    return file;
  }
}

final mediaServiceProvider = Provider<MediaService>((ref) => MediaService());
