import 'dart:io';
import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/notifications/notification/data/repositories/notification_repository_impl.dart';
import 'package:locato/features/notifications/notification/presentation/controllers/notification_controller.dart';
import 'package:locato/features/notifications/device_token/presentation/controllers/device_token_controller.dart';
import 'package:locato/features/notifications/notification/presentation/widgets/notification_router.dart';
import 'package:locato/features/chat/presentation/controllers/chat_presence_controller.dart';
import 'package:locato/core/router/app_router.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/orders/presentation/controllers/order_controller.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/products/data/repositories/product_repository_impl.dart';
import 'package:locato/features/services/data/repositories/service_repository_impl.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/firebase_options.dart';
import 'package:awesome_notifications/awesome_notifications.dart';
import '../notification/domain/models/notification_action.dart';
import 'awesome_notification_service.dart';
import 'notification_action_executor_impl.dart';
import 'notification_action_handler.dart';

/// Top-level background message handler.
/// This must be public (no underscore) and annotated with @pragma('vm:entry-point').
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  debugPrint('────────────────────────────────────────────────────────');
  debugPrint('🚀 [Background] Handler Started');

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Initialize AwesomeNotifications channels in the background isolate
  await AwesomeNotificationService.ensureInitializedForBackground();

  if (message.notification != null) {
    debugPrint(
        '⚠️ [WARNING] Notification Block Found - System will also render notification');
  }

  debugPrint('[FCM] Raw Data Received: ${message.data}');

  final service = AwesomeNotificationService(null);
  await FirebaseNotificationService.processMessage(message, service);

  debugPrint('✅ [Background] Notification Created / Handler Completed');
  debugPrint('────────────────────────────────────────────────────────');
}

class FirebaseNotificationService {
  final Ref _ref;
  final FirebaseMessaging _fcm = FirebaseMessaging.instance;
  bool _initialized = false;
  StreamSubscription<RemoteMessage>? _onMessageSubscription;
  StreamSubscription<RemoteMessage>? _onMessageOpenedAppSubscription;

  FirebaseNotificationService(this._ref);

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

  static String? _firstValidUrl(List<dynamic> candidates) {
    for (final candidate in candidates) {
      final valid = AwesomeNotificationService.validHttpUrl(
        candidate?.toString(),
      );
      if (valid != null) return valid;
    }
    return null;
  }

  static String? _firstNonEmpty(List<dynamic> candidates) {
    for (final candidate in candidates) {
      if (candidate == null) continue;
      final str = candidate.toString().trim();
      if (str.isNotEmpty && str != 'null') return str;
    }
    return null;
  }

