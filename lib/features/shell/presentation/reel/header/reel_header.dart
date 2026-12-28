import 'package:flutter/material.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'add_reel_widget.dart';
import 'guide_widget.dart';

class ReelHeader extends StatelessWidget {
  const ReelHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final isDark = theme.brightness == Brightness.dark;

    return Positioned(
      top: MediaQuery.of(context).padding.top + 10,
      left: 16,
      right: 16,
      child: Row(
        children: [
          Text(
            l10n.reels,
            style: TextStyle(
              color: isDark ? Colors.white : theme.colorScheme.onSurface,
              fontSize: 24,
              fontWeight: FontWeight.bold,
              shadows: const [
                Shadow(
                  blurRadius: 4,
                  color: Colors.black45,
                  offset: Offset(0, 1),
                ),
              ],
            ),
          ),
          const Spacer(),
          const AddReelWidget(),
          const GuideWidget(),
        ],
      ),
    );
  }
}
