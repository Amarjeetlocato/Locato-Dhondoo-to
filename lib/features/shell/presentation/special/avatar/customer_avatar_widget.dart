import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/core/widgets/common_circle_avatar.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/customer_profile/presentation/controllers/customer_profile_controller.dart';

/// Shell Special Widget: Customer Avatar with Controller Matching & Asset Fallback
class CustomerAvatarWidget extends ConsumerWidget {
  final double radius;
  final bool showName;
  final bool showBadge;
  final VoidCallback? onTap;

  const CustomerAvatarWidget({
    super.key,
    this.radius = 20.0,
    this.showName = true,
    this.showBadge = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final user = ref.watch(authControllerProvider).value;
    final customerProfile = ref.watch(customerProfileControllerProvider).value;

    // 1. Resolve Customer Name, User ID & Backend Logo URL
    final String name = (customerProfile?.fullName != null &&
            customerProfile!.fullName!.isNotEmpty)
        ? customerProfile.fullName!
        : (user?.fullName.isNotEmpty == true
            ? user!.fullName
            : 'Customer Account');

    final String? uid = customerProfile?.userId ?? user?.userId;
    final String displayId = (uid != null && uid.isNotEmpty)
        ? (uid.startsWith('CUSTOMER_')
            ? uid
            : 'ID: ${uid.length > 8 ? uid.substring(0, 8) : uid}')
        : 'Customer';

    // Backend logo URL with clean fallback handling
    final String? backendLogoUrl = customerProfile?.logoUrl;

    final Widget avatarContent = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          children: [
            CommonCircleAvatar(
              backendLogoUrl, // Renders backend network photo if present, else assets/images/default_logo.png
              radius: radius,
              placeholderAsset: 'assets/images/default_logo.png',
            ),
            if (showBadge && user?.verified == true)
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  padding: const EdgeInsets.all(1.5),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.verified_user_rounded,
                    size: 13,
                    color: Colors.blue,
                  ),
                ),
              ),
          ],
        ),
        if (showName) ...[
          const SizedBox(width: 8),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ),
                    if (showBadge) ...[
                      const SizedBox(width: 3),
                      const Icon(
                        Icons.person_pin_rounded,
                        size: 14,
                        color: Colors.blue,
                      ),
                    ],
                  ],
                ),
                Text(
                  displayId,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.grey.shade600,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );

    return InkWell(
      onTap: onTap ?? () => context.push(AppRoutes.account),
      borderRadius: BorderRadius.circular(radius * 2),
      child: Padding(
        padding: const EdgeInsets.all(2.0),
        child: avatarContent,
      ),
    );
  }
}
