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
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white24,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.get_app_rounded,
                        color: Colors.white,
                        size: 20,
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
                      icon: const Icon(Icons.close, color: Colors.white70, size: 18),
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
      case 'android':
        return 'INSTALL APK';
      case 'ios':
        return 'HOW TO INSTALL';
      default:
        return 'INSTALL APP';
    }
  }

  Future<void> _handleInstall(BuildContext context, String platform) async {
    if (platform == 'android') {
      // Android: Directly download & install the Android APK
      final String origin = (kIsWeb && Uri.base.origin.isNotEmpty && !Uri.base.origin.startsWith('file://'))
          ? Uri.base.origin
          : 'https://dhondoo.to';
      final Uri apkUrl = Uri.parse('$origin/app-release.apk');
      try {
        if (await canLaunchUrl(apkUrl)) {
          await launchUrl(apkUrl, mode: LaunchMode.externalApplication);
          return;
        }
      } catch (e) {
        debugPrint('⚠️ Failed to launch Android APK URL: $e');
      }
      // Fallback to PWA install if APK download fails
      await triggerPwaInstall();
      return;
    }

    if (platform == 'ios') {
      // iOS: Show PWA Add to Home Screen instructions
      _showIosInstallInstructions(context);
      return;
    }

    // All other platforms (Windows, Mac, Linux, Desktop, Web): Trigger PWA install prompt!
    final pwaSuccess = await triggerPwaInstall();
    if (!pwaSuccess && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('To install app, open your browser menu and choose "Install App" or "Add to Home Screen"'),
        ),
      );
    }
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
