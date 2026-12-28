import 'dart:convert';
import 'package:flutter/foundation.dart';
import '../notification/domain/models/notification_action.dart';
import '../notification/domain/models/notification_action_type.dart';
import '../notification/presentation/widgets/notification_router.dart';
import 'notification_action_registry.dart';
import 'notification_action_executor.dart';

class NotificationActionHandler {
  final NotificationActionExecutor executor;

  NotificationActionHandler(
    this.executor,
  );

  /// Central entry point for all notification interactions (Taps and Buttons)
  Future<void> handleNotificationInteraction(
    Map<String, dynamic> payload, {
    String? actionKey,
    String? userInput,
  }) async {
    // 1. If an actionKey exists, it was a button click
    if (actionKey != null && actionKey.isNotEmpty) {
      final actionsJson = payload['actionsJson'];
      if (actionsJson != null && actionsJson.toString().isNotEmpty) {
        try {
          final List actions = actionsJson is String
              ? jsonDecode(actionsJson) as List
              : (actionsJson as List);
          final actionMap = actions.firstWhere(
            (e) => e['key'] == actionKey,
            orElse: () => null,
          );
          if (actionMap != null) {
            await handleAction(
              action: NotificationAction.fromJson(
                Map<String, dynamic>.from(actionMap as Map),
              ),
              payload: payload,
              userInput: userInput,
            );
            return;
          }
        } catch (e) {
          debugPrint('❌ [ACTION HANDLER] Error parsing actionsJson: $e');
        }
      }
    }

    // 2. Default Tap Logic (Deep Link or Fallback)
    String? route =
        NotificationRouter.normalizeDeepLink(payload['deepLink']?.toString());
    if (route == null || route.isEmpty) {
      route = buildFallbackRoute(payload);
    }

    if (route != null && route.isNotEmpty) {
      await executor.executeDeepLink(route);
    }
  }

  static String? buildFallbackRoute(Map<String, dynamic> payload) {
    final type = payload['type']?.toString().toUpperCase() ?? '';
    final subType = payload['subType']?.toString().toUpperCase() ?? '';
    final targetType = payload['targetType']?.toString().toUpperCase() ?? '';
    final targetId = payload['targetId']?.toString().trim();

    String? eventType = subType.isNotEmpty ? subType : targetType;
    final metaRaw = payload['metadataJson']?.toString();
    if (metaRaw != null && metaRaw.isNotEmpty) {
      try {
        final decoded = jsonDecode(metaRaw);
        if (decoded is Map && decoded['eventType'] != null) {
          eventType = decoded['eventType'].toString().toUpperCase();
        }
      } catch (_) {}
    }

    if (type == 'BUSINESS_VERIFICATION' ||
        targetType == 'BUSINESS_VERIFICATION' ||
        eventType == 'BUSINESS_VERIFICATION') {
      final query = (targetId != null && targetId.isNotEmpty)
          ? '?businessId=$targetId'
          : '';
      return '/account/verification-dashboard$query';
    }

    if (targetId == null || targetId.isEmpty) {
      if (type.startsWith('CHAT')) return '/chat';
      if (type.startsWith('ORDER')) return '/orders';
      if (type.contains('REEL')) return '/reels';
      if (type.startsWith('SHOP') || type == 'FOLLOW') return '/account';
      return '/notifications';
    }

    if (type.startsWith('CHAT')) return '/chat/detail/$targetId';
    if (type.contains('PRODUCT')) return '/product/$targetId';
    if (type.contains('SERVICE')) return '/service/$targetId';
    if (type.startsWith('SHOP') || type == 'FOLLOW') {
      if (targetId.startsWith('BUSINESS_') ||
          targetType == 'SHOP' ||
          targetType == 'BUSINESS') {
        return '/shop/$targetId';
      }
      return '/account';
    }
    if (type.startsWith('ORDER')) return '/orders/$targetId';
    if (type.contains('REEL')) return '/reels?reelId=$targetId';

    return '/notifications';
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
        final route = NotificationRouter.normalizeDeepLink(
              (action.endpoint != null && action.endpoint!.isNotEmpty)
                  ? action.endpoint
                  : payload['deepLink']?.toString(),
            ) ??
            buildFallbackRoute(payload) ??
            '';
        await executor.executeDeepLink(route);
        break;

      case NotificationActionType.dismiss:
        break;
    }
  }
}
