import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/notifications/services/notification_service_initializer.dart';
import 'package:locato/features/chat/presentation/controllers/chat_presence_controller.dart';
import 'package:locato/features/chat/data/repositories/chat_repository_impl.dart';
import 'package:locato/features/notifications/device_token/presentation/controllers/device_token_controller.dart';
import 'package:locato/features/notifications/notification/presentation/controllers/notification_controller.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/core/storage/storage_service.dart';
import 'package:locato/features/cart/presentation/controllers/cart_provider.dart';
import 'package:locato/features/chat/presentation/controllers/chat_provider.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/core/services/location_service.dart';

class NotificationInitializer extends ConsumerStatefulWidget {
  final Widget child;
  const NotificationInitializer({super.key, required this.child});

  @override
  ConsumerState<NotificationInitializer> createState() =>
      _NotificationInitializerState();
}

class _NotificationInitializerState
    extends ConsumerState<NotificationInitializer> with WidgetsBindingObserver {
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
      // Refresh unread count, cart, and location when app comes to foreground
      ref.invalidate(unreadCountProvider);
      ref.invalidate(notificationListProvider(null));
      ref.read(cartControllerProvider.notifier).fetchCart(isBackground: true);
      ref
          .read(locationServiceProvider.notifier)
          .getCurrentLocation(fallbackToDefault: true);
      final user = ref.read(authControllerProvider).value;
      if (user?.userId != null && user!.userId!.isNotEmpty) {
        ref.read(storageServiceProvider).getToken().then((token) {
          ref
              .read(chatRepositoryProvider)
              .initSocket(user.userId!, token: token);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Listen for login/logout to manage device token registration & data sync
    ref.listen(isLoggedInProvider, (previous, next) {
      if (previous == next) return;
      if (next == true) {
        // Synchronize all user data (Cart, Notifications, Location, Chat, Profile & Dashboard) after login
        WidgetsBinding.instance.addPostFrameCallback((_) async {
          ref.read(firebaseNotificationServiceProvider).registerAfterLogin();

          // Refresh user data across app
          ref.invalidate(customerProfileControllerProvider);
          ref.invalidate(shopkeeperDashboardControllerProvider);
          ref.invalidate(cartControllerProvider);
          ref.invalidate(unreadCountProvider);
          ref.invalidate(notificationListProvider(null));
          ref.invalidate(conversationControllerProvider);
          ref.invalidate(shopControllerProvider);
          ref.invalidate(nearbyProductsControllerProvider);
          ref.invalidate(nearbyServicesControllerProvider);
          ref.invalidate(nearbyReelsControllerProvider);

          // Get location & init socket
          ref
              .read(locationServiceProvider.notifier)
              .getCurrentLocation(fallbackToDefault: true);

          final user = ref.read(authControllerProvider).value;
          if (user?.userId != null && user!.userId!.isNotEmpty) {
            final token = await ref.read(storageServiceProvider).getToken();
            ref
                .read(chatRepositoryProvider)
                .initSocket(user.userId!, token: token);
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