  /// Logic shared between foreground and background handlers
  static Future<void> processMessage(
      RemoteMessage message, AwesomeNotificationService service) async {
    final data = message.data;
    final type = data['type']?.toString().toUpperCase() ?? 'DEFAULT';
    final targetType = data['targetType']?.toString().toUpperCase() ?? '';
    final meta = _parseMetadata(data['metadataJson']);
    final eventType = _firstNonEmpty([
          data['subType'],
          meta['eventType'],
          meta['subType'],
          targetType,
        ])?.toUpperCase() ??
        '';

    debugPrint('[FCM] Processing Type: $type (eventType: $eventType)');

    // 1. Determine Channel
    String channelKey = 'general_updates';
    if (type.startsWith('CHAT')) {
      channelKey = 'chat_messages';
    } else if (type.startsWith('ORDER')) {
      channelKey = 'orders';
    } else if (type.contains('PRODUCT')) {
      channelKey = 'product_updates';
    } else if (type.contains('SERVICE')) {
      channelKey = 'service_updates';
    } else if (type.contains('REEL')) {
      channelKey = 'reel_updates';
    } else if (type.contains('FOLLOW')) {
      channelKey = 'follow_updates';
    } else if (type.startsWith('SHOP') || type == 'BUSINESS_VERIFICATION') {
      channelKey = 'shop_updates';
    }

    // 2. Extract Rich Images cleanly (treat "" as null!)
    final largeIcon = _firstValidUrl([
      data['largeIcon'],
      data['avatarUrl'],
      data['senderAvatar'],
      data['shopLogo'],
      data['userAvatar'],
      meta['shopLogo'],
      meta['businessLogo'],
      meta['logoUrl'],
      meta['senderLogo'],
    ]);

    var bigPicture = _firstValidUrl([
      data['bigPicture'],
      data['imageUrl'],
      data['bannerUrl'],
      data['productImage'],
      data['serviceImage'],
      data['reelThumbnail'],
      meta['bannerUrl'],
      meta['businessBanner'],
      meta['shopBanner'],
      message.notification?.android?.imageUrl,
    ]);

    // If order/shop only provided a logo in imageUrl and no distinct banner,
    // use it as bigPicture ONLY when largeIcon is empty or different, or keep BigPicture rich.
    if (bigPicture == null &&
        largeIcon != null &&
        (type.contains('PRODUCT') ||
            type.contains('SERVICE') ||
            type.contains('REEL') ||
            type.startsWith('SHOP'))) {
      bigPicture = largeIcon;
    }

    // 3. Determine Rich Notification Layout
    NotificationLayout layout;
    if (type.startsWith('CHAT')) {
      layout = bigPicture != null && bigPicture != largeIcon
          ? NotificationLayout.BigPicture
          : NotificationLayout.Messaging;
    } else if (bigPicture != null) {
      layout = NotificationLayout.BigPicture;
    } else if (type.startsWith('ORDER') ||
        type.startsWith('SHOP') ||
        type == 'BUSINESS_VERIFICATION' ||
        type == 'PROMOTION' ||
        type == 'ADMIN') {
      layout = NotificationLayout.BigText;
    } else {
      layout = NotificationLayout.BigText;
    }

    // 4. Build normalized payload with guaranteed deepLink
    final payload = <String, String?>{};
    data.forEach((key, value) {
      payload[key] = value?.toString();
    });
    if (eventType.isNotEmpty) {
      payload['subType'] ??= eventType;
    }
    final resolvedDeepLink =
        NotificationRouter.normalizeDeepLink(data['deepLink']?.toString()) ??
            NotificationActionHandler.buildFallbackRoute(payload);
    if (resolvedDeepLink != null && resolvedDeepLink.isNotEmpty) {
      payload['deepLink'] = resolvedDeepLink;
    }

    // 5. Parse Actions
    final actions = parseActionsStatic(message);

    // 6. Compute stable ID so updates for same notificationId replace cleanly
    final notifIdStr = data['notificationId']?.toString();
    final notificationId = (notifIdStr != null && notifIdStr.isNotEmpty)
        ? notifIdStr.hashCode & 0x7FFFFFFF
        : DateTime.now().millisecondsSinceEpoch.remainder(1000000);

    final title = _firstNonEmpty([
          message.notification?.title,
          data['title'],
        ]) ??
        'Dhondoo To';
    final body = _firstNonEmpty([
          message.notification?.body,
          data['body'],
          data['message'],
        ]) ??
        '';

    // 7. Show Rich Awesome Notification
    await service.showNotification(
      id: notificationId,
      title: title,
      body: body,
      payload: payload,
      largeIcon: largeIcon,
      bigPicture: bigPicture,
      layout: layout,
      actions: actions,
      channelKey: channelKey,
    );
  }

  static List<NotificationAction> parseActionsStatic(RemoteMessage message) {
    try {
      final actionsJson = message.data['actionsJson'];
      if (actionsJson == null || actionsJson.toString().isEmpty) return [];
      final decoded = jsonDecode(actionsJson);
      return (decoded as List)
          .map((e) =>
              NotificationAction.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    } catch (e) {
      debugPrint('❌ [FCM PARSER] Action parse error: $e');
      return [];
    }
  }

  Future<void> init() async {
    if (_initialized) {
      debugPrint('ℹ️ [FCM] Service already initialized. Skipping.');
      return;
    }

    try {
      if (kIsWeb) {
        try {
          final supported = await _fcm.isSupported();
          if (!supported) {
            debugPrint(
                'ℹ️ [FCM Web] Browser does not support FCM Push Notifications. Skipping FCM init.');
            _initialized = true;
            return;
          }
        } catch (e) {
          debugPrint(
              'ℹ️ [FCM Web] Browser notification check exception: $e. Skipping FCM init.');
          _initialized = true;
          return;
        }
      }

      NotificationSettings settings = await _fcm.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );

      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        debugPrint('User granted notification permission');
      }

      if (!kIsWeb) {
        await _ref.read(awesomeNotificationServiceProvider).init();
      }

      _fcm.onTokenRefresh.listen((newToken) {
        debugPrint('FCM Token Refreshed: $newToken');
        _saveToken(newToken);
      });

      final isLoggedIn = _ref.read(isLoggedInProvider);
      if (isLoggedIn) {
        try {
          String? token = await _fcm.getToken();
          if (token != null) {
            _saveToken(token);
          }
        } catch (e) {
          debugPrint('ℹ️ [FCM Web] Token fetch skipped: $e');
        }
      }

      _onMessageSubscription?.cancel();
      _onMessageSubscription =
          FirebaseMessaging.onMessage.listen(_onForegroundMessage);

      _onMessageOpenedAppSubscription?.cancel();
      _onMessageOpenedAppSubscription =
          FirebaseMessaging.onMessageOpenedApp.listen(_onMessageOpenedApp);

      try {
        RemoteMessage? initialMessage = await _fcm.getInitialMessage();
        if (initialMessage != null) {
          _onMessageOpenedApp(initialMessage);
        }
      } catch (e) {
        debugPrint('ℹ️ [FCM] Initial message check skipped: $e');
      }
    } catch (e) {
      debugPrint('⚠️ [FCM] Initialization skipped or failed: $e');
    }

