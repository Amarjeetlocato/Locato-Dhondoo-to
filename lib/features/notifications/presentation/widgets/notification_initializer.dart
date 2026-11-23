import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/notifications/services/notification_service_initializer.dart';
import 'package:locato/features/chat/presentation/controllers/chat_presence_controller.dart';
import 'package:locato/features/chat/domain/repositories/chat_repository.dart';
import 'package:locato/features/chat/data/repositories/chat_repository_impl.dart';
import 'package:locato/features/notifications/presentation/providers/notifications_provider.dart';

import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/core/storage/storage_service.dart';

class NotificationInitializer extends ConsumerStatefulWidget {
  final Widget child;
  const NotificationInitializer({super.key, required this.child});

  @override
  ConsumerState<NotificationInitializer> createState() => _NotificationInitializerState();
}

class _NotificationInitializerState extends ConsumerState<NotificationInitializer> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      NotificationServiceInitializer.init(ref);
      final user = ref.read(authControllerProvider).value;
      if (user?.userId != null && user!.userId!.isNotEmpty) {
        final token = await ref.read(storageServiceProvider).getToken();
        ref.read(chatRepositoryProvider).initSocket(user.userId!, token: token);
      }
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    ref.read(chatPresenceProvider.notifier).setLifecycleState(state);

    if (state == AppLifecycleState.resumed) {
      // Refresh unread count when app comes to foreground
      ref.invalidate(unreadCountProvider);
      final user = ref.read(authControllerProvider).value;
      if (user?.userId != null && user!.userId!.isNotEmpty) {
        ref.read(storageServiceProvider).getToken().then((token) {
          ref.read(chatRepositoryProvider).initSocket(user.userId!, token: token);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Listen for login/logout to manage device token registration
    ref.listen(isLoggedInProvider, (previous, next) {
      if (previous == next) return;
      if (next == true) {
        // Register token after login safely after current frame
        WidgetsBinding.instance.addPostFrameCallback((_) {
          ref.read(firebaseNotificationServiceProvider).registerAfterLogin();
          final user = ref.read(authControllerProvider).value;
          if (user?.userId != null && user!.userId!.isNotEmpty) {
            ref.read(storageServiceProvider).getToken().then((token) {
              ref.read(chatRepositoryProvider).initSocket(user.userId!, token: token);
            });
          }
        });
      } else if (next == false) {
        // Remove token after logout safely after current frame
        WidgetsBinding.instance.addPostFrameCallback((_) {
          ref.read(firebaseNotificationServiceProvider).removeToken();
        });
      }
    });

    return widget.child;
  }
}

