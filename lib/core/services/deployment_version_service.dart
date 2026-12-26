import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ota_update/ota_update.dart';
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
  final bool isDownloading;
  final double downloadProgress;
  final String? downloadStatus;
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
    this.isDownloading = false,
    this.downloadProgress = 0.0,
    this.downloadStatus,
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
    bool? isDownloading,
    double? downloadProgress,
    String? downloadStatus,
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
      isDownloading: isDownloading ?? this.isDownloading,
      downloadProgress: downloadProgress ?? this.downloadProgress,
      downloadStatus: downloadStatus ?? this.downloadStatus,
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
    _pollingTimer = Timer.periodic(const Duration(minutes: 3), (_) {
      checkForUpdates();
    });
  }

  Future<void> checkForUpdates() async {
    if (state.isDownloading) return;
    state = state.copyWith(isChecking: true, error: null);

    try {
      final dio = Dio();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final cdn = EnvironmentConfig.mediaCdnUrl.replaceAll(RegExp(r'/+$'), '');
      final url = kIsWeb
          ? '/version.json?t=$timestamp'
          : '$cdn/apk/version.json?t=$timestamp';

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
      return;
    }

    if (state.isDownloading) return;

    state = state.copyWith(
      isDownloading: true,
      downloadProgress: 0.0,
      downloadStatus: 'Starting download...',
    );

    try {
      final String apkUrl = 'https://media.dhondooto.com/apk/app-release.apk';

      OtaUpdate().execute(
        apkUrl,
        destinationFilename: 'app-release.apk',
      ).listen(
        (OtaEvent event) {
          debugPrint('📱 [OTA_UPDATE] Status: ${event.status}, Value: ${event.value}');

          if (event.status == OtaStatus.DOWNLOADING) {
            final double progress = double.tryParse(event.value ?? '0') ?? 0.0;
            state = state.copyWith(
              isDownloading: true,
              downloadProgress: (progress / 100.0).clamp(0.0, 1.0),
              downloadStatus: 'Downloading update... ${progress.toInt()}%',
            );
          } else if (event.status == OtaStatus.INSTALLING) {
            state = state.copyWith(
              isDownloading: false,
              downloadProgress: 1.0,
              downloadStatus: 'Installing update...',
            );
          } else if (event.status == OtaStatus.ALREADY_RUNNING_ERROR) {
            state = state.copyWith(
              isDownloading: false,
              downloadStatus: 'Update process already running',
            );
          } else if (event.status == OtaStatus.PERMISSION_NOT_GRANTED_ERROR) {
            state = state.copyWith(
              isDownloading: false,
              downloadStatus: 'Storage permission required for update',
            );
            _fallbackToBrowserDownload(apkUrl);
          } else if (event.status == OtaStatus.INTERNAL_ERROR || event.status == OtaStatus.DOWNLOAD_ERROR) {
            state = state.copyWith(
              isDownloading: false,
              downloadStatus: 'Download failed. Opening browser fallback...',
            );
            _fallbackToBrowserDownload(apkUrl);
          }
        },
        onError: (e) {
          debugPrint('⚠️ [OTA_UPDATE] Stream error: $e');
          state = state.copyWith(
            isDownloading: false,
            downloadStatus: 'Update failed',
          );
          _fallbackToBrowserDownload(apkUrl);
        },
      );
    } catch (e) {
      debugPrint('⚠️ [DeploymentVersion] OTA Update execution failed: $e');
      state = state.copyWith(
        isDownloading: false,
        downloadStatus: 'OTA update failed',
      );
      _fallbackToBrowserDownload('https://media.dhondooto.com/apk/app-release.apk');
    }
  }

  Future<void> _fallbackToBrowserDownload(String urlStr) async {
    try {
      final Uri uri = Uri.parse(urlStr);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    } catch (_) {}
  }
}

final deploymentVersionProvider =
    NotifierProvider<DeploymentVersionNotifier, DeploymentVersionState>(
        DeploymentVersionNotifier.new);
