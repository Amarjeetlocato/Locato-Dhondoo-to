import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../utils/platform_utils.dart';

class SmartAppInstallBanner extends StatefulWidget {
  final Widget child;
  const SmartAppInstallBanner({super.key, required this.child});

  @override
  State<SmartAppInstallBanner> createState() => _SmartAppInstallBannerState();
}

class _SmartAppInstallBannerState extends State<SmartAppInstallBanner> {
  bool _isDismissed = false;

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb || _isDismissed || checkPwaStandalone()) {
      return widget.child;
    }

    final platform = getDetectedWebPlatform();

    return Stack(
      children: [
        widget.child,
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Material(
            elevation: 6,
            color: const Color(0xFF311B92), // Deep purple theme
            child: SafeArea(
              bottom: false,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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
                          child: const Icon(Icons.get_app_rounded,
                              color: Colors.white, size: 20),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _getInstallTitle(platform),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          Text(
                            _getInstallSubtitle(platform),
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 11,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber.shade400,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        visualDensity: VisualDensity.compact,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () => _handleInstall(context, platform),
                      child: Text(
                        _getButtonText(platform),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 11,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close,
                          color: Colors.white70, size: 18),
                      visualDensity: VisualDensity.compact,
                      onPressed: () {
                        setState(() => _isDismissed = true);
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  String _getInstallTitle(String platform) {
    switch (platform) {
      case 'android':
        return 'Install Dhondoo To Android App';
      case 'ios':
        return 'Install Dhondoo To on iPhone / iPad';
      case 'windows':
      case 'mac':
      case 'linux':
      case 'desktop':
        return 'Install Dhondoo To Desktop App';
      default:
        return 'Install Dhondoo To App';
    }
  }

  String _getInstallSubtitle(String platform) {
    switch (platform) {
      case 'android':
        return 'Faster performance & instant notifications';
      case 'ios':
        return 'Add to Home Screen for quick access';
      case 'windows':
      case 'mac':
      case 'linux':
      case 'desktop':
        return 'Run as a standalone desktop app';
      default:
        return 'Get the official app experience';
    }
  }

  String _getButtonText(String platform) {
    switch (platform) {
      case 'ios':
        return 'HOW TO INSTALL';
      default:
        return 'INSTALL APP';
    }
  }

  Future<void> _handleInstall(BuildContext context, String platform) async {
    // 1. First attempt native PWA Browser Install Prompt
    final pwaSuccess = await triggerPwaInstall();
    if (pwaSuccess) {
      setState(() => _isDismissed = true);
      return;
    }

    // 2. On iOS: Show Apple "Add to Home Screen" instructions
    if (platform == 'ios') {
      if (context.mounted) _showIosInstallInstructions(context);
      return;
    }

    // 3. On Android: Direct 1-Click APK Download from Cloudflare R2 CDN without opening new tab
    if (platform == 'android') {
      const String apkString =
          'https://media.dhondooto.com/apk/app-release.apk';
      try {
        if (kIsWeb) {
          downloadFileDirectly(apkString, fileName: 'app-release.apk');
        } else {
          final Uri apkUrl = Uri.parse(apkString);
          await launchUrl(apkUrl, mode: LaunchMode.externalApplication);
        }
        return;
      } catch (e) {
        debugPrint('⚠️ Failed to launch Android APK URL: $e');
      }
    }

    // 4. Fallback: Show visual Browser Install guide dialog for all platforms
    if (context.mounted) {
      _showGeneralInstallInstructions(context, platform);
    }
  }

  void _showGeneralInstallInstructions(BuildContext context, String platform) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.get_app_rounded, color: Color(0xFF311B92), size: 28),
            SizedBox(width: 10),
            Text('Install Dhondoo To'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'To install Dhondoo To as an App on your device:',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                const Icon(Icons.add_to_home_screen,
                    color: Colors.indigo, size: 22),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    platform == 'android'
                        ? '1. Open Chrome menu (⋮) and tap "Install App" or "Add to Home Screen".'
                        : '1. Click the Install icon (⊕) in your browser address bar or menu (⋮).',
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Row(
              children: [
                Icon(Icons.check_circle_outline, color: Colors.green, size: 22),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    '2. Confirm installation to launch Dhondoo To as a standalone app!',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('GOT IT'),
          ),
        ],
      ),
    );
  }

  void _showIosInstallInstructions(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.apple, size: 28),
            SizedBox(width: 8),
            Text('Install on iOS'),
          ],
        ),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('To install Dhondoo To on your iPhone or iPad:'),
            SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.ios_share, color: Colors.blue),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    '1. Tap the Share button in Safari bottom bar.',
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.add_box_outlined, color: Colors.blue),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    '2. Scroll down and tap "Add to Home Screen".',
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.check_circle_outline, color: Colors.green),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    '3. Tap "Add" to launch Dhondoo To as an App!',
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('GOT IT'),
          ),
        ],
      ),
    );
  }
}
