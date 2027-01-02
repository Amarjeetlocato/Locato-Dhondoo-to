import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/widgets/safe_back_button.dart';
import 'package:locato/core/services/media_service.dart';
import 'package:locato/features/chat/presentation/controllers/chat_provider.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/shop/presentation/widgets/discovery_components.dart';
import 'package:locato/features/shop/presentation/widgets/business_header.dart';
import 'package:locato/features/shop/presentation/widgets/shop_social_footer.dart';
import 'package:locato/features/customer_profile/presentation/widgets/profile_widgets.dart';
import 'package:locato/core/config/environment_config.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/core/widgets/app_footer.dart';
import 'package:locato/features/social/domain/entities/report.dart';
import 'package:locato/features/social/domain/entities/review.dart';
import 'package:locato/features/social/presentation/widgets/report_bottom_sheet.dart';
import 'package:locato/features/social/presentation/controllers/social_controller.dart';
import 'package:locato/l10n/app_localizations.dart';
import 'package:locato/features/customer_profile/presentation/pages/profile_qr_page.dart';

class ShopPage extends ConsumerStatefulWidget {
  final String? shopId;
  final int initialTab;
  const ShopPage({super.key, this.shopId, this.initialTab = 0});

  @override
  ConsumerState<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends ConsumerState<ShopPage>
    with TickerProviderStateMixin {
  late TabController _tabController;
  final ScrollController _scrollController = ScrollController();
  bool _isNavigating = false;

  @override
  void initState() {
    super.initState();
    _tabController =
        TabController(length: 4, vsync: this, initialIndex: widget.initialTab);
  }

  @override
  void didUpdateWidget(covariant ShopPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialTab != widget.initialTab &&
        widget.initialTab < _tabController.length) {
      _tabController.animateTo(widget.initialTab);
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onEdit(String type, Map<String, dynamic> item) {
    if (type == 'PRODUCT') {
      context.pushNamed('edit-product', extra: item);
    } else if (type == 'SERVICE') {
      context.pushNamed('edit-service', extra: item);
    } else if (type == 'REEL') {
      context.pushNamed('edit-reel', extra: item);
    }
  }

  void _onDelete(String type, String id,
      [Map<String, dynamic>? item, String? shopId]) {
    final l10n = AppLocalizations.of(context)!;
    final translatedType = ModelTypeTranslator.translate(context, type);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.delete),
        content: Text(l10n.deleteConfirmation(translatedType)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancel)),
          TextButton(
            onPressed: () {
              // Delete item from backend database
              ref
                  .read(shopManagementControllerProvider.notifier)
                  .deleteItem(id, type, shopId: shopId);

              // Clean media from Cloudflare R2 immediately
              if (item != null) {
                final mediaService = ref.read(mediaServiceProvider);
                if (type == 'PRODUCT') {
                  final images = item['productImages'] ?? item['images'];
                  if (images is List) {
                    for (final img in images) {
                      mediaService.deleteMedia(img.toString());
                    }
                  } else if (item['imageUrl'] != null) {
                    mediaService.deleteMedia(item['imageUrl'].toString());
                  }
                } else if (type == 'SERVICE') {
                  if (item['thumbnailUrl'] != null ||
                      item['imageUrl'] != null) {
                    mediaService.deleteMedia(
                        (item['thumbnailUrl'] ?? item['imageUrl']).toString());
                  }
                  if (item['videoUrl'] != null) {
                    mediaService.deleteMedia(item['videoUrl'].toString());
                  }
                } else if (type == 'REEL') {
                  if (item['videoUrl'] != null || item['reelVideo'] != null) {
                    mediaService.deleteMedia(
                        (item['videoUrl'] ?? item['reelVideo']).toString());
                  }
                  if (item['thumbnailUrl'] != null) {
                    mediaService.deleteMedia(item['thumbnailUrl'].toString());
                  }
                }
              }

              Navigator.pop(context);
            },
            child: Text(l10n.delete, style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _onToggleVisibility(String type, String id, String currentVisibility,
      {String? shopId}) {
    final newVisibility = currentVisibility == 'PRIVATE' ? 'PUBLIC' : 'PRIVATE';
    ref
        .read(shopManagementControllerProvider.notifier)
        .updateItemStatus(id, type, newVisibility, shopId: shopId);
  }

  void _onUpdateStock(String id, Map<String, dynamic> item, {String? shopId}) {
    final l10n = AppLocalizations.of(context)!;
    String selectedStock = (item['stockStatus'] ?? item['stock'] ?? 'AVAILABLE')
        .toString()
        .toUpperCase();
    if (!['AVAILABLE', 'LOW_STOCK', 'OUT_OF_STOCK'].contains(selectedStock)) {
      selectedStock = 'AVAILABLE';
    }
    final qtyController = TextEditingController(
      text: item['quantity'] != null ? item['quantity'].toString() : '',
    );

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setStateDialog) => AlertDialog(
          title: Text(l10n.stockStatus),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RadioGroup<String>(
                groupValue: selectedStock,
                onChanged: (val) {
                  if (val != null) setStateDialog(() => selectedStock = val);
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    RadioListTile<String>(
                      contentPadding: EdgeInsets.zero,
                      title: Text(l10n.available),
                      value: 'AVAILABLE',
                    ),
                    RadioListTile<String>(
                      contentPadding: EdgeInsets.zero,
                      title: Text(l10n.lowStock),
                      value: 'LOW_STOCK',
                    ),
                    RadioListTile<String>(
                      contentPadding: EdgeInsets.zero,
                      title: Text(l10n.outOfStock),
                      value: 'OUT_OF_STOCK',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: qtyController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: l10n.quantity,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8)),
                  isDense: true,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
            ElevatedButton(
              onPressed: () {
                final qty = int.tryParse(qtyController.text.trim());
                ref
                    .read(shopManagementControllerProvider.notifier)
                    .updateProductStock(
                      id,
                      selectedStock,
                      quantity: qty,
                      shopId: shopId,
                    );
                Navigator.pop(ctx);
              },
              child: Text(l10n.update),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final myDashboard = ref.watch(shopkeeperDashboardControllerProvider).value;
    final myShopId = (myDashboard?['businessId'] ??
            myDashboard?['shopId'] ??
            myDashboard?['id'])
        ?.toString()
        .trim();
    final mySlug = myDashboard?['slug']?.toString().trim();
    final currentShopId = widget.shopId?.trim();
    final isOwner = widget.shopId == null ||
        widget.shopId!.isEmpty ||
        widget.shopId == 'null' ||
        (myShopId != null &&
            myShopId.isNotEmpty &&
            (myShopId.toUpperCase() == currentShopId?.toUpperCase() ||
                myShopId.replaceAll('BUSINESS_', '').toUpperCase() ==
                    currentShopId
                        ?.replaceAll('BUSINESS_', '')
                        .toUpperCase())) ||
        (mySlug != null &&
            mySlug.isNotEmpty &&
            mySlug.toLowerCase() == currentShopId?.toLowerCase());
    final shopAsync = isOwner
        ? ref.watch(shopkeeperDashboardControllerProvider)
        : ref.watch(shopDetailControllerProvider(widget.shopId!));
    final userAsync = isOwner
        ? ref.watch(authControllerProvider)
        : const AsyncValue.data(null);

    return shopAsync.when(
      data: (data) => userAsync.when(
        data: (user) {
          final l10n = AppLocalizations.of(context)!;
          final status = data['status']?.toString().toUpperCase() ?? 'OPEN';
          final resolvedDataShopId =
              (data['businessId'] ?? data['shopId'] ?? data['id'])
                  ?.toString()
                  .trim();
          final hasResolvedShop = resolvedDataShopId != null &&
              resolvedDataShopId.isNotEmpty &&
              resolvedDataShopId != 'null';

          if (isOwner && !hasResolvedShop) {
            return Scaffold(
              backgroundColor: theme.scaffoldBackgroundColor,
              appBar: AppBar(
                  backgroundColor: theme.scaffoldBackgroundColor,
                  elevation: 0,
                  leading: IconButton(
                      icon: Icon(Icons.arrow_back,
                          color: theme.colorScheme.onSurface),
                      onPressed: () => context.safePop(fallback: '/explore'))),
              body: Center(
                child: GrowthHookWidget(
                  text: l10n.beFirstInArea,
                  buttonLabel: l10n.createShop,
                  youtubeUrl:
                      'https://youtube.com/@whoami-amarjeet?si=pPjKqsA_V9j0n2sD',
                  onButtonPressed: () => context
                      .push('${AppRoutes.account}/${AppRoutes.createShop}'),
                ),
              ),
            );
          }

          final List<String> inactiveStatuses = [
            'CLOSED',
            'TEMPORARILY_CLOSED',
            'SUSPENDED',
            'UNDER_REVIEW'
          ];
          final isInactive = inactiveStatuses.contains(status);

          if (!isOwner && isInactive) {
            return _buildClosedState(status);
          }

          final currentShopId =
              (widget.shopId ?? data['shopId'] ?? data['businessId'] ?? '')
                  .toString();

          List<Map<String, String>> parseSocials(dynamic raw) {
            if (raw is String && raw.trim().isNotEmpty) {
              try {
                final decoded = jsonDecode(raw);
                if (decoded is List) {
                  return parseSocials(decoded);
                }
              } catch (_) {}
            }
            if (raw is List) {
              return raw
                  .map((item) {
                    if (item is Map) {
                      return {
                        'platform':
                            (item['platform'] ?? item['type'] ?? 'website')
                                .toString(),
                        'url': (item['url'] ?? item['link'] ?? '').toString(),
                      };
                    }
                    return <String, String>{};
                  })
                  .where((map) => map['url'] != null && map['url']!.isNotEmpty)
                  .toList();
            }
            return const [];
          }

          final rawSocials = data['socialLinks'] ?? data['social_links'];
          final parsedSocials = parseSocials(rawSocials);

          final customerProfile =
              ref.watch(customerProfileControllerProvider).value;
          final shopkeeperId =
              (data['userId'] ?? data['id'] ?? widget.shopId ?? '').toString();
          final cachedShop =
              ref.watch(resolvedShopProfileProvider(shopkeeperId)).value;

          String? firstNonEmpty(List<dynamic> candidates) {
            for (final c in candidates) {
              if (c != null &&
                  c.toString().trim().isNotEmpty &&
                  c != 'null' &&
                  c != 'undefined') {
                return c.toString().trim();
              }
            }
            return null;
          }

          final resolvedBanner = firstNonEmpty([
            data['bannerUrl'],
            data['customerBanner'],
            data['banner_url'],
            data['shopBanner'],
            cachedShop?['bannerUrl'],
          ]);

          final resolvedLogo = firstNonEmpty([
            data['businessLogoUrl'],
            data['logoUrl'],
            data['customerLogo'],
            data['imageUrl'],
            data['logo_url'],
            data['logo'],
            cachedShop?['businessLogoUrl'],
            cachedShop?['logoUrl'],
            cachedShop?['imageUrl'],
            if (isOwner) customerProfile?.logoUrl,
          ]);

          return Scaffold(
            backgroundColor: theme.scaffoldBackgroundColor,
            bottomNavigationBar: parsedSocials.isNotEmpty
                ? StickyShopSocialBottomBar(
                    socialLinks: parsedSocials,
                    shopName: (data['shopName'] ?? data['businessName'] ?? '')
                        .toString(),
                  )
                : null,
            floatingActionButton: isOwner
                ? FloatingActionButton(
                    onPressed: () => context.push(
                      '${AppRoutes.account}/${AppRoutes.createShop}',
                      extra: data,
                    ),
                    backgroundColor: theme.colorScheme.primary,
                    child: Icon(Icons.edit, color: theme.colorScheme.onPrimary),
                  )
                : null,
            body: RefreshIndicator(
              onRefresh: () async {
                if (currentShopId.isNotEmpty) {
                  ref.invalidate(shopDetailControllerProvider(currentShopId));
                }
                if (isOwner) {
                  ref.invalidate(shopkeeperDashboardControllerProvider);
                }
                if (currentShopId.isNotEmpty) {
                  await ref
                      .read(shopDetailControllerProvider(currentShopId).future)
                      .catchError((_) => <String, dynamic>{});
                }
              },
              child: NestedScrollView(
                physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics()),
                controller: _scrollController,
                headerSliverBuilder: (context, _) => [
                  _buildSliverBanner(data, isOwner, resolvedBanner),
                  SliverToBoxAdapter(
                      child: _buildHeaderSection(data, isOwner, user?.email,
                          theme, resolvedBanner, resolvedLogo)),
                  SliverToBoxAdapter(
                    child: Container(
                      color: theme.scaffoldBackgroundColor,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: TabBar(
                          controller: _tabController,
                          isScrollable: true,
                          tabAlignment: TabAlignment.start,
                          labelColor: theme.colorScheme.onSurface,
                          unselectedLabelColor: theme.colorScheme.onSurface
                              .withValues(alpha: 0.5),
                          indicatorColor: theme.colorScheme.primary,
                          indicatorSize: TabBarIndicatorSize.label,
                          tabs: [
                            Tab(
                                icon: const Icon(Icons.play_circle_outline,
                                    size: 20),
                                text: l10n.reels),
                            Tab(
                                icon: const Icon(Icons.shopping_bag_outlined,
                                    size: 20),
                                text: isOwner
                                    ? l10n.yourProducts
                                    : l10n.products),
                            Tab(
                                icon: const Icon(
                                    Icons.miscellaneous_services_outlined,
                                    size: 20),
                                text: isOwner
                                    ? l10n.yourServices
                                    : l10n.services),
                            Tab(
                                icon: const Icon(Icons.star_outline, size: 20),
                                text: l10n.reviews)
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
                body: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildShortsTab(data, isOwner),
                    _buildProductsTab(data, isOwner),
                    _buildServicesTab(data, isOwner),
                    _buildReviewsTab(data, isOwner),
                  ],
                ),
              ),
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(
            child: Text(EnvironmentConfig.isProduction
                ? l10n.somethingWentWrong
                : '${l10n.somethingWentWrong}: $err')),
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(
          child: Text(EnvironmentConfig.isProduction
              ? l10n.somethingWentWrong
              : '${l10n.somethingWentWrong}: $err')),
    );
  }

  Widget _buildClosedState(String status) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    String title;
    String subtitle;
    IconData icon;
    Color color = Colors.grey;

    switch (status) {
      case 'TEMPORARILY_CLOSED':
        title = l10n.offline;
        subtitle = l10n.pleaseWait;
        icon = Icons.timer_off_outlined;
        color = Colors.orange;
        break;
      case 'SUSPENDED':
        title = l10n.suspended;
        subtitle = l10n.somethingWentWrong;
        icon = Icons.block;
        color = Colors.red;
        break;
      case 'UNDER_REVIEW':
        title = l10n.underReview;
        subtitle = l10n.pleaseWait;
        icon = Icons.rate_review_outlined;
        color = Colors.amber;
        break;
      default:
        title = l10n.offline;
        subtitle = l10n.pleaseWait;
        icon = Icons.storefront;
        color = Colors.grey;
    }

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
          backgroundColor: theme.scaffoldBackgroundColor,
          elevation: 0,
          leading: IconButton(
              icon: Icon(Icons.arrow_back, color: theme.colorScheme.onSurface),
              onPressed: () => context.pop())),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 80, color: color.withValues(alpha: 0.3)),
            const SizedBox(height: 16),
            Text(title,
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.onSurface)),
            const SizedBox(height: 8),
            Text(subtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.6))),
          ],
        ),
      ),
    );
  }

  Widget _buildSliverBanner(
      Map<String, dynamic> data, bool isOwner, String? bannerUrl) {
    final theme = Theme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final bannerHeight = (screenWidth * (9 / 16)).clamp(180.0, 260.0);

    return SliverAppBar(
      expandedHeight: bannerHeight,
      pinned: true,
      backgroundColor: theme.scaffoldBackgroundColor,
      elevation: 0,
      leading: IconButton(
          icon: const CircleAvatar(
              backgroundColor: Colors.black45,
              child: Icon(Icons.arrow_back, color: Colors.white, size: 20)),
          onPressed: () {
            if (Navigator.of(context).canPop()) {
              context.pop();
            } else if (context.canPop()) {
              context.pop();
            } else {
              context.go('/explore');
            }
          }),
      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.parallax,
        background: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: ProfileBanner(
              bannerUrl: bannerUrl,
              isOwner: isOwner,
              height: bannerHeight - 16,
              onEdit: () => context.push(
                    '${AppRoutes.account}/${AppRoutes.createShop}',
                    extra: data,
                  )),
        ),
      ),
    );
  }

  Widget _buildHeaderSection(
    Map<String, dynamic> data,
    bool isOwner,
    String? userEmail,
    ThemeData theme,
    String? bannerUrl,
    String? logoUrl,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final rawShopName =
        (data['businessName'] ?? data['shopName'] ?? data['fullName'])
            ?.toString()
            .trim();
    final shopName = (rawShopName != null &&
            rawShopName.isNotEmpty &&
            !rawShopName.toUpperCase().startsWith('USER_') &&
            !RegExp(r'^User\s+[A-Za-z0-9_-]{6,}$', caseSensitive: false)
                .hasMatch(rawShopName))
        ? rawShopName
        : l10n.shop;
    final shopkeeperId =
        data['userId']?.toString() ?? data['email']?.toString() ?? '';
    final shopId = data['shopId']?.toString() ??
        data['id']?.toString() ??
        (isOwner ? '' : shopkeeperId);
    final status = data['status']?.toString().toUpperCase() ?? 'OPEN';

    String statusText;

    switch (status) {
      case 'OPEN':
      case 'AUTO':
      case 'ACTIVE':
        statusText = status == 'OPEN'
            ? l10n.open
            : (status == 'ACTIVE' ? l10n.active : l10n.autoMode);
        break;
      case 'CLOSED':
      case 'TEMPORARILY_CLOSED':
      case 'INACTIVE':
        statusText = status == 'INACTIVE' ? l10n.inactive : l10n.closed;
        break;
      case 'SUSPENDED':
        statusText = l10n.suspended;
        break;
      case 'UNDER_REVIEW':
        statusText = l10n.underReview;
        break;
      default:
        statusText = StatusTranslator.translate(context, status);
    }

    final isVerified = data['isVerified'] == true ||
        data['verified'] == true ||
        data['verificationStatus']?.toString().toUpperCase() ==
            'VERIFICATION_APPROVED' ||
        data['verificationStatus']?.toString().toUpperCase() == 'APPROVED';
    final verificationVideoUrl = data['verificationVideoUrl']?.toString();
    final slug = (data['slug'] ?? data['shopSlug'] ?? shopId).toString();
    final phone = (data['mobileNumber'] ?? data['phone'] ?? '').toString();
    final address = (data['address'] ?? '').toString();

    final headerContent = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: BusinessHeader(
        name: shopName,
        logoUrl: logoUrl ??
            (data['businessLogoUrl'] ?? data['logoUrl'] ?? data['imageUrl']),
        bannerUrl: bannerUrl ?? data['bannerUrl'],
        slug: slug,
        phone: phone,
        address: address,
        latitude: (data['latitude'] is num)
            ? (data['latitude'] as num).toDouble()
            : double.tryParse(data['latitude']?.toString() ?? ''),
        longitude: (data['longitude'] is num)
            ? (data['longitude'] as num).toDouble()
            : double.tryParse(data['longitude']?.toString() ?? ''),
        isVerified: isVerified,
        showBanner: false,
        verificationVideoUrl: verificationVideoUrl,
        shopId: shopId,
        dailyStatus: (data['dailyStatus'] ??
                data['statusText'] ??
                data['dailyStatusText'] ??
                '')
            .toString(),
        onBannerTap: isOwner
            ? () => context.push(
                  '${AppRoutes.account}/${AppRoutes.createShop}',
                  extra: data,
                )
            : null,
        onLogoTap: isOwner
            ? () => context.push(
                  '${AppRoutes.account}/${AppRoutes.createShop}',
                  extra: data,
                )
            : null,
        onAddStatusTap: null,
        onQrTap: () {
          final qrSlug = slug.isNotEmpty ? slug : shopId;
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProfileQrPage(
                name: shopName,
                shopId: shopId.isNotEmpty ? shopId : 'shop',
                slug: qrSlug,
                logoUrl: logoUrl ??
                    (data['businessLogoUrl'] ??
                        data['logoUrl'] ??
                        data['imageUrl']),
              ),
            ),
          );
        },
        actionWidget: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            ShopDetailsSummaryBar(
              shopId: shopId,
              rating: (data['rating'] as num?)?.toDouble() ?? 4.5,
              followersCount:
                  (data['followerCount'] ?? data['followersCount'] as num?)
                          ?.toInt() ??
                      0,
              latitude: (data['latitude'] is num)
                  ? (data['latitude'] as num).toDouble()
                  : double.tryParse(data['latitude']?.toString() ?? ''),
              longitude: (data['longitude'] is num)
                  ? (data['longitude'] as num).toDouble()
                  : double.tryParse(data['longitude']?.toString() ?? ''),
              address: address,
              isOpen: status == 'OPEN',
              statusText: statusText,
              isOwner: isOwner,
              compact: false,
            ),
            if (!isOwner) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        if (!ModularLogic.checkAuthOrLogin(context, ref))
                          return;
                        if (_isNavigating) return;
                        if (shopId.isEmpty || shopId == 'null') return;
                        setState(() => _isNavigating = true);
                        try {
                          await ref.read(chatNavigationProvider).navigateToChat(
                                context: context,
                                shopId: shopId,
                                sellerUserId: shopkeeperId,
                                displayName: shopName,
                                displayImage: logoUrl ??
                                    (data['businessLogoUrl'] ??
                                        data['logoUrl'] ??
                                        data['imageUrl']),
                                prefilledItem: data,
                              );
                        } finally {
                          if (mounted) setState(() => _isNavigating = false);
                        }
                      },
                      icon: const Icon(Icons.chat_bubble_rounded, size: 18),
                      label: Text(
                        l10n.chat,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.colorScheme.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                  if (shopId.isNotEmpty) ...[
                    const SizedBox(width: 8),
                    IconButton(
                      icon: Icon(Icons.flag_outlined,
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.6)),
                      tooltip: l10n.report,
                      onPressed: () => ReportBottomSheet.show(
                          context, ref, ReportTargetType.SHOP, shopId),
                    ),
                  ],
                ],
              ),
            ],
          ],
        ),
      ),
    );

    List<Map<String, String>> parseSocials(dynamic raw) {
      if (raw is List) {
        return raw
            .map((item) {
              if (item is Map) {
                return {
                  'platform': (item['platform'] ?? item['type'] ?? 'website')
                      .toString(),
                  'url': (item['url'] ?? item['link'] ?? '').toString(),
                };
              }
              return <String, String>{};
            })
            .where((map) => map['url'] != null && map['url']!.isNotEmpty)
            .toList();
      }
      return const [];
    }

    final socialLinks =
        parseSocials(data['socialLinks'] ?? data['social_links']);

    return Column(
      children: [
        headerContent,
        if (socialLinks.isNotEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child:
                ShopSocialFooter(socialLinks: socialLinks, shopName: shopName),
          ),
        const AppFooter(),
      ],
    );
  }

  Widget _buildShortsTab(Map<String, dynamic> data, bool isOwner) {
    final l10n = AppLocalizations.of(context)!;
    final shorts = data['shorts'] as List? ?? [];
    final currentShopId =
        (widget.shopId ?? data['shopId'] ?? data['businessId'])?.toString();

    if (shorts.isEmpty && !isOwner) {
      return Center(child: Text(l10n.noDataFound));
    }

    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: MediaQuery.of(context).size.width > 900 ? 5 : 2,
        childAspectRatio: 0.62,
        crossAxisSpacing: 12,
        mainAxisSpacing: 16,
      ),
      itemCount: isOwner ? shorts.length + 1 : shorts.length,
      itemBuilder: (context, index) {
        if (isOwner && index == 0) {
          return DiscoveryAddCard(
            label: l10n.addReel,
            onTap: () =>
                context.push('${AppRoutes.account}/${AppRoutes.addReel}'),
          );
        }
        final item = Map<String, dynamic>.from(
            shorts[isOwner ? index - 1 : index] as Map);
        final id = (item['id'] ?? item['reelId']).toString();
        return DiscoveryReelCard(
          reel: item,
          isOwner: isOwner,
          onEdit: () => _onEdit('REEL', item),
          onDelete: () => _onDelete('REEL', id, item, currentShopId),
        );
      },
    );
  }

  Widget _buildProductsTab(Map<String, dynamic> data, bool isOwner) {
    final l10n = AppLocalizations.of(context)!;
    final rawProducts = data['products'] as List? ?? [];
    final products = isOwner
        ? rawProducts
        : rawProducts.where((p) {
            final vis = (p['visibility'] ?? p['productVisibility'] ?? 'PUBLIC')
                .toString()
                .toUpperCase();
            return vis == 'PUBLIC';
          }).toList();
    final currentShopId =
        (widget.shopId ?? data['shopId'] ?? data['businessId'])?.toString();

    if (products.isEmpty && !isOwner) {
      return Center(child: Text(l10n.noDataFound));
    }

    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: MediaQuery.of(context).size.width > 900 ? 5 : 2,
        childAspectRatio: 0.62,
        crossAxisSpacing: 12,
        mainAxisSpacing: 16,
      ),
      itemCount: isOwner ? products.length + 1 : products.length,
      itemBuilder: (context, index) {
        if (isOwner && index == 0) {
          return DiscoveryAddCard(
            label: l10n.addProduct,
            onTap: () =>
                context.push('${AppRoutes.account}/${AppRoutes.addProduct}'),
          );
        }
        final item = Map<String, dynamic>.from(
            products[isOwner ? index - 1 : index] as Map);
        final id = (item['id'] ?? item['productId']).toString();
        return DiscoveryProductCard(
          product: item,
          isOwner: isOwner,
          onEdit: () => _onEdit('PRODUCT', item),
          onUpdateStock: () => _onUpdateStock(id, item, shopId: currentShopId),
          onDelete: () => _onDelete('PRODUCT', id, item, currentShopId),
          onToggleVisibility: () => _onToggleVisibility(
              'PRODUCT', id, item['visibility']?.toString() ?? 'PUBLIC',
              shopId: currentShopId),
        );
      },
    );
  }

  Widget _buildServicesTab(Map<String, dynamic> data, bool isOwner) {
    final l10n = AppLocalizations.of(context)!;
    final rawServices = data['services'] as List? ?? [];
    final services = isOwner
        ? rawServices
        : rawServices.where((s) {
            final vis = (s['visibility'] ?? s['serviceVisibility'] ?? 'PUBLIC')
                .toString()
                .toUpperCase();
            return vis == 'PUBLIC';
          }).toList();
    final currentShopId =
        (widget.shopId ?? data['shopId'] ?? data['businessId'])?.toString();

    if (services.isEmpty && !isOwner) {
      return Center(child: Text(l10n.noDataFound));
    }

    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: MediaQuery.of(context).size.width > 900 ? 5 : 2,
        childAspectRatio: 0.62,
        crossAxisSpacing: 12,
        mainAxisSpacing: 16,
      ),
      itemCount: isOwner ? services.length + 1 : services.length,
      itemBuilder: (context, index) {
        if (isOwner && index == 0) {
          return DiscoveryAddCard(
            label: l10n.addService,
            onTap: () =>
                context.push('${AppRoutes.account}/${AppRoutes.addService}'),
          );
        }
        final item = Map<String, dynamic>.from(
            services[isOwner ? index - 1 : index] as Map);
        final id = (item['id'] ?? item['serviceId']).toString();
        return DiscoveryServiceCard(
          service: item,
          isOwner: isOwner,
          onEdit: () => _onEdit('SERVICE', item),
          onDelete: () => _onDelete('SERVICE', id, item, currentShopId),
          onToggleVisibility: () => _onToggleVisibility(
              'SERVICE', id, item['visibility']?.toString() ?? 'PUBLIC',
              shopId: currentShopId),
        );
      },
    );
  }

  void _showAddReviewDialog(String shopId) {
    if (!ModularLogic.checkAuthOrLogin(context, ref)) return;

    final l10n = AppLocalizations.of(context)!;
    double rating = 5.0;
    bool isSubmitting = false;
    final commentController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setStateDialog) => AlertDialog(
          title: Text(l10n.reviews),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                    5,
                    (index) => IconButton(
                          icon: Icon(
                            index < rating ? Icons.star : Icons.star_border,
                            color: Colors.amber,
                          ),
                          onPressed: isSubmitting
                              ? null
                              : () =>
                                  setStateDialog(() => rating = index + 1.0),
                        )),
              ),
              TextField(
                controller: commentController,
                enabled: !isSubmitting,
                decoration:
                    InputDecoration(hintText: l10n.additionalDetailsOptional),
                maxLines: 3,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed:
                  isSubmitting ? null : () => Navigator.pop(dialogContext),
              child: Text(l10n.cancel),
            ),
            ElevatedButton(
              onPressed: isSubmitting
                  ? null
                  : () async {
                      setStateDialog(() => isSubmitting = true);
                      try {
                        await ref.read(socialControllerProvider).submitReview(
                              targetType: ReviewTargetType.PRODUCT,
                              targetId: shopId,
                              rating: rating,
                              text: commentController.text.trim(),
                            );
                        if (dialogContext.mounted) {
                          Navigator.pop(dialogContext);
                        }
                        if (mounted) {
                          ref.invalidate(shopReviewsProvider(shopId));
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(l10n.reviewSubmitted)),
                          );
                        }
                      } catch (e) {
                        if (dialogContext.mounted) {
                          setStateDialog(() => isSubmitting = false);
                        }
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                                content:
                                    Text('${l10n.somethingWentWrong}: $e')),
                          );
                        }
                      }
                    },
              child: isSubmitting
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(l10n.save),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReviewsTab(Map<String, dynamic> data, bool isOwner) {
    final l10n = AppLocalizations.of(context)!;
    final shopId =
        (data['businessId'] ?? data['shopId'] ?? data['id'] ?? '').toString();
    if (shopId.isEmpty) return Center(child: Text(l10n.noDataFound));

    final reviewsAsync = ref.watch(shopReviewsProvider(shopId));

    return Column(
      children: [
        if (!isOwner)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => _showAddReviewDialog(shopId),
                icon: const Icon(Icons.rate_review_outlined),
                label: Text(l10n.reviews),
              ),
            ),
          ),
        Expanded(
          child: reviewsAsync.when(
            data: (reviews) {
              if (reviews.isEmpty)
                return Center(child: Text(l10n.noReviewsYet));
              return ListView.builder(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                itemCount: reviews.length,
                itemBuilder: (context, index) {
                  final review = reviews[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      title: Row(
                        children: [
                          ...List.generate(
                              5,
                              (i) => Icon(
                                    i < (review['rating'] ?? 0)
                                        ? Icons.star
                                        : Icons.star_border,
                                    size: 16,
                                    color: Colors.amber,
                                  )),
                        ],
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Text((review['reviewText'] ?? review['comment'] ?? '')
                              .toString()),
                          const SizedBox(height: 4),
                          Text(
                              (review['userName'] ??
                                      review['userEmail'] ??
                                      review['userId'] ??
                                      l10n.anonymous)
                                  .toString(),
                              style: const TextStyle(
                                  fontSize: 12, color: Colors.grey)),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, _) => Center(child: Text(err.toString())),
          ),
        ),
      ],
    );
  }
}
