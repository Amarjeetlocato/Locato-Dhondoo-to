import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:locato/l10n/app_localizations.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/notifications/notification/data/repositories/notification_repository_impl.dart';
import 'package:locato/features/notifications/notification/presentation/controllers/notification_controller.dart';
import '../notification/domain/models/notification_action.dart';
import 'notification_action_executor_impl.dart';
import 'notification_action_handler.dart';

final awesomeNotificationServiceProvider =
    Provider<AwesomeNotificationService>((ref) {
  return AwesomeNotificationService(ref);
});

class AwesomeNotificationService {
  final Ref? _ref;
  bool _initialized = false;
  static final StreamController<ReceivedAction> _actionStreamController =
      StreamController<ReceivedAction>.broadcast();
  static StreamSubscription<ReceivedAction>? _actionStreamSubscription;
  static ReceivedAction? _pendingEarlyAction;
  static final Map<String, DateTime> _recentHandledActions = {};

  AwesomeNotificationService(this._ref);

  static List<NotificationChannel> _getChannels(AppLocalizations l10n) => [
        NotificationChannel(
          channelKey: 'chat_messages',
          channelName: l10n.channelChatName,
          channelDescription: l10n.channelChatDesc,
          defaultColor: const Color(0xFF1A237E),
          ledColor: Colors.white,
          importance: NotificationImportance.Max,
          channelShowBadge: true,
          onlyAlertOnce: false,
          playSound: true,
          enableVibration: true,
          criticalAlerts: true,
        ),
        NotificationChannel(
          channelKey: 'orders',
          channelName: l10n.channelOrdersName,
          channelDescription: l10n.channelOrdersDesc,
          defaultColor: const Color(0xFF1A237E),
          ledColor: Colors.white,
          importance: NotificationImportance.Max,
          channelShowBadge: true,
          playSound: true,
          enableVibration: true,
        ),
        NotificationChannel(
          channelKey: 'shop_updates',
          channelName: l10n.channelShopUpdatesName,
          channelDescription: l10n.channelShopUpdatesDesc,
          defaultColor: const Color(0xFF1A237E),
          ledColor: Colors.white,
          importance: NotificationImportance.Max,
          channelShowBadge: true,
          playSound: true,
          enableVibration: true,
        ),
        NotificationChannel(
          channelKey: 'product_updates',
          channelName: l10n.channelProductUpdatesName,
          channelDescription: l10n.channelProductUpdatesDesc,
          defaultColor: const Color(0xFF1A237E),
          ledColor: Colors.white,
          importance: NotificationImportance.Max,
          channelShowBadge: true,
          playSound: true,
        ),
        NotificationChannel(
          channelKey: 'service_updates',
          channelName: l10n.channelServiceUpdatesName,
          channelDescription: l10n.channelServiceUpdatesDesc,
          defaultColor: const Color(0xFF1A237E),
          ledColor: Colors.white,
          importance: NotificationImportance.Max,
          channelShowBadge: true,
          playSound: true,
        ),
        NotificationChannel(
          channelKey: 'reel_updates',
          channelName: l10n.channelReelUpdatesName,
          channelDescription: l10n.channelReelUpdatesDesc,
          defaultColor: const Color(0xFF1A237E),
          ledColor: Colors.white,
          importance: NotificationImportance.High,
          channelShowBadge: true,
          playSound: true,
        ),
        NotificationChannel(
          channelKey: 'follow_updates',
          channelName: l10n.channelFollowUpdatesName,
          channelDescription: l10n.channelFollowUpdatesDesc,
          defaultColor: const Color(0xFF1A237E),
          ledColor: Colors.white,
          importance: NotificationImportance.High,
          channelShowBadge: true,
          playSound: true,
        ),
        NotificationChannel(
          channelKey: 'general_updates',
          channelName: l10n.channelGeneralUpdatesName,
          channelDescription: l10n.channelGeneralUpdatesDesc,
          defaultColor: const Color(0xFF1A237E),
          ledColor: Colors.white,
          importance: NotificationImportance.High,
          channelShowBadge: true,
          playSound: true,
        ),
      ];

  static Future<AppLocalizations> _getL10n() async {
    final prefs = await SharedPreferences.getInstance();
    final lang = prefs.getString('language_code') ?? 'en';
    return lookupAppLocalizations(Locale(lang));
  }

  /// Ensures AwesomeNotifications core & channels exist even in a background isolate.
  static Future<void> ensureInitializedForBackground() async {
    if (kIsWeb) return;
    final l10n = await _getL10n();
    await AwesomeNotifications().initialize(
      'resource://mipmap/ic_launcher',
      _getChannels(l10n),
      debug: kDebugMode,
    );
  }

