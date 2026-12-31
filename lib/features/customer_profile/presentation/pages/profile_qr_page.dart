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
import 'package:locato/features/shell/presentation/special/avatar/business_avatar_widget.dart';
import 'package:locato/features/shop/presentation/widgets/animated_qr_scanner_box.dart';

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
          [XFile.fromData(image, name: 'shop_qr.png', mimeType: 'image/png')],
          text: shareText,
        );
      } else {
        final tempDir = await getTemporaryDirectory();
        final file = await File('${tempDir.path}/shop_qr.png').create();
        await file.writeAsBytes(image);
        await Share.shareXFiles([XFile(file.path)], text: shareText);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.failedToShareQr(e.toString()))),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(l10n.businessQrCode),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: theme.colorScheme.onSurface),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Screenshot(
                controller: _screenshotController,
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: isDark
                            ? Colors.black45
                            : Colors.black.withValues(alpha: 0.08),
                        blurRadius: 16,
                        offset: const Offset(0, 4),
                      ),
                    ],
                    border: Border.all(
                      color: isDark ? Colors.grey[800]! : Colors.grey[200]!,
                      width: 1,
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      BusinessAvatarWidget(
                        shopId: widget.shopId,
                        shopName: widget.name,
                        logoUrl: widget.logoUrl,
                        radius: 36,
                        showName: false,
                        showStatusRing: true,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        widget.name,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: theme.colorScheme.onSurface,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l10n.scanToViewBusinessProfile,
                        style: TextStyle(
                          fontSize: 12,
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.6),
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border:
                              Border.all(color: Colors.grey[300]!, width: 1),
                        ),
                        child: AnimatedQrScannerBox(
                          data: _shopUrl,
                          size: 200,
                          showCenterLogo: true,
                          centerLogoAsset: 'assets/images/app_logo.png',
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.storefront,
                              size: 16, color: AppTheme.primaryColor),
                          const SizedBox(width: 6),
                          Text(
                            l10n.poweredByDhondooTo,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: _shareQr,
                  icon: const Icon(Icons.share, color: Colors.white),
                  label: Text(
                    l10n.shareQrCode,
                    style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
