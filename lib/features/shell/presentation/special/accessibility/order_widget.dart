import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'accessibility_menu.dart';

RadialActionSpec getOrderActionSpec({
  required BuildContext context,
  required WidgetRef ref,
  required VoidCallback onToggle,
}) {
  final l10n = context.l10n;

  return RadialActionSpec(
    label: l10n.orders,
    colors: const [Color(0xFFF97316), Color(0xFFC2410C)],
    iconBuilder: (_) => const BadgeIconWrapper(
      icon: Icons.inventory_2_rounded,
      badgeColor: Color(0xFFFED7AA),
      badgeIcon: Icons.local_shipping_rounded,
    ),
    onTap: () {
      if (!ModularLogic.checkAuthOrLogin(context, ref)) return;
      onToggle();
      context.push(AppRoutes.orders);
    },
  );
}
