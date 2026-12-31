import 'package:locato/core/media/enums/media_type.dart';
import 'package:path/path.dart' as p;

class MediaValidationException implements Exception {
  final String message;
  MediaValidationException(this.message);
  @override
  String toString() => message;
}

class MediaValidationService {
  static const int maxImageSize = 10 * 1024 * 1024; // 10 MB
  static const int maxVideoSize = 50 * 1024 * 1024; // 50 MB

  static const List<String> allowedImageExtensions = [
    '.jpg',
    '.jpeg',
    '.png',
    '.webp'
  ];
  static const List<String> allowedVideoExtensions = ['.mp4', '.mov', '.webm'];

  static void validate(String path, MediaType type, int fileSize,
      {String? fileName}) {
    final nameToValidate = fileName ?? path;
    final extension = p.extension(nameToValidate).toLowerCase();

    // Validate Extension
    if (type == MediaType.image) {
      if (extension.isNotEmpty && !allowedImageExtensions.contains(extension)) {
        throw MediaValidationException(
            'Unsupported image format: $extension. Allowed: $allowedImageExtensions');
      }
      if (fileSize > maxImageSize) {
        throw MediaValidationException('Image is too large. Max size: 10 MB');
      }
    } else if (type == MediaType.video) {
      if (!allowedVideoExtensions.contains(extension)) {
        throw MediaValidationException(
            'Unsupported video format: $extension. Allowed: $allowedVideoExtensions');
      }
      if (fileSize > maxVideoSize) {
        throw MediaValidationException('Video is too large. Max size: 50 MB');
      }
    }
  }
}
