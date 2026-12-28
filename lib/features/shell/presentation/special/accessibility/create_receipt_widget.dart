import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'accessibility_menu.dart';

RadialActionSpec getCreateReceiptActionSpec({
  required BuildContext context,
  required WidgetRef ref,
  required VoidCallback onToggle,
}) {
  final l10n = context.l10n;

  return RadialActionSpec(
    label: l10n.createReceipt,
    colors: const [Color(0xFFA855F7), Color(0xFF7E22CE)],
    iconBuilder: (_) => const BadgeIconWrapper(
      icon: Icons.receipt_long_rounded,
      badgeColor: Color(0xFFE9D5FF),
      badgeIcon: Icons.edit_rounded,
    ),
    onTap: () {
      if (!ModularLogic.checkAuthOrLogin(context, ref)) return;
      if (!ModularLogic.validateShopOwnership(context, ref)) return;
      onToggle();
      context.push('${AppRoutes.orders}/create-receipt');
    },
  );
}
