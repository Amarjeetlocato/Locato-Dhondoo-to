import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/features/shop/presentation/widgets/verified_badge_avatar.dart';
import 'package:locato/features/reels/domain/entities/reel.dart';
import 'package:locato/core/widgets/action_button.dart';
import 'package:locato/l10n/app_localizations.dart';

class ReelActionBar extends StatelessWidget {
  final Reel reel;
  final VoidCallback onLike;
  final VoidCallback onShopClick;

  const ReelActionBar({
    super.key,
    required this.reel,
    required this.onLike,
    required this.onShopClick,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildShopAvatar(),
        const SizedBox(height: 20),
        ActionButton(
          icon: reel.isLiked ? Icons.favorite : Icons.favorite_border,
          label: (reel.metrics?.likes ?? 0).toString(),
          color: reel.isLiked ? Colors.red : Colors.white,
          onTap: onLike,
          tooltip: l10n.like,
        ),
        ActionButton(
          icon: Icons.comment,
          label: (reel.metrics?.comments ?? 0).toString(),
          onTap: () => context.push('/reels/comments/${reel.id ?? ''}'),
          tooltip: l10n.comments,
        ),
        ActionButton(
          icon: Icons.share,
          label: (reel.metrics?.shares ?? 0).toString(),
          onTap: () => context.push('/reels/share/${reel.id ?? ''}'),
          tooltip: l10n.share,
        ),
      ],
    );
  }

  Widget _buildShopAvatar() {
    if (reel.shop == null) return const SizedBox.shrink();
    
    return GestureDetector(
      onTap: onShopClick,
      child: Stack(
        alignment: Alignment.bottomCenter,
        clipBehavior: Clip.none,
        children: [
          Container(
            padding: const EdgeInsets.all(2),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: VerifiedBadgeAvatar(
              logoUrl: reel.shop?.logoUrl,
              radius: 25,
              shopId: reel.shop?.id,
              shopName: reel.shop?.name,
              isVerified: reel.shop?.isVerified ?? false,
              showBadge: false,
            ),
          ),
          if (reel.shop?.isVerified ?? false)
            Positioned(
              right: -2,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.all(2),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.verified, color: Colors.blue, size: 14),
              ),
            ),
          if (!(reel.shop?.isVerified ?? false))
            Positioned(
              bottom: -10,
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.add, color: Colors.white, size: 20),
              ),
            ),
        ],
      ),
    );
  }
}
