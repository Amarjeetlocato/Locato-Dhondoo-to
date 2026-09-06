import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screenshot/screenshot.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:locato/core/api/api_config.dart';
import 'package:locato/features/shop/presentation/widgets/discovery_components.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import '../../../../core/widgets/common_circle_avatar.dart';

class ProfileQrPage extends StatefulWidget {
  final String name;
  final String shopId;
  final String? slug;
  final String? logoUrl;

  const ProfileQrPage({
    super.key,
    required this.name,
    required this.shopId,
    this.slug,
    this.logoUrl,
  });

  @override
  State<ProfileQrPage> createState() => _ProfileQrPageState();
}

class _ProfileQrPageState extends State<ProfileQrPage> {
  final ScreenshotController _screenshotController = ScreenshotController();

  String get _shopUrl => '$qrBaseUrl/s/${widget.slug ?? widget.shopId}';

  Future<void> _shareQr() async {
    final Uint8List? image = await _screenshotController.capture();
    if (image != null) {
      final directory = await getTemporaryDirectory();
      final imagePath = await File('${directory.path}/qr_code.png').create();
      await imagePath.writeAsBytes(image);
      
      await Share.shareXFiles(
        [XFile(imagePath.path)],
        text: context.l10n.shareProductText(widget.name, '0'), // Reusing shareProductText or similar
      );
    }
  }

  Future<void> _downloadQr() async {
    final Uint8List? image = await _screenshotController.capture();
    if (image != null) {
      final directory = await getExternalStorageDirectory() ?? await getApplicationDocumentsDirectory();
      final fileName = 'locato_QR_${widget.shopId}.png';
      final file = File('${directory.path}/$fileName');
      await file.writeAsBytes(image);
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.qrCodeSaved(file.path))),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(l10n.myShopQr, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Screenshot(
              controller: _screenshotController,
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.grey[200]!),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CommonCircleAvatar(widget.logoUrl, radius: 30),
                    const SizedBox(height: 12),
                    Text(
                      widget.name,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 20),
                    QrImageView(
                      data: _shopUrl,
                      version: QrVersions.auto,
                      size: 200.0,
                      gapless: false,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      l10n.exploreMore, // Or add a more specific key if needed
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _downloadQr,
                      icon: const Icon(Icons.download),
                      label: Text(l10n.download),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey[100],
                        foregroundColor: Colors.black,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _shareQr,
                      icon: const Icon(Icons.share),
                      label: Text(l10n.share),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
