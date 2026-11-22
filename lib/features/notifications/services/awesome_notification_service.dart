import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/models/notification_action.dart';
import '../presentation/providers/notification_action_provider.dart';

final awesomeNotificationServiceProvider = Provider<AwesomeNotificationService>((ref) {
  return AwesomeNotificationService(ref);
});

class AwesomeNotificationService {
  final Ref? _ref;
  static final StreamController<ReceivedAction> _actionStreamController = StreamController<ReceivedAction>.broadcast();

  AwesomeNotificationService(this._ref);

  Future<void> init() async {
    if (kIsWeb) {
      debugPrint('ℹ️ [Awesome] Skipping AwesomeNotifications initialization on Web.');
      return;
    }
    if (_ref == null) {
      debugPrint('⚠️ [Awesome] Cannot initialize listeners without Ref (Isolate state?)');
      return;
    }
    await AwesomeNotifications().initialize(
      'resource://mipmap/ic_launcher',
      [
        NotificationChannel(
          channelKey: 'chat_messages',
          channelName: 'Chat Messages',
          channelDescription: 'Notification channel for chat messages',
          defaultColor: const Color(0xFF1A237E),
          ledColor: Colors.white,
          importance: NotificationImportance.Max,
          channelShowBadge: true,
          onlyAlertOnce: false,
          playSound: true,
          criticalAlerts: true,
        ),
        NotificationChannel(
          channelKey: 'orders',
          channelName: 'Orders',
          channelDescription: 'Notification channel for order updates',
          defaultColor: const Color(0xFF1A237E),
          ledColor: Colors.white,
          importance: NotificationImportance.Max,
          channelShowBadge: true,
          playSound: true,
        ),
        NotificationChannel(
          channelKey: 'shop_updates',
          channelName: 'Shop Updates',
          channelDescription: 'Notification channel for shop activities',
          defaultColor: const Color(0xFF1A237E),
          ledColor: Colors.white,
          importance: NotificationImportance.Max,
          channelShowBadge: true,
          playSound: true,
        ),
        NotificationChannel(
          channelKey: 'product_updates',
          channelName: 'Product Updates',
          channelDescription: 'Notification channel for product updates',
          defaultColor: const Color(0xFF1A237E),
          ledColor: Colors.white,
          importance: NotificationImportance.Max,
          channelShowBadge: true,
          playSound: true,
        ),
        NotificationChannel(
          channelKey: 'service_updates',
          channelName: 'Service Updates',
          channelDescription: 'Notification channel for service updates',
          defaultColor: const Color(0xFF1A237E),
          ledColor: Colors.white,
          importance: NotificationImportance.Max,
          channelShowBadge: true,
          playSound: true,
        ),
        NotificationChannel(
          channelKey: 'reel_updates',
          channelName: 'Reel Updates',
          channelDescription: 'Notification channel for new reels',
          defaultColor: const Color(0xFF1A237E),
          ledColor: Colors.white,
          importance: NotificationImportance.High,
          channelShowBadge: true,
          playSound: true,
        ),
      ],
      debug: true,
    );

    // Get permission
    bool isAllowed = await AwesomeNotifications().isNotificationAllowed();
    if (!isAllowed) {
      await AwesomeNotifications().requestPermissionToSendNotifications();
    }

    // Set up listeners
    AwesomeNotifications().setListeners(
      onActionReceivedMethod: onActionReceivedMethod,
      onNotificationCreatedMethod: onNotificationCreatedMethod,
      onNotificationDisplayedMethod: onNotificationDisplayedMethod,
      onDismissActionReceivedMethod: onDismissActionReceivedMethod,
    );

    // Listen to our internal static stream to handle interactions with Ref access
    _actionStreamController.stream.listen((receivedAction) {
      _handleAction(receivedAction);
    });
  }

  void _handleAction(ReceivedAction receivedAction) {
    debugPrint('🖱️ [NOTIFICATION INTERACTION] Action ID: ${receivedAction.buttonKeyPressed}');
    
    final payload = receivedAction.payload ?? {};
    final actionKey = receivedAction.buttonKeyPressed; 
    final userInput = receivedAction.buttonKeyInput;

    _ref?.read(notificationActionHandlerProvider).handleNotificationInteraction(
      Map<String, dynamic>.from(payload),
      actionKey: actionKey?.isEmpty == true ? null : actionKey,
      userInput: userInput,
    );
  }

