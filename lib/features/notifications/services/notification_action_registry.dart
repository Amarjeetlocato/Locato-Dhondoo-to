import '../notification/domain/models/notification_action_type.dart';

class NotificationActionRegistry {
  static NotificationActionType getType(
    String type,
  ) {
    switch (type.toUpperCase()) {
      case 'SILENT_API':
        return NotificationActionType.silentApi;

      case 'INLINE_REPLY':
        return NotificationActionType.inlineReply;

      case 'DISMISS':
        return NotificationActionType.dismiss;

      default:
        return NotificationActionType.deepLink;
    }
  }
}
