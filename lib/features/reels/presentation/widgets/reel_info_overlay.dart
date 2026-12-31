import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/features/reels/domain/entities/reel.dart';
import 'package:locato/features/reels/presentation/controllers/reels_controller.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/chat/presentation/controllers/chat_provider.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/shop/presentation/widgets/universal_shop_preview_card.dart';
import 'package:locato/features/shop/presentation/widgets/follow_button.dart';
import 'package:locato/features/social/domain/entities/report.dart';
import 'package:locato/features/social/presentation/widgets/report_bottom_sheet.dart';
import 'package:locato/features/reels/presentation/pages/interactions/comments_page.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/core/api/api_client.dart';

class ReelInfoOverlay extends ConsumerStatefulWidget {
  final Reel reel;
  final VoidCallback onFollow;

  const ReelInfoOverlay({
    super.key,
    required this.reel,
    required this.onFollow,
  });

  @override
  ConsumerState<ReelInfoOverlay> createState() => _ReelInfoOverlayState();
}

class _ReelInfoOverlayState extends ConsumerState<ReelInfoOverlay> {
  bool _isNavigating = false;

  void _showMoreOptions(BuildContext context, bool isOwner) {
    final l10n = context.l10n;
    final reelId = widget.reel.id ?? '';
    final shopId = widget.reel.shop?.id ?? widget.reel.businessId;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          top: false,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(top: 10, bottom: 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  _buildMenuOption(
                    sheetContext,
                    Icons.flag_outlined,
                    l10n.reportReel,
                    () {
                      ReportBottomSheet.show(
                        context,
                        ref,
                        ReportTargetType.REEL,
                        reelId,
                      );
                    },
                  ),
                  if (isOwner)
                    _buildMenuOption(
                      sheetContext,
                      Icons.delete_outline,
                      '${l10n.delete} ${l10n.notificationReel}',
                      () => _confirmAndDeleteReel(reelId, shopId),
                      color: Colors.red,
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _confirmAndDeleteReel(String reelId, String? shopId) async {
    if (reelId.isEmpty || !mounted) return;
    final l10n = context.l10n;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('${l10n.delete} ${l10n.notificationReel}'),
        content: Text(
          l10n.deleteConfirmation(l10n.notificationReel.toLowerCase()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    try {
      await ref
          .read(shopManagementControllerProvider.notifier)
          .deleteItem(reelId, 'REEL', shopId: shopId);
      final deleteState = ref.read(shopManagementControllerProvider);
      if (deleteState.hasError) {
        throw deleteState.error!;
      }
      ref.invalidate(reelsControllerProvider);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.successfullyUpdated)),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${l10n.somethingWentWrong}: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Widget _buildMenuOption(
    BuildContext context,
    IconData icon,
    String title,
    VoidCallback onTap, {
    String? subtitle,
    Color? color,
  }) {
    final textColor = color ?? Colors.black87;
    return ListTile(
      leading: Icon(icon, color: textColor),
      title: Text(
        title,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(fontWeight: FontWeight.w600, color: textColor),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            )
          : null,
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authControllerProvider).value;
    final myDashboard = ref.watch(shopkeeperDashboardControllerProvider).value;
    final myShopId =
        (myDashboard?['shopId'] ?? myDashboard?['businessId'])?.toString();
    final shopId = widget.reel.shop?.id;
    final creatorId = widget.reel.creator?.id;
    final isOwner = user != null &&
        ((myShopId != null &&
                myShopId.isNotEmpty &&
                (myShopId == shopId || myShopId == widget.reel.businessId)) ||
            user.userId == shopId ||
            user.email == shopId ||
            user.userId == creatorId ||
            user.email == creatorId ||
            user.userId == widget.reel.userId);

    final likeState = ref.watch(reelLikesProvider(widget.reel.id ?? '')).value;
    final isLiked = likeState?.likedByCurrentUser ?? widget.reel.isLiked;
    final likesCount =
        likeState?.totalLikes ?? (widget.reel.metrics?.likes ?? 0);

    return Stack(
      children: [
        // Right Side Buttons (Icons as Diagrams)
        Positioned(
          right: 16,
          bottom: 120,
          child: Column(
            children: [
              GestureDetector(
                onTap: () => ref
                    .read(reelLikesProvider(widget.reel.id ?? '').notifier)
                    .toggleLike(),
                child: _buildSideButton(
                    isLiked ? Icons.favorite : Icons.favorite_border,
                    '$likesCount',
                    color: isLiked ? Colors.red : Colors.white),
              ),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () => CommentsPage.show(context, widget.reel.id ?? ''),
                child: _buildSideButton(Icons.chat_bubble_outline,
                    '${widget.reel.metrics?.comments ?? 0}'),
              ),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () {
                  final url = '$qrBaseUrl/reels?reelId=${widget.reel.id}';
                  Clipboard.setData(ClipboardData(text: url));
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                        content: Text(context.l10n.linkCopied),
                        duration: const Duration(seconds: 2)),
                  );
                },
                child: _buildSideButton(Icons.send_outlined, ''),
              ),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () async {
                  if (_isNavigating) return;

                  final shopId = widget.reel.shop?.id;
                  if (shopId == null || shopId.isEmpty || shopId == 'null')
                    return;

                  setState(() => _isNavigating = true);

                  debugPrint('Reel Id: ${widget.reel.id}');
                  debugPrint(
                      'Opening conversation with seller for shop: $shopId');

                  try {
                    await ref.read(chatNavigationProvider).navigateToChat(
                          context: context,
                          shopId: shopId,
                          sellerUserId:
                              widget.reel.userId, // Try if it's already there
                          displayName: widget.reel.shop?.displayName ??
                              widget.reel.creator?.name ??
                              context.l10n.seller,
                          displayImage: widget.reel.shop?.logoUrl ??
                              widget.reel.creator?.avatarUrl ??
                              '',
                          prefilledItem: widget.reel.toJson(),
                        );
                  } finally {
                    if (mounted) {
                      setState(() => _isNavigating = false);
                    }
                  }
                },
                child: _buildSideButton(Icons.chat_outlined, ''),
              ),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () => _showMoreOptions(context, isOwner),
                child: _buildSideButton(Icons.more_horiz, ''),
              ),
            ],
          ),
        ),

        // Bottom Info Area
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 32, 72, 16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.8)
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Reel Detail (Title/Caption/Description)
                Text(
                  widget.reel.title ??
                      widget.reel.caption ??
                      widget.reel.description ??
                      '',
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(
                            color: Colors.black54,
                            blurRadius: 4,
                            offset: Offset(0, 1))
                      ]),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),

                // Channel Info
                if (widget.reel.shop?.id != null &&
                    widget.reel.shop!.id!.isNotEmpty &&
                    widget.reel.shop!.id != 'null')
                  Row(
                    children: [
                      Expanded(
                        child: UniversalShopPreviewCard(
                          shopId: widget.reel.shop!.id!,
                          compact: true,
                        ),
                      ),
                      if (user?.userId != null &&
                          user!.userId != widget.reel.shop!.id)
                        Padding(
                          padding: const EdgeInsets.only(left: 8.0),
                          child: FollowButton(
                              shopId: widget.reel.shop!.id!,
                              userId: user.userId!,
                              compact: true),
                        ),
                    ],
                  )
                else
                  // Show Creator Info as fallback if Shop is missing
                  Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white24,
                          border: Border.all(color: Colors.white, width: 1),
                        ),
                        child: ClipOval(
                          child: (widget.reel.creator?.avatarUrl != null &&
                                  widget.reel.creator!.avatarUrl!
                                      .trim()
                                      .isNotEmpty)
                              ? CommonNetworkImage(
                                  imageUrl: widget.reel.creator!.avatarUrl,
                                  fit: BoxFit.cover)
                              : const Icon(Icons.person,
                                  color: Colors.white70, size: 20),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          widget.reel.creator?.name ??
                              widget.reel.shop?.displayName ??
                              context.l10n.locatoCreator,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                const SizedBox(height: 12),
                // Product Tag / Action (Diagram based)
                if (widget.reel.featuredProduct != null)
                  GestureDetector(
                    onTap: () {
                      context.pushNamed('product-detail', extra: {
                        'id': widget.reel.featuredProduct!.id,
                        'name': widget.reel.featuredProduct!.name,
                        'price': widget.reel.featuredProduct!.price,
                        'shopId': widget.reel.shop?.id,
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.white24),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.shopping_bag,
                              color: Colors.white, size: 18),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.reel.featuredProduct?.name ??
                                      context.l10n.viewProduct,
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  '₹${widget.reel.featuredProduct?.price ?? 0}',
                                  style: const TextStyle(
                                      color: Colors.white70, fontSize: 10),
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right,
                              color: Colors.white, size: 16),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSideButton(IconData icon, String label,
      {Color color = Colors.white}) {
    return Column(
      children: [
        Icon(icon, color: color, size: 28),
        if (label.isNotEmpty) ...[
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
                color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
          ),
        ],
      ],
    );
  }
}