  @pragma("vm:entry-point")
  static Future<void> onNotificationCreatedMethod(ReceivedNotification receivedNotification) async {
    debugPrint('[Notification] Created: ${receivedNotification.id}');
  }

  @pragma("vm:entry-point")
  static Future<void> onNotificationDisplayedMethod(ReceivedNotification receivedNotification) async {
    debugPrint('[Notification] Displayed: ${receivedNotification.id}');
  }

  @pragma("vm:entry-point")
  static Future<void> onDismissActionReceivedMethod(ReceivedAction receivedAction) async {
    debugPrint('[Notification] Dismissed: ${receivedAction.id}');
  }

  @pragma("vm:entry-point")
  static Future<void> onActionReceivedMethod(ReceivedAction receivedAction) async {
    debugPrint('⚡ [ACTION] Received in static method: ${receivedAction.buttonKeyPressed}');
    
    // Add to stream so the initialized service can handle it with context
    _actionStreamController.add(receivedAction);

    // If app is in background/killed, we might need to handle SilentBackgroundAction here.
    // AwesomeNotifications will try to launch the app if ActionType is Default.
    // If SilentBackgroundAction, it will execute this method without bringing app to foreground.
  }

  Future<void> showNotification({
    required int id,
    required String title,
    required String body,
    String? channelKey,
    String? largeIcon,
    String? bigPicture,
    NotificationLayout layout = NotificationLayout.Default,
    Map<String, String?>? payload,
    List<NotificationAction>? actions,
  }) async {
    List<NotificationActionButton>? actionButtons;
    if (actions != null && actions.isNotEmpty) {
      // Filter out redundant DEEP_LINK actions that just duplicate opening the notification card
      final effectiveActions = actions.where((a) {
        final type = a.type.toUpperCase();
        final key = a.key.toUpperCase();
        if (type == 'INLINE_REPLY' || type == 'SILENT_API') return true;
        if (key.contains('REPLY') || key.contains('LIKE') || key.contains('READ') || key.contains('FOLLOW')) return true;
        return false;
      }).toList();

      debugPrint('   [Awesome] Actions Count: ${effectiveActions.length}');
      if (effectiveActions.isNotEmpty) {
        actionButtons = effectiveActions.map((a) {
          final isReply = a.key == 'REPLY_MESSAGE' || a.type.toUpperCase() == 'INLINE_REPLY';
          debugPrint('   [Awesome] Attaching Action: ${a.key} (Type: ${a.type})');
          return NotificationActionButton(
            key: a.key,
            label: a.label,
            actionType: isReply ? ActionType.SilentBackgroundAction : ActionType.Default,
            requireInputText: isReply,
            autoDismissible: !isReply,
          );
        }).toList();
      }
    } else {
      debugPrint('   [Awesome] Actions Count: 0');
    }

    if (largeIcon != null) {
      debugPrint('   [Awesome] Downloading Large Icon: $largeIcon');
    }
    if (bigPicture != null) {
      debugPrint('   [Awesome] Downloading Big Picture: $bigPicture');
    }
    debugPrint('   [Awesome] Selected Layout: ${layout.name}');

    try {
      await AwesomeNotifications().createNotification(
        content: NotificationContent(
          id: id,
          channelKey: channelKey ?? 'shop_updates',
          title: title,
          body: body,
          icon: 'resource://mipmap/ic_launcher',
          largeIcon: largeIcon,
          bigPicture: bigPicture,
          notificationLayout: layout,
          payload: payload,
        ),
        actionButtons: actionButtons,
      );
      debugPrint('   [Awesome] Notification Created Successfully (ID: $id)');
    } catch (e) {
      debugPrint('   [Awesome] Error creating notification: $e');
      // Fallback to default layout if BigPicture/Messaging fails (e.g. image download error)
      if (layout != NotificationLayout.Default) {
        debugPrint('   [Awesome] Attempting fallback to Default layout...');
        await AwesomeNotifications().createNotification(
          content: NotificationContent(
            id: id,
            channelKey: channelKey ?? 'shop_updates',
            title: title,
            body: body,
            payload: payload,
          ),
          actionButtons: actionButtons,
        );
      }
    }
  }
}
