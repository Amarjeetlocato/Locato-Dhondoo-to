import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/features/cart/presentation/controllers/cart_provider.dart';
import 'package:locato/features/chat/presentation/controllers/chat_provider.dart';
import 'package:locato/features/shop/presentation/widgets/discovery_components.dart';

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
    Color bgColor = const Color(0xFF2E7D32);
    Color textColor = Colors.white;
    IconData icon = Icons.check_circle;

    if (status == 'OUT_OF_STOCK' || (quantity != null && quantity! <= 0)) {
      label = 'Out of Stock';
      bgColor = const Color(0xFFD32F2F);
      icon = Icons.cancel;
    } else if (status == 'LOW_STOCK' ||
        (quantity != null && quantity! > 0 && quantity! <= 5)) {
      label = 'Low Stock';
      bgColor = const Color(0xFFE65100);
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
    final rawList = (product['productImages'] is List &&
            (product['productImages'] as List).isNotEmpty)
        ? (product['productImages'] as List)
        : ((product['images'] is List && (product['images'] as List).isNotEmpty)
            ? (product['images'] as List)
            : ((product['media'] is List &&
                    (product['media'] as List).isNotEmpty)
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
      final singleImg = CommonNetworkImage.cleanUrl(product['imageUrl'] ??
          product['image'] ??
          product['firstImage'] ??
          product['thumbnailUrl']);
      if (singleImg != null && singleImg.isNotEmpty) {
        images.add(singleImg);
      }
    }
    final imageUrl = images.firstOrNull ??
        CommonNetworkImage.cleanUrl(
            product['imageUrl'] ?? product['firstImage']);
    final shopId = (product['businessId'] ??
            product['shopId'] ??
            product['shop']?['businessId'] ??
            product['shop']?['shopId'] ??
            product['channel']?['email'] ??
            '')
        .toString();
    final distance =
        product['distance']?.toString() ?? product['distanceKm']?.toString();
    final lat =
        product['latitude'] ?? product['lat'] ?? product['shop']?['latitude'];
    final lon =
        product['longitude'] ?? product['lng'] ?? product['shop']?['longitude'];
    final addr = product['address'] ?? product['shop']?['address'];
    final sName = product['shopName'] ??
        product['shop']?['businessName'] ??
        product['shop']?['name'];

    final productId = (product['id'] ?? product['productId'] ?? '').toString();
    final cartItems = ref.watch(cartControllerProvider).value ?? [];
    final cartItem =
        cartItems.where((i) => i.productId == productId).firstOrNull;
    final quantity = cartItem?.quantity ?? 0;

    final updatingSet = ref.watch(cartUpdatingItemsProvider);
    final isUpdating = updatingSet.contains(productId) ||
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
                              productId: productId,
                              shopId: shopId,
                              productName: product['name']?.toString() ??
                                  product['productName']?.toString() ??
                                  context.l10n.product,
                              imageUrl: imageUrl ?? '',
                              price: double.tryParse(
                                      product['price']?.toString() ?? '0') ??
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
                              productId: productId,
                              shopId: shopId,
                              productName: product['name']?.toString() ??
                                  product['productName']?.toString() ??
                                  context.l10n.product,
                              imageUrl: imageUrl ?? '',
                              price: double.tryParse(
                                      product['price']?.toString() ?? '0') ??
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

    final qty = (product['quantity'] as num?)?.toInt();
    final stockStatus = (product['stockStatus'] ??
            product['stock'] ??
            (qty != null && qty <= 0 ? 'OUT_OF_STOCK' : 'AVAILABLE'))
        .toString();

    return buildCardFrame(
      context: context,
      ref: ref,
      mediaWidget: ModularImageSlider(images: images),
      price: context.l10n.priceDisplay(product['price']?.toString() ?? '0'),
      badge: 'product',
      title: product['name']?.toString() ?? product['productName']?.toString(),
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
        name: product['name']?.toString() ??
            product['productName']?.toString() ??
            context.l10n.product,
        imageUrl: imageUrl ?? '',
        price: double.tryParse(product['price']?.toString() ?? '0') ?? 0.0,
      ),
      onChat: () {
        ref.read(chatNavigationProvider).navigateToChat(
              context: context,
              shopId: shopId,
              sellerUserId: product['userId'] ?? product['sellerId'],
              displayName: product['name']?.toString() ??
                  product['productName']?.toString() ??
                  context.l10n.shop,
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
