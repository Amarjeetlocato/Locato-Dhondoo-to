import 'dart:async';
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'api_config.dart';
import '../config/environment_config.dart';
import '../storage/storage_service.dart';
import '../services/connectivity_service.dart';
import '../services/crash_reporter.dart';
import 'language_interceptor.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';

export 'api_config.dart';

String getDioError(Object e) {
  if (e is DioException) {
    // Log network/API error to reporter
    CrashReporter.report(
      errorType: "NETWORK_ERROR",
      errorMessage: e.message ?? e.toString(),
      stackTrace: e.stackTrace.toString(),
      screenName: "API_Client",
    );

    if (e.error == 'Server is currently unreachable') {
      return "SERVER_OFFLINE";
    }
    switch (e.type) {
      case DioExceptionType.connectionError:
        return "CONNECTION_ERROR";
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return "TIMEOUT_ERROR";
      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode ?? 500;

        // In Production environment, do not expose raw 5xx server crash details
        if (EnvironmentConfig.isProduction && statusCode >= 500) {
          return "INTERNAL_SERVER_ERROR";
        }

        final data = e.response?.data;
        if (data is Map) {
          final msg = data['message'] ??
              data['error'] ??
              data['mobileNumber'] ??
              data['phone'] ??
              data['details'] ??
              data['detail'] ??
              (data['data'] is Map
                  ? data['data']['message'] ??
                      data['data']['error'] ??
                      data['data']['mobileNumber']
                  : null) ??
              (data['errors'] is Map ? data['errors'].values.first : null);
          if (msg != null && msg.toString().trim().isNotEmpty) {
            final rawMsg = msg.toString().trim();
            if (EnvironmentConfig.isProduction && _isTechnicalError(rawMsg)) {
              return "INTERNAL_SERVER_ERROR";
            }
            return rawMsg;
          }
        } else if (data is String && data.trim().isNotEmpty) {
          try {
            final decoded = jsonDecode(data);
            if (decoded is Map) {
              final msg = decoded['message'] ??
                  decoded['error'] ??
                  decoded['mobileNumber'] ??
                  decoded['details'];
              if (msg != null && msg.toString().trim().isNotEmpty) {
                final rawMsg = msg.toString().trim();
                if (EnvironmentConfig.isProduction &&
                    _isTechnicalError(rawMsg)) {
                  return "INTERNAL_SERVER_ERROR";
                }
                return rawMsg;
              }
            }
          } catch (_) {}
          if (EnvironmentConfig.isProduction) {
            return "INTERNAL_SERVER_ERROR";
          }
          return data.trim();
        }
        return "SERVER_ERROR_$statusCode";
      case DioExceptionType.cancel:
        return "REQUEST_CANCELLED";
      default:
        return "UNABLE_TO_CONNECT";
    }
  }
  if (EnvironmentConfig.isProduction) {
    return "INTERNAL_SERVER_ERROR";
  }
  return e.toString();
}

bool _isTechnicalError(String msg) {
  final lower = msg.toLowerCase();
  return lower.contains('exception') ||
      lower.contains('nullpointer') ||
      lower.contains('sqlstate') ||
      lower.contains('psqlexception') ||
      lower.contains('jdbc') ||
      lower.contains('hibernate') ||
      lower.contains('springframework') ||
      lower.contains('internal server error') ||
      lower.contains('stacktrace') ||
      lower.contains('syntax error') ||
      lower.contains('java.lang') ||
      lower.contains('org.postgresql') ||
      lower.contains('com.whoami');
}

// Manually defining providers instead of using generated code
final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(BaseOptions(
    baseUrl: activeGatewayUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 15),
  ));
  _addInterceptors(dio, ref);
  return dio;
});

final authDioProvider = Provider<Dio>((ref) {
  final dio = Dio(BaseOptions(
    baseUrl: active8080Url,
    connectTimeout: const Duration(seconds: 30),
    receiveTimeout: const Duration(seconds: 60),
  ));
  _addInterceptors(dio, ref);
  return dio;
});

// Global state for interceptors
bool _isExpiring = false;

