import 'dart:convert';
import '../domain/models/notification_action.dart';
import '../domain/models/notification_action_type.dart';
import 'notification_action_registry.dart';
import 'notification_action_executor.dart';

class NotificationActionHandler {
  final NotificationActionExecutor executor;

  NotificationActionHandler(
    this.executor,
  );

  /// Central entry point for all notification interactions (Taps and Buttons)
  Future<void> handleNotificationInteraction(Map<String, dynamic> payload, {String? actionKey, String? userInput}) async {
    // 1. If an actionKey exists, it was a button click
    if (actionKey != null) {
      final actionsJson = payload['actionsJson'];
      if (actionsJson != null) {
        try {
          final List actions = jsonDecode(actionsJson);
          final actionMap = actions.firstWhere((e) => e['key'] == actionKey, orElse: () => null);
          if (actionMap != null) {
            await handleAction(action: NotificationAction.fromJson(actionMap), payload: payload, userInput: userInput);
            return;
          }
        } catch (e) {
          print('❌ [ACTION HANDLER] Error parsing actionsJson: $e');
        }
      }
    }

    // 2. Default Tap Logic (Deep Link or Fallback)
    String? route = payload['deepLink'];
    if (route == null || route.isEmpty) {
      route = _buildFallbackRoute(payload);
    }

    if (route != null && route.isNotEmpty) {
      if (route.startsWith('http://') || route.startsWith('https://')) {
        final uri = Uri.tryParse(route);
        if (uri != null) {
          route = uri.path + (uri.hasQuery ? '?${uri.query}' : '');
        }
      }
      await executor.executeDeepLink(route);
    }
  }

  String? _buildFallbackRoute(Map<String, dynamic> payload) {
    final type = payload['type']?.toString().toUpperCase();
    final targetId = payload['targetId']?.toString();

    if (targetId == null || targetId.isEmpty) {
      switch (type) {
        case 'CHAT':
          return '/chat';
        case 'ORDER':
          return '/orders';
        case 'REEL':
          return '/reels';
        case 'SHOP':
        case 'FOLLOW':
          return '/account';
        default:
          return '/explore';
      }
    }

    switch (type) {
      case 'CHAT':
        return '/chat/detail/$targetId';
      case 'PRODUCT':
        return '/product/$targetId';
      case 'SERVICE':
        return '/service/$targetId';
      case 'SHOP':
      case 'FOLLOW':
        return '/shop/$targetId';
      case 'ORDER':
        return '/orders/$targetId';
      case 'REEL':
        return '/reels?reelId=$targetId';
      default:
        return null;
    }
  }

  Future<void> handleAction({
    required NotificationAction action,
    required Map<String, dynamic> payload,
    String? userInput,
  }) async {
    final type = NotificationActionRegistry.getType(
      action.type,
    );

    switch (type) {
      case NotificationActionType.silentApi:
      case NotificationActionType.inlineReply:
        await executor.executeBackgroundAction(
          action,
          payload,
          userInput: userInput,
        );
        break;

      case NotificationActionType.deepLink:
        await executor.executeDeepLink(
          payload['deepLink'] ?? '',
        );
        break;

      case NotificationActionType.dismiss:
        break;
    }
  }
}
