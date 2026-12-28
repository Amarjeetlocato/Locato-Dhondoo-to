import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';

class DownloadQrHelper {
  static Future<void> download({
    required BuildContext context,
    required ScreenshotController screenshotController,
    required String orderId,
    required String shopName,
  }) async {
    try {
      final Uint8List? image = await screenshotController.capture();
      if (image == null) return;

      if (kIsWeb) {
        await Share.shareXFiles(
          [
            XFile.fromData(
              image,
              name: 'payment_QR_$orderId.png',
              mimeType: 'image/png',
            ),
          ],
          text: 'Payment QR Code - $shopName',
        );
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.l10n.paymentQrDownloadedSuccess)),
          );
        }
        return;
      }

      Directory? directory;
      if (Platform.isAndroid) {
        directory = Directory('/storage/emulated/0/Download');
        if (!await directory.exists()) {
          directory = await getExternalStorageDirectory();
        }
      } else {
        directory = await getApplicationDocumentsDirectory();
      }

      final dirPath =
          directory?.path ?? (await getApplicationDocumentsDirectory()).path;
      final fileName = 'payment_QR_$orderId.png';
      final file = File('$dirPath/$fileName');
      await file.writeAsBytes(image);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.paymentQrSavedPath(file.path))),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.errorSavingQr(e.toString()))),
        );
      }
    }
  }
}
