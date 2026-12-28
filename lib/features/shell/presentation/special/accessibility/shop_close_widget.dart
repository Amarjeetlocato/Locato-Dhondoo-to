import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'accessibility_menu.dart';

RadialActionSpec getShopCloseActionSpec({
  required BuildContext context,
  required WidgetRef ref,
  required VoidCallback onToggle,
}) {
  final l10n = context.l10n;
  final dashboard = ref.watch(shopkeeperDashboardControllerProvider).value;
  final shopId = dashboard?['shopId']?.toString();
  final currentStatus =
      dashboard?['status']?.toString().toUpperCase() ?? 'OPEN';
  final isOpenShop = currentStatus == 'OPEN';

  return RadialActionSpec(
    label: isOpenShop ? l10n.closed : l10n.open,
    colors: isOpenShop
        ? const [Color(0xFFEF4444), Color(0xFFB91C1C)]
        : const [Color(0xFF22C55E), Color(0xFF15803D)],
    iconBuilder: (_) => BadgeIconWrapper(
      icon: Icons.storefront_rounded,
      badgeColor:
          isOpenShop ? const Color(0xFFFCA5A5) : const Color(0xFF86EFAC),
      badgeIcon:
          isOpenShop ? Icons.power_settings_new_rounded : Icons.check_rounded,
    ),
    onTap: () {
      if (!ModularLogic.checkAuthOrLogin(context, ref)) return;
      if (!ModularLogic.validateShopOwnership(context, ref)) return;
      if (shopId != null) {
        final newStatus = isOpenShop ? 'CLOSED' : 'OPEN';
        ref
            .read(shopManagementControllerProvider.notifier)
            .updateShopStatus(shopId, newStatus);
      }
      onToggle();
    },
  );
}
