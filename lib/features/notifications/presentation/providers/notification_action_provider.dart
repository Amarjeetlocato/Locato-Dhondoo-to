import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../services/notification_action_executor.dart';
import '../../services/notification_action_executor_impl.dart';
import '../../services/notification_action_handler.dart';

final notificationActionExecutorProvider = Provider<NotificationActionExecutor>((ref) {
  return NotificationActionExecutorImpl();
});

final notificationActionHandlerProvider = Provider<NotificationActionHandler>((ref) {
  return NotificationActionHandler(ref.read(notificationActionExecutorProvider));
});
