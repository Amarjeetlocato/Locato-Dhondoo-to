import 'package:image_picker/image_picker.dart';
import 'package:image_picker_android/image_picker_android.dart';
import 'package:image_picker_platform_interface/image_picker_platform_interface.dart';
import 'package:locato/core/media/enums/media_type.dart';
import 'package:locato/core/media/models/media_file.dart';
import 'package:locato/core/media/services/media_permission_service.dart';
import 'package:locato/core/media/services/media_validation_service.dart';
import 'package:locato/core/media/services/media_compression_service.dart';
import 'package:locato/core/media/camera/camera_screen.dart';
import 'package:locato/core/media/camera/camera_controller.dart';
import 'package:locato/core/media/camera/camera_result.dart';
import 'package:path/path.dart' as p;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class MediaPickerService {
  static final ImagePicker _picker = ImagePicker();

  /// Configures platform options for [ImagePicker].
  /// On Android, disables the system PhotoPicker contract (`MediaStore.ACTION_PICK_IMAGES`)
  /// by setting [usePhotoPicker] to false to bypass `PhotoPickerLocalSearchManager`
  /// "IllegalStateException: Service not connected" error on Android 13/14+ devices/emulators.
  static void configure() {
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      try {
        final ImagePickerPlatform pickerImplementation =
            ImagePickerPlatform.instance;
        if (pickerImplementation is ImagePickerAndroid) {
          pickerImplementation.useAndroidPhotoPicker = false;
        }
      } catch (e) {
        debugPrint(
            'MediaPickerService: Failed to configure ImagePickerAndroid: $e');
      }
    }
  }

  /// Picks an image using CamerAwesome (Android/iOS) or In-App Web Camera Viewfinder (Web/PWA).
  static Future<MediaFile?> pickImageFromCamera(BuildContext context) async {
    if (!kIsWeb) {
      final hasPermission =
          await MediaPermissionService.requestCameraPermission();
      if (!hasPermission) {
        debugPrint('MediaPickerService: Camera permission denied');
        return null;
      }
    }

    if (!context.mounted) return null;

    MediaFile? capturedMedia;
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => CameraScreen(
          initialMode: CameraMode.photo,
          onMediaCaptured: (CameraResult result) async {
            Navigator.of(ctx).pop();
            capturedMedia = MediaFile(
              path: result.path,
              fileName: result.name,
              extension: p.extension(
                  result.name.isNotEmpty ? result.name : result.path),
              fileSize: result.size,
              type: MediaType.image,
              duration: result.duration,
            );
          },
        ),
      ),
    );

    if (capturedMedia != null) {
      try {
        final xFile = XFile(capturedMedia!.path);
        final int size = capturedMedia!.fileSize > 0
            ? capturedMedia!.fileSize
            : await xFile.length();
        MediaValidationService.validate(xFile.path, MediaType.image, size,
            fileName: xFile.name);

        String finalPath = xFile.path;
        int finalSize = size;

        if (!kIsWeb) {
          final compressed = await MediaCompressionService.compressImage(xFile);
          if (compressed != null) {
            finalPath = compressed.path;
            finalSize = await compressed.length();
          }
        }

        capturedMedia = MediaFile(
          path: finalPath,
          fileName: p.basename(finalPath),
          extension: p.extension(finalPath),
          fileSize: finalSize,
          type: MediaType.image,
          duration: capturedMedia!.duration,
        );
      } catch (e) {
        debugPrint('MediaPickerService camera image processing error: $e');
      }
    }

    return capturedMedia;
  }

  /// Picks a video using CamerAwesome (Android/iOS) or In-App Web Video Recorder (Web/PWA).
  static Future<MediaFile?> pickVideoFromCamera(BuildContext context) async {
    if (!kIsWeb) {
      final hasPermission =
          await MediaPermissionService.requestCameraPermission();
      if (!hasPermission) {
        debugPrint('MediaPickerService: Camera permission denied');
        return null;
      }
    }

    if (!context.mounted) return null;

    MediaFile? capturedMedia;
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => CameraScreen(
          initialMode: CameraMode.video,
          onMediaCaptured: (CameraResult result) async {
            Navigator.of(ctx).pop();
            capturedMedia = MediaFile(
              path: result.path,
              fileName: result.name,
              extension: p.extension(
                  result.name.isNotEmpty ? result.name : result.path),
              fileSize: result.size,
              type: MediaType.video,
              duration: result.duration,
            );
          },
        ),
      ),
    );

    if (capturedMedia != null) {
      try {
        final xFile = XFile(capturedMedia!.path);
        final int size = capturedMedia!.fileSize > 0
            ? capturedMedia!.fileSize
            : await xFile.length();
        MediaValidationService.validate(xFile.path, MediaType.video, size,
            fileName: xFile.name);
      } catch (e) {
        debugPrint('MediaPickerService camera video validation error: $e');
      }
    }

    return capturedMedia;
  }

  static Future<MediaFile?> pickImageFromGallery() async {
    return _pickMedia(ImageSource.gallery, MediaType.image);
  }

  static Future<MediaFile?> pickVideoFromGallery() async {
    return _pickMedia(ImageSource.gallery, MediaType.video);
  }

  static Future<MediaFile?> _pickMedia(
      ImageSource source, MediaType type) async {
    try {
      // 1. Permission Check (Skip for Web)
      if (!kIsWeb) {
        bool hasPermission = false;
        if (source == ImageSource.camera) {
          hasPermission =
              await MediaPermissionService.requestCameraPermission();
        } else {
          hasPermission = await MediaPermissionService.requestGalleryPermission(
              isVideo: type == MediaType.video);
        }

        if (!hasPermission) {
          debugPrint('MediaPickerService: Permission denied');
          return null;
        }
      }

      // 2. Pick File using hardware-accelerated downsampled buffer
      XFile? xFile;
      if (type == MediaType.image) {
        xFile = await _picker.pickImage(
          source: source,
          imageQuality: 85,
          maxWidth: 1920,
          maxHeight: 1920,
        );
      } else {
        xFile = await _picker.pickVideo(
          source: source,
          maxDuration: const Duration(minutes: 3),
        );
      }

      if (xFile == null) return null;

      // 3. Validate
      final int size = await xFile.length();
      MediaValidationService.validate(xFile.path, type, size,
          fileName: xFile.name);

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

    final type =
        response.type == RetrieveType.video ? MediaType.video : MediaType.image;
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
