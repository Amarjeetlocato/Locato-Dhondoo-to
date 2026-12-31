import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import '../utils/platform_utils.dart';
import 'pwa_install_helper.dart';

class PlatformBanner extends StatefulWidget {
  final Widget child;
  const PlatformBanner({super.key, required this.child});

  @override
  State<PlatformBanner> createState() => _PlatformBannerState();
}

class _PlatformBannerState extends State<PlatformBanner> {
  bool _showPwaPrompt = false;
  static const String _hidePwaKey = 'hide_pwa_install_prompt_banner';

  @override
  void initState() {
    super.initState();
    _checkPwaSupport();
  }

  Future<void> _checkPwaSupport() async {
    if (!kIsWeb) return;

    // If running already in standalone mode (installed as PWA), do not show banner
    if (PwaInstallPlatformHelper.isPwaStandalone()) {
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    final isDismissed = prefs.getBool(_hidePwaKey) ?? false;
    if (isDismissed) return;

    // Check if browser already captured the beforeinstallprompt event
    if (PwaInstallPlatformHelper.isPwaInstallable()) {
      if (mounted) setState(() => _showPwaPrompt = true);
    }

    // Attach listeners in case event fires shortly after initialization
    PwaInstallPlatformHelper.setupListeners(
      onInstallAvailable: () {
        if (mounted &&
            !isDismissed &&
            !PwaInstallPlatformHelper.isPwaStandalone()) {
          setState(() => _showPwaPrompt = true);
        }
      },
      onInstalled: () {
        if (mounted) {
          setState(() => _showPwaPrompt = false);
        }
      },
    );
  }

  Future<void> _dismissBanner() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_hidePwaKey, true);
    if (mounted) setState(() => _showPwaPrompt = false);
  }

  Future<void> _installPwa() async {
    final platform = getDetectedWebPlatform();

    if (platform == 'android') {
      // Android: Directly download & install the Android APK from Cloudflare R2 CDN without opening new tab
      const String apkString =
          'https://media.dhondooto.com/apk/app-release.apk';
      try {
        if (kIsWeb) {
          downloadFileDirectly(apkString, fileName: 'app-release.apk');
        } else {
          final Uri apkUrl = Uri.parse(apkString);
          await launchUrl(apkUrl, mode: LaunchMode.externalApplication);
        }
        if (mounted) setState(() => _showPwaPrompt = false);
        return;
      } catch (_) {}
    }

    final accepted = await PwaInstallPlatformHelper.promptPwaInstall();
    if (accepted && mounted) {
      setState(() => _showPwaPrompt = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_showPwaPrompt) return widget.child;

    return Column(
      children: [
        _buildPwaBanner(),
        Expanded(child: widget.child),
      ],
    );
  }

  Widget _buildPwaBanner() {
    return Material(
      color: const Color(0xFF311B92), // Dhondoo To Primary Brand Color
      elevation: 3,
      child: SafeArea(
        bottom: false,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: Colors.white24, width: 1)),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  'assets/images/app_logo.png',
                  width: 32,
                  height: 32,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 32,
                    height: 32,
                    color: Colors.white24,
                    child: const Icon(Icons.install_mobile_rounded,
                        color: Colors.white, size: 20),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      context.l10n.installPwaTitle,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.2,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      context.l10n.installPwaSubtitle,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: _installPwa,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF311B92),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                ),
                child: Text(
                  context.l10n.installBtn,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              IconButton(
                icon: const Icon(Icons.close_rounded,
                    color: Colors.white70, size: 20),
                onPressed: _dismissBanner,
                tooltip: context.l10n.dismiss,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
