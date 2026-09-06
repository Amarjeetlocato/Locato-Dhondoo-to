import 'dart:io';
import 'package:locato/core/media/enums/media_type.dart';

class MediaFile {
  final String path;
  final String fileName;
  final String extension;
  final int fileSize;
  final MediaType type;
  final int? width;
  final int? height;
  final Duration? duration;

  MediaFile({
    required this.path,
    required this.fileName,
    required this.extension,
    required this.fileSize,
    required this.type,
    this.width,
    this.height,
    this.duration,
  });

  File get file => File(path);

  @override
  String toString() {
    return 'MediaFile(path: $path, type: $type, size: $fileSize)';
  }
}
