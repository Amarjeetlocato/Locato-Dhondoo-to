import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:path_provider/path_provider.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';

class ShareQrHelper {
  static Future<void> share({
    required BuildContext context,
    required ScreenshotController screenshotController,
    required String orderId,
    required String shopName,
    required double amount,
  }) async {
    try {
      final Uint8List? image = await screenshotController.capture();
      if (image == null) return;

      final shareText =
          'Payment QR Code for Order #$orderId at $shopName: ₹${amount.toStringAsFixed(2)}';

      if (kIsWeb) {
        await Share.shareXFiles(
          [
            XFile.fromData(
              image,
              name: 'payment_QR_$orderId.png',
              mimeType: 'image/png',
            ),
          ],
          text: shareText,
        );
      } else {
        final directory = await getTemporaryDirectory();
        final file = File('${directory.path}/payment_QR_$orderId.png');
        await file.writeAsBytes(image);

        await Share.shareXFiles(
          [XFile(file.path)],
          text: shareText,
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.errorSharingQr(e.toString()))),
        );
      }
    }
  }
}
