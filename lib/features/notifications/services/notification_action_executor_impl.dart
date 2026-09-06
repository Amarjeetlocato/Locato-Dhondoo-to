import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';
import '../../../core/api/api_client.dart';
import '../../../core/router/app_router.dart';
import '../domain/models/notification_action.dart';
import 'notification_action_executor.dart';

class NotificationActionExecutorImpl implements NotificationActionExecutor {
  final Dio _dio;
  final FlutterSecureStorage _storage;

  NotificationActionExecutorImpl({
    Dio? dio,
    FlutterSecureStorage? storage,
  })  : _dio = dio ?? Dio(BaseOptions(baseUrl: activeGatewayUrl)),
        _storage = storage ?? const FlutterSecureStorage();

  @override
  Future<void> executeBackgroundAction(
    NotificationAction action,
    Map<String, dynamic> payload, {
    String? userInput,
  }) async {
    final endpoint = action.endpoint;
    final method = action.method?.toUpperCase() ?? 'POST';

    if (endpoint == null) {
      debugPrint('❌ [ACTION EXECUTOR] No endpoint for action: ${action.key}');
      return;
    }

    // 🛡️ SECURITY HARDENING: Endpoint Validation
    if (endpoint.startsWith('http') || 
        endpoint.startsWith('//') || 
        endpoint.contains('javascript:') || 
        endpoint.contains('file:') || 
        endpoint.contains('data:')) {
      debugPrint('🚨 [SECURITY] Blocked malicious endpoint: $endpoint');
      return;
    }

    // 🛡️ SECURITY HARDENING: Ensure relative path starts with /
    String finalEndpoint = endpoint.startsWith('/') ? endpoint : '/$endpoint';

    try {
      final headers = <String, dynamic>{};
      if (action.authenticationRequired) {
        final token = await _storage.read(key: 'jwt_token');
        if (token != null) {
          headers['Authorization'] = 'Bearer $token';
        } else {
          debugPrint('⚠️ [ACTION EXECUTOR] Auth required but no token found for action: ${action.key}');
          return; // Block anonymous requests if auth is required
        }
      }

      // Handle placeholder replacement in endpoint
      payload.forEach((key, value) {
        if (value != null) {
          finalEndpoint = finalEndpoint.replaceAll('{$key}', Uri.encodeComponent(value.toString()));
        }
      });

      debugPrint('⚡ [ACTION] Executing: $method $finalEndpoint');
      
      final data = {
        if (userInput != null) 'message': userInput.trim(),
        ...payload,
      };

      Response response = await _dio.request(
        finalEndpoint,
        options: Options(
          method: method,
          headers: headers,
        ),
        data: method == 'GET' ? null : data,
        queryParameters: method == 'GET' ? data : null,
      );

      debugPrint('✅ [ACTION] Success: ${response.statusCode} for ${action.key}');
    } catch (e) {
      debugPrint('❌ [ACTION] Error executing ${action.key}: $e');
    }
  }

  @override
  Future<void> executeDeepLink(String route) async {
    if (route.isEmpty) return;
    
    debugPrint('🧭 [DEEP LINK] Resolving route: $route');
    final context = rootNavigatorKey.currentContext;
    
    if (context != null) {
      try {
        context.go(route);
        debugPrint('✅ [NAVIGATION] Success to: $route');
      } catch (e) {
        debugPrint('❌ [NAVIGATION] Failure: $e');
      }
    } else {
      debugPrint('⚠️ [NAVIGATION] Delayed: rootNavigatorKey.currentContext is null');
      // The actual navigation will happen once GoRouter is initialized
      // if we are coming from a terminated state.
    }
  }
}
