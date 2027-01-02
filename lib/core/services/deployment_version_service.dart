import 'dart:async';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:open_filex/open_filex.dart';
import 'package:ota_update/ota_update.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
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
    return 'v$currentAppVersion (b$currentBuildNumber)';
  }

  String get shortServerCommit {
    if (serverVersion != null && serverVersion!.isNotEmpty) {
      return 'v$serverVersion (b${serverBuildNumber ?? '1'})';
    }
    if (serverCommit == null ||
        serverCommit!.isEmpty ||
        serverCommit == 'unknown') {
      return 'v$currentAppVersion';
    }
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

      final primaryUrl = '$cdn/android/updates/latest.json?t=$timestamp';
      final fallbackUrl = kIsWeb
          ? '/version.json?t=$timestamp'
          : '$cdn/apk/version.json?t=$timestamp';

      Response response;
      try {
        response = await dio.get(
          primaryUrl,
          options: Options(
            responseType: ResponseType.json,
            headers: {'Cache-Control': 'no-cache, no-store, must-revalidate'},
          ),
        );
      } catch (_) {
        response = await dio.get(
          fallbackUrl,
          options: Options(
            responseType: ResponseType.json,
            headers: {'Cache-Control': 'no-cache, no-store, must-revalidate'},
          ),
        );
      }

      if (response.statusCode == 200 && response.data is Map) {
        final Map data = response.data;
        final serverVer = data['version']?.toString();
        final serverBuild =
            (data['versionCode'] ?? data['buildNumber'])?.toString();
        final rawCommit = (data['sha256'] ?? data['gitCommit'])?.toString();

        final displayCommit = serverVer != null && serverVer.isNotEmpty
            ? 'v$serverVer'
            : (rawCommit != null && rawCommit.length > 7
                ? rawCommit.substring(0, 7)
                : 'v1.0.1');

        final prefs = await SharedPreferences.getInstance();
        final dismissedBuild = prefs.getString('dismissed_build_number');

        final currentBuildInt = int.tryParse(state.currentBuildNumber) ?? 1;
        final serverBuildInt = int.tryParse(serverBuild ?? '') ?? 0;

        bool hasUpdate = false;
        if (serverBuildInt > currentBuildInt && serverBuild != dismissedBuild) {
          hasUpdate = true;
        }

        state = state.copyWith(
          serverCommit: displayCommit,
          serverBuildNumber: serverBuild ?? '1',
          serverVersion: serverVer ?? '1.0.0',
          serverBuildDate:
              data['releaseDate']?.toString() ?? data['buildDate']?.toString(),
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

  Future<void> dismissUpdate() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (state.serverBuildNumber != null) {
        await prefs.setString(
            'dismissed_build_number', state.serverBuildNumber!);
      }
      if (state.serverCommit != null) {
        await prefs.setString('dismissed_git_commit', state.serverCommit!);
      }
    } catch (_) {}
    state = state.copyWith(hasNewDeployment: false, error: null);
  }

  void clearError() {
    state = state.copyWith(error: null);
  }

  Future<void> moveToLatestDeployment() async {
    debugPrint('🚀 [DeploymentVersion] Moving to latest deployment...');
    await dismissUpdate();

    if (kIsWeb) {
      reloadPage();
      return;
    }

    if (!kIsWeb && Platform.isAndroid) {
      final status = await Permission.requestInstallPackages.status;
      if (!status.isGranted) {
        final reqStatus = await Permission.requestInstallPackages.request();
        if (!reqStatus.isGranted) {
          state = state.copyWith(
            isDownloading: false,
            downloadStatus:
                'Please enable "Install Unknown Apps" in Settings to update.',
            error: 'Install permission required',
          );
          await openAppSettings();
          return;
        }
      }
    }

    state = state.copyWith(
      isDownloading: true,
      downloadProgress: 0.01,
      downloadStatus: 'Downloading update...',
    );

    const String apkUrl = 'https://media.dhondooto.com/apk/app-release.apk';

    try {
      OtaUpdate()
          .execute(
        apkUrl,
        destinationFilename: 'app-release.apk',
      )
          .listen(
        (OtaEvent event) async {
          debugPrint(
              '📱 [OTA_UPDATE] Status: ${event.status}, Value: ${event.value}');

          if (event.status == OtaStatus.DOWNLOADING) {
            final double progress = double.tryParse(event.value ?? '0') ?? 0.0;
            state = state.copyWith(
              isDownloading: true,
              downloadProgress: (progress / 100.0).clamp(0.01, 0.99),
              downloadStatus: 'Downloading update... ${progress.toInt()}%',
            );
          } else if (event.status == OtaStatus.INSTALLING) {
            state = state.copyWith(
              isDownloading: false,
              downloadProgress: 1.0,
              downloadStatus: 'Installing update...',
            );
          } else if (event.status == OtaStatus.PERMISSION_NOT_GRANTED_ERROR ||
              event.status == OtaStatus.INTERNAL_ERROR ||
              event.status == OtaStatus.DOWNLOAD_ERROR) {
            debugPrint(
                '⚠️ OTA Update status error: ${event.status}. Switching to In-App Downloader...');
            await _downloadAndOpenWithDio(apkUrl);
          }
        },
        onError: (e) async {
          debugPrint(
              '⚠️ [OTA_UPDATE] Stream error: $e. Switching to In-App Downloader...');
          await _downloadAndOpenWithDio(apkUrl);
        },
      );
    } catch (e) {
      debugPrint(
          '⚠️ [DeploymentVersion] OTA Update execution failed: $e. Switching to In-App Downloader...');
      await _downloadAndOpenWithDio(apkUrl);
    }
  }

  Future<void> _downloadAndOpenWithDio(String urlStr) async {
    debugPrint('📍 [STEP 1] Starting Dio In-App Downloader...');
    state = state.copyWith(
      isDownloading: true,
      downloadProgress: 0.01,
      downloadStatus: '📍 STEP 1: Preparing storage...',
    );

    try {
      Directory? storageDir;
      if (!kIsWeb && Platform.isAndroid) {
        storageDir = await getExternalStorageDirectory();
      }
      storageDir ??= await getTemporaryDirectory();

      final apkPath = '${storageDir.path}/app-release.apk';
      final file = File(apkPath);
      if (await file.exists()) {
        try {
          await file.delete();
        } catch (_) {}
      }

      debugPrint('📍 [STEP 2] Downloading file to $apkPath...');
      final dio = Dio();
      await dio.download(
        urlStr,
        apkPath,
        onReceiveProgress: (received, total) {
          if (total > 0) {
            final double progress = (received / total).clamp(0.01, 0.99);
            state = state.copyWith(
              isDownloading: true,
              downloadProgress: progress,
              downloadStatus:
                  '📍 STEP 2: Downloading ${(progress * 100).toInt()}%',
            );
          }
        },
      );

      debugPrint('📍 [STEP 3] Verifying downloaded APK file size...');
      final downloadedFile = File(apkPath);
      if (!await downloadedFile.exists()) {
        final err =
            'FAIL AT STEP 3: Downloaded file does not exist at $apkPath';
        debugPrint('❌ [DIAGNOSTIC] $err');
        state = state.copyWith(
          isDownloading: false,
          downloadStatus: '❌ $err',
          error: err,
        );
        return;
      }

      final fileSizeMb =
          (downloadedFile.lengthSync() / (1024 * 1024)).toStringAsFixed(1);
      debugPrint(
          '📍 [STEP 3] File verified! Path: $apkPath, Size: $fileSizeMb MB');

      state = state.copyWith(
        isDownloading: false,
        downloadProgress: 1.0,
        downloadStatus: '📍 STEP 4: Launching Installer ($fileSizeMb MB)...',
      );

      debugPrint('📍 [STEP 4] Calling OpenFilex.open($apkPath)...');
      try {
        final result = await OpenFilex.open(
          apkPath,
          type: 'application/vnd.android.package-archive',
        );
        debugPrint(
            '📲 [STEP 4 RESULT] Type: ${result.type}, Message: ${result.message}');

        if (result.type != ResultType.done) {
          final err =
              'FAIL AT STEP 4: OpenFilex ${result.type.name} - ${result.message} ($fileSizeMb MB)';
          debugPrint('❌ [DIAGNOSTIC] $err');
          state = state.copyWith(
            isDownloading: false,
            downloadStatus: '❌ $err',
            error: err,
          );
        }
      } catch (openErr) {
        final err = 'FAIL AT STEP 4 EXCEPTION: $openErr';
        debugPrint('❌ [DIAGNOSTIC] $err');
        state = state.copyWith(
          isDownloading: false,
          downloadStatus: '❌ $err',
          error: err,
        );
      }
    } catch (e) {
      final err = 'FAIL AT STEP 2/3 EXCEPTION: $e';
      debugPrint('❌ [DIAGNOSTIC] $err');
      state = state.copyWith(
        isDownloading: false,
        downloadStatus: '❌ $err',
        error: err,
      );
    }
  }
}

final deploymentVersionProvider =
    NotifierProvider<DeploymentVersionNotifier, DeploymentVersionState>(
        DeploymentVersionNotifier.new);
