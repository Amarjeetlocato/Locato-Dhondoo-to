import 'package:flutter/widgets.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/features/notifications/data/models/notification_model.dart';
import 'package:locato/features/notifications/domain/entities/notification_type.dart';

class NotificationTranslator {
  static bool _isMeaningfulText(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return false;
    final isBareCode =
        trimmed.toUpperCase() == trimmed && !trimmed.contains(' ');
    return !isBareCode;
  }

  static String getTitle(BuildContext context, NotificationModel notification) {
    // Prefer rich role-aware backend title (e.g., Shopkeeper "New Order Received 🔔",
    // "Order Bill Updated 🧾", "Message from Rahul 💬") when present.
    if (_isMeaningfulText(notification.title)) {
      return notification.title;
    }

    final l10n = context.l10n;
    final effectiveType = notification.subType ?? notification.type;
    switch (effectiveType) {
      case NotificationType.NEW_PRODUCT:
        return l10n.notificationNewProduct(notification.shopName ?? l10n.shop);
      case NotificationType.NEW_REEL:
        return l10n.notificationNewReel;
      case NotificationType.NEW_SERVICE:
        return l10n.notificationNewService;
      case NotificationType.CHAT_MESSAGE:
        return l10n.notificationChatMessage;
      case NotificationType.ORDER_CREATED:
        return l10n.notificationOrderCreated;
      case NotificationType.ORDER_ACCEPTED:
        return l10n.notificationOrderAccepted;
      case NotificationType.ORDER_COMPLETED:
      case NotificationType.ORDER_DELIVERED:
        return l10n.notificationOrderCompleted;
      case NotificationType.ORDER_CANCELLED:
      case NotificationType.ORDER_REJECTED:
        return l10n.notificationOrderCancelled;
      case NotificationType.FOLLOW:
        return l10n.notificationFollow(notification.senderName ?? l10n.anonymous);
      default:
        return notification.title.isNotEmpty
            ? notification.title
            : l10n.notifications;
    }
  }

  static String getMessage(
      BuildContext context, NotificationModel notification) {
    if (_isMeaningfulText(notification.message)) {
      return notification.message;
    }

    final l10n = context.l10n;
    final effectiveType = notification.subType ?? notification.type;
    switch (effectiveType) {
      case NotificationType.NEW_PRODUCT:
        return l10n.notificationNewProductMessage(
          notification.productName ?? l10n.product,
          notification.productPrice ?? '0',
        );
      case NotificationType.FOLLOW:
        return l10n.notificationFollow(notification.senderName ?? l10n.anonymous);
      default:
        return notification.message;
    }
  }
}
