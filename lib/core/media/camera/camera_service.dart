import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/media/enums/media_type.dart';
import 'camera_result.dart';

final cameraServiceProvider = Provider<CameraService>((ref) => CameraService());

class CameraService {
  Future<CameraResult> processCapturedMedia(String path, MediaType type,
      {Duration? duration}) async {
    if (kIsWeb) {
      return CameraResult(
        path: path,
        name: path.split('/').last,
        type: type,
        size: 0,
        captureTime: DateTime.now(),
        duration: duration,
      );
    }

    final stats = await File(path).stat();
    final name = path.split('/').last;

    debugPrint('🎬 Media Captured: $name ($type)');
    debugPrint('   - Path: $path');
    debugPrint('   - Size: ${stats.size} bytes');

    return CameraResult(
      path: path,
      name: name,
      type: type,
      size: stats.size,
      captureTime: DateTime.now(),
      duration: duration,
    );
  }

  void logEvent(String event, {Map<String, dynamic>? data}) {
    final timestamp = DateTime.now().toIso8601String();
    debugPrint(
        '📸 [CAMERA_LOG] $timestamp: $event ${data != null ? data.toString() : ''}');
  }

  void logError(String message, dynamic error, StackTrace stackTrace) {
    debugPrint('❌ [CAMERA_ERROR] $message');
    debugPrint('   Error: $error');
    debugPrint('   StackTrace: $stackTrace');
  }
}
