import 'package:image_picker/image_picker.dart';
import 'package:locato/core/media/enums/media_type.dart';
import 'package:locato/core/media/models/media_file.dart';
import 'package:locato/core/media/services/media_permission_service.dart';
import 'package:locato/core/media/services/media_validation_service.dart';
import 'package:locato/core/media/services/media_compression_service.dart';
import 'package:locato/core/media/camera/camera_screen.dart';
import 'package:locato/core/media/camera/camera_controller.dart';
import 'package:path/path.dart' as p;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class MediaPickerService {
  static final ImagePicker _picker = ImagePicker();

  /// Picks an image using CameraAwesome on Mobile, or ImagePicker on Web.
  static Future<MediaFile?> pickImageFromCamera(BuildContext context) async {
    if (kIsWeb) {
      return _pickMedia(ImageSource.camera, MediaType.image);
    }
    
    return _pickWithCameraAwesome(context, CameraMode.photo);
  }

  /// Picks a video using CameraAwesome on Mobile, or ImagePicker on Web.
  static Future<MediaFile?> pickVideoFromCamera(BuildContext context) async {
    if (kIsWeb) {
      return _pickMedia(ImageSource.camera, MediaType.video);
    }

    return _pickWithCameraAwesome(context, CameraMode.video);
  }

  static Future<MediaFile?> _pickWithCameraAwesome(BuildContext context, CameraMode mode) async {
    final result = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => CameraScreen(
          initialMode: mode,
          onMediaCaptured: (result) {
            Navigator.of(context).pop(result);
          },
        ),
      ),
    );

    if (result != null) {
      final cameraResult = result as dynamic; // CameraResult
      return MediaFile(
        path: cameraResult.path,
        fileName: cameraResult.name,
        extension: p.extension(cameraResult.path),
        fileSize: cameraResult.size,
        type: cameraResult.type,
      );
    }
    return null;
  }

  static Future<MediaFile?> pickImageFromGallery() async {
    return _pickMedia(ImageSource.gallery, MediaType.image);
  }

  static Future<MediaFile?> pickVideoFromGallery() async {
    return _pickMedia(ImageSource.gallery, MediaType.video);
  }

  static Future<MediaFile?> _pickMedia(ImageSource source, MediaType type) async {
    try {
      // 1. Permission Check (Skip for Web)
      if (!kIsWeb) {
        bool hasPermission = false;
        if (source == ImageSource.camera) {
          hasPermission = await MediaPermissionService.requestCameraPermission();
        } else {
          hasPermission = await MediaPermissionService.requestGalleryPermission(isVideo: type == MediaType.video);
        }

        if (!hasPermission) {
          debugPrint('MediaPickerService: Permission denied');
          return null;
        }
      }

      // 2. Pick File
      XFile? xFile;
      if (type == MediaType.image) {
        xFile = await _picker.pickImage(source: source, imageQuality: 85);
      } else {
        xFile = await _picker.pickVideo(source: source);
      }

      if (xFile == null) return null;

      // 3. Validate
      final int size = await xFile.length();
      MediaValidationService.validate(xFile.path, type, size, fileName: xFile.name);

      String finalPath = xFile.path;
      int finalSize = size;

      // 4. Compress (if image and NOT on web)
      if (type == MediaType.image && !kIsWeb) {
        final compressed = await MediaCompressionService.compressImage(xFile);
        if (compressed != null) {
          finalPath = compressed.path;
          finalSize = await compressed.length();
        }
      }

      // 5. Create MediaFile
      return MediaFile(
        path: finalPath,
        fileName: p.basename(finalPath),
        extension: p.extension(finalPath),
        fileSize: finalSize,
        type: type,
      );
    } catch (e) {
      debugPrint('MediaPickerService Error: $e');
      rethrow;
    }
  }

  static Future<MediaFile?> retrieveLostData() async {
    if (kIsWeb) return null;
    final response = await _picker.retrieveLostData();
    if (response.isEmpty || response.file == null) return null;

    final type = response.type == RetrieveType.video ? MediaType.video : MediaType.image;
    final xFile = response.file!;

    return MediaFile(
      path: xFile.path,
      fileName: p.basename(xFile.path),
      extension: p.extension(xFile.path),
      fileSize: await xFile.length(),
      type: type,
    );
  }
}
