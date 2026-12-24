import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/utils/navigation_launcher.dart';
import 'package:locato/core/router/route_helpers.dart';
import 'package:locato/features/shop/presentation/widgets/universal_shop_preview_card.dart';
import 'package:locato/features/shop/domain/models/shop_preview_model.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/shop/data/repositories/shop_repository_impl.dart';
import 'package:locato/core/config/environment_config.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/features/cart/presentation/controllers/cart_provider.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/features/shop/presentation/widgets/hover_video_preview.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/features/social/domain/entities/report.dart';
import 'package:locato/features/social/presentation/widgets/report_bottom_sheet.dart';
import '../../../chat/presentation/controllers/chat_provider.dart';

class ProductStockRibbon extends StatelessWidget {
  final String? stockStatus;
  final int? quantity;

  const ProductStockRibbon({
    super.key,
    this.stockStatus,
    this.quantity,
  });

  @override
  Widget build(BuildContext context) {
    final status = (stockStatus ?? 'AVAILABLE').toUpperCase().trim();
    if (status == 'HIDDEN' || status == 'NONE') {
      return const SizedBox.shrink();
    }

    String label = 'In Stock';
    Color bgColor = const Color(0xFF2E7D32); // Deep Green
    Color textColor = Colors.white;
    IconData icon = Icons.check_circle;

    if (status == 'OUT_OF_STOCK' || (quantity != null && quantity! <= 0)) {
      label = 'Out of Stock';
      bgColor = const Color(0xFFD32F2F); // Bright Red
      icon = Icons.cancel;
    } else if (status == 'LOW_STOCK' || (quantity != null && quantity! > 0 && quantity! <= 5)) {
      label = 'Low Stock';
      bgColor = const Color(0xFFE65100); // Amber/Orange
      icon = Icons.error_outline;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: bgColor.withValues(alpha: 0.92),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(10),
          bottomRight: Radius.circular(8),
          topRight: Radius.circular(4),
          bottomLeft: Radius.circular(4),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: textColor, size: 10),
          const SizedBox(width: 3),
          Text(
            label.toUpperCase(),
            style: TextStyle(
              color: textColor,
              fontSize: 8.5,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}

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
    double? latitude,
    double? longitude,
    String? shopAddress,
    String? shopName,
    required VoidCallback onTap,
    VoidCallback? onAddToCart,
    VoidCallback? onChat,
    bool isOwner = false,
    String? visibility,
    String? stockStatus,
    int? quantity,
    VoidCallback? onEdit,
    VoidCallback? onDelete,
    VoidCallback? onToggleVisibility,
    VoidCallback? onUpdateStock,
    Widget? cartQuantityWidget,
  }) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Material(
      color: theme.colorScheme.surface,
      borderRadius: BorderRadius.circular(12),
      elevation: isDark ? 0 : 1,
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
                if (badge == 'product' || stockStatus != null)
                  Positioned(
                    top: 6,
                    left: 6,
                    child: ProductStockRibbon(
                      stockStatus: stockStatus,
                      quantity: quantity,
                    ),
                  ),
                Positioned(
                  top: 6,
                  right: 6,
                  child: DiscoveryActionMenu(
                    size: 18,
                    shopId: shopId,
                    isOwner: isOwner,
                    visibility: visibility,
                    latitude: latitude,
                    longitude: longitude,
                    shopAddress: shopAddress,
                    shopName: shopName ?? title,
                    onEdit: onEdit,
                    onDelete: onDelete,
                    onToggleVisibility: onToggleVisibility,
                    onUpdateStock: onUpdateStock,
                    onAddToCart: onAddToCart,
                    onShare: () => ModularLogic.share(
                      context: context,
                      title: title ?? context.l10n.noData,
                      price: price?.replaceAll('₹', '') ?? '',
                    ),
                    onChat: onChat ?? () => AppNav.toShop(context, shopId, tab: 'Chat'),
                  ),
                ),
                if (cartQuantityWidget != null)
                  Positioned(
                    bottom: 4,
                    left: 4,
                    child: cartQuantityWidget,
                  )
                else if (price != null)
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
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.75),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        _getBadgeLabel(context, badge),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 9,
                        ),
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
                    disableTap: true,
                    overrideDistance: double.tryParse(distance ?? ''),
                    fallbackLatitude: latitude,
                    fallbackLongitude: longitude,
                    fallbackAddress: shopAddress,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getBadgeLabel(BuildContext context, String badge) {
    switch (badge.toLowerCase()) {
      case 'product':
        return 'Product';
      case 'service':
        return 'Service';
      case 'reel':
        return 'Reel';
      case 'shop':
        return 'Shop';
      default:
        return badge.toUpperCase();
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
    
    final id = (shop['shopId'] ?? shop['id'] ?? shop['businessId'] ?? shop['email'] ?? '').toString();
    final shopkeeperId = (shop['userId'] ?? id).toString();
    
    // Resolve images via userId profile if possible or cached shop details
    final resolvedAsync = shopkeeperId.startsWith('USER_') 
        ? ref.watch(resolvedShopProfileProvider(shopkeeperId))
        : const AsyncValue.data({'logoUrl': null, 'bannerUrl': null});

    final cachedShop = ShopRepositoryImpl.getCachedShop(id) ?? ShopRepositoryImpl.getCachedShop(shopkeeperId);

    final rawBanner = (resolvedAsync.value?['bannerUrl'] != null && resolvedAsync.value!['bannerUrl']!.isNotEmpty)
        ? resolvedAsync.value!['bannerUrl']
        : (cachedShop?['bannerUrl'] != null && cachedShop!['bannerUrl'].toString().isNotEmpty)
            ? cachedShop['bannerUrl'].toString()
            : (shop['bannerUrl'] != null && shop['bannerUrl'].toString().isNotEmpty)
                ? shop['bannerUrl'].toString()
                : (shop['banner'] != null && shop['banner'].toString().isNotEmpty)
                    ? shop['banner'].toString()
                    : shop['customerBanner']?.toString();

    final cleanedBanner = CommonNetworkImage.cleanUrl(rawBanner);
    final bannerUrl = (cleanedBanner != null && cleanedBanner.isNotEmpty && !cleanedBanner.contains('null'))
        ? cleanedBanner
        : 'assets/images/default_banner.png';

    final rawLogo = (resolvedAsync.value?['logoUrl'] != null && resolvedAsync.value!['logoUrl']!.isNotEmpty)
        ? resolvedAsync.value!['logoUrl']
        : (cachedShop?['logoUrl'] != null && cachedShop!['logoUrl'].toString().isNotEmpty)
            ? cachedShop['logoUrl'].toString()
            : (shop['logoUrl'] != null && shop['logoUrl'].toString().isNotEmpty)
                ? shop['logoUrl'].toString()
                : (shop['imageUrl'] != null && shop['imageUrl'].toString().isNotEmpty)
                    ? shop['imageUrl'].toString()
                    : shop['image']?.toString();

    final cleanedLogo = CommonNetworkImage.cleanUrl(rawLogo);
    final logoUrl = (cleanedLogo != null && cleanedLogo.isNotEmpty && !cleanedLogo.contains('null'))
        ? cleanedLogo
        : 'assets/images/default_logo.png';

    final lat = shop['latitude'] ?? shop['lat'] ?? shop['location']?['latitude'];
    final lon = shop['longitude'] ?? shop['lng'] ?? shop['lon'] ?? shop['location']?['longitude'];
    final address = shop['address'] ?? shop['fullAddress'] ?? shop['location']?['address'];
    final sName = (shop['shopName'] ?? shop['name'] ?? context.l10n.shop).toString();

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
                    shopId: id,
                    latitude: (lat is num) ? lat.toDouble() : double.tryParse(lat?.toString() ?? ''),
                    longitude: (lon is num) ? lon.toDouble() : double.tryParse(lon?.toString() ?? ''),
                    shopAddress: address?.toString(),
                    shopName: sName,
                    onChat: () => ref.read(chatNavigationProvider).navigateToChat(
                      context: context,
                      shopId: id,
                      sellerUserId: shopkeeperId,
                      displayName: sName,
                      displayImage: logoUrl,
                      prefilledItem: shop,
                    ),
                    onShare: () => ModularLogic.share(context: context, title: sName, price: '0'),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Builder(
                    builder: (context) {
                      final bType = (shop['businessType'] ?? shop['type'] ?? '').toString().toUpperCase();
                      final isStreetVendor = bType == 'STREET_VENDOR';
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: isStreetVendor
                              ? Colors.orange[900]
                              : (isDark ? Colors.deepPurple : Colors.black),
                          borderRadius: const BorderRadius.only(topLeft: Radius.circular(8)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (isStreetVendor) ...[
                              const Icon(Icons.directions_walk_rounded, size: 10, color: Colors.white),
                              const SizedBox(width: 3),
                            ],
                            Text(
                              isStreetVendor ? 'Tehla / Cart' : 'Shop',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: UniversalShopPreviewCard(
                shopModel: ShopPreviewModel(
                  shopId: id,
                  userId: shopkeeperId,
                  shopName: sName,
                  logoUrl: logoUrl ?? '',
                  rating: (shop['rating'] as num?)?.toDouble() ?? 4.5,
                  followersCount: (shop['followerCount'] as num?)?.toInt() ?? (shop['followersCount'] as num?)?.toInt() ?? 0,
                  distance: (shop['distanceKm'] ?? shop['distance'] as num?)?.toDouble() ?? 0.0,
                  latitude: (lat is num) ? lat.toDouble() : double.tryParse(lat?.toString() ?? ''),
                  longitude: (lon is num) ? lon.toDouble() : double.tryParse(lon?.toString() ?? ''),
                  address: address?.toString(),
                  isOpen: shop['isOpen'] == true,
                  isVerified: shop['isVerified'] == true,
                ),
                compact: true,
                fallbackLatitude: (lat is num) ? lat.toDouble() : double.tryParse(lat?.toString() ?? ''),
                fallbackLongitude: (lon is num) ? lon.toDouble() : double.tryParse(lon?.toString() ?? ''),
                fallbackAddress: address?.toString(),
              ),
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
  final VoidCallback? onEdit, onDelete, onToggleVisibility, onUpdateStock;
  
  const DiscoveryProductCard({
    super.key, 
    required this.product, 
    this.isOwner = false,
    this.onEdit,
    this.onDelete,
    this.onToggleVisibility,
    this.onUpdateStock,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rawList = (product['productImages'] is List && (product['productImages'] as List).isNotEmpty)
        ? (product['productImages'] as List)
        : ((product['images'] is List && (product['images'] as List).isNotEmpty)
            ? (product['images'] as List)
            : ((product['media'] is List && (product['media'] as List).isNotEmpty)
                ? (product['media'] as List)
                : null));

    final List<String> images = [];
    if (rawList != null) {
      for (final item in rawList) {
        final cleaned = CommonNetworkImage.cleanUrl(item);
        if (cleaned != null && cleaned.isNotEmpty) {
          images.add(cleaned);
        }
      }
    }
    if (images.isEmpty) {
      final singleImg = CommonNetworkImage.cleanUrl(
        product['imageUrl'] ?? product['image'] ?? product['firstImage'] ?? product['thumbnailUrl']
      );
      if (singleImg != null && singleImg.isNotEmpty) {
        images.add(singleImg);
      }
    }
    final imageUrl = images.firstOrNull ?? CommonNetworkImage.cleanUrl(product['imageUrl'] ?? product['firstImage']);
    final shopId = (product['businessId'] ??
            product['shopId'] ??
            product['shop']?['businessId'] ??
            product['shop']?['shopId'] ??
            product['channel']?['email'] ??
            '')
        .toString();
    final distance = product['distance']?.toString() ?? product['distanceKm']?.toString();
    final lat = product['latitude'] ?? product['lat'] ?? product['shop']?['latitude'];
    final lon = product['longitude'] ?? product['lng'] ?? product['shop']?['longitude'];
    final addr = product['address'] ?? product['shop']?['address'];
    final sName = product['shopName'] ?? product['shop']?['businessName'] ?? product['shop']?['name'];

    final productId = (product['id'] ?? product['productId'] ?? '').toString();
    final cartItems = ref.watch(cartControllerProvider).value ?? [];
    final cartItem = cartItems.where((i) => i.productId == productId).firstOrNull;
    final quantity = cartItem?.quantity ?? 0;

    final updatingSet = ref.watch(cartUpdatingItemsProvider);
    final isUpdating = updatingSet.contains(productId) || (cartItem != null && updatingSet.contains(cartItem.id));

    Widget? cartPill;
    if (quantity > 0 && cartItem != null) {
      cartPill = Opacity(
        opacity: isUpdating ? 0.6 : 1.0,
        child: Container(
          height: 22,
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.85),
            borderRadius: BorderRadius.circular(11),
            border: Border.all(color: isUpdating ? Colors.grey : Colors.blueAccent, width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              InkWell(
                onTap: isUpdating ? null : () {
                  ref.read(cartControllerProvider.notifier).updateQuantity(
                    cartItem.id, 
                    quantity - 1,
                    productId: productId,
                    shopId: shopId,
                    productName: product['name']?.toString() ?? product['productName']?.toString() ?? context.l10n.product,
                    imageUrl: imageUrl ?? '',
                    price: double.tryParse(product['price']?.toString() ?? '0') ?? 0.0,
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Icon(Icons.remove, color: isUpdating ? Colors.grey : Colors.white, size: 12),
                ),
              ),
              if (isUpdating)
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4),
                  child: SizedBox(
                    width: 8,
                    height: 8,
                    child: CircularProgressIndicator(strokeWidth: 1.5, color: Colors.white),
                  ),
                )
              else
                Text(
                  '$quantity',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 10),
                ),
              InkWell(
                onTap: isUpdating ? null : () {
                  ref.read(cartControllerProvider.notifier).updateQuantity(
                    cartItem.id, 
                    quantity + 1,
                    productId: productId,
                    shopId: shopId,
                    productName: product['name']?.toString() ?? product['productName']?.toString() ?? context.l10n.product,
                    imageUrl: imageUrl ?? '',
                    price: double.tryParse(product['price']?.toString() ?? '0') ?? 0.0,
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Icon(Icons.add, color: isUpdating ? Colors.grey : Colors.white, size: 12),
                ),
              ),
            ],
          ),
        ),
      );
    }

    final stockStatus = (product['stockStatus'] ?? product['stock'] ?? 'AVAILABLE').toString();
    final qty = (product['quantity'] as num?)?.toInt();

    return buildCardFrame(
      context: context,
      ref: ref,
      mediaWidget: ModularImageSlider(images: images),
      price: context.l10n.priceDisplay(product['price']?.toString() ?? '0'),
      badge: 'product',
      title: product['name']?.toString() ?? product['productName']?.toString(),
      shopId: shopId,
      distance: distance,
      latitude: (lat is num) ? lat.toDouble() : double.tryParse(lat?.toString() ?? ''),
      longitude: (lon is num) ? lon.toDouble() : double.tryParse(lon?.toString() ?? ''),
      shopAddress: addr?.toString(),
      shopName: sName?.toString(),
      isOwner: isOwner,
      visibility: product['visibility']?.toString().toUpperCase(),
      stockStatus: stockStatus,
      quantity: qty,
      onEdit: onEdit,
      onDelete: onDelete,
      onToggleVisibility: onToggleVisibility,
      onUpdateStock: onUpdateStock,
      cartQuantityWidget: cartPill,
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
        final Map<String, dynamic> productData = product is Map<String, dynamic>
            ? product
            : Map<String, dynamic>.from(product as Map);
        context.push('/product-detail', extra: productData);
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

  static bool _isVideoMediaUrl(String url) {
    final lower = url.toLowerCase().split('?').first;
    return lower.endsWith('.mp4') ||
        lower.endsWith('.mov') ||
        lower.endsWith('.avi') ||
        lower.endsWith('.wmv') ||
        lower.endsWith('.flv') ||
        lower.endsWith('.mkv') ||
        lower.endsWith('.webm');
  }

  static String? _extractThumbnailUrl(dynamic item) {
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
        if (item['images'] is List && (item['images'] as List).isNotEmpty) (item['images'] as List).first,
        if (item['productImages'] is List && (item['productImages'] as List).isNotEmpty) (item['productImages'] as List).first,
        if (item['media'] is List && (item['media'] as List).isNotEmpty) (item['media'] as List).first,
      ]
    ];
    for (final c in candidates) {
      final cleaned = CommonNetworkImage.cleanUrl(c);
      if (cleaned != null && !_isVideoMediaUrl(cleaned)) {
        return cleaned;
      }
    }
    return null;
  }

  static String? _extractVideoUrl(dynamic item) {
    if (item == null) return null;
    final candidates = [
      if (item is Map) ...[
        item['reelVideo'],
        item['promoVideoUrl'],
        item['videoUrl'],
        item['video'],
        if (item['serviceVideos'] is List && (item['serviceVideos'] as List).isNotEmpty) (item['serviceVideos'] as List).first,
        if (item['videos'] is List && (item['videos'] as List).isNotEmpty) (item['videos'] as List).first,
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
    final videoUrl = _extractVideoUrl(service);
    final imageUrl = _extractThumbnailUrl(service);
    final shopId = (service['businessId'] ??
            service['shopId'] ??
            service['shop']?['businessId'] ??
            service['shop']?['shopId'] ??
            service['channel']?['email'] ??
            '')
        .toString();
    final distance = service['distance']?.toString() ?? service['distanceKm']?.toString();
    final lat = service['latitude'] ?? service['lat'] ?? service['shop']?['latitude'];
    final lon = service['longitude'] ?? service['lng'] ?? service['shop']?['longitude'];
    final addr = service['address'] ?? service['shop']?['address'];
    final sName = service['shopName'] ?? service['shop']?['businessName'] ?? service['shop']?['name'];

    final serviceId = (service['id'] ?? service['serviceId'] ?? '').toString();
    final cartItems = ref.watch(cartControllerProvider).value ?? [];
    final cartItem = cartItems.where((i) => i.productId == serviceId).firstOrNull;
    final quantity = cartItem?.quantity ?? 0;

    final updatingSet = ref.watch(cartUpdatingItemsProvider);
    final isUpdating = updatingSet.contains(serviceId) || (cartItem != null && updatingSet.contains(cartItem.id));

    Widget? cartPill;
    if (quantity > 0 && cartItem != null) {
      cartPill = Opacity(
        opacity: isUpdating ? 0.6 : 1.0,
        child: Container(
          height: 22,
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.85),
            borderRadius: BorderRadius.circular(11),
            border: Border.all(color: isUpdating ? Colors.grey : Colors.blueAccent, width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              InkWell(
                onTap: isUpdating ? null : () {
                  ref.read(cartControllerProvider.notifier).updateQuantity(
                    cartItem.id, 
                    quantity - 1,
                    productId: serviceId,
                    shopId: shopId,
                    productName: service['serviceName'] ?? service['name'] ?? context.l10n.service,
                    imageUrl: imageUrl ?? '',
                    price: double.tryParse(service['price']?.toString() ?? '0') ?? 0.0,
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Icon(Icons.remove, color: isUpdating ? Colors.grey : Colors.white, size: 12),
                ),
              ),
              if (isUpdating)
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4),
                  child: SizedBox(
                    width: 8,
                    height: 8,
                    child: CircularProgressIndicator(strokeWidth: 1.5, color: Colors.white),
                  ),
                )
              else
                Text(
                  '$quantity',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 10),
                ),
              InkWell(
                onTap: isUpdating ? null : () {
                  ref.read(cartControllerProvider.notifier).updateQuantity(
                    cartItem.id, 
                    quantity + 1,
                    productId: serviceId,
                    shopId: shopId,
                    productName: service['serviceName'] ?? service['name'] ?? context.l10n.service,
                    imageUrl: imageUrl ?? '',
                    price: double.tryParse(service['price']?.toString() ?? '0') ?? 0.0,
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Icon(Icons.add, color: isUpdating ? Colors.grey : Colors.white, size: 12),
                ),
              ),
            ],
          ),
        ),
      );
    }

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
      title: service['serviceName'] ?? service['name'] ?? context.l10n.service,
      shopId: shopId,
      distance: distance,
      latitude: (lat is num) ? lat.toDouble() : double.tryParse(lat?.toString() ?? ''),
      longitude: (lon is num) ? lon.toDouble() : double.tryParse(lon?.toString() ?? ''),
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
        final Map<String, dynamic> serviceData = service is Map<String, dynamic>
            ? Map<String, dynamic>.from(service)
            : Map<String, dynamic>.from(service as Map);
        if (serviceData['serviceName'] == null) serviceData['serviceName'] = serviceData['name'] ?? context.l10n.service;
        context.push('/product-detail', extra: serviceData);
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
    final videoUrl = DiscoveryServiceCard._extractVideoUrl(reel);
    final imageUrl = DiscoveryServiceCard._extractThumbnailUrl(reel);
    final shopId = (reel['businessId'] ??
            reel['shopId'] ??
            reel['shop']?['businessId'] ??
            reel['shop']?['shopId'] ??
            reel['channel']?['email'] ??
            '')
        .toString();
    final distance = reel['distance']?.toString() ?? reel['distanceKm']?.toString();
    final lat = reel['latitude'] ?? reel['lat'] ?? reel['shop']?['latitude'];
    final lon = reel['longitude'] ?? reel['lng'] ?? reel['shop']?['longitude'];
    final addr = reel['address'] ?? reel['shop']?['address'];
    final sName = reel['shopName'] ?? reel['shop']?['businessName'] ?? reel['shop']?['name'] ?? reel['channel']?['shopName'];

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
      latitude: (lat is num) ? lat.toDouble() : double.tryParse(lat?.toString() ?? ''),
      longitude: (lon is num) ? lon.toDouble() : double.tryParse(lon?.toString() ?? ''),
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
          displayName: reel['shop']?['shopName'] ?? reel['channel']?['shopName'] ?? context.l10n.shop,
          displayImage: reel['shop']?['logoUrl'] ?? reel['channel']?['logoUrl'] ?? '',
          prefilledItem: reel,
        );
      },
      onTap: () {
        final reelId = (reel['id'] ?? reel['reelId'] ?? '').toString();
        final Map<String, dynamic> reelData = reel is Map<String, dynamic>
            ? reel
            : Map<String, dynamic>.from(reel as Map);
        if (reelId.isNotEmpty) {
          context.go('/reels?reelId=$reelId');
        } else {
          context.push('/product-detail', extra: reelData);
        }
      },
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
                        ? ModularVideoPreview(videoUrl: videoUrl.toString(), thumbnailUrl: imageUrl, placeholderAsset: _getTypePlaceholder(type))
                        : CommonNetworkImage(
                            imageUrl: imageUrl,
                            fit: BoxFit.cover,
                            placeholderAsset: _getTypePlaceholder(type),
                          ),
                  ),
                ),
                Positioned(
                  bottom: 4,
                  right: 4,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                    decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.75), borderRadius: BorderRadius.circular(4)),
                    child: Text(
                      _getTypeLabel(type),
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 8),
                    ),
                  ),
                ),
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

  String _getTypeLabel(String type) {
    switch (type.toLowerCase()) {
      case 'product': return 'Product';
      case 'service': return 'Service';
      case 'reel': return 'Reel';
      case 'shop': return 'Shop';
      default: return type.toUpperCase();
    }
  }

  String _getTypePlaceholder(String type) {
    switch (type.toLowerCase()) {
      case 'product': return 'assets/images/product.png';
      case 'service': return 'assets/images/service.png';
      case 'reel': return 'assets/images/reel.png';
      default: return 'assets/images/default_banner.png';
    }
  }
}

