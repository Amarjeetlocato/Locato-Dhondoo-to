import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/features/cart/presentation/controllers/cart_provider.dart';
import 'package:locato/features/shop/presentation/widgets/hover_video_preview.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/features/chat/presentation/controllers/chat_provider.dart';
import 'package:locato/features/shop/presentation/widgets/discovery_components.dart';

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

  static bool isVideoMediaUrl(String url) {
    final lower = url.toLowerCase().split('?').first;
    return lower.endsWith('.mp4') ||
        lower.endsWith('.mov') ||
        lower.endsWith('.avi') ||
        lower.endsWith('.wmv') ||
        lower.endsWith('.flv') ||
        lower.endsWith('.mkv') ||
        lower.endsWith('.webm');
  }

  static String? extractThumbnailUrl(dynamic item) {
    if (item == null) return null;
    final candidates = [
      if (item is Map) ...[
        item['reelThumbnail'],
        item['thumbnailUrl'],
        item['thumbnail'],
        item['imageUrl'],
        item['image'],
        item['coverUrl'],
        item['posterUrl'],
        item['firstImage'],
        if (item['images'] is List && (item['images'] as List).isNotEmpty)
          (item['images'] as List).first,
        if (item['productImages'] is List &&
            (item['productImages'] as List).isNotEmpty)
          (item['productImages'] as List).first,
        if (item['media'] is List && (item['media'] as List).isNotEmpty)
          (item['media'] as List).first,
      ]
    ];
    for (final c in candidates) {
      final cleaned = CommonNetworkImage.cleanUrl(c);
      if (cleaned != null && !isVideoMediaUrl(cleaned)) {
        return cleaned;
      }
    }
    return null;
  }

  static String? extractVideoUrl(dynamic item) {
    if (item == null) return null;
    final candidates = [
      if (item is Map) ...[
        item['reelVideo'],
        item['promoVideoUrl'],
        item['videoUrl'],
        item['video'],
        if (item['serviceVideos'] is List &&
            (item['serviceVideos'] as List).isNotEmpty)
          (item['serviceVideos'] as List).first,
        if (item['videos'] is List && (item['videos'] as List).isNotEmpty)
          (item['videos'] as List).first,
      ]
    ];
    for (final c in candidates) {
      final cleaned = CommonNetworkImage.cleanUrl(c);
      if (cleaned != null) return cleaned;
    }
    return null;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final videoUrl = extractVideoUrl(service);
    final imageUrl = extractThumbnailUrl(service);
    final shopId = (service['businessId'] ??
            service['shopId'] ??
            service['shop']?['businessId'] ??
            service['shop']?['shopId'] ??
            service['channel']?['email'] ??
            '')
        .toString();
    final distance =
        service['distance']?.toString() ?? service['distanceKm']?.toString();
    final lat =
        service['latitude'] ?? service['lat'] ?? service['shop']?['latitude'];
    final lon =
        service['longitude'] ?? service['lng'] ?? service['shop']?['longitude'];
    final addr = service['address'] ?? service['shop']?['address'];
    final sName = service['shopName'] ??
        service['shop']?['businessName'] ??
        service['shop']?['name'];

    final serviceId = (service['id'] ?? service['serviceId'] ?? '').toString();
    final cartItems = ref.watch(cartControllerProvider).value ?? [];
    final cartItem =
        cartItems.where((i) => i.productId == serviceId).firstOrNull;
    final quantity = cartItem?.quantity ?? 0;

    final updatingSet = ref.watch(cartUpdatingItemsProvider);
    final isUpdating = updatingSet.contains(serviceId) ||
        (cartItem != null && updatingSet.contains(cartItem.id));

    Widget? cartPill;
    if (quantity > 0 && cartItem != null) {
      cartPill = Opacity(
        opacity: isUpdating ? 0.6 : 1.0,
        child: Container(
          height: 22,
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.85),
            borderRadius: BorderRadius.circular(11),
            border: Border.all(
                color: isUpdating ? Colors.grey : Colors.blueAccent, width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              InkWell(
                onTap: isUpdating
                    ? null
                    : () {
                        ref
                            .read(cartControllerProvider.notifier)
                            .updateQuantity(
                              cartItem.id,
                              quantity - 1,
                              productId: serviceId,
                              shopId: shopId,
                              productName: service['name'] ??
                                  service['serviceName'] ??
                                  context.l10n.service,
                              imageUrl: imageUrl ?? '',
                              price: double.tryParse(
                                      service['price']?.toString() ?? '0') ??
                                  0.0,
                            );
                      },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Icon(Icons.remove,
                      color: isUpdating ? Colors.grey : Colors.white, size: 12),
                ),
              ),
              if (isUpdating)
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4),
                  child: SizedBox(
                    width: 8,
                    height: 8,
                    child: CircularProgressIndicator(
                        strokeWidth: 1.5, color: Colors.white),
                  ),
                )
              else
                Text(
                  '$quantity',
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 10),
                ),
              InkWell(
                onTap: isUpdating
                    ? null
                    : () {
                        ref
                            .read(cartControllerProvider.notifier)
                            .updateQuantity(
                              cartItem.id,
                              quantity + 1,
                              productId: serviceId,
                              shopId: shopId,
                              productName: service['name'] ??
                                  service['serviceName'] ??
                                  context.l10n.service,
                              imageUrl: imageUrl ?? '',
                              price: double.tryParse(
                                      service['price']?.toString() ?? '0') ??
                                  0.0,
                            );
                      },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Icon(Icons.add,
                      color: isUpdating ? Colors.grey : Colors.white, size: 12),
                ),
              ),
            ],
          ),
        ),
      );
    }

    final serviceTitle =
        service['name'] ?? service['serviceName'] ?? context.l10n.service;

    return buildCardFrame(
      context: context,
      ref: ref,
      mediaWidget: HoverVideoPreview(
        thumbnailUrl: imageUrl,
        videoUrl: videoUrl,
        placeholderAsset: 'assets/images/service.png',
        showPlayIcon: videoUrl != null && videoUrl.isNotEmpty,
      ),
      price: context.l10n.priceDisplay(service['price']?.toString() ?? '0'),
      badge: 'service',
      title: serviceTitle,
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
      visibility: service['visibility']?.toString().toUpperCase(),
      onEdit: onEdit,
      onDelete: onDelete,
      onToggleVisibility: onToggleVisibility,
      cartQuantityWidget: cartPill,
      onAddToCart: () => ModularLogic.addToCart(
        context: context,
        ref: ref,
        productId: (service['id'] ?? service['serviceId'] ?? '').toString(),
        shopId: shopId,
        name: serviceTitle,
        imageUrl: imageUrl ?? '',
        price: double.tryParse(service['price']?.toString() ?? '0') ?? 0.0,
      ),
      onChat: () {
        ref.read(chatNavigationProvider).navigateToChat(
              context: context,
              shopId: shopId,
              sellerUserId: service['userId'] ?? service['sellerId'],
              displayName: serviceTitle,
              displayImage: imageUrl ?? '',
              prefilledItem: service,
            );
      },
      onTap: () {
        final Map<String, dynamic> serviceData = service is Map<String, dynamic>
            ? Map<String, dynamic>.from(service)
            : Map<String, dynamic>.from(service as Map);
        serviceData['name'] = serviceTitle;
        serviceData['serviceName'] = serviceTitle;
        context.push('/product-detail', extra: serviceData);
      },
    );
  }
}
