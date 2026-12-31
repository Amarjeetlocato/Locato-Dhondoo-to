import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import '../api/api_config.dart' as config;

enum ServerStatus { checking, online, offline }

class ServerStatusNotifier extends Notifier<ServerStatus> {
  late final Dio _dio;
  Timer? _retryTimer;

  @override
  ServerStatus build() {
    _dio = Dio(BaseOptions(
      baseUrl: config.activeGatewayUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ));
    ref.onDispose(() => _stopRetryTimer());

    // Initial health check
    Future.microtask(() => checkHealth());

    return ServerStatus.checking;
  }

  Future<void> checkHealth() async {
    debugPrint(
        '🔍 [HEALTH] Checking health at: ${_dio.options.baseUrl}/public/health');
    try {
      await _dio.get('/public/health',
          options: Options(
            receiveTimeout: const Duration(seconds: 5),
            validateStatus: (status) => status == 200,
          ));
      debugPrint('✅ [HEALTH] Server is ONLINE');
      if (state != ServerStatus.online) {
        state = ServerStatus.online;
        _stopRetryTimer();
      }
    } catch (e) {
      debugPrint('❌ [HEALTH] Server is OFFLINE: $e');
      if (state != ServerStatus.offline) {
        state = ServerStatus.offline;
      }
      _startRetryTimer();
    }
  }

  void _startRetryTimer() {
    if (_retryTimer != null && _retryTimer!.isActive) return;

    _retryTimer = Timer.periodic(const Duration(seconds: 10), (timer) {
      if (state == ServerStatus.offline) {
        checkHealth();
      } else {
        timer.cancel();
      }
    });
  }

  void _stopRetryTimer() {
    _retryTimer?.cancel();
    _retryTimer = null;
  }

  void setOffline() {
    if (state != ServerStatus.offline) {
      state = ServerStatus.offline;
      _startRetryTimer();
    }
  }

  void setOnline() {
    if (state != ServerStatus.online) {
      state = ServerStatus.online;
      _stopRetryTimer();
    }
  }
}

final serverStatusProvider =
    NotifierProvider<ServerStatusNotifier, ServerStatus>(
        ServerStatusNotifier.new);
