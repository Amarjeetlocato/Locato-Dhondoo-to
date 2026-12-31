import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';
import 'device_info_service.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../api/api_config.dart';

class CrashReporter {
  static String get _crashReportUrl =>
      "$activeGatewayUrl/api/mobile/crash-report";
  static final Dio _dio = Dio();
  static const String _previousCrashKey = 'previous_crash';
  static const FlutterSecureStorage _storage = FlutterSecureStorage();

  static Future<void> report({
    required String errorType,
    required String errorMessage,
    required String stackTrace,
    required String screenName,
  }) async {
    if (kDebugMode) {
      print('🚀 [CRASH REPORTER] Initiating report for: $errorType');
      print('📝 [CRASH REPORTER] Message: $errorMessage');
      print('📍 [CRASH REPORTER] Screen: $screenName');
    }

    try {
      if (kDebugMode) print('🔍 [CRASH REPORTER] Fetching device info...');
      final deviceInfo = await DeviceInfoService.getInfo();

      if (kDebugMode)
        print('🔍 [CRASH REPORTER] Checking for stored user ID and token...');
      final userId = await _storage.read(key: 'user_id');
      final token = await _storage.read(key: 'jwt_token');

      final payload = {
        "userId": userId ?? "ANONYMOUS",
        "appVersion": deviceInfo.appVersion,
        "buildNumber": deviceInfo.buildNumber,
        "platform": deviceInfo.platform,
        "deviceModel": deviceInfo.deviceModel,
        "manufacturer": deviceInfo.manufacturer,
        "osVersion": deviceInfo.osVersion,
        "errorType": errorType,
        "errorMessage": errorMessage,
        "stackTrace": stackTrace,
        "screenName": screenName,
        "networkType": deviceInfo.networkType,
        "appFlavor": kDebugMode ? "DEBUG" : "PRODUCTION",
        "deviceId": deviceInfo.deviceId,
        "screenResolution": deviceInfo.screenResolution,
        "appState": "FOREGROUND",
        "country": deviceInfo.country,
        "city": deviceInfo.city
      };

      if (kDebugMode) {
        print('🌐 [CRASH REPORTER] POSTing to: $_crashReportUrl');
        if (token == null)
          print('⚠️ [CRASH REPORTER] No token found in storage!');
      }

      try {
        final response = await _dio.post(
          _crashReportUrl,
          data: payload,
          options: Options(
            headers: token != null ? {'Authorization': 'Bearer $token'} : null,
            sendTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 10),
          ),
        );
        if (kDebugMode)
          print(
              '✅ [CRASH REPORTER] Server responded with: ${response.statusCode}');
      } on DioException catch (dioErr) {
        if (dioErr.response?.statusCode == 401 && token != null) {
          if (kDebugMode)
            print(
                '⚠️ [CRASH REPORTER] 401 Unauthorized with token. Retrying unauthenticated...');
          final retryResponse = await _dio.post(
            _crashReportUrl,
            data: payload,
            options: Options(
              headers: null,
              sendTimeout: const Duration(seconds: 10),
              receiveTimeout: const Duration(seconds: 10),
            ),
          );
          if (kDebugMode)
            print(
                '✅ [CRASH REPORTER] Retry responded with: ${retryResponse.statusCode}');
        } else {
          rethrow;
        }
      }

      // Only save crash flag for actual app/widget crashes, not network errors
      if (errorType == "APP_CRASH" || errorType == "WIDGET_CRASH") {
        await _storage.write(key: _previousCrashKey, value: 'true');
      }
    } catch (e) {
      if (kDebugMode) {
        print('❌ [CRASH REPORTER] Failed to report crash: $e');
        if (e is DioException) {
          print('❌ [CRASH REPORTER] Status Code: ${e.response?.statusCode}');
          print('❌ [CRASH REPORTER] Response Data: ${e.response?.data}');
        }
      }
    }
  }

  static Future<bool> checkPreviousCrash() async {
    final crashed = await _storage.read(key: _previousCrashKey);
    return crashed == 'true';
  }

  static Future<void> clearCrashFlag() async {
    await _storage.delete(key: _previousCrashKey);
  }
}

class BrowserFallback {
  static Future<void> openWebVersion() async {
    final String origin =
        Uri.base.origin.isNotEmpty && !Uri.base.origin.startsWith('file://')
            ? Uri.base.origin
            : 'https://dhondoo.to';
    final uri = Uri.parse(origin);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
