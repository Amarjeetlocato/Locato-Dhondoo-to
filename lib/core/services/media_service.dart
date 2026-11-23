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
import 'package:locato/core/media/services/media_picker_service.dart';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';

class CloudinaryResponse {
  final String url;
  final String publicId;

  CloudinaryResponse({required this.url, required this.publicId});
}

class MediaService {
  final ImagePicker _picker = ImagePicker();
  final Dio _dio = Dio();

  final String _cloudName = 'djgic5a4h';
  final String _uploadPreset = 'ml_default'; 

  /// Picks and uploads media to Cloudinary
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
          pickedXFile = XFile.fromData(platformFile.bytes!, name: platformFile.name);
        } else {
          if (platformFile.path == null) return null;
          pickedXFile = XFile(platformFile.path!, name: platformFile.name);
        }
      } else if (source == ImageSource.camera && !kIsWeb && context != null) {
        // Use CamerAwesome on mobile via MediaPickerService
        final mediaFile = isVideo 
            ? await MediaPickerService.pickVideoFromCamera(context)
            : await MediaPickerService.pickImageFromCamera(context);
        
        if (mediaFile == null) return null;
        pickedXFile = XFile(mediaFile.path, name: mediaFile.fileName);
      } else {
        pickedXFile = isVideo 
            ? await _picker.pickVideo(source: source)
            : await _picker.pickImage(source: source);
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

  /// Uploads an XFile directly to Cloudinary with validation & compression
  Future<CloudinaryResponse?> uploadXFile(
    XFile xFile, {
    required String folder, 
    bool isVideo = false, 
    bool isAudio = false,
    void Function(double)? onProgress,
  }) async {
    debugPrint('☁️ [CLOUDINARY] Upload started for: ${xFile.name}');
    debugPrint('☁️ [CLOUDINARY] Path: ${xFile.path}');
    debugPrint('☁️ [CLOUDINARY] Target Folder: $folder');

    try {
      String fileName = xFile.name;
      dynamic fileToUpload;

      // VALIDATION & COMPRESSION FLOW
      if (!kIsWeb) {
        debugPrint('☁️ [CLOUDINARY] Processing file for Mobile/Desktop...');
        File file = File(xFile.path);
        if (isVideo) {
          debugPrint('☁️ [CLOUDINARY] Compressing video...');
          file = await _processVideo(file);
        } else if (!isAudio) {
          debugPrint('☁️ [CLOUDINARY] Compressing image...');
          file = await _processImage(file);
        }
        fileName = p.basename(file.path);
        debugPrint('☁️ [CLOUDINARY] Final filename: $fileName');
        fileToUpload = await MultipartFile.fromFile(file.path, filename: fileName);
      } else {
        debugPrint('☁️ [CLOUDINARY] Processing file for Web...');
        // On Web, read bytes directly as File(path) doesn't exist
        final bytes = await xFile.readAsBytes();
        debugPrint('☁️ [CLOUDINARY] Read ${bytes.length} bytes');
        
        // Fallback filename if empty or blob URL
        if (fileName.isEmpty || fileName.contains('blob:')) {
          final ext = isVideo ? 'mp4' : (isAudio ? 'mp3' : 'jpg');
          fileName = 'upload_${DateTime.now().millisecondsSinceEpoch}.$ext';
          debugPrint('☁️ [CLOUDINARY] Generated filename: $fileName');
        }

        fileToUpload = MultipartFile.fromBytes(
          bytes, 
          filename: fileName,
          contentType: DioMediaType.parse(isVideo ? 'video/mp4' : (isAudio ? 'audio/mpeg' : 'image/jpeg')),
        );
      }

      final String resourceType = (isVideo || isAudio) ? 'video' : 'image';
      final String uploadUrl = 'https://api.cloudinary.com/v1_1/$_cloudName/$resourceType/upload';
      debugPrint('☁️ [CLOUDINARY] Target URL: $uploadUrl');

      final formData = FormData.fromMap({
        'file': fileToUpload,
        'upload_preset': _uploadPreset,
        'folder': folder,
      });

      debugPrint('☁️ [CLOUDINARY] Sending request...');
      final response = await _dio.post(
        uploadUrl,
        data: formData,
        onSendProgress: (sent, total) {
          if (onProgress != null && total > 0) {
            final progress = sent / total;
            debugPrint('☁️ [CLOUDINARY] Progress: ${(progress * 100).toStringAsFixed(1)}%');
            onProgress(progress);
          }
        },
      );

      debugPrint('☁️ [CLOUDINARY] Response status: ${response.statusCode}');
      if (response.statusCode == 200) {
        debugPrint('☁️ [CLOUDINARY] Upload success: ${response.data['secure_url']}');
        return CloudinaryResponse(
          url: response.data['secure_url'],
          publicId: response.data['public_id'],
        );
      }
      debugPrint('☁️ [CLOUDINARY] Upload failed with status ${response.statusCode}');
      return null;
    } catch (e, stack) {
      debugPrint('❌ [CLOUDINARY] ERROR: $e');
      debugPrint('❌ [CLOUDINARY] STACK: $stack');
      rethrow;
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
  Future<CloudinaryResponse?> uploadLogo() => uploadMedia(folder: 'logos');
  Future<CloudinaryResponse?> uploadBanner() => uploadMedia(folder: 'banners');
  Future<CloudinaryResponse?> uploadProductImage() => uploadMedia(folder: 'products');
  Future<CloudinaryResponse?> uploadServiceImage() => uploadMedia(folder: 'services');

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
          initAspectRatio: aspectRatio != null ? CropAspectRatioPreset.square : CropAspectRatioPreset.original,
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
    const int maxImageSize = 10 * 1024 * 1024; // 10 MB
    int fileSize = await file.length();

    if (fileSize > maxImageSize) {
      // Auto compress
      final String dir = (await getTemporaryDirectory()).path;
      final String targetPath = p.join(dir, "${DateTime.now().millisecondsSinceEpoch}_compressed.jpg");
      
      final XFile? compressedFile = await FlutterImageCompress.compressAndGetFile(
        file.absolute.path,
        targetPath,
        quality: 75,
        minWidth: 1080, // WhatsApp/Instagram style resize
      );

      if (compressedFile == null) throw Exception("Failed to compress image");
      
      file = File(compressedFile.path);
      fileSize = await file.length();

      if (fileSize > maxImageSize) {
        throw Exception("Image size must be less than 10 MB even after compression.");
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

      if (info == null || info.file == null) throw Exception("Failed to compress video");
      
      file = info.file!;
      fileSize = await file.length();

      if (fileSize > maxVideoSize) {
        throw Exception("Video size must be less than 50 MB even after compression.");
      }
    }
    return file;
  }
}

final mediaServiceProvider = Provider<MediaService>((ref) => MediaService());
