import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'accessibility_menu.dart';

RadialActionSpec getCreateProductActionSpec({
  required BuildContext context,
  required WidgetRef ref,
  required VoidCallback onToggle,
}) {
  final l10n = context.l10n;

  return RadialActionSpec(
    label: l10n.addProduct,
    colors: const [Color(0xFF3B82F6), Color(0xFF1D4ED8)],
    iconBuilder: (_) => const BadgeIconWrapper(
      icon: Icons.shopping_bag_rounded,
      badgeColor: Color(0xFF93C5FD),
      badgeIcon: Icons.add_rounded,
    ),
    onTap: () {
      if (!ModularLogic.checkAuthOrLogin(context, ref)) return;
      if (!ModularLogic.validateShopOwnership(context, ref)) return;
      onToggle();
      context.push('${AppRoutes.account}/${AppRoutes.addProduct}');
    },
  );
}
