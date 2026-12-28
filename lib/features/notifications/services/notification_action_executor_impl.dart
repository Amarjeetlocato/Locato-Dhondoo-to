import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';
import '../../../core/api/api_client.dart';
import '../../../core/router/app_router.dart';
import '../../../core/router/route_names.dart';
import '../notification/domain/models/notification_action.dart';
import '../notification/presentation/widgets/notification_router.dart';
import 'notification_action_executor.dart';

class NotificationActionExecutorImpl implements NotificationActionExecutor {
  final Dio _dio;
  final FlutterSecureStorage _storage;

  static String? _pendingRoute;

  static void setPendingRoute(String? route) {
    final normalized = NotificationRouter.normalizeDeepLink(route);
    if (normalized != null && normalized.isNotEmpty) {
      _pendingRoute = normalized;
      debugPrint('🧭 [DEEP LINK] Queued pending route: $_pendingRoute');
    }
  }

  static String? consumePendingRoute() {
    final route = _pendingRoute;
    _pendingRoute = null;
    return route;
  }

  NotificationActionExecutorImpl({
    Dio? dio,
    FlutterSecureStorage? storage,
  })  : _dio = dio ?? Dio(BaseOptions(baseUrl: activeGatewayUrl)),
        _storage = storage ?? const FlutterSecureStorage();

  static Map<String, dynamic> _parseMetadata(dynamic raw) {
    if (raw is Map<String, dynamic>) return raw;
    if (raw is Map) return Map<String, dynamic>.from(raw);
    if (raw is String && raw.trim().isNotEmpty) {
      try {
        final decoded = jsonDecode(raw);
        if (decoded is Map<String, dynamic>) return decoded;
        if (decoded is Map) return Map<String, dynamic>.from(decoded);
      } catch (_) {}
    }
    return const <String, dynamic>{};
  }

  static String? _nonEmpty(dynamic value) {
    if (value == null) return null;
    final str = value.toString().trim();
    if (str.isEmpty || str == 'null') return null;
    return str;
  }

  static String? _resolveChatReceiverId(
    Map<String, dynamic> payload,
    Map<String, dynamic> meta,
  ) {
    final currentUserId = _nonEmpty(payload['userId']);
    final explicitCandidate = _nonEmpty(
      payload['receiverId'] ??
          payload['senderId'] ??
          meta['senderId'] ??
          payload['fromUserId'],
    );
    if (explicitCandidate != null &&
        !RegExp(r'USER_.*USER_').hasMatch(explicitCandidate)) {
      return explicitCandidate;
    }

    final convId = _nonEmpty(
      payload['conversationId'] ??
          meta['conversationId'] ??
          payload['targetId'],
    );
    if (convId == null) return null;

    if (currentUserId != null && convId.contains(currentUserId)) {
      final stripped = convId
          .replaceFirst('${currentUserId}_', '')
          .replaceFirst('_$currentUserId', '')
          .trim();
      if (stripped.isNotEmpty && stripped != convId) {
        return stripped;
      }
    }

    final userMatches = RegExp(r'USER_[^_]+').allMatches(convId).toList();
    if (userMatches.length >= 2) {
      for (final m in userMatches) {
        final part = m.group(0)!;
        if (part != currentUserId) return part;
      }
    }

    return explicitCandidate ?? convId;
  }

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

    // Security check: only allow relative gateway paths
    if (endpoint.startsWith('http') ||
        endpoint.startsWith('//') ||
        endpoint.contains('javascript:') ||
        endpoint.contains('file:') ||
        endpoint.contains('data:')) {
      debugPrint('🚨 [SECURITY] Blocked malicious endpoint: $endpoint');
      return;
    }

    String finalEndpoint = endpoint.startsWith('/') ? endpoint : '/$endpoint';

