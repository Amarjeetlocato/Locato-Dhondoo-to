import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/customer_profile/presentation/widgets/profile_widgets.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

class YourOrdersWidget extends StatelessWidget {
  const YourOrdersWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ProfileMenuItem(
      icon: Icons.shopping_bag_outlined,
      title: l10n.yourOrders,
      onTap: () => context.push(AppRoutes.orders),
    );
  }
}
