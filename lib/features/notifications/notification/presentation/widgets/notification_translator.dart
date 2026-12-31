import 'package:flutter/widgets.dart';
import 'package:locato/features/notifications/notification/domain/entities/notification_entity.dart';
import 'package:locato/features/notifications/notification/domain/entities/notification_type.dart';

typedef NotificationModel = NotificationEntity;

class NotificationTranslator {
  static bool _isMeaningfulText(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return false;
    final isBareCode =
        trimmed.toUpperCase() == trimmed && !trimmed.contains(' ');
    return !isBareCode;
  }

  static String getTitle(BuildContext context, NotificationModel notification) {
    if (_isMeaningfulText(notification.title)) {
      return notification.title;
    }

    final effectiveType = NotificationType.fromString(notification.type.name);
    switch (effectiveType) {
      case NotificationType.NEW_PRODUCT:
        return 'New Product Added';
      case NotificationType.NEW_REEL:
        return 'New Reel Shared';
      case NotificationType.NEW_SERVICE:
        return 'New Service Added';
      case NotificationType.CHAT_MESSAGE:
        return 'New Message';
      case NotificationType.ORDER_CREATED:
        return 'Order Created';
      case NotificationType.ORDER_ACCEPTED:
        return 'Order Accepted';
      case NotificationType.ORDER_COMPLETED:
      case NotificationType.ORDER_DELIVERED:
        return 'Order Delivered';
      case NotificationType.ORDER_CANCELLED:
      case NotificationType.ORDER_REJECTED:
        return 'Order Cancelled';
      case NotificationType.FOLLOW:
        return 'New Follower';
      case NotificationType.PROMOTION:
        return 'Special Offer';
      default:
        return 'System Notification';
    }
  }

  static String getMessage(
      BuildContext context, NotificationModel notification) {
    if (_isMeaningfulText(notification.message)) {
      return notification.message;
    }

    final effectiveType = NotificationType.fromString(notification.type.name);
    switch (effectiveType) {
      case NotificationType.NEW_PRODUCT:
        return 'Check out the latest product added to shop.';
      case NotificationType.NEW_REEL:
        return 'Watch new reel video now.';
      case NotificationType.NEW_SERVICE:
        return 'New service is available now.';
      case NotificationType.CHAT_MESSAGE:
        return 'You received a new message.';
      case NotificationType.ORDER_CREATED:
        return 'Your order has been placed successfully.';
      case NotificationType.ORDER_ACCEPTED:
        return 'Shopkeeper accepted your order.';
      case NotificationType.ORDER_COMPLETED:
      case NotificationType.ORDER_DELIVERED:
        return 'Order delivered successfully.';
      case NotificationType.ORDER_CANCELLED:
      case NotificationType.ORDER_REJECTED:
        return 'Your order has been cancelled.';
      case NotificationType.FOLLOW:
        return 'Someone started following your shop.';
      case NotificationType.PROMOTION:
        return 'Exclusive promotion available for you.';
      default:
        return 'You have a new update.';
    }
  }
}
