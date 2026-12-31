import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/config/environment_config.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/widgets/modular_components.dart';
import '../controllers/shop_follow_controller.dart';

class FollowButton extends ConsumerWidget {
  final String shopId;
  final String userId;
  final bool compact;

  const FollowButton({
    super.key,
    required this.shopId,
    required this.userId,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (EnvironmentConfig.isProduction) {
      return const SizedBox.shrink();
    }

    final followState = ref.watch(shopFollowControllerProvider(shopId));
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final isFollowing = followState.following;
    final isLoading = followState.isLoading;

    return ElevatedButton(
      onPressed: isLoading
          ? null
          : () {
              if (!ModularLogic.checkAuthOrLogin(context, ref)) return;
              ref
                  .read(shopFollowControllerProvider(shopId).notifier)
                  .toggleFollow(userId);
            },
      style: ElevatedButton.styleFrom(
        backgroundColor: isFollowing
            ? (isDark ? Colors.grey[800] : Colors.grey[100])
            : theme.colorScheme.onSurface,
        foregroundColor: isFollowing
            ? theme.colorScheme.onSurface
            : theme.colorScheme.surface,
        elevation: 0,
        minimumSize: Size(compact ? 70 : 100, compact ? 28 : 36),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: isLoading
          ? const SizedBox(
              width: 12,
              height: 12,
              child:
                  CircularProgressIndicator(strokeWidth: 2, color: Colors.grey),
            )
          : Text(
              isFollowing
                  ? context.l10n.following.toUpperCase()
                  : context.l10n.follow.toUpperCase(),
              style: TextStyle(
                fontSize: compact ? 9 : 12,
                fontWeight: FontWeight.bold,
              ),
            ),
    );
  }
}

class FollowersCounter extends ConsumerWidget {
  final String shopId;
  final double? fontSize;
  final bool showLabel;
  const FollowersCounter(
      {super.key, required this.shopId, this.fontSize, this.showLabel = true});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (EnvironmentConfig.isProduction) {
      return const SizedBox.shrink();
    }

    final followState = ref.watch(shopFollowControllerProvider(shopId));
    final theme = Theme.of(context);
    final l10n = context.l10n;

    return Text(
      showLabel
          ? l10n.followersCount(followState.followersCount)
          : (followState.followersCount >= 1000
              ? '${(followState.followersCount / 1000).toStringAsFixed(1)}K'
              : followState.followersCount.toString()),
      style: TextStyle(
        fontSize: fontSize ?? 13,
        color: theme.colorScheme.onSurface.withOpacity(0.7),
      ),
    );
  }
}
