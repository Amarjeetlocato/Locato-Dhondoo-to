import 'package:locato/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/router/route_helpers.dart';
import '../controllers/shop_provider.dart';
import 'package:locato/features/chat/presentation/controllers/chat_provider.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/shop/presentation/widgets/follow_button.dart';
import 'package:locato/features/shop/presentation/widgets/universal_shop_preview_card.dart';
import '../widgets/content_media_preview.dart';
import '../../../notifications/domain/entities/notification_type.dart';
import '../widgets/discovery_components.dart';
import '../widgets/detail_page_components.dart';
import '../../../../core/widgets/modular_components.dart';
import '../../../cart/presentation/controllers/cart_provider.dart';
import '../../../social/domain/entities/review.dart';
import '../../../social/domain/entities/report.dart';
import '../../../social/presentation/widgets/report_bottom_sheet.dart';
import '../../../social/presentation/controllers/social_controller.dart';

class ProductDetailPage extends ConsumerStatefulWidget {
  final Map<String, dynamic> product;
  const ProductDetailPage({super.key, required this.product});

  @override
  ConsumerState<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends ConsumerState<ProductDetailPage> {
  bool _isFollowing = false;
  bool _isNavigating = false;
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _reviewsKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _isFollowing = widget.product['isFollowing'] ?? false;
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToReviews() {
    if (_reviewsKey.currentContext != null) {
      Scrollable.ensureVisible(_reviewsKey.currentContext!, duration: const Duration(milliseconds: 500));
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = !kIsWeb && (defaultTargetPlatform == TargetPlatform.windows || defaultTargetPlatform == TargetPlatform.linux || defaultTargetPlatform == TargetPlatform.macOS) || MediaQuery.of(context).size.width > 900;
    
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const DetailAppBar(notificationType: NotificationType.PRODUCT),
      body: isDesktop ? _buildDesktopLayout() : _buildMobileLayout(),
    );
  }

  Widget _buildDesktopLayout() {
    final l10n = AppLocalizations.of(context)!;
    final shopId = (widget.product['shopId'] ?? widget.product['shop']?['shopId'] ?? widget.product['channel']?['email'] ?? '').toString();
    final productId = (widget.product['id'] ?? widget.product['productId'] ?? '').toString();

    return SingleChildScrollView(
      controller: _scrollController,
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1300),
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 6,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildProductMedia(isDesktop: true, showOverlay: true),
                    const SizedBox(height: 12),
                    UniversalShopPreviewCard(shopId: shopId),
                    const SizedBox(height: 12),
                    _buildActionRow(),
                    DetailDescription(description: widget.product['description'], isYouTubeStyle: true),
                    const SizedBox(height: 24),
                    DetailReviewsSection(key: _reviewsKey, targetId: productId, targetType: ReviewTargetType.PRODUCT, isYouTubeStyle: true),
                  ],
                ),
              ),
              const SizedBox(width: 32),
              Expanded(
                flex: 4,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildShopItemsSection(),
                    const SizedBox(height: 24),
                    Text(l10n.exploreMore, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    const SizedBox(height: 16),
                    _buildVerticalDiscoveryList(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMobileLayout() {
    final l10n = AppLocalizations.of(context)!;
    final shopId = (widget.product['shopId'] ?? widget.product['shop']?['shopId'] ?? widget.product['channel']?['email'] ?? '').toString();
    final productId = (widget.product['id'] ?? widget.product['productId'] ?? '').toString();

    return SingleChildScrollView(
      controller: _scrollController,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildProductMedia(showOverlay: true),
          _buildProductInfoSection(),
          _buildActionRow(),
          DetailDescription(description: widget.product['description']),
          DetailReviewsSection(key: _reviewsKey, targetId: productId, targetType: ReviewTargetType.PRODUCT),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Text(l10n.exploreMore, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          ),
          DetailRecommendationStrip(currentId: productId),
        ],
      ),
    );
  }

  Widget _buildProductMedia({bool compact = false, bool isDesktop = false, bool showOverlay = false}) {
    final l10n = AppLocalizations.of(context)!;
    final media = (widget.product['media'] as List?)?.map((e) => e.toString()).toList() ?? 
                  [(widget.product['imageUrl'] ?? '').toString()];
    final height = isDesktop ? 430.0 : (compact ? 180.0 : 400.0);
    
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: height,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(isDesktop ? 12 : (compact ? 16 : 0)),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(isDesktop ? 12 : (compact ? 16 : 0)),
            child: ContentMediaPreview(media: media, height: height, width: double.infinity, showVideoControls: isDesktop, autoPlayVideo: isDesktop),
          ),
        ),
        if (showOverlay)
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: isDesktop ? const BorderRadius.vertical(bottom: Radius.circular(12)) : null,
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Colors.black.withValues(alpha: 0.8), Colors.transparent],
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Text(
                      widget.product['name'] ?? l10n.product,
                      style: TextStyle(
                        fontSize: isDesktop ? 28 : 24,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '₹${widget.product['price'] ?? widget.product['productPrice'] ?? ''}',
                    style: TextStyle(
                      fontSize: isDesktop ? 28 : 24,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildProductInfoSection() {
    final shopId = (widget.product['shopId'] ?? widget.product['shop']?['shopId'] ?? widget.product['channel']?['email'] ?? '').toString();
    
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: UniversalShopPreviewCard(shopId: shopId),
    );
  }

  Widget _buildActionRow() {
    final l10n = AppLocalizations.of(context)!;
    final shopId = (widget.product['shopId'] ?? widget.product['shop']?['shopId'] ?? widget.product['channel']?['email'] ?? '').toString();
    final productId = (widget.product['id'] ?? widget.product['productId'] ?? '').toString();
    final name = widget.product['name'] ?? l10n.product;
    final priceStr = widget.product['price']?.toString() ?? '0';

    final cartItems = ref.watch(cartControllerProvider).value ?? [];
    final cartItem = cartItems.where((i) => i.productId == productId).firstOrNull;
    final quantity = cartItem?.quantity ?? 0;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _actionIconButton(Icons.rate_review_outlined, l10n.review, _scrollToReviews),
          _actionIconButton(Icons.chat_bubble_outline, l10n.chat, () async {
            if (_isNavigating) return;

            final shopId = (widget.product['shopId'] ?? widget.product['shop']?['shopId'] ?? widget.product['channel']?['email'] ?? '').toString();
            final sellerUserId = widget.product['userId'] ?? widget.product['sellerId'];
            final shopName = widget.product['shopName'] ?? widget.product['shop']?['shopName'] ?? widget.product['shop']?['fullName'] ?? l10n.seller;
            
            if (shopId.isEmpty || shopId == 'null') return;

            setState(() => _isNavigating = true);

            debugPrint('Product Id: $productId');
            debugPrint('Opening conversation with seller for shop: $shopId');

            try {
              await ref.read(chatNavigationProvider).navigateToChat(
                context: context,
                shopId: shopId,
                sellerUserId: sellerUserId?.toString(),
                displayName: shopName,
                displayImage: '',
                prefilledItem: widget.product,
              );
            } finally {
              if (mounted) {
                setState(() => _isNavigating = false);
              }
            }
          }),
          const SizedBox(width: 8),
          Expanded(child: _buildBigCartButton(productId, shopId, name, priceStr, quantity)),
          const SizedBox(width: 8),
          _actionIconButton(Icons.share_outlined, l10n.share, () => ModularLogic.share(context: context, title: name, price: priceStr)),
          _actionIconButton(Icons.flag_outlined, l10n.report, () => ReportBottomSheet.show(context, ReportTargetType.PRODUCT, productId)),
        ],
      ),
    );
  }

  Widget _actionIconButton(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 26, color: Colors.black87),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.black54)),
          ],
        ),
      ),
    );
  }

  Widget _buildBigCartButton(String productId, String shopId, String name, String priceStr, int quantity) {
    final l10n = AppLocalizations.of(context)!;
    final price = double.tryParse(priceStr) ?? 0.0;
    final imageUrl = (widget.product['media'] as List?)?.firstOrNull ?? widget.product['imageUrl'] ?? '';
    
    final shopAsync = ref.watch(shopDetailControllerProvider(shopId));
    final shopStatus = shopAsync.value?['status']?.toString().toUpperCase() ?? 'OPEN';
    final isClosed = shopStatus != 'OPEN' && shopStatus != 'AUTO';

    if (isClosed) {
      return Container(
        height: 50,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(25),
        ),
        alignment: Alignment.center,
        child: Text(l10n.closed.toUpperCase(), style: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.bold)),
      );
    }

    if (quantity > 0) {
      return Container(
        height: 50,
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(
              icon: const Icon(Icons.remove, color: Colors.white, size: 20),
              onPressed: () {
                final cartItems = ref.read(cartControllerProvider).value ?? [];
                final item = cartItems.where((i) => i.productId == productId).firstOrNull;
                if (item != null) {
                  ref.read(cartControllerProvider.notifier).updateQuantity(item.id.toString(), quantity - 1);
                }
              },
            ),
            Text('$quantity', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
            IconButton(
              icon: const Icon(Icons.add, color: Colors.white, size: 20),
              onPressed: () {
                final cartItems = ref.read(cartControllerProvider).value ?? [];
                final item = cartItems.where((i) => i.productId == productId).firstOrNull;
                if (item != null) {
                  ref.read(cartControllerProvider.notifier).updateQuantity(item.id.toString(), quantity + 1);
                }
              },
            ),
          ],
        ),
      );
    }

    return InkWell(
      onTap: () => ModularLogic.addToCart(
        context: context,
        ref: ref,
        productId: productId,
        shopId: shopId,
        name: name,
        imageUrl: imageUrl,
        price: price,
      ),
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(25),
        ),
        alignment: Alignment.center,
        child: Text(
          l10n.addToCart.toUpperCase(),
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 1),
        ),
      ),
    );
  }

  Widget _buildShopItemsSection() {
    final l10n = AppLocalizations.of(context)!;
    final shopId = (widget.product['shopId'] ?? widget.product['shop']?['shopId'] ?? widget.product['channel']?['email'] ?? '').toString();
    final currentId = (widget.product['id'] ?? widget.product['productId'] ?? '').toString();
    final productsAsync = ref.watch(nearbyProductsControllerProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.moreFromThisShop, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 12),
        productsAsync.when(
          data: (list) {
            final shopItems = list.where((p) => (p['shopId'] ?? p['shop']?['shopId']).toString() == shopId && (p['id'] ?? p['productId']).toString() != currentId).take(4).toList();
            if (shopItems.isEmpty) return Text(l10n.noOtherItems, style: const TextStyle(color: Colors.grey, fontSize: 12));
            return Column(children: shopItems.map((p) => DiscoverySidebarCard(item: p, type: 'product')).toList());
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, __) => const SizedBox(),
        ),
      ],
    );
  }

  Widget _buildVerticalDiscoveryList() {
    final productsAsync = ref.watch(nearbyProductsControllerProvider);
    final servicesAsync = ref.watch(nearbyServicesControllerProvider);
    final reelsAsync = ref.watch(nearbyReelsControllerProvider);
    final currentId = (widget.product['id'] ?? widget.product['productId'] ?? '').toString();
    final List<Widget> items = [];

    productsAsync.whenData((list) => items.addAll(list.where((p) => (p['id'] ?? p['productId']).toString() != currentId).take(3).map((p) => DiscoverySidebarCard(item: p, type: 'product'))));
    servicesAsync.whenData((list) => items.addAll(list.take(2).map((s) => DiscoverySidebarCard(item: s, type: 'service'))));
    reelsAsync.whenData((list) => items.addAll(list.take(3).map((r) => DiscoverySidebarCard(item: r, type: 'reel'))));

    return Column(children: items);
  }
}
