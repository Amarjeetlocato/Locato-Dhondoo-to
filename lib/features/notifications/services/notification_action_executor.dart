import '../notification/domain/models/notification_action.dart';

abstract class NotificationActionExecutor {

  Future<void> executeBackgroundAction(
    NotificationAction action,
    Map<String, dynamic> payload,
    {String? userInput}
  );

  Future<void> executeDeepLink(
    String route,
  );
}
