import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/features/customer_profile/presentation/controllers/customer_profile_controller.dart';
import 'package:locato/features/shop/presentation/widgets/verified_badge_avatar.dart';

class AccountWidget extends ConsumerWidget {
  const AccountWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(customerProfileControllerProvider).value;

    return GestureDetector(
      onTap: () => context.go('/account'),
      child: VerifiedBadgeAvatar(
        logoUrl: profile?.logoUrl,
        radius: 16,
        showBadge: false,
      ),
    );
  }
}
