import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:flutter/foundation.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';

class MediaCompressionService {
  static Future<XFile?> compressImage(XFile file) async {
    if (kIsWeb)
      return file; // Compression usually handled by browser or skipped
    try {
      final String dir = (await getTemporaryDirectory()).path;
      final String targetPath = p.join(
          dir, "${DateTime.now().millisecondsSinceEpoch}_compressed.jpg");

      final XFile? compressedFile =
          await FlutterImageCompress.compressAndGetFile(
        file.path,
        targetPath,
        quality: 75,
        minWidth: 1080,
      );

      if (compressedFile == null) return null;
      debugPrint('MediaCompressionService: Image compressed');
      return compressedFile;
    } catch (e) {
      debugPrint('MediaCompressionService: Compression error: $e');
      return null;
    }
  }
}