    _initialized = true;
  }

  /// Manually trigger registration (Call this after successful login)
  Future<void> registerAfterLogin() async {
    try {
      if (kIsWeb) {
        final supported = await _fcm.isSupported();
        if (!supported) return;
      }
      String? token = await _fcm.getToken();
      if (token != null) {
        debugPrint('Registering token after login: $token');
        await _saveToken(token);
      }
    } catch (e) {
      debugPrint('ℹ️ [FCM] Token registration skipped/failed: $e');
    }
  }

  Future<void> _saveToken(String token) async {
    final user = await _ref.read(authControllerProvider.future);
    if (user != null && user.userId != null) {
      final deviceType = kIsWeb ? 'WEB' : (Platform.isIOS ? 'IOS' : 'ANDROID');
      try {
        final syncResult =
            await _ref.read(deviceTokenRepositoryProvider).syncDeviceToken(
                  userId: user.userId!,
                  deviceToken: token,
                  deviceType: deviceType,
                );
        if (syncResult != null && syncResult.deviceTokenId.isNotEmpty) {
          debugPrint(
              '✅ [FCM] Token smart-synced with backend! ID: ${syncResult.deviceTokenId}');
        } else {
          // Fallback to register if sync endpoint is unavailable
          await _ref.read(deviceTokenRepositoryProvider).registerDeviceToken(
                userId: user.userId!,
                deviceToken: token,
                deviceType: deviceType,
              );
        }
      } catch (e) {
        debugPrint('❌ [FCM] Error syncing token, using register fallback: $e');
        try {
          await _ref.read(deviceTokenRepositoryProvider).registerDeviceToken(
                userId: user.userId!,
                deviceToken: token,
                deviceType: deviceType,
              );
        } catch (_) {}
      }
    }
  }

  Future<void> removeToken() async {
    final token = await _fcm.getToken();
    final user = await _ref.read(authControllerProvider.future);
    if (token != null && user != null && user.userId != null) {
      try {
        await _ref
            .read(deviceTokenRepositoryProvider)
            .removeDeviceToken(userId: user.userId!, deviceToken: token);
      } catch (e) {
        debugPrint('❌ [FCM] Error removing token: $e');
      }
    }
  }

  void _onForegroundMessage(RemoteMessage message) {
    debugPrint('🔔 [Foreground] FCM Received');
    debugPrint('[FCM] Raw Data: ${message.data}');

    final data = message.data;
    final upperType = data['type']?.toString().toUpperCase() ?? '';
    final chatId = data['chatId'] ?? data['conversationId'] ?? data['targetId'];

    if (upperType.startsWith('CHAT') && chatId != null) {
      final presence = _ref.read(chatPresenceProvider.notifier);
      final bool suppressed =
          presence.shouldSuppressNotification(chatId.toString());
      if (suppressed) {
        debugPrint(
            '🔇 Suppressing foreground notification for active chat: $chatId');
        return;
      }
    }

    Future.microtask(() {
      _ref.invalidate(unreadCountProvider);
      _ref.invalidate(notificationListProvider);
      if (upperType.startsWith('ORDER')) {
        _ref
            .read(customerOrdersProvider.notifier)
            .fetchOrders(isBackground: true);
        _ref.read(shopOrdersProvider.notifier).fetchOrders(isBackground: true);
      }
    });

    if (!kIsWeb) {
      processMessage(message, _ref.read(awesomeNotificationServiceProvider));
    } else {
      final title =
          message.notification?.title ?? data['title'] ?? 'Notification';
      final body =
          message.notification?.body ?? data['body'] ?? data['message'] ?? '';
      final ctx = rootNavigatorKey.currentContext;
      if (ctx != null && body.isNotEmpty) {
        ModularLogic.showCustomSnackBar(
          context: ctx,
          message: '$title: $body',
          icon: Icons.notifications_active_outlined,
          iconColor: Colors.blueAccent,
        );
      }
    }
  }

  void _markFcmNotificationRead(Map<String, dynamic> data) {
    final notifId = data['notificationId']?.toString().trim();
    if (notifId == null || notifId.isEmpty) return;
    if (!_ref.read(isLoggedInProvider)) return;
    Future.microtask(() async {
      try {
        await _ref.read(notificationRepositoryProvider).markAsRead(notifId);
      } catch (_) {}
      _ref.invalidate(unreadCountProvider);
      _ref.invalidate(notificationListProvider);
    });
  }

  void _onMessageOpenedApp(RemoteMessage message) {
    debugPrint('🔔 NOTIFICATION TAPPED (FCM): ${message.data}');
    final data = message.data;
    _markFcmNotificationRead(data);

    final normalizedDeepLink =
        NotificationRouter.normalizeDeepLink(data['deepLink']?.toString());
    if (normalizedDeepLink != null && normalizedDeepLink.isNotEmpty) {
      _ref.read(notificationActionHandlerProvider).executor.executeDeepLink(
            normalizedDeepLink,
          );
      return;
    }

    final type = data['type']?.toString().toUpperCase() ?? '';
    final targetType = data['targetType']?.toString().toUpperCase() ?? '';
    final targetId = data['targetId']?.toString().trim();
    final meta = _parseMetadata(data['metadataJson']);
    final eventType = meta['eventType']?.toString().toUpperCase() ?? targetType;

    final ctx = rootNavigatorKey.currentContext;
    bool isOnSplash = true;
    if (ctx != null && ctx.mounted) {
      try {
        final currentLoc =
            GoRouter.of(ctx).routeInformationProvider.value.uri.path;
        isOnSplash = currentLoc == AppRoutes.splash;
      } catch (_) {}
    }

    if (ctx == null || isOnSplash) {
      final fallback = NotificationActionHandler.buildFallbackRoute(data);
      if (fallback != null && fallback.isNotEmpty) {
        NotificationActionExecutorImpl.setPendingRoute(fallback);
      }
      return;
    }

    if (type == 'BUSINESS_VERIFICATION' ||
        targetType == 'BUSINESS_VERIFICATION' ||
        eventType == 'BUSINESS_VERIFICATION') {
      final query = (targetId != null && targetId.isNotEmpty)
          ? '?businessId=$targetId'
          : '';
      _ref.read(notificationActionHandlerProvider).executor.executeDeepLink(
            '/account/verification-dashboard$query',
          );
      return;
    }

    if (targetId != null && targetId.isNotEmpty) {
      if (type.contains('PRODUCT')) {
        _ref
            .read(productRepositoryProvider)
            .getProductDetail(targetId)
            .then((product) {
          rootNavigatorKey.currentContext
              ?.goNamed('product-detail', extra: product.toJson());
        }).catchError((_) {
          _ref
              .read(notificationActionHandlerProvider)
              .executor
              .executeDeepLink('/product/$targetId');
        });
        return;
      } else if (type.contains('SERVICE')) {
        _ref
            .read(serviceRepositoryProvider)
            .getServiceDetail(targetId)
            .then((service) {
          rootNavigatorKey.currentContext
              ?.goNamed('product-detail', extra: service.toJson());
        }).catchError((_) {
          _ref
              .read(notificationActionHandlerProvider)
              .executor
              .executeDeepLink('/service/$targetId');
        });
        return;
      }
    }

    final fallback = NotificationActionHandler.buildFallbackRoute(data);
    if (fallback != null && fallback.isNotEmpty) {
      _ref
          .read(notificationActionHandlerProvider)
          .executor
          .executeDeepLink(fallback);
    }
  }

  List<NotificationAction> parseActions(
    RemoteMessage message,
  ) {
    return parseActionsStatic(message);
  }
}