  Future<void> init() async {
    if (kIsWeb) {
      debugPrint(
          'ℹ️ [Awesome] Skipping AwesomeNotifications initialization on Web.');
      return;
    }
    if (_ref == null) {
      debugPrint('⚠️ [Awesome] Cannot initialize UI listeners without Ref');
      return;
    }
    if (_initialized) {
      return;
    }

    final l10n = await _getL10n();

    await AwesomeNotifications().initialize(
      'resource://mipmap/ic_launcher',
      _getChannels(l10n),
      debug: kDebugMode,
    );

    // Ask notification permission if needed
    final bool isAllowed = await AwesomeNotifications().isNotificationAllowed();
    if (!isAllowed) {
      await AwesomeNotifications().requestPermissionToSendNotifications();
    }

    // Attach listeners cleanly
    await AwesomeNotifications().setListeners(
      onActionReceivedMethod: onActionReceivedMethod,
      onNotificationCreatedMethod: onNotificationCreatedMethod,
      onNotificationDisplayedMethod: onNotificationDisplayedMethod,
      onDismissActionReceivedMethod: onDismissActionReceivedMethod,
    );

    // Subscribe to internal action stream (replace prior sub if re-initialized)
    await _actionStreamSubscription?.cancel();
    _actionStreamSubscription =
        _actionStreamController.stream.listen((receivedAction) {
      _handleAction(receivedAction);
    });

    // Replay any action that arrived before the stream listener attached
    if (_pendingEarlyAction != null) {
      final early = _pendingEarlyAction!;
      _pendingEarlyAction = null;
      _handleAction(early);
    }

    // Handle notification tap that launched the app from a terminated state
    final initialAction = await AwesomeNotifications()
        .getInitialNotificationAction(removeFromActionEvents: true);
    if (initialAction != null) {
      debugPrint(
          '🚀 [Awesome] Cold-start initial action detected: ${initialAction.payload}');
      _handleAction(initialAction);
    }

    _initialized = true;
  }

  bool _isDuplicateAction(ReceivedAction action) {
    final now = DateTime.now();
    _recentHandledActions.removeWhere(
      (_, ts) => now.difference(ts) > const Duration(seconds: 4),
    );
    final key =
        '${action.id}|${action.buttonKeyPressed}|${action.payload?['notificationId'] ?? ''}|${action.buttonKeyInput}';
    if (_recentHandledActions.containsKey(key)) {
      return true;
    }
    _recentHandledActions[key] = now;
    return false;
  }

  Future<void> _syncReadStateOnInteract(
    Map<String, dynamic> payload,
    String actionKey,
  ) async {
    final ref = _ref;
    if (ref == null || actionKey == 'DISMISS') return;
    final notifId = payload['notificationId']?.toString().trim();
    final isAlreadyHandledByExecutor =
        actionKey == 'MARK_READ' || actionKey == 'REPLY_MESSAGE';

    if (notifId != null && notifId.isNotEmpty && !isAlreadyHandledByExecutor) {
      if (ref.read(isLoggedInProvider)) {
        try {
          await ref.read(notificationRepositoryProvider).markAsRead(notifId);
        } catch (_) {}
      }
    }

    ref.invalidate(unreadCountProvider);
    ref.invalidate(notificationListProvider);
  }

  void _handleAction(ReceivedAction receivedAction) {
    if (_isDuplicateAction(receivedAction)) {
      debugPrint('⏭️ [Awesome] Skipping duplicate action delivery');
      return;
    }

    debugPrint(
        '🖱️ [NOTIFICATION INTERACTION] Action ID: ${receivedAction.buttonKeyPressed}');

    final payload = Map<String, dynamic>.from(receivedAction.payload ?? {});
    final actionKey = receivedAction.buttonKeyPressed;
    final userInput = receivedAction.buttonKeyInput;

    // Immediately dismiss notification from shade for instant 0ms user feedback
    if ((actionKey == 'REPLY_MESSAGE' || actionKey == 'MARK_READ') &&
        receivedAction.id != null) {
      AwesomeNotifications().dismiss(receivedAction.id!);
    }

    _ref
        ?.read(notificationActionHandlerProvider)
        .handleNotificationInteraction(
          payload,
          actionKey: actionKey.isEmpty ? null : actionKey,
          userInput: userInput,
        )
        .then((_) async {
      await _syncReadStateOnInteract(payload, actionKey);
    });
  }

  @pragma("vm:entry-point")
  static Future<void> onNotificationCreatedMethod(
      ReceivedNotification receivedNotification) async {
    debugPrint('[Notification] Created: ${receivedNotification.id}');
  }

  @pragma("vm:entry-point")
  static Future<void> onNotificationDisplayedMethod(
      ReceivedNotification receivedNotification) async {
    debugPrint('[Notification] Displayed: ${receivedNotification.id}');
  }

  @pragma("vm:entry-point")
  static Future<void> onDismissActionReceivedMethod(
      ReceivedAction receivedAction) async {
    debugPrint('[Notification] Dismissed: ${receivedAction.id}');
  }

