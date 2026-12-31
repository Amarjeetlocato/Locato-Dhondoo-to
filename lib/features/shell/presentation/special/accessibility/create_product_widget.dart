import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'accessibility_menu.dart';

RadialActionSpec getCreateProductActionSpec({
  required BuildContext context,
  required WidgetRef ref,
  required VoidCallback onToggle,
}) {
  return RadialActionSpec(
    label: '+ Create',
    colors: const [Color(0xFFFF6B00), Color(0xFFE65100)],
    iconBuilder: (_) => const BadgeIconWrapper(
      icon: Icons.video_call_rounded,
      badgeColor: Color(0xFFFFB74D),
      badgeIcon: Icons.add_rounded,
    ),
    onTap: () {
      if (!ModularLogic.checkAuthOrLogin(context, ref)) return;
      if (!ModularLogic.validateShopOwnership(context, ref)) return;
      onToggle();
      context.push('${AppRoutes.account}/${AppRoutes.creatorStudio}');
    },
  );
}