// --- Shared UI Components ---


class DiscoveryActionMenu extends ConsumerWidget {
  final Color? color;
  final double size;
  final VoidCallback? onAddToCart, onDirections, onShare, onChat, onReport, onEdit, onDelete, onToggleVisibility, onUpdateStock;
  final bool isOwner;
  final String? visibility;
  final String? shopId;
  final double? latitude;
  final double? longitude;
  final String? shopAddress;
  final String? shopName;

  const DiscoveryActionMenu({
    super.key, 
    this.color, 
    this.size = 20, 
    this.onAddToCart, 
    this.onDirections,
    this.onShare, 
    this.onChat, 
    this.onReport,
    this.onEdit,
    this.onDelete,
    this.onToggleVisibility,
    this.onUpdateStock,
    this.isOwner = false,
    this.visibility,
    this.shopId,
    this.latitude,
    this.longitude,
    this.shopAddress,
    this.shopName,
  });

  static Future<void> openGoogleMapsDirections({
    double? latitude,
    double? longitude,
    String? address,
    String? name,
  }) async {
    await NavigationLauncher.openGoogleMaps(
      latitude: latitude ?? 0.0,
      longitude: longitude ?? 0.0,
      address: address,
      name: name,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    
    final List<String> options = [];
    if (isOwner) {
      options.addAll([
        'EDIT',
        if (onUpdateStock != null) 'UPDATE_STOCK',
        if (onToggleVisibility != null)
          visibility == 'PRIVATE' ? 'MAKE_PUBLIC' : 'MAKE_PRIVATE',
        'DELETE',
      ]);
    } else {
      options.addAll(['DIRECTION', 'SHOPS', 'SHARE', 'CHAT', if (!EnvironmentConfig.isProduction) 'RATINGS', 'REPORT']);
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.55),
        shape: BoxShape.circle,
      ),
      child: PopupMenuButton<String>(
        icon: Icon(Icons.more_vert, color: color ?? Colors.white, size: size),
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(minWidth: 180),
        color: theme.colorScheme.surface,
        surfaceTintColor: Colors.transparent,
      onSelected: (value) {
        switch (value.toUpperCase()) {
          case 'EDIT':
            onEdit?.call();
            break;
          case 'UPDATE_STOCK':
            onUpdateStock?.call();
            break;
          case 'DELETE':
            onDelete?.call();
            break;
          case 'MAKE_PRIVATE':
          case 'MAKE_PUBLIC':
            onToggleVisibility?.call();
            break;
          case 'DIRECTION':
            if (onDirections != null) {
              onDirections!.call();
            } else if (latitude != null && longitude != null && latitude != 0.0 && longitude != 0.0) {
              NavigationLauncher.navigateToDestination(
                latitude: latitude!,
                longitude: longitude!,
                name: shopName,
                address: shopAddress,
              );
            } else if (shopId != null && shopId!.isNotEmpty) {
              // Asynchronously fetch shop detail coordinates from repository before launching
              () async {
                try {
                  final detail = await ref.read(shopRepositoryProvider).getShopDetail(shopId!);
                  final lat = (detail['latitude'] ?? detail['lat'] ?? detail['location']?['latitude'] as num?)?.toDouble() ??
                      double.tryParse((detail['latitude'] ?? detail['lat'] ?? detail['location']?['latitude'])?.toString() ?? '');
                  final lon = (detail['longitude'] ?? detail['lng'] ?? detail['location']?['longitude'] as num?)?.toDouble() ??
                      double.tryParse((detail['longitude'] ?? detail['lng'] ?? detail['location']?['longitude'])?.toString() ?? '');
                  final addr = (detail['address'] ?? detail['fullAddress'] ?? shopAddress)?.toString();
                  final name = (detail['shopName'] ?? detail['businessName'] ?? shopName)?.toString();
                  if (context.mounted) {
                    NavigationLauncher.navigateToDestination(
                      latitude: lat ?? 0.0,
                      longitude: lon ?? 0.0,
                      name: name,
                      address: addr,
                    );
                  }
                } catch (_) {
                  if (context.mounted) {
                    NavigationLauncher.navigateToDestination(
                      latitude: latitude ?? 0.0,
                      longitude: longitude ?? 0.0,
                      name: shopName,
                      address: shopAddress,
                    );
                  }
                }
              }();
            } else {
              NavigationLauncher.navigateToDestination(
                latitude: latitude ?? 0.0,
                longitude: longitude ?? 0.0,
                name: shopName,
                address: shopAddress,
              );
            }
            break;
          case 'ADD_TO_CART':
            if (!ModularLogic.checkAuthOrLogin(context, ref)) return;
            onAddToCart?.call();
            break;
          case 'SHARE':
            onShare?.call();
            break;
          case 'CHAT':
            if (!ModularLogic.checkAuthOrLogin(context, ref)) return;
            onChat?.call();
            break;
          case 'REPORT':
            if (onReport != null) {
              onReport!.call();
            } else {
              ReportBottomSheet.show(context, ref, ReportTargetType.SHOP, shopName ?? '');
            }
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
      ),
    );
  }

  String _getMenuLabel(BuildContext context, String value) {
    final l10n = context.l10n;
    switch (value.toUpperCase()) {
      case 'EDIT': return l10n.update;
      case 'UPDATE_STOCK': return l10n.stockStatus;
      case 'DELETE': return l10n.delete;
      case 'MAKE_PRIVATE': return l10n.private;
      case 'MAKE_PUBLIC': return l10n.public;
      case 'DIRECTION': return l10n.direction;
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
      case 'UPDATE_STOCK':
        return Icons.inventory_2_outlined;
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
