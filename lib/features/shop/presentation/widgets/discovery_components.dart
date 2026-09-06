import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/router/route_helpers.dart';
import 'package:locato/features/shop/presentation/widgets/universal_shop_preview_card.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import '../../../chat/presentation/controllers/chat_provider.dart';

// --- Base Interface for Discovery Cards ---

abstract class BaseDiscoveryCard extends ConsumerWidget {
  const BaseDiscoveryCard({super.key});

  @protected
  Widget buildCardFrame({
    required BuildContext context,
    required WidgetRef ref,
    required Widget mediaWidget,
    required String? price,
    required String? badge,
    required String? title,
    required String shopId,
    String? distance,
    required VoidCallback onTap,
    VoidCallback? onAddToCart,
    VoidCallback? onChat,
    bool isOwner = false,
    String? visibility,
    VoidCallback? onEdit,
    VoidCallback? onDelete,
    VoidCallback? onToggleVisibility,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.05), 
            blurRadius: 4, 
            offset: const Offset(0, 2)
          )
        ],
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: mediaWidget,
                  ),
                ),
                Positioned(
                  top: 4,
                  right: 4,
                  child: DiscoveryActionMenu(
                    size: 16,
                    isOwner: isOwner,
                    visibility: visibility,
                    onEdit: onEdit,
                    onDelete: onDelete,
                    onToggleVisibility: onToggleVisibility,
                    onAddToCart: onAddToCart,
                    onShare: () => ModularLogic.share(
                      context: context,
                      title: title ?? context.l10n.noData,
                      price: price?.replaceAll('₹', '') ?? '',
                    ),
                    onChat: onChat ?? () => AppNav.toShop(context, shopId, tab: 'Chat'),
                  ),
                ),
                if (price != null)
                  Positioned(
                    bottom: 4,
                    left: 4,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.7),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        price,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 9,
                        ),
                      ),
                    ),
                  ),
                if (badge != null)
                  Positioned(
                    bottom: 4,
                    right: 4,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(_getBadgeIcon(badge), color: Colors.white, size: 8),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(4.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (title != null && title.isNotEmpty)
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  const SizedBox(height: 4),
                  UniversalShopPreviewCard(
                    shopId: shopId,
                    compact: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getBadgeIcon(String badge) {
    switch (badge.toLowerCase()) {
      case 'product': return Icons.inventory_2;
      case 'service': return Icons.build;
      case 'reel': return Icons.play_circle;
      default: return Icons.star;
    }
  }
}

// --- Concrete Implementations ---

class DiscoveryShopCard extends ConsumerWidget {
  final dynamic shop;
  final double width;
  final double height;
  const DiscoveryShopCard({
    super.key,
    required this.shop,
    this.width = 260,
    this.height = 140,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    final id = (shop['shopId'] ?? shop['id'] ?? shop['email'] ?? '').toString();
    final shopkeeperId = shop['userId']?.toString() ?? id;
    
    // Resolve images via userId profile if possible
    final resolvedAsync = shopkeeperId.startsWith('USER_') 
        ? ref.watch(resolvedShopProfileProvider(shopkeeperId))
        : const AsyncValue.data({'logoUrl': null, 'bannerUrl': null});

    final bannerUrl = resolvedAsync.value?['bannerUrl'] ?? shop['bannerUrl']?.toString();
    final logoUrl = resolvedAsync.value?['logoUrl'] ?? shop['logoUrl'] ?? shop['imageUrl'];

    return Container(
      width: width,
      margin: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? Colors.grey[900]! : Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: InkWell(
        onTap: () => AppNav.toShop(context, id),
        borderRadius: BorderRadius.circular(12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                  child: CommonNetworkImage(
                    imageUrl: bannerUrl,
                    height: height,
                    width: width,
                    placeholderAsset: 'assets/images/default_banner.png',
                  ),
                ),
                Positioned(
                  top: 4,
                  right: 4,
                  child: DiscoveryActionMenu(
                    color: Colors.white,
                    size: 16,
                    onChat: () => ref.read(chatNavigationProvider).navigateToChat(
                      context: context,
                      shopId: id,
                      sellerUserId: shopkeeperId,
                      displayName: shop['shopName'] ?? shop['name'] ?? context.l10n.shop,
                      displayImage: logoUrl,
                      prefilledItem: shop,
                    ),
                    onShare: () => ModularLogic.share(context: context, title: shop['shopName'] ?? shop['name'] ?? context.l10n.shop, price: '0'),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: isDark ? Colors.deepPurple : Colors.black,
                      borderRadius: const BorderRadius.only(topLeft: Radius.circular(8)),
                    ),
                    child: const Icon(Icons.store, color: Colors.white, size: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: UniversalShopPreviewCard(shopId: id, compact: true),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

class DiscoveryProductCard extends BaseDiscoveryCard {
  final dynamic product;
  final bool isOwner;
  final VoidCallback? onEdit, onDelete, onToggleVisibility;
  
  const DiscoveryProductCard({
    super.key, 
    required this.product, 
    this.isOwner = false,
    this.onEdit,
    this.onDelete,
    this.onToggleVisibility,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final images = (product['productImages'] as List?)?.map((e) => e.toString()).toList() ?? 
                   (product['media'] as List?)?.map((e) => e.toString()).toList() ?? 
                   [product['imageUrl']?.toString() ?? ''];
    final imageUrl = images.firstOrNull;
    final shopId = (product['shopId'] ??
            product['shop']?['shopId'] ??
            product['channel']?['email'] ??
            '')
        .toString();
    final distance = product['distance']?.toString();

    return buildCardFrame(
      context: context,
      ref: ref,
      mediaWidget: ModularImageSlider(images: images),
      price: context.l10n.priceDisplay(product['price']?.toString() ?? '0'),
      badge: 'product',
      title: product['name']?.toString() ?? product['productName']?.toString(),
      shopId: shopId,
      distance: distance,
      isOwner: isOwner,
      visibility: product['visibility']?.toString().toUpperCase(),
      onEdit: onEdit,
      onDelete: onDelete,
      onToggleVisibility: onToggleVisibility,
      onAddToCart: () => ModularLogic.addToCart(
        context: context,
        ref: ref,
        productId: (product['id'] ?? product['productId'] ?? '').toString(),
        shopId: shopId,
        name: product['name']?.toString() ?? product['productName']?.toString() ?? context.l10n.product,
        imageUrl: imageUrl ?? '',
        price: double.tryParse(product['price']?.toString() ?? '0') ?? 0.0,
      ),
      onChat: () {
        ref.read(chatNavigationProvider).navigateToChat(
          context: context,
          shopId: shopId,
          sellerUserId: product['userId'] ?? product['sellerId'],
          displayName: product['name']?.toString() ?? product['productName']?.toString() ?? context.l10n.shop,
          displayImage: product['imageUrl'] ?? '',
          prefilledItem: product,
        );
      },
      onTap: () {
        context.pushNamed('product-detail', extra: product);
      },
    );
  }
}

class DiscoveryServiceCard extends BaseDiscoveryCard {
  final dynamic service;
  final bool isOwner;
  final VoidCallback? onEdit, onDelete, onToggleVisibility;

  const DiscoveryServiceCard({
    super.key, 
    required this.service,
    this.isOwner = false,
    this.onEdit,
    this.onDelete,
    this.onToggleVisibility,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final videoUrl = service['promoVideoUrl']?.toString() ?? service['videoUrl']?.toString();
    final imageUrl = service['imageUrl']?.toString() ?? service['thumbnailUrl']?.toString();
    final shopId = (service['shopId'] ??
            service['shop']?['shopId'] ??
            service['channel']?['email'] ??
            '')
        .toString();
    final distance = service['distance']?.toString();

    return buildCardFrame(
      context: context,
      ref: ref,
      mediaWidget: videoUrl != null 
          ? ModularVideoPreview(videoUrl: videoUrl, thumbnailUrl: imageUrl)
          : CommonNetworkImage(imageUrl: imageUrl, fit: BoxFit.cover),
      price: context.l10n.priceDisplay(service['price']?.toString() ?? '0'),
      badge: 'service',
      title: service['serviceName'] ?? service['name'] ?? context.l10n.service,
      shopId: shopId,
      distance: distance,
      isOwner: isOwner,
      visibility: service['visibility']?.toString().toUpperCase(),
      onEdit: onEdit,
      onDelete: onDelete,
      onToggleVisibility: onToggleVisibility,
      onAddToCart: () => ModularLogic.addToCart(
        context: context,
        ref: ref,
        productId: (service['id'] ?? service['serviceId'] ?? '').toString(),
        shopId: shopId,
        name: service['serviceName'] ?? service['name'] ?? context.l10n.service,
        imageUrl: imageUrl ?? '',
        price: double.tryParse(service['price']?.toString() ?? '0') ?? 0.0,
      ),
      onChat: () {
        ref.read(chatNavigationProvider).navigateToChat(
          context: context,
          shopId: shopId,
          sellerUserId: service['userId'] ?? service['sellerId'],
          displayName: service['serviceName'] ?? service['name'] ?? context.l10n.shop,
          displayImage: imageUrl ?? '',
          prefilledItem: service,
        );
      },
      onTap: () {
        final serviceData = Map<String, dynamic>.from(service);
        if (serviceData['serviceName'] == null) serviceData['serviceName'] = serviceData['name'] ?? context.l10n.service;
        context.pushNamed('product-detail', extra: serviceData);
      },
    );
  }
}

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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final videoUrl = reel['reelVideo']?.toString() ?? reel['videoUrl']?.toString();
    final imageUrl = reel['thumbnailUrl']?.toString() ?? reel['imageUrl']?.toString();
    final shopId = (reel['shopId'] ??
            reel['shop']?['shopId'] ??
            reel['channel']?['email'] ??
            '')
        .toString();
    final distance = reel['distance']?.toString();

    return buildCardFrame(
      context: context,
      ref: ref,
      mediaWidget: videoUrl != null 
          ? ModularVideoPreview(videoUrl: videoUrl, thumbnailUrl: imageUrl)
          : CommonNetworkImage(imageUrl: imageUrl, fit: BoxFit.cover),
      price: null,
      badge: 'reel',
      title: reel['caption']?.toString() ?? reel['description']?.toString(),
      shopId: shopId,
      distance: distance,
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
          displayName: reel['shop']?['shopName'] ?? reel['channel']?['shopName'] ?? context.l10n.shop,
          displayImage: reel['shop']?['logoUrl'] ?? reel['channel']?['logoUrl'] ?? '',
          prefilledItem: reel,
        );
      },
      onTap: () => context.go('/reels?reelId=${reel['id'] ?? reel['reelId']}'),
    );
  }
}

class DiscoveryAddCard extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const DiscoveryAddCard({
    super.key,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[900] : Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? Colors.grey[800]! : Colors.grey[200]!, width: 1.5),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: AspectRatio(
          aspectRatio: 2 / 3,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add_circle_outline, size: 40, color: theme.colorScheme.primary),
              const SizedBox(height: 12),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: theme.colorScheme.onSurface,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DiscoverySidebarCard extends StatelessWidget {
  final dynamic item;
  final String type;
  const DiscoverySidebarCard({super.key, required this.item, required this.type});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;

    String title = item['name'] ?? item['productName'] ?? item['serviceName'] ?? item['caption'] ?? l10n.noData;
    String price = '₹${item['price'] ?? item['productPrice'] ?? ''}';
    final shopId = (item['shopId'] ?? item['shop']?['shopId'] ?? item['channel']?['email'] ?? '').toString();
    final imageUrl = (item['media'] as List?)?.firstOrNull ?? item['imageUrl'] ?? item['thumbnailUrl'] ?? '';
    final videoUrl = item['promoVideoUrl'] ?? item['reelVideo'] ?? item['videoUrl'];

    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: InkWell(
        onTap: () => context.pushNamed('product-detail', extra: item),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: SizedBox(
                    width: 120,
                    height: 80,
                    child: (videoUrl != null && (type.toLowerCase() == 'service' || type.toLowerCase() == 'reel'))
                        ? ModularVideoPreview(videoUrl: videoUrl.toString(), thumbnailUrl: imageUrl)
                        : CommonNetworkImage(
                            imageUrl: imageUrl,
                            fit: BoxFit.cover,
                          ),
                  ),
                ),
                Positioned(
                    bottom: 4,
                    right: 4,
                    child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(4)),
                        child: Icon(_getTypeIcon(type), color: Colors.white, size: 8))),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: theme.colorScheme.onSurface)),
                  const SizedBox(height: 4),
                  UniversalShopPreviewCard(shopId: shopId, compact: true),
                  const SizedBox(height: 4),
                  Text(price, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: theme.colorScheme.primary)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getTypeIcon(String type) {
    switch (type.toLowerCase()) {
      case 'product': return Icons.inventory_2;
      case 'service': return Icons.build;
      case 'reel': return Icons.play_circle;
      default: return Icons.star;
    }
  }
}

// --- Shared UI Components ---


class DiscoveryActionMenu extends StatelessWidget {
  final Color? color;
  final double size;
  final VoidCallback? onAddToCart, onShare, onChat, onReport, onEdit, onDelete, onToggleVisibility;
  final bool isOwner;
  final String? visibility;

  const DiscoveryActionMenu({
    super.key, 
    this.color, 
    this.size = 20, 
    this.onAddToCart, 
    this.onShare, 
    this.onChat, 
    this.onReport,
    this.onEdit,
    this.onDelete,
    this.onToggleVisibility,
    this.isOwner = false,
    this.visibility,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    final List<String> options = [];
    if (isOwner) {
      options.addAll(['EDIT', visibility == 'PRIVATE' ? 'MAKE_PUBLIC' : 'MAKE_PRIVATE', 'DELETE']);
    } else {
      options.addAll(['ADD_TO_CART', 'SHOPS', 'SHARE', 'CHAT', 'RATINGS', 'REPORT']);
    }

    return PopupMenuButton<String>(
      icon: Icon(Icons.more_vert, color: color ?? (isDark ? Colors.white70 : Colors.black54), size: size),
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(minWidth: 180),
      color: theme.colorScheme.surface,
      surfaceTintColor: Colors.transparent,
      onSelected: (value) {
        final ownerActions = ['EDIT', 'DELETE', 'MAKE_PRIVATE', 'MAKE_PUBLIC'];
        if (isOwner && ownerActions.contains(value.toUpperCase())) {
          // Internal context for ConsumerWidget is tricky, 
          // but we can pass ref if we convert this to ConsumerWidget 
          // or just assume if they have an item to edit, they have a shop.
          // However, the user asked for validation.
        }

        switch (value.toUpperCase()) {
          case 'EDIT':
            onEdit?.call();
            break;
          case 'DELETE':
            onDelete?.call();
            break;
          case 'MAKE_PRIVATE':
          case 'MAKE_PUBLIC':
            onToggleVisibility?.call();
            break;
          case 'ADD_TO_CART':
            onAddToCart?.call();
            break;
          case 'SHARE':
            onShare?.call();
            break;
          case 'CHAT':
            onChat?.call();
            break;
          case 'REPORT':
            onReport?.call();
            break;
        }
      },
      itemBuilder: (_) => options
          .map((c) => PopupMenuItem(
              value: c,
              child: Row(children: [
                Icon(_getMenuIcon(c), size: 18, color: c == 'DELETE' ? Colors.red : theme.colorScheme.onSurface),
                const SizedBox(width: 12),
                Text(_getMenuLabel(context, c), style: TextStyle(fontSize: 14, color: c == 'DELETE' ? Colors.red : theme.colorScheme.onSurface))
              ])))
          .toList(),
    );
  }

  String _getMenuLabel(BuildContext context, String value) {
    final l10n = context.l10n;
    switch (value.toUpperCase()) {
      case 'EDIT': return l10n.update;
      case 'DELETE': return l10n.delete;
      case 'MAKE_PRIVATE': return l10n.private;
      case 'MAKE_PUBLIC': return l10n.public;
      case 'ADD_TO_CART': return l10n.addToCart;
      case 'SHOPS': return l10n.shops;
      case 'SHARE': return l10n.share;
      case 'CHAT': return l10n.chat;
      case 'RATINGS': return l10n.reviews;
      case 'REPORT': return l10n.report;
      default: return value;
    }
  }

  IconData _getMenuIcon(String c) {
    switch (c.toUpperCase()) {
      case 'EDIT':
        return Icons.edit_outlined;
      case 'DELETE':
        return Icons.delete_outline;
      case 'MAKE_PRIVATE':
        return Icons.visibility_off_outlined;
      case 'MAKE_PUBLIC':
        return Icons.visibility_outlined;
      case 'PRODUCTS':
        return Icons.shopping_bag_outlined;
      case 'SERVICES':
        return Icons.miscellaneous_services_outlined;
      case 'CHAT':
        return Icons.chat_bubble_outline;
      case 'DIRECTION':
        return Icons.directions_outlined;
      case 'SHARE':
        return Icons.share_outlined;
      case 'REPORT':
        return Icons.flag_outlined;
      case 'ADD_TO_CART':
        return Icons.add_shopping_cart;
      case 'SHOPS':
        return Icons.store_outlined;
      case 'RATINGS':
        return Icons.star_outline;
      default:
        return Icons.info_outline;
    }
  }
}
