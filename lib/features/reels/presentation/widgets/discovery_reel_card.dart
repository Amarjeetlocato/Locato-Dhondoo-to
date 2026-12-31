import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/features/shop/presentation/widgets/hover_video_preview.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/features/chat/presentation/controllers/chat_provider.dart';
import 'package:locato/features/shop/presentation/widgets/discovery_components.dart';

class DiscoveryReelCard extends BaseDiscoveryCard {
  final dynamic reel;
  final bool isOwner;
  final VoidCallback? onEdit, onDelete, onToggleVisibility;

  const DiscoveryReelCard({
    super.key,
    required this.reel,
    this.isOwner = false,
    this.onEdit,
    this.onDelete,
    this.onToggleVisibility,
  });

  static String? _extractVideoUrl(dynamic item) {
    if (item is Map) {
      return CommonNetworkImage.cleanUrl(item['reelVideo'] ??
          item['videoUrl'] ??
          item['video'] ??
          item['promoVideoUrl']);
    }
    return null;
  }

  static String? _extractThumbnailUrl(dynamic item) {
    if (item is Map) {
      return CommonNetworkImage.cleanUrl(item['reelThumbnail'] ??
          item['thumbnailUrl'] ??
          item['thumbnail'] ??
          item['imageUrl'] ??
          item['image']);
    }
    return null;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final videoUrl = _extractVideoUrl(reel);
    final imageUrl = _extractThumbnailUrl(reel);
    final shopId = (reel['businessId'] ??
            reel['shopId'] ??
            reel['shop']?['businessId'] ??
            reel['shop']?['shopId'] ??
            reel['channel']?['email'] ??
            '')
        .toString();
    final distance =
        reel['distance']?.toString() ?? reel['distanceKm']?.toString();
    final lat = reel['latitude'] ?? reel['lat'] ?? reel['shop']?['latitude'];
    final lon = reel['longitude'] ?? reel['lng'] ?? reel['shop']?['longitude'];
    final addr = reel['address'] ?? reel['shop']?['address'];
    final sName = reel['shopName'] ??
        reel['shop']?['businessName'] ??
        reel['shop']?['name'] ??
        reel['channel']?['shopName'];

    return buildCardFrame(
      context: context,
      ref: ref,
      mediaWidget: HoverVideoPreview(
        thumbnailUrl: imageUrl,
        videoUrl: videoUrl,
        placeholderAsset: 'assets/images/reel.png',
        showPlayIcon: true,
      ),
      price: null,
      badge: 'reel',
      title: reel['reelTitle']?.toString() ??
          reel['title']?.toString() ??
          reel['caption']?.toString() ??
          reel['reelDescription']?.toString() ??
          reel['description']?.toString(),
      shopId: shopId,
      distance: distance,
      latitude: (lat is num)
          ? lat.toDouble()
          : double.tryParse(lat?.toString() ?? ''),
      longitude: (lon is num)
          ? lon.toDouble()
          : double.tryParse(lon?.toString() ?? ''),
      shopAddress: addr?.toString(),
      shopName: sName?.toString(),
      isOwner: isOwner,
      visibility: reel['visibility']?.toString().toUpperCase(),
      onEdit: onEdit,
      onDelete: onDelete,
      onToggleVisibility: onToggleVisibility,
      onChat: () {
        ref.read(chatNavigationProvider).navigateToChat(
              context: context,
              shopId: shopId,
              sellerUserId: reel['userId'] ?? reel['creatorId'],
              displayName: reel['shop']?['shopName'] ??
                  reel['channel']?['shopName'] ??
                  context.l10n.shop,
              displayImage:
                  reel['shop']?['logoUrl'] ?? reel['channel']?['logoUrl'] ?? '',
              prefilledItem: reel,
            );
      },
      onTap: () {
        final reelId = (reel['id'] ?? reel['reelId'] ?? '').toString();
        final Map<String, dynamic> reelData = reel is Map<String, dynamic>
            ? reel
            : Map<String, dynamic>.from(reel as Map);
        if (reelId.isNotEmpty) {
          context.push('/reel/$reelId', extra: reelData);
        } else {
          context.push('/product-detail', extra: reelData);
        }
      },
    );
  }
}
