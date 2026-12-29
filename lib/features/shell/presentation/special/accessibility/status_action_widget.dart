import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/features/status/presentation/pages/daily_status_page.dart';
import 'accessibility_menu.dart';

RadialActionSpec getStatusActionSpec({
  required BuildContext context,
  required WidgetRef ref,
  required VoidCallback onToggle,
}) {
  final l10n = context.l10n;

  return RadialActionSpec(
    label: l10n.statusWithColon('Daily Status').replaceAll(': Daily Status', '').isNotEmpty
        ? 'Status Update'
        : 'Status Update',
    colors: const [Color(0xFFFF5722), Color(0xFFE64A19)],
    iconBuilder: (_) => const BadgeIconWrapper(
      icon: Icons.motion_photos_on_rounded,
      badgeColor: Color(0xFFFFCC80),
      badgeIcon: Icons.add_rounded,
    ),
    onTap: () {
      if (!ModularLogic.checkAuthOrLogin(context, ref)) return;
      if (!ModularLogic.validateShopOwnership(context, ref)) return;

      onToggle();

      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => const DailyStatusPage(),
        ),
      );
    },
  );
}
