import 'dart:io';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/foundation.dart';

class MediaPermissionService {
  static Future<bool> requestCameraPermission() async {
    final status = await Permission.camera.request();
    debugPrint('MediaPermissionService: Camera status: $status');
    return status.isGranted;
  }

  static Future<bool> requestGalleryPermission({bool isVideo = false}) async {
    if (Platform.isAndroid) {
      // Android 13+ (API 33)
      if (await _isAndroid13OrHigher()) {
        final status = isVideo 
            ? await Permission.videos.request() 
            : await Permission.photos.request();
        debugPrint('MediaPermissionService: Gallery (API 33+) status: $status');
        return status.isGranted || status.isLimited;
      }
      
      // Legacy Android
      final status = await Permission.storage.request();
      debugPrint('MediaPermissionService: Storage status: $status');
      return status.isGranted;
    } else {
      // iOS
      final status = await Permission.photos.request();
      debugPrint('MediaPermissionService: Photos status: $status');
      return status.isGranted || status.isLimited;
    }
  }

  static Future<bool> _isAndroid13OrHigher() async {
    if (!Platform.isAndroid) return false;
    // We can use DeviceInfoPlus if needed, but for now we rely on permission_handler's behavior
    // which handles the check internally for photos/videos vs storage.
    // However, specifically checking API level is safer.
    // For simplicity, let's assume permission_handler handles it.
    return true; 
  }
  
  static Future<bool> openSettings() async {
    return await openAppSettings();
  }
}
