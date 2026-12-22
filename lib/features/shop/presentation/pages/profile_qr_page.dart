import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:screenshot/screenshot.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:locato/core/api/api_config.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/theme/app_theme.dart';
import 'package:locato/features/shop/presentation/widgets/animated_qr_scanner_box.dart';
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
    final cleanSlug = (widget.slug != null && widget.slug!.trim().isNotEmpty)
        ? widget.slug!.trim()
        : widget.shopId.trim();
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
          SnackBar(content: Text(context.l10n.errorSharingQr(e.toString()))),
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
          SnackBar(content: Text(context.l10n.errorSavingQr(e.toString()))),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cleanSlug = (widget.slug != null &&
            widget.slug!.trim().isNotEmpty &&
            !widget.slug!.trim().toUpperCase().startsWith('BUSINESS_') &&
            !widget.slug!.trim().toUpperCase().startsWith('USER_'))
        ? widget.slug!.trim()
        : null;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FB),
      appBar: AppBar(
        title: Text(
          l10n.myShopQr,
          style: const TextStyle(color: AppTheme.textPrimaryColor, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: AppTheme.textPrimaryColor),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Screenshot(
                controller: _screenshotController,
                child: Container(
                  width: 320,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: AppTheme.primaryColor.withValues(alpha: 0.14),
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.primaryColor.withValues(alpha: 0.14),
                        blurRadius: 24,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // YONO SBI-style fintech gradient header
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.fromLTRB(20, 22, 20, 18),
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color(0xFF1A237E),
                              Color(0xFF4A148C),
                              Color(0xFF0288D1),
                            ],
                          ),
                        ),
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white.withValues(alpha: 0.75), width: 2),
                              ),
                              child: VerifiedBadgeAvatar(
                                logoUrl: widget.logoUrl,
                                radius: 30,
                                shopId: widget.shopId,
                                shopName: widget.name,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              widget.name,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 0.2,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            if (cleanSlug != null) ...[
                              const SizedBox(height: 4),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.16),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  '@$cleanSlug',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),

                      // Animated QR Code Stage
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 22, 20, 16),
                        child: Column(
                          children: [
                            AnimatedQrScannerBox(
                              data: _shopUrl,
                              size: 210.0,
                              compact: false,
                              showCenterLogo: true,
                            ),
                            const SizedBox(height: 14),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE8EAF6),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.qr_code_scanner_rounded, size: 14, color: AppTheme.primaryColor),
                                  const SizedBox(width: 6),
                                  Text(
                                    l10n.exploreMore,
                                    style: const TextStyle(
                                      color: AppTheme.primaryColor,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Subtle Footer Strip
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          border: Border(top: BorderSide(color: Colors.grey.shade200)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset('assets/images/app_logo.png', width: 16, height: 16),
                            const SizedBox(width: 6),
                            Text(
                              'Dhondoo To • Verified Store QR',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey.shade700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 28),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _downloadQr,
                        icon: const Icon(Icons.download_rounded),
                        label: Text(l10n.download),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: AppTheme.primaryColor,
                          elevation: 0,
                          side: BorderSide(color: AppTheme.primaryColor.withValues(alpha: 0.25)),
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _shareQr,
                        icon: const Icon(Icons.share_rounded),
                        label: Text(l10n.share),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.primaryColor,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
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
