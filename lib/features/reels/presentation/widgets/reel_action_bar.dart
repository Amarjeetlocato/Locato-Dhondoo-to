import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/shop/presentation/widgets/verified_badge_avatar.dart';
import 'package:locato/features/reels/domain/entities/reel.dart';
import 'package:locato/features/reels/presentation/controllers/reels_controller.dart';
import 'package:locato/core/widgets/action_button.dart';
import 'package:locato/l10n/app_localizations.dart';

class ReelActionBar extends ConsumerWidget {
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
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final reelId = reel.id ?? '';
    final likeState = ref.watch(reelLikesProvider(reelId)).value;

    final isLiked = likeState?.likedByCurrentUser ?? reel.isLiked;
    final likeCount = likeState?.totalLikes ?? (reel.metrics?.likes ?? 0);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildShopAvatar(context, ref),
        const SizedBox(height: 20),
        ActionButton(
          icon: isLiked ? Icons.favorite : Icons.favorite_border,
          label: '$likeCount',
          color: isLiked ? Colors.red : Colors.white,
          onTap: () {
            ref.read(reelLikesProvider(reelId).notifier).toggleLike();
            onLike();
          },
          tooltip: l10n.like,
        ),
        ActionButton(
          icon: Icons.comment,
          label: (reel.metrics?.comments ?? 0).toString(),
          onTap: () => context.push('/reels/comments/$reelId'),
          tooltip: l10n.comments,
        ),
        ActionButton(
          icon: Icons.share,
          label: (reel.metrics?.shares ?? 0).toString(),
          onTap: () => context.push('/reels/share/$reelId'),
          tooltip: l10n.share,
        ),
      ],
    );
  }

  Widget _buildShopAvatar(BuildContext context, WidgetRef ref) {
    final shop = reel.shop;
    final shopId = shop?.id ?? reel.businessId;
    if (shopId == null || shopId.isEmpty || shopId == 'null') return const SizedBox.shrink();

    final cachedProfile = ref.watch(resolvedShopProfileProvider(shopId)).value;
    final logoUrl = (shop?.logoUrl != null && shop!.logoUrl!.isNotEmpty && shop.logoUrl != 'null')
        ? shop.logoUrl
        : cachedProfile?['logoUrl'];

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
              logoUrl: logoUrl,
              radius: 25,
              shopId: shopId,
              shopName: shop?.displayName ?? 'Shop',
              isVerified: shop?.isVerified ?? false,
              showBadge: false,
            ),
          ),
          if (shop?.isVerified ?? false)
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
          if (!(shop?.isVerified ?? false))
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
