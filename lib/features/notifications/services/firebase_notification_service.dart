import 'dart:io';
import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/widgets/form_components.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/notifications/data/repository/notification_repository_impl.dart';
import 'package:locato/features/notifications/presentation/providers/notifications_provider.dart';
import 'package:locato/features/chat/presentation/controllers/chat_presence_controller.dart';
import 'package:locato/core/router/app_router.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/firebase_options.dart';
import 'package:awesome_notifications/awesome_notifications.dart';
import '../domain/models/notification_action.dart';
import '../presentation/providers/notification_action_provider.dart';
import 'awesome_notification_service.dart';

/// Top-level background message handler.
/// This must be public (no underscore) and annotated with @pragma('vm:entry-point').
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  debugPrint('────────────────────────────────────────────────────────');
  debugPrint('🚀 [Background] Handler Started');
  
  // Initialize Firebase for the background isolate
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  if (message.notification != null) {
    debugPrint('⚠️ [WARNING] Notification Block Found - System will override rich UI');
  }

  debugPrint('[FCM] Raw Data Received: ${message.data}');
  
  // In background isolates, we create a temporary service instance to handle the display
  // We don't need a full Ref here since we are only using showNotification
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

  /// Logic shared between foreground and background handlers
  static Future<void> processMessage(RemoteMessage message, AwesomeNotificationService service) async {
    final data = message.data;
    final type = data['type']?.toString().toUpperCase() ?? 'DEFAULT';
    
    debugPrint('[FCM] Processing Type: $type');

    // 1. Determine Channel
    String channelKey = 'shop_updates';
    switch (type) {
      case 'CHAT': channelKey = 'chat_messages'; break;
      case 'ORDER': channelKey = 'orders'; break;
      case 'PRODUCT': channelKey = 'product_updates'; break;
      case 'SERVICE': channelKey = 'service_updates'; break;
      case 'REEL': channelKey = 'reel_updates'; break;
    }

    // 2. Determine Layout
    NotificationLayout layout = NotificationLayout.Default;
    switch (type) {
      case 'CHAT': layout = NotificationLayout.Messaging; break;
      case 'PRODUCT':
      case 'SERVICE':
      case 'REEL':
      case 'SHOP_CREATED':
        layout = NotificationLayout.BigPicture;
        break;
      case 'ORDER':
        layout = NotificationLayout.Inbox;
        break;
    }

    // 3. Extract Images
    // largeIcon (Avatar/Logo)
    String? largeIcon = data['avatarUrl'] ?? data['senderAvatar'] ?? data['shopLogo'] ?? data['userAvatar'];
    // bigPicture (Banner/Product/Reel)
    String? bigPicture = data['imageUrl'] ?? data['bannerUrl'] ?? data['productImage'] ?? data['serviceImage'] ?? data['reelThumbnail'];

    // 4. Parse Actions
    final actions = parseActionsStatic(message);

    // 5. Show Notification
    await service.showNotification(
      id: message.hashCode,
      title: message.notification?.title ?? data['title'] ?? 'New Notification',
      body: message.notification?.body ?? data['body'] ?? '',
      payload: data.map((key, value) => MapEntry(key, value.toString())),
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
      if (actionsJson == null) return [];
      final decoded = jsonDecode(actionsJson);
      return (decoded as List).map((e) => NotificationAction.fromJson(e)).toList();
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
        String? token = await _fcm.getToken();
        if (token != null) {
          _saveToken(token);
        }
      }

      _onMessageSubscription?.cancel();
      _onMessageSubscription = FirebaseMessaging.onMessage.listen(_onForegroundMessage);
      
      _onMessageOpenedAppSubscription?.cancel();
      _onMessageOpenedAppSubscription = FirebaseMessaging.onMessageOpenedApp.listen(_onMessageOpenedApp);

      RemoteMessage? initialMessage = await _fcm.getInitialMessage();
      if (initialMessage != null) {
        _onMessageOpenedApp(initialMessage);
      }
    } catch (e) {
      debugPrint('⚠️ [FCM] Initialization skipped or failed: $e');
    }

    _initialized = true;
  }

  /// Manually trigger registration (Call this after successful login)
  Future<void> registerAfterLogin() async {
    String? token = await _fcm.getToken();
    if (token != null) {
      debugPrint('Registering token after login: $token');
      await _saveToken(token);
    }
  }

  Future<void> _saveToken(String token) async {
    final user = await _ref.read(authControllerProvider.future);
    if (user != null && user.userId != null) {
      final deviceType = kIsWeb ? 'WEB' : (Platform.isIOS ? 'IOS' : 'ANDROID');
      try {
        await _ref.read(notificationRepositoryProvider).registerDeviceToken(
              user.userId!,
              token,
              deviceType,
            );
      } catch (e) {
        debugPrint('❌ [FCM] Error registering token: $e');
      }
    }
  }

  Future<void> removeToken() async {
    final token = await _fcm.getToken();
    final user = await _ref.read(authControllerProvider.future);
    if (token != null && user != null && user.userId != null) {
      try {
        await _ref.read(notificationRepositoryProvider).removeDeviceToken(user.userId!, token);
      } catch (e) {
        debugPrint('❌ [FCM] Error removing token: $e');
      }
    }
  }

  void _onForegroundMessage(RemoteMessage message) {
    debugPrint('🔔 [Foreground] FCM Received');
    debugPrint('[FCM] Raw Data: ${message.data}');
    
    if (message.notification != null) {
      debugPrint('⚠️ [WARNING] Notification Block Found - System might duplicate notification');
    }

    final data = message.data;
    final type = data['type'];
    final chatId = data['chatId'] ?? data['conversationId'] ?? data['targetId'];

    if (type == 'CHAT' && chatId != null) {
      final presence = _ref.read(chatPresenceProvider.notifier);
      final bool suppressed = presence.shouldSuppressNotification(chatId.toString());
      if (suppressed) {
        debugPrint('🔇 Suppressing foreground notification for active chat: $chatId');
        return;
      }
    }

    Future.microtask(() {
      _ref.invalidate(unreadCountProvider);
    });
    
    if (!kIsWeb) {
      processMessage(message, _ref.read(awesomeNotificationServiceProvider));
    } else {
      final title = message.notification?.title ?? data['title'] ?? 'Notification';
      final body = message.notification?.body ?? data['body'] ?? data['message'] ?? '';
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

  void _onMessageOpenedApp(RemoteMessage message) {
    debugPrint('🔔 NOTIFICATION TAPPED: ${message.data}');
    final data = message.data;
    
    // Check if deepLink is provided
    String? deepLink = data['deepLink']?.toString();
    if (deepLink != null && deepLink.isNotEmpty) {
      if (deepLink.startsWith('http://') || deepLink.startsWith('https://')) {
        final uri = Uri.tryParse(deepLink);
        if (uri != null) {
          deepLink = uri.path + (uri.hasQuery ? '?${uri.query}' : '');
        }
      }
      if (deepLink.isNotEmpty) {
        rootNavigatorKey.currentContext?.go(deepLink);
        return;
      }
    }

    final type = data['type']?.toString().toUpperCase();
    final targetId = data['targetId']?.toString();

    if (targetId == null || targetId.isEmpty) {
      switch (type) {
        case 'ORDER':
          rootNavigatorKey.currentContext?.go('/orders');
          break;
        case 'CHAT':
          rootNavigatorKey.currentContext?.go('/chat');
          break;
        case 'REEL':
          rootNavigatorKey.currentContext?.go('/reels');
          break;
        case 'SHOP':
        case 'FOLLOW':
          rootNavigatorKey.currentContext?.go('/account');
          break;
        default:
          rootNavigatorKey.currentContext?.go('/explore');
          break;
      }
      return;
    }

    switch (type) {
      case 'PRODUCT':
        // Navigate to Product Detail
        _ref.read(shopRepositoryProvider).getProductDetail(targetId).then((product) {
          rootNavigatorKey.currentContext?.goNamed('product-detail', extra: product);
        }).catchError((_) {
          rootNavigatorKey.currentContext?.go('/product/$targetId');
        });
        break;
      case 'SERVICE':
        // Navigate to Service Detail
        _ref.read(shopRepositoryProvider).getServiceDetail(targetId).then((service) {
          rootNavigatorKey.currentContext?.goNamed('product-detail', extra: service);
        }).catchError((_) {
          rootNavigatorKey.currentContext?.go('/service/$targetId');
        });
        break;
      case 'REEL':
        rootNavigatorKey.currentContext?.go('/reels?reelId=$targetId');
        break;
      case 'CHAT':
        rootNavigatorKey.currentContext?.go('/chat/detail/$targetId');
        break;
      case 'SHOP':
      case 'FOLLOW':
        rootNavigatorKey.currentContext?.go('/shop/$targetId');
        break;
      case 'ORDER':
        rootNavigatorKey.currentContext?.go('/orders/$targetId');
        break;
    }
  }

  List<NotificationAction> parseActions(
    RemoteMessage message,
  ) {
    return parseActionsStatic(message);
  }
}
