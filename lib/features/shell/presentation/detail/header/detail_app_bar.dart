import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/utils/auto_semantics.dart';
import 'package:locato/core/widgets/safe_back_button.dart';
import 'package:locato/features/cart/presentation/controllers/cart_provider.dart';
import 'package:locato/features/notifications/notification/domain/entities/notification_type.dart';
import 'package:locato/features/notifications/notification/presentation/controllers/notification_controller.dart';
import 'package:locato/features/notifications/notification/presentation/screens/notification_screen.dart';

import 'package:locato/core/router/route_names.dart';

class DetailAppBar extends ConsumerWidget implements PreferredSizeWidget {
  final NotificationType notificationType;
  final String? title;

  const DetailAppBar({
    super.key,
    required this.notificationType,
    this.title,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartItems = ref.watch(cartControllerProvider).value ?? [];
    final cartCount =
        cartItems.fold<int>(0, (sum, item) => sum + item.quantity);

    final unreadCountAsync = ref.watch(unreadCountProvider);
    final notificationCount = unreadCountAsync.value ?? 0;

    return AppBar(
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
      elevation: 0,
      leading: const SafeBackButton(
        fallbackRoute: '/explore',
      ),
      title: title != null && title!.isNotEmpty
          ? Text(title!,
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black))
          : null,
      actions: [
        AutoSemantics(
          label: 'cart_button',
          isButton: true,
          child: IconButton(
            onPressed: () => context.push(AppRoutes.cart),
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.shopping_cart_outlined, size: 22),
                if (cartCount > 0)
                  Positioned(
                    right: -5,
                    top: -5,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      constraints:
                          const BoxConstraints(minWidth: 14, minHeight: 14),
                      child: Text(
                        cartCount > 99 ? '99+' : '$cartCount',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        AutoSemantics(
          label: 'notifications_button',
          isButton: true,
          child: IconButton(
            onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (c) =>
                        NotificationScreen(initialType: notificationType))),
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.notifications_none_outlined, size: 22),
                if (notificationCount > 0)
                  Positioned(
                    right: -5,
                    top: -5,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      constraints:
                          const BoxConstraints(minWidth: 14, minHeight: 14),
                      child: Text(
                        notificationCount > 99 ? '99+' : '$notificationCount',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
