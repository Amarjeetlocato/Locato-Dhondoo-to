import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/notifications/device_token/presentation/controllers/device_token_controller.dart';

class NotificationServiceInitializer {
  static Future<void> init(WidgetRef ref) async {
    // Initialize Firebase messaging
    // Local notifications (Awesome) are now initialized within firebaseNotificationServiceProvider.init()
    // to wire up the action response handler correctly.
    await ref.read(firebaseNotificationServiceProvider).init();
  }
}