  @pragma("vm:entry-point")
  static Future<void> onActionReceivedMethod(
      ReceivedAction receivedAction) async {
    debugPrint(
        '⚡ [ACTION] Received in static method: ${receivedAction.buttonKeyPressed}');

    if (_actionStreamController.hasListener) {
      _actionStreamController.add(receivedAction);
      return;
    }

    // App is in background/terminated isolate without active UI listener.
    // Execute background API actions directly, and buffer deep-link taps until UI mounts.
    final payload = Map<String, dynamic>.from(receivedAction.payload ?? {});
    final actionKey = receivedAction.buttonKeyPressed;
    final isSilentAction =
        receivedAction.actionType == ActionType.SilentBackgroundAction ||
            receivedAction.actionType == ActionType.SilentAction;

    if (isSilentAction && actionKey.isNotEmpty) {
      final handler =
          NotificationActionHandler(NotificationActionExecutorImpl());
      await handler.handleNotificationInteraction(
        payload,
        actionKey: actionKey,
        userInput: receivedAction.buttonKeyInput,
      );
      if ((actionKey == 'REPLY_MESSAGE' || actionKey == 'MARK_READ') &&
          receivedAction.id != null) {
        await AwesomeNotifications().dismiss(receivedAction.id!);
      }
    } else {
      _pendingEarlyAction = receivedAction;
    }
  }

  static String? validHttpUrl(String? url) {
    if (url == null) return null;
    final trimmed = url.trim();
    if (trimmed.isEmpty || trimmed == 'null') return null;
    if (trimmed.startsWith('http://') || trimmed.startsWith('https://')) {
      return trimmed;
    }
    return null;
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
    final safeLargeIcon = validHttpUrl(largeIcon);
    final safeBigPicture = validHttpUrl(bigPicture);

    // Ensure layout matches actually available rich image
    NotificationLayout effectiveLayout = layout;
    if (effectiveLayout == NotificationLayout.BigPicture &&
        safeBigPicture == null) {
      effectiveLayout = body.trim().isNotEmpty
          ? NotificationLayout.BigText
          : NotificationLayout.Default;
    } else if (effectiveLayout == NotificationLayout.Default &&
        safeBigPicture != null) {
      effectiveLayout = NotificationLayout.BigPicture;
    }

    List<NotificationActionButton>? actionButtons;
    if (actions != null && actions.isNotEmpty) {
      final effectiveActions = actions
          .where((a) {
            final type = a.type.toUpperCase();
            final key = a.key.toUpperCase();
            if (type == 'DISMISS' || key == 'DISMISS') return false;
            return type == 'INLINE_REPLY' ||
                type == 'SILENT_API' ||
                type == 'DEEP_LINK';
          })
          .take(3)
          .toList();

      debugPrint('   [Awesome] Actions Count: ${effectiveActions.length}');
      if (effectiveActions.isNotEmpty) {
        actionButtons = effectiveActions.map((a) {
          final actionTypeUpper = a.type.toUpperCase();
          final isReply =
              a.key == 'REPLY_MESSAGE' || actionTypeUpper == 'INLINE_REPLY';
          final isSilentApi = actionTypeUpper == 'SILENT_API';
          debugPrint(
              '   [Awesome] Attaching Action: ${a.key} (Type: ${a.type})');
          return NotificationActionButton(
            key: a.key,
            label: a.label,
            actionType: (isReply || isSilentApi)
                ? ActionType.SilentBackgroundAction
                : ActionType.Default,
            requireInputText: isReply,
            autoDismissible: !isReply,
          );
        }).toList();
      }
    }

    if (safeLargeIcon != null) {
      debugPrint('   [Awesome] Large Icon: $safeLargeIcon');
    }
    if (safeBigPicture != null) {
      debugPrint('   [Awesome] Big Picture: $safeBigPicture');
    }
    debugPrint(
        '   [Awesome] Channel: ${channelKey ?? 'shop_updates'} | Layout: ${effectiveLayout.name}');

    try {
      await AwesomeNotifications().createNotification(
        content: NotificationContent(
          id: id,
          channelKey: channelKey ?? 'shop_updates',
          title: title,
          body: body,
          icon: 'resource://mipmap/ic_launcher',
          largeIcon: safeLargeIcon,
          bigPicture: safeBigPicture,
          hideLargeIconOnExpand: false,
          roundedLargeIcon: true,
          notificationLayout: effectiveLayout,
          wakeUpScreen: true,
          payload: payload,
        ),
        actionButtons: actionButtons,
      );
      debugPrint('   [Awesome] Notification Created Successfully (ID: $id)');
    } catch (e) {
      debugPrint('   [Awesome] Error creating notification: $e');
      if (effectiveLayout != NotificationLayout.Default) {
        debugPrint('   [Awesome] Falling back to BigText/Default layout...');
        try {
          await AwesomeNotifications().createNotification(
            content: NotificationContent(
              id: id,
              channelKey: channelKey ?? 'shop_updates',
              title: title,
              body: body,
              icon: 'resource://mipmap/ic_launcher',
              largeIcon: safeLargeIcon,
              notificationLayout: NotificationLayout.BigText,
              payload: payload,
            ),
            actionButtons: actionButtons,
          );
        } catch (fallbackErr) {
          debugPrint('   [Awesome] Fallback notification error: $fallbackErr');
        }
      }
    }
  }
}
