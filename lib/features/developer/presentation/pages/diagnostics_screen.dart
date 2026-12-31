import 'dart:io';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:device_info_plus/device_info_plus.dart';

import 'package:locato/core/l10n/l10n_extension.dart';

class DiagnosticsScreen extends StatefulWidget {
  const DiagnosticsScreen({super.key});

  @override
  State<DiagnosticsScreen> createState() => _DiagnosticsScreenState();
}

class _DiagnosticsScreenState extends State<DiagnosticsScreen> {
  Map<String, String> _statuses = {};
  Map<String, String> _deviceInfo = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _checkAll();
  }

  Future<void> _checkAll() async {
    setState(() => _isLoading = true);

    final statuses = await [
      Permission.camera,
      Permission.microphone,
      Permission.photos,
      Permission.storage,
    ].request();

    final info = DeviceInfoPlugin();
    Map<String, String> deviceData = {};
    if (Platform.isAndroid) {
      final android = await info.androidInfo;
      deviceData = {
        'Model': android.model,
        'Brand': android.brand,
        'Android Version': android.version.release,
        'SDK': android.version.sdkInt.toString(),
      };
    } else if (Platform.isIOS) {
      final ios = await info.iosInfo;
      deviceData = {
        'Model': ios.model,
        'System Name': ios.systemName,
        'System Version': ios.systemVersion,
      };
    }

    setState(() {
      _statuses = statuses
          .map((key, value) => MapEntry(key.toString(), value.toString()));
      _deviceInfo = deviceData;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.mediaDiagnostics)),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(l10n.permissionsStatus,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                const Divider(),
                ..._statuses.entries.map((e) => ListTile(
                      title: Text(e.key.split('.').last),
                      trailing: Text(e.value),
                    )),
                const SizedBox(height: 24),
                Text(l10n.deviceInformation,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                const Divider(),
                ..._deviceInfo.entries.map((e) => ListTile(
                      title: Text(e.key),
                      trailing: Text(e.value),
                    )),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: _checkAll,
                  child: Text(l10n.refreshDiagnostics),
                ),
              ],
            ),
    );
  }
}
