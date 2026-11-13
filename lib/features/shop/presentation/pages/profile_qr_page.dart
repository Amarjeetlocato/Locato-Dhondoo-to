import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screenshot/screenshot.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:locato/core/api/api_config.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/features/shop/presentation/widgets/verified_badge_avatar.dart';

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

  String get _shopUrl {
    final cleanSlug = (widget.slug != null && widget.slug!.trim().isNotEmpty) ? widget.slug!.trim() : widget.shopId.trim();
    return '$qrBaseUrl/shop/$cleanSlug';
  }

  Future<void> _shareQr() async {
    try {
      final Uint8List? image = await _screenshotController.capture();
      if (image == null) return;

      final shareText = 'Check out ${widget.name} on Dhondoo To: $_shopUrl';

      if (kIsWeb) {
        await Share.shareXFiles(
          [XFile.fromData(image, name: 'locato_QR_${widget.shopId}.png', mimeType: 'image/png')],
          text: shareText,
        );
      } else {
        final directory = await getTemporaryDirectory();
        final file = File('${directory.path}/locato_QR_${widget.shopId}.png');
        await file.writeAsBytes(image);

        await Share.shareXFiles(
          [XFile(file.path)],
          text: shareText,
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error sharing QR code: $e')),
        );
      }
    }
  }

  Future<void> _downloadQr() async {
    try {
      final Uint8List? image = await _screenshotController.capture();
      if (image == null) return;

      if (kIsWeb) {
        await Share.shareXFiles(
          [XFile.fromData(image, name: 'locato_QR_${widget.shopId}.png', mimeType: 'image/png')],
          text: 'QR Code - ${widget.name}',
        );
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.l10n.qrCodeSaved('Downloaded'))),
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

      final dirPath = directory?.path ?? (await getApplicationDocumentsDirectory()).path;
      final fileName = 'locato_QR_${widget.shopId}.png';
      final file = File('$dirPath/$fileName');
      await file.writeAsBytes(image);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.qrCodeSaved(file.path))),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error saving QR code: $e')),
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
        child: SingleChildScrollView(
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
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      VerifiedBadgeAvatar(
                        logoUrl: widget.logoUrl,
                        radius: 32,
                        shopId: widget.shopId,
                        shopName: widget.name,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        widget.name,
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 20),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          QrImageView(
                            data: _shopUrl,
                            version: QrVersions.auto,
                            size: 220.0,
                            gapless: false,
                            errorCorrectionLevel: QrErrorCorrectLevel.H,
                            embeddedImage: const AssetImage('assets/images/app_logo.png'),
                            embeddedImageStyle: const QrEmbeddedImageStyle(
                              size: Size(48, 48),
                            ),
                          ),
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 3),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.12),
                                  blurRadius: 6,
                                  spreadRadius: 1,
                                ),
                              ],
                            ),
                            child: ClipOval(
                              child: Image.asset(
                                'assets/images/app_logo.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        l10n.exploreMore,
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
      ),
    );
  }
}
