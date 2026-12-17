import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import '../config/environment_config.dart';
import '../utils/platform_utils.dart';

class DeploymentVersionState {
  final String currentCommit;
  final String currentBuildNumber;
  final String currentAppVersion;
  final String? serverCommit;
  final String? serverBuildNumber;
  final String? serverVersion;
  final String? serverBuildDate;
  final bool isChecking;
  final bool hasNewDeployment;
  final DateTime? lastChecked;
  final String? error;

  const DeploymentVersionState({
    required this.currentCommit,
    required this.currentBuildNumber,
    required this.currentAppVersion,
    this.serverCommit,
    this.serverBuildNumber,
    this.serverVersion,
    this.serverBuildDate,
    this.isChecking = false,
    this.hasNewDeployment = false,
    this.lastChecked,
    this.error,
  });

  String get shortCurrentCommit {
    if (currentCommit == 'unknown' || currentCommit.isEmpty) return 'Unknown';
    if (currentCommit.length > 7) return currentCommit.substring(0, 7);
    return currentCommit;
  }

  String get shortServerCommit {
    if (serverCommit == null || serverCommit!.isEmpty || serverCommit == 'unknown') return 'Unknown';
    if (serverCommit!.length > 7) return serverCommit!.substring(0, 7);
    return serverCommit!;
  }

  DeploymentVersionState copyWith({
    String? currentCommit,
    String? currentBuildNumber,
    String? currentAppVersion,
    String? serverCommit,
    String? serverBuildNumber,
    String? serverVersion,
    String? serverBuildDate,
    bool? isChecking,
    bool? hasNewDeployment,
    DateTime? lastChecked,
    String? error,
  }) {
    return DeploymentVersionState(
      currentCommit: currentCommit ?? this.currentCommit,
      currentBuildNumber: currentBuildNumber ?? this.currentBuildNumber,
      currentAppVersion: currentAppVersion ?? this.currentAppVersion,
      serverCommit: serverCommit ?? this.serverCommit,
      serverBuildNumber: serverBuildNumber ?? this.serverBuildNumber,
      serverVersion: serverVersion ?? this.serverVersion,
      serverBuildDate: serverBuildDate ?? this.serverBuildDate,
      isChecking: isChecking ?? this.isChecking,
      hasNewDeployment: hasNewDeployment ?? this.hasNewDeployment,
      lastChecked: lastChecked ?? this.lastChecked,
      error: error,
    );
  }
}

class DeploymentVersionNotifier extends Notifier<DeploymentVersionState> {
  Timer? _pollingTimer;

  @override
  DeploymentVersionState build() {
    ref.onDispose(() {
      _pollingTimer?.cancel();
    });

    _startPolling();
    Future.microtask(() => checkForUpdates());

    return DeploymentVersionState(
      currentCommit: EnvironmentConfig.gitCommit,
      currentBuildNumber: EnvironmentConfig.buildNumber,
      currentAppVersion: EnvironmentConfig.appVersion,
    );
  }

  void _startPolling() {
    _pollingTimer?.cancel();
    _pollingTimer = Timer.periodic(const Duration(minutes: 5), (_) {
      checkForUpdates();
    });
  }

  Future<void> checkForUpdates() async {
    state = state.copyWith(isChecking: true, error: null);

    try {
      final dio = Dio();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final url = kIsWeb
          ? '/version.json?t=$timestamp'
          : '${EnvironmentConfig.apiUrl}/version.json?t=$timestamp';

      final response = await dio.get(
        url,
        options: Options(
          responseType: ResponseType.json,
          headers: {'Cache-Control': 'no-cache, no-store, must-revalidate'},
        ),
      );

      if (response.statusCode == 200 && response.data is Map) {
        final Map data = response.data;
        final serverCommit = data['gitCommit']?.toString();
        final serverBuild = data['buildNumber']?.toString();
        final serverVer = data['version']?.toString();
        final serverDate = data['buildDate']?.toString();

        bool hasUpdate = false;

        if (serverCommit != null &&
            serverCommit.isNotEmpty &&
            serverCommit != 'unknown' &&
            state.currentCommit != 'unknown' &&
            serverCommit != state.currentCommit) {
          hasUpdate = true;
        } else if (serverBuild != null &&
            serverBuild.isNotEmpty &&
            serverBuild != state.currentBuildNumber) {
          hasUpdate = true;
        } else if (serverVer != null &&
            serverVer.isNotEmpty &&
            serverVer != state.currentAppVersion) {
          hasUpdate = true;
        }

        state = state.copyWith(
          serverCommit: serverCommit,
          serverBuildNumber: serverBuild,
          serverVersion: serverVer,
          serverBuildDate: serverDate,
          hasNewDeployment: hasUpdate,
          isChecking: false,
          lastChecked: DateTime.now(),
        );
      } else {
        state = state.copyWith(
          isChecking: false,
          error: 'Invalid version response',
        );
      }
    } catch (e) {
      debugPrint('⚠️ [DeploymentVersion] Failed to check version: $e');
      state = state.copyWith(
        isChecking: false,
        error: 'Failed to fetch deployment status',
      );
    }
  }

  Future<void> moveToLatestDeployment() async {
    debugPrint('🚀 [DeploymentVersion] Moving to latest deployment...');
    if (kIsWeb) {
      reloadPage();
    } else {
      try {
        final String origin = EnvironmentConfig.apiUrl.isNotEmpty 
            ? EnvironmentConfig.apiUrl 
            : 'https://dhondoo.to';
        final Uri apkUrl = Uri.parse('$origin/app-release.apk');
        if (await canLaunchUrl(apkUrl)) {
          await launchUrl(apkUrl, mode: LaunchMode.externalApplication);
        }
      } catch (e) {
        debugPrint('⚠️ [DeploymentVersion] Failed to trigger mobile update: $e');
      }
    }
  }
}

final deploymentVersionProvider =
    NotifierProvider<DeploymentVersionNotifier, DeploymentVersionState>(
        DeploymentVersionNotifier.new);