bool _isPublicGetRequest(String method, String path) {
  if (method.toUpperCase() != 'GET') return false;
  return path.contains('/api/nearby/') ||
      path.contains('/api/public/') ||
      path.contains('/api/products') ||
      path.contains('/api/services') ||
      path.contains('/api/reels') ||
      path.contains('/api/businesses') ||
      path.contains('/api/shops') ||
      path.contains('/api/reviews');
}

void _addInterceptors(Dio dio, dynamic ref) {
  dio.interceptors.add(LanguageInterceptor(ref));
  dio.interceptors.add(_RetryInterceptor(dio, ref));

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) async {
        debugPrint(
            '🌐 [DIO] Request: ${options.method} ${options.baseUrl}${options.path}');

        // Block all non-health requests if server is known to be offline
        final status = ref.read(serverStatusProvider);
        if (status == ServerStatus.offline &&
            !options.path.contains('/public/health')) {
          debugPrint('🚫 [DIO] Blocking request because server is OFFLINE');
          return handler.reject(
            DioException(
              requestOptions: options,
              type: DioExceptionType.connectionError,
              error: 'Server is currently unreachable',
            ),
          );
        }

        final noAuth = options.extra['noAuth'] == true;
        if (!noAuth) {
          final token = await ref.read(storageServiceProvider).getToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
        }
        return handler.next(options);
      },
      onResponse: (response, handler) {
        debugPrint(
            '✅ [DIO] Response: ${response.statusCode} from ${response.requestOptions.path}');
        return handler.next(response);
      },
      onError: (e, handler) async {
        debugPrint(
            '❌ [DIO] Error: ${e.type} (${e.response?.statusCode}) on ${e.requestOptions.path}');
        if (e.response?.statusCode == 401) {
          final path = e.requestOptions.path;
          final method = e.requestOptions.method.toUpperCase();

          final isPublicGet = _isPublicGetRequest(method, path);

          if (isPublicGet && e.requestOptions.extra['noAuth'] != true) {
            debugPrint(
                '🌐 [DIO] Retrying public GET $path WITHOUT Authorization header...');
            final extra = Map<String, dynamic>.from(e.requestOptions.extra)
              ..['noAuth'] = true;
            final headers = Map<String, dynamic>.from(e.requestOptions.headers)
              ..remove('Authorization');
            final opts = Options(
              method: e.requestOptions.method,
              headers: headers,
              extra: extra,
            );
            try {
              final response = await dio.request(
                e.requestOptions.path,
                options: opts,
                data: e.requestOptions.data,
                queryParameters: e.requestOptions.queryParameters,
              );
              return handler.resolve(response);
            } catch (_) {}
          }

          // Avoid triggering refresh/logout on login/auth attempts
          if (!path.contains('/api/auth/login') &&
              !path.contains('/api/auth/register') &&
              !path.contains('/api/auth/verify') &&
              !path.contains('/api/auth/refresh')) {
            final success = await _tryRefreshToken(ref);
            if (success) {
              // Retry the failed request with the new token
              final token = await ref.read(storageServiceProvider).getToken();
              e.requestOptions.headers['Authorization'] = 'Bearer $token';
              final opts = Options(
                method: e.requestOptions.method,
                headers: e.requestOptions.headers,
              );
              try {
                final response = await dio.request(
                  e.requestOptions.path,
                  options: opts,
                  data: e.requestOptions.data,
                  queryParameters: e.requestOptions.queryParameters,
                );
                return handler.resolve(response);
              } catch (retryError) {
                return handler.next(e);
              }
            } else {
              // Always clean up expired token on refresh failure to prevent infinite request loops
              await _handleRefreshFailure(ref);
            }
          }
        }

        // If we get a connection error, trigger a health check to confirm server status
        if (e.type == DioExceptionType.connectionError ||
            e.type == DioExceptionType.connectionTimeout) {
          ref.read(serverStatusProvider.notifier).checkHealth();
        }

        return handler.next(e);
      },
    ),
  );
}

Completer<bool>? _refreshCompleter;

