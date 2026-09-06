import 'package:flutter/widgets.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/features/notifications/data/models/notification_model.dart';
import 'package:locato/features/notifications/domain/entities/notification_type.dart';

class NotificationTranslator {
  static String getTitle(BuildContext context, NotificationModel notification) {
    final l10n = context.l10n;
    switch (notification.type) {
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
        return l10n.notificationOrderCompleted;
      case NotificationType.ORDER_CANCELLED:
        return l10n.notificationOrderCancelled;
      case NotificationType.FOLLOW:
        return l10n.notificationFollow(notification.senderName ?? l10n.anonymous);
      default:
        return notification.title;
    }
  }

  static String getMessage(BuildContext context, NotificationModel notification) {
    final l10n = context.l10n;
    switch (notification.type) {
      case NotificationType.NEW_PRODUCT:
        return l10n.notificationNewProductMessage(
          notification.productName ?? l10n.product,
          notification.productPrice ?? '0',
        );
      case NotificationType.FOLLOW:
        return l10n.notificationFollow(notification.senderName ?? l10n.anonymous);
      default:
        // Attempt to translate the message if it's a known code
        if (notification.message.toUpperCase() == notification.message && !notification.message.contains(' ')) {
           // Might be a code
        }
        return notification.message;
    }
  }
}