    try {
      final headers = <String, dynamic>{};
      if (action.authenticationRequired) {
        final token = await _storage.read(key: 'jwt_token');
        if (token != null && token.isNotEmpty) {
          headers['Authorization'] = 'Bearer $token';
        } else {
          debugPrint(
              '⚠️ [ACTION EXECUTOR] Auth required but no token found for action: ${action.key}');
          return;
        }
      }

      // Ensure {userId} placeholder can be filled from local secure storage if missing in payload
      final enrichedPayload = Map<String, dynamic>.from(payload);
      final meta = _parseMetadata(enrichedPayload['metadataJson']);
      if (_nonEmpty(enrichedPayload['userId']) == null) {
        final storedUserId = await _storage.read(key: 'user_id');
        if (storedUserId != null && storedUserId.isNotEmpty) {
          enrichedPayload['userId'] = storedUserId;
        }
      }

      // Handle placeholder replacement in endpoint
      enrichedPayload.forEach((key, value) {
        if (value != null && value.toString().isNotEmpty) {
          finalEndpoint = finalEndpoint.replaceAll(
            '{$key}',
            Uri.encodeComponent(value.toString()),
          );
        }
      });

      final trimmedInput = userInput?.trim();
      final isChatReply = action.key == 'REPLY_MESSAGE' ||
          finalEndpoint == '/api/chat/messages';

      dynamic requestData;
      Map<String, dynamic>? queryParams;

      if (isChatReply) {
        if (trimmedInput == null || trimmedInput.isEmpty) {
          debugPrint('⚠️ [ACTION] Skipping empty chat reply');
          return;
        }
        final receiverId = _resolveChatReceiverId(enrichedPayload, meta);
        if (receiverId == null || receiverId.isEmpty) {
          debugPrint('❌ [ACTION] Cannot resolve receiverId for inline reply');
          return;
        }
        requestData = {
          'receiverId': receiverId,
          'text': trimmedInput,
          'messageType': 'TEXT',
        };
      } else {
        final data = <String, dynamic>{
          if (trimmedInput != null && trimmedInput.isNotEmpty) ...{
            'message': trimmedInput,
            'content': trimmedInput,
          },
          ...enrichedPayload,
        };
        requestData = method == 'GET' ? null : data;
        queryParams = method == 'GET' ? data : null;
      }

      debugPrint('⚡ [ACTION] Executing: $method $finalEndpoint');

      final response = await _dio.request(
        finalEndpoint,
        options: Options(
          method: method,
          headers: headers,
        ),
        data: requestData,
        queryParameters: queryParams,
      );

      debugPrint(
          '✅ [ACTION] Success: ${response.statusCode} for ${action.key}');

      if (isChatReply) {
        final notifId = _nonEmpty(enrichedPayload['notificationId']);
        if (notifId != null && headers.containsKey('Authorization')) {
          try {
            await _dio.put(
              '/api/notifications/read/${Uri.encodeComponent(notifId)}',
              options: Options(headers: headers),
            );
          } catch (_) {}
        }
      }
    } catch (e) {
      debugPrint('❌ [ACTION] Error executing ${action.key}: $e');
    }
  }

  @override
  Future<void> executeDeepLink(String route) async {
    final normalized = NotificationRouter.normalizeDeepLink(route);
    if (normalized == null || normalized.isEmpty) return;

    debugPrint('🧭 [DEEP LINK] Resolving route: $normalized');
    final context = rootNavigatorKey.currentContext;

    if (context != null && context.mounted) {
      try {
        final router = GoRouter.of(context);
        final currentLoc = router.routeInformationProvider.value.uri.path;
        if (currentLoc == AppRoutes.splash) {
          // Hold until SplashScreen finishes initialization & redirects
          setPendingRoute(normalized);
          return;
        }
        router.go(normalized);
        debugPrint('✅ [NAVIGATION] Success to: $normalized');
        return;
      } catch (e) {
        debugPrint('❌ [NAVIGATION] Failure: $e');
      }
    }

    // Queue route if navigator isn't ready yet (cold start / terminated launch)
    setPendingRoute(normalized);
  }
}