Future<bool> _tryRefreshToken(dynamic ref) async {
  if (_refreshCompleter != null) {
    debugPrint('⏳ [DIO] Token refresh already in progress, awaiting result...');
    return _refreshCompleter!.future;
  }

  _refreshCompleter = Completer<bool>();

  try {
    final storage = ref.read(storageServiceProvider);
    final refreshToken = await storage.getRefreshToken();
    debugPrint('🔄 [DIO] Attempting token refresh...');
    if (refreshToken == null || refreshToken.trim().isEmpty) {
      await _handleRefreshFailure(ref);
      _refreshCompleter!.complete(false);
      _refreshCompleter = null;
      return false;
    }

    final dio = Dio(BaseOptions(baseUrl: active8080Url));
    final response = await dio.post('/api/auth/refresh', data: {
      'refreshToken': refreshToken,
      'token': refreshToken,
    });

    final responseData = response.data;
    if (response.statusCode == 200 && responseData != null) {
      final Map<String, dynamic> data = responseData is Map
          ? (responseData['data'] is Map
              ? Map<String, dynamic>.from(responseData['data'])
              : Map<String, dynamic>.from(responseData))
          : {};
      final newToken = data['jwtToken']?.toString() ??
          data['accessToken']?.toString() ??
          data['token']?.toString();
      final newRefreshToken = data['refreshToken']?.toString();

      if (newToken != null && newToken.isNotEmpty) {
        debugPrint('✅ [DIO] Token refresh successful');
        await storage.setToken(newToken);
        if (newRefreshToken != null && newRefreshToken.isNotEmpty) {
          await storage.setRefreshToken(newRefreshToken);
        }
        _refreshCompleter!.complete(true);
        _refreshCompleter = null;
        return true;
      }
    }

    debugPrint(
        '❌ [DIO] Token refresh failed with status: ${response.statusCode}');
    await _handleRefreshFailure(ref);
    _refreshCompleter!.complete(false);
    _refreshCompleter = null;
    return false;
  } catch (e) {
    debugPrint('❌ [DIO] Token refresh exception: $e');
    await _handleRefreshFailure(ref);
    _refreshCompleter!.complete(false);
    _refreshCompleter = null;
    return false;
  }
}

Future<void> _handleRefreshFailure(dynamic ref) async {
  try {
    final StorageService storage = ref.read(storageServiceProvider);
    await storage.deleteToken();
    await storage.deleteRefreshToken();
    await storage.setUserId('');
    await storage.setUserEmail('');

    try {
      ref.read(isLoggedInProvider.notifier).setLoggedIn(false);
    } catch (_) {}

    if (!_isExpiring) {
      _isExpiring = true;
      authEventStreamController.add('TOKEN_EXPIRED');
      Future.delayed(const Duration(seconds: 5), () => _isExpiring = false);
    }
  } catch (e) {
    debugPrint('❌ [DIO] Error handling refresh failure: $e');
  }
}

class _RetryInterceptor extends Interceptor {
  final Dio dio;
  final dynamic ref;
  final int maxRetries = 2;

  _RetryInterceptor(this.dio, this.ref);

  @override
  Future<void> onError(
      DioException err, ErrorInterceptorHandler handler) async {
    // Don't retry if the server is known to be offline
    final status = ref.read(serverStatusProvider);
    if (status == ServerStatus.offline) {
      return super.onError(err, handler);
    }

    var requestOptions = err.requestOptions;
    if (_shouldRetry(err)) {
      int attempt = (requestOptions.extra['retry_attempt'] ?? 0) + 1;
      if (attempt <= maxRetries) {
        requestOptions.extra['retry_attempt'] = attempt;
        // Exponential backoff
        int delayMs = (1000 * (1 << (attempt - 1)));
        await Future.delayed(Duration(milliseconds: delayMs));
        try {
          final response = await dio.fetch(requestOptions);
          return handler.resolve(response);
        } catch (e) {
          if (e is DioException) return super.onError(e, handler);
        }
      }
    }
    return super.onError(err, handler);
  }

  bool _shouldRetry(DioException err) {
    return err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.connectionError ||
        (err.response?.statusCode != null && err.response!.statusCode! >= 500);
  }
}
