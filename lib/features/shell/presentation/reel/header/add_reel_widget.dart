import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/config/environment_config.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

class AddReelWidget extends ConsumerWidget {
  const AddReelWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = context.l10n;

    return IconButton(
      tooltip: l10n.addReel,
      icon: Icon(
        Icons.add_box_outlined,
        color: isDark ? Colors.white : theme.colorScheme.onSurface,
        size: 26,
      ),
      onPressed: () {
        if (!ModularLogic.checkAuthOrLogin(context, ref)) return;
        if (!ModularLogic.validateShopOwnership(
          context,
          ref,
          guideUrl: EnvironmentConfig.youtubeAddReelGuide,
        )) {
          return;
        }
        context.push('${AppRoutes.account}/${AppRoutes.addReel}');
      },
    );
  }
}
