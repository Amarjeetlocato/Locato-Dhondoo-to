import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:dio/dio.dart';
import 'package:locato/core/config/environment_config.dart';
import 'package:locato/core/utils/platform_utils.dart';

class VersionCheckListener extends StatefulWidget {
  final Widget child;
  const VersionCheckListener({super.key, required this.child});

  @override
  State<VersionCheckListener> createState() => _VersionCheckListenerState();
}

class _VersionCheckListenerState extends State<VersionCheckListener> {
  Timer? _timer;
  bool _newVersionAvailable = false;

  @override
  void initState() {
    super.initState();
    if (kIsWeb && EnvironmentConfig.isProduction) {
      _startPolling();
    }
  }

  void _startPolling() {
    _timer = Timer.periodic(const Duration(minutes: 15), (timer) {
      _checkVersion();
    });
  }

  Future<void> _checkVersion() async {
    try {
      final dio = Dio();
      final response = await dio.get('/version.json', queryParameters: {'t': DateTime.now().millisecondsSinceEpoch});
      if (response.statusCode == 200) {
        final data = response.data;
        final serverVersion = data['version']?.toString();
        final serverBuild = data['buildNumber']?.toString();

        if ((serverVersion != null && serverVersion != EnvironmentConfig.appVersion) || 
            (serverBuild != null && serverBuild != EnvironmentConfig.buildNumber)) {
          setState(() => _newVersionAvailable = true);
          _timer?.cancel();
        }
      }
    } catch (e) {
      debugPrint('Failed to check version: $e');
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_newVersionAvailable) return widget.child;

    return Stack(
      children: [
        widget.child,
        Positioned(
          bottom: 20,
          left: 20,
          right: 20,
          child: Material(
            elevation: 8,
            borderRadius: BorderRadius.circular(8),
            color: Colors.black87,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  const Icon(Icons.update, color: Colors.white),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'A new version is available!',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      // Force reload the page safely across platforms
                      reloadPage();
                    },
                    child: const Text('UPDATE NOW', style: TextStyle(color: Colors.blue)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
