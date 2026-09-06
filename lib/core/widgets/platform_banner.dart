import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PlatformBanner extends StatefulWidget {
  final Widget child;
  const PlatformBanner({super.key, required this.child});

  @override
  State<PlatformBanner> createState() => _PlatformBannerState();
}

class _PlatformBannerState extends State<PlatformBanner> {
  bool _isVisible = false;
  static const String _hideKey = 'hide_platform_banner';

  @override
  void initState() {
    super.initState();
    _checkVisibility();
  }

  Future<void> _checkVisibility() async {
    if (!kIsWeb) return;
    
    final prefs = await SharedPreferences.getInstance();
    final isHidden = prefs.getBool(_hideKey) ?? false;
    
    if (!isHidden) {
      final platform = defaultTargetPlatform;
      if (platform == TargetPlatform.android || platform == TargetPlatform.iOS) {
        setState(() => _isVisible = true);
      }
    }
  }

  Future<void> _hideBanner() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_hideKey, true);
    setState(() => _isVisible = false);
  }

  @override
  Widget build(BuildContext context) {
    if (!_isVisible) return widget.child;

    return Column(
      children: [
        _buildBanner(),
        Expanded(child: widget.child),
      ],
    );
  }

  Widget _buildBanner() {
    final platform = defaultTargetPlatform;
    final String appName = platform == TargetPlatform.android ? 'Android' : 'iOS';
    final String downloadUrl = platform == TargetPlatform.android 
        ? 'https://dhondoto.com/downloads/app.apk' // TODO: Update with real URL
        : 'https://apps.apple.com/app/dhondoto';

    return Material(
      color: Colors.blue[700],
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              const Icon(Icons.mobile_friendly, color: Colors.white, size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Better experience in our $appName app.',
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                ),
              ),
              TextButton(
                onPressed: () => launchUrl(Uri.parse(downloadUrl)),
                child: const Text('DOWNLOAD', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              IconButton(
                icon: const Icon(Icons.close, color: Colors.white, size: 18),
                onPressed: _hideBanner,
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
