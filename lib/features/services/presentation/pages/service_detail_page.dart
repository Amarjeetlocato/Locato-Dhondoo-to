import 'package:locato/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/chat/presentation/controllers/chat_provider.dart';
import 'package:locato/features/shop/presentation/widgets/universal_shop_preview_card.dart';
import 'package:locato/features/notifications/notification/domain/entities/notification_type.dart';
import 'package:locato/features/shop/presentation/widgets/discovery_components.dart';
import 'package:locato/features/shell/presentation/detail/detail_page_components.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/features/social/domain/entities/review.dart';
import 'package:locato/features/social/domain/entities/report.dart';
import 'package:locato/features/social/presentation/widgets/report_bottom_sheet.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/utils/seo_helper.dart';

class ServiceDetailPage extends ConsumerStatefulWidget {
  final Map<String, dynamic> service;
  const ServiceDetailPage({super.key, required this.service});

  @override
  ConsumerState<ServiceDetailPage> createState() => _ServiceDetailPageState();
}

class _ServiceDetailPageState extends ConsumerState<ServiceDetailPage> {
  bool _isNavigating = false;
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _reviewsKey = GlobalKey();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToReviews() {
    if (_reviewsKey.currentContext != null) {
      Scrollable.ensureVisible(_reviewsKey.currentContext!,
          duration: const Duration(milliseconds: 500));
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = !kIsWeb &&
            (defaultTargetPlatform == TargetPlatform.windows ||
                defaultTargetPlatform == TargetPlatform.linux ||
                defaultTargetPlatform == TargetPlatform.macOS) ||
        MediaQuery.of(context).size.width > 900;

    final name =
        (widget.service['name'] ?? widget.service['serviceName'] ?? 'Service')
            .toString();
    final desc = (widget.service['description'] ??
            widget.service['serviceDescription'] ??
            '')
        .toString();
    final rawPrice = widget.service['price'];
    final price = rawPrice is num
        ? rawPrice
        : (num.tryParse(rawPrice?.toString() ?? '') ?? 0.0);
    final imageUrl =
        (widget.service['imageUrl'] ?? widget.service['thumbnailUrl'] ?? '')
            .toString();
    final serviceId =
        (widget.service['id'] ?? widget.service['serviceId'] ?? '').toString();

    SeoHelper.updateMetadata(
      title: name,
      description:
          desc.isNotEmpty ? desc : 'Book $name for ₹$price on Dhondoo To',
      imageUrl: imageUrl,
      canonicalPath: '/service/$serviceId',
      jsonLd: SeoHelper.buildServiceJsonLd(
        name: name,
        description: desc,
        price: price.toDouble(),
        imageUrl: imageUrl,
        businessName: widget.service['shopName']?.toString(),
      ),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const DetailAppBar(notificationType: NotificationType.SERVICE),
      body: isDesktop ? _buildDesktopLayout() : _buildMobileLayout(),
    );
  }

  Widget _buildDesktopLayout() {
    final l10n = AppLocalizations.of(context)!;
    final shopId = (widget.service['businessId'] ??
            widget.service['shopId'] ??
            widget.service['shop']?['businessId'] ??
            widget.service['shop']?['shopId'] ??
            widget.service['channel']?['email'] ??
            '')
        .toString();
    final serviceId =
        (widget.service['id'] ?? widget.service['serviceId'] ?? '').toString();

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
                    _buildServiceMedia(isDesktop: true),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            widget.service['serviceName'] ??
                                widget.service['name'] ??
                                l10n.service,
                            style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                letterSpacing: -0.5),
                          ),
                        ),
                        Text(
                          '₹${widget.service['price'] ?? ''}',
                          style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w900,
                              color: Colors.black),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    UniversalShopPreviewCard(shopId: shopId),
                    const SizedBox(height: 12),
                    _buildActionRow(),
                    DetailDescription(
                        description: widget.service['description'] ??
                            widget.service['serviceDescription'],
                        isYouTubeStyle: true),
                    const SizedBox(height: 24),
                    DetailReviewsSection(
                        key: _reviewsKey,
                        targetId: serviceId,
                        targetType: ReviewTargetType.SERVICE,
                        isYouTubeStyle: true),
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
                    Text(l10n.exploreMore,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 18)),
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
    final serviceId =
        (widget.service['id'] ?? widget.service['serviceId'] ?? '').toString();

    return SingleChildScrollView(
      controller: _scrollController,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildServiceMedia(),
          _buildServiceInfoSection(),
          _buildActionRow(),
          DetailDescription(
              description: widget.service['description'] ??
                  widget.service['serviceDescription']),
          DetailReviewsSection(
              key: _reviewsKey,
              targetId: serviceId,
              targetType: ReviewTargetType.SERVICE),
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Text(l10n.exploreMore,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          ),
          DetailRecommendationStrip(currentId: serviceId),
        ],
      ),
    );
  }

  Widget _buildServiceMedia({bool compact = false, bool isDesktop = false}) {
    final rawMedia = (widget.service['media'] as List?)
            ?.map((e) => e.toString())
            .where((e) => e.trim().isNotEmpty)
            .toList() ??
        const <String>[];
    final fallbackImg =
        (widget.service['imageUrl'] ?? widget.service['thumbnailUrl'] ?? '')
            .toString();
    final media = rawMedia.isNotEmpty ? rawMedia : [fallbackImg];
    final height = isDesktop ? 430.0 : (compact ? 180.0 : 300.0);

    return Container(
      width: double.infinity,
      height: height,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius:
            BorderRadius.circular(isDesktop ? 12 : (compact ? 16 : 24)),
      ),
      child: ClipRRect(
        borderRadius:
            BorderRadius.circular(isDesktop ? 12 : (compact ? 16 : 24)),
        child: ContentMediaPreview(
            media: media,
            height: height,
            width: double.infinity,
            showVideoControls: isDesktop,
            autoPlayVideo: isDesktop,
            placeholderAsset: 'assets/images/service.png'),
      ),
    );
  }

  Widget _buildServiceInfoSection() {
    final l10n = context.l10n;
    final shopId = (widget.service['businessId'] ??
            widget.service['shopId'] ??
            widget.service['shop']?['businessId'] ??
            widget.service['shop']?['shopId'] ??
            widget.service['channel']?['email'] ??
            '')
        .toString();

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
              widget.service['serviceName'] ??
                  widget.service['name'] ??
                  l10n.service,
              style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: Colors.black,
                  letterSpacing: -0.5)),
          const SizedBox(height: 12),
          UniversalShopPreviewCard(shopId: shopId),
        ],
      ),
    );
  }

  Widget _buildActionRow() {
    final l10n = AppLocalizations.of(context)!;
    final shopId = (widget.service['businessId'] ??
            widget.service['shopId'] ??
            widget.service['shop']?['businessId'] ??
            widget.service['shop']?['shopId'] ??
            widget.service['channel']?['email'] ??
            '')
        .toString();
    final name = widget.service['serviceName'] ??
        widget.service['name'] ??
        l10n.services;
    final price = widget.service['price']?.toString() ?? '0';

    final shopAsync = ref.watch(shopDetailControllerProvider(shopId));
    final shopStatus =
        shopAsync.value?['status']?.toString().toUpperCase() ?? 'OPEN';
    final isClosed = shopStatus != 'OPEN' && shopStatus != 'AUTO';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          ModularActionButton(
              icon: Icons.rate_review_outlined,
              label: l10n.reviews,
              onTap: () {
                if (!ModularLogic.checkAuthOrLogin(context, ref)) return;
                _scrollToReviews();
              },
              showLabel: false,
              backgroundColor: Colors.transparent),
          ModularActionButton(
            icon: Icons.chat_bubble_outline,
            label: l10n.chat,
            showLabel: false,
            backgroundColor: Colors.transparent,
            onTap: () async {
              if (!ModularLogic.checkAuthOrLogin(context, ref)) return;
              if (_isNavigating) return;

              final shopIdStr = (widget.service['shopId'] ??
                      widget.service['shop']?['shopId'] ??
                      widget.service['channel']?['email'] ??
                      shopId)
                  .toString();
              final sellerUserId =
                  widget.service['userId'] ?? widget.service['sellerId'];
              final serviceId =
                  (widget.service['id'] ?? widget.service['serviceId'] ?? '')
                      .toString();
              final shopName = widget.service['shopName'] ??
                  widget.service['shop']?['shopName'] ??
                  widget.service['shop']?['fullName'] ??
                  l10n.seller;

              if (shopIdStr.isEmpty || shopIdStr == 'null') return;

              setState(() => _isNavigating = true);

              debugPrint('Service Id: $serviceId');
              debugPrint(
                  'Opening conversation with seller for shop: $shopIdStr');

              try {
                await ref.read(chatNavigationProvider).navigateToChat(
                      context: context,
                      shopId: shopIdStr,
                      sellerUserId: sellerUserId?.toString(),
                      displayName: shopName,
                      displayImage: '',
                      prefilledItem: widget.service,
                    );
              } finally {
                if (mounted) {
                  setState(() => _isNavigating = false);
                }
              }
            },
          ),
          ModularActionButton(
            icon: isClosed ? Icons.block : Icons.add_shopping_cart,
            label: l10n.addToCart,
            onTap: isClosed
                ? () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(l10n.bookingDisabledStoreClosed(shopStatus))))
                : () => ModularLogic.addToCart(
                    context: context,
                    ref: ref,
                    productId: (widget.service['id'] ??
                            widget.service['serviceId'] ??
                            '')
                        .toString(),
                    shopId: shopId,
                    name: name,
                    imageUrl: (widget.service['media'] as List?)?.firstOrNull ??
                        widget.service['imageUrl'] ??
                        '',
                    price: double.tryParse(price) ?? 0.0),
            showLabel: false,
            backgroundColor: isClosed ? Colors.grey[300] : Colors.transparent,
            foregroundColor: isClosed ? Colors.grey[600] : null,
          ),
          ModularActionButton(
              icon: Icons.share_outlined,
              label: l10n.share,
              onTap: () => ModularLogic.share(
                  context: context, title: name, price: price),
              showLabel: false,
              backgroundColor: Colors.transparent),
          ModularActionButton(
              icon: Icons.flag_outlined,
              label: l10n.report,
              onTap: () => ReportBottomSheet.show(
                  context,
                  ref,
                  ReportTargetType.SERVICE,
                  (widget.service['id'] ?? widget.service['serviceId'] ?? '')
                      .toString()),
              showLabel: false,
              backgroundColor: Colors.transparent),
        ],
      ),
    );
  }

  Widget _buildShopItemsSection() {
    final l10n = AppLocalizations.of(context)!;
    final shopId = (widget.service['businessId'] ??
            widget.service['shopId'] ??
            widget.service['shop']?['businessId'] ??
            widget.service['shop']?['shopId'] ??
            widget.service['channel']?['email'] ??
            '')
        .toString();
    final currentId =
        (widget.service['id'] ?? widget.service['serviceId'] ?? '').toString();
    final servicesAsync = ref.watch(nearbyServicesControllerProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.moreFromThisProvider,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 12),
        servicesAsync.when(
          data: (list) {
            final shopItems = list
                .where((s) =>
                    (s['shopId'] ?? s['shop']?['shopId']).toString() ==
                        shopId &&
                    (s['id'] ?? s['serviceId']).toString() != currentId)
                .take(4)
                .toList();
            if (shopItems.isEmpty)
              return Text(l10n.noOtherItems,
                  style: const TextStyle(color: Colors.grey, fontSize: 12));
            return Column(
                children: shopItems
                    .map((s) => DiscoverySidebarCard(item: s, type: 'service'))
                    .toList());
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
    final currentId =
        (widget.service['id'] ?? widget.service['serviceId'] ?? '').toString();
    final List<Widget> items = [];

    productsAsync.whenData((list) => items.addAll(list
        .take(3)
        .map((p) => DiscoverySidebarCard(item: p, type: 'product'))));
    servicesAsync.whenData((list) => items.addAll(list
        .where((s) => (s['id'] ?? s['serviceId']).toString() != currentId)
        .take(2)
        .map((s) => DiscoverySidebarCard(item: s, type: 'service'))));
    reelsAsync.whenData((list) => items.addAll(
        list.take(3).map((r) => DiscoverySidebarCard(item: r, type: 'reel'))));

    return Column(children: items);
  }
}
