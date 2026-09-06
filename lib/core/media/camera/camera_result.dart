import 'package:locato/core/media/enums/media_type.dart';

class CameraResult {
  final String path;
  final String name;
  final MediaType type;
  final int size;
  final int? width;
  final int? height;
  final DateTime captureTime;
  final Duration? duration;

  CameraResult({
    required this.path,
    required this.name,
    required this.type,
    required this.size,
    this.width,
    this.height,
    required this.captureTime,
    this.duration,
  });

  @override
  String toString() {
    return 'CameraResult(path: $path, name: $name, type: $type, size: $size, width: $width, height: $height, captureTime: $captureTime, duration: $duration)';
  }
}
