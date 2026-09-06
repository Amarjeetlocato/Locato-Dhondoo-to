import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/features/chat/presentation/controllers/chat_provider.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/shop/presentation/widgets/discovery_components.dart';
import 'package:locato/features/shop/presentation/widgets/profile_widgets.dart';
import 'package:locato/features/shop/presentation/widgets/follow_button.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/features/social/domain/entities/report.dart';
import 'package:locato/features/social/presentation/widgets/report_bottom_sheet.dart';
import 'package:locato/l10n/app_localizations.dart';

class ShopPage extends ConsumerStatefulWidget {
  final String? shopId;
  final int initialTab;
  const ShopPage({super.key, this.shopId, this.initialTab = 0});

  @override
  ConsumerState<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends ConsumerState<ShopPage> with TickerProviderStateMixin {
  late TabController _tabController;
  final ScrollController _scrollController = ScrollController();
  bool _isNavigating = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this, initialIndex: widget.initialTab);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _showEditField(String fieldName, String label, String currentValue, String shopId) {
    if (!ModularLogic.validateShopOwnership(context, ref)) return;

    final l10n = AppLocalizations.of(context)!;
    final controller = TextEditingController(text: currentValue);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.saveSomething(label)),
        content: TextField(controller: controller, decoration: InputDecoration(hintText: l10n.saveSomething(label))),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.cancel)),
          ElevatedButton(
            onPressed: () {
              ref.read(shopManagementControllerProvider.notifier).patchShop(shopId: shopId, details: {fieldName: controller.text});
              Navigator.pop(context);
            },
            child: Text(l10n.save),
          ),
        ],
      ),
    );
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

  void _onDelete(String type, String id) {
    final l10n = AppLocalizations.of(context)!;
    final translatedType = ModelTypeTranslator.translate(context, type);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.delete),
        content: Text(l10n.deleteConfirmation(translatedType)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.cancel)),
          TextButton(
            onPressed: () {
              ref.read(shopManagementControllerProvider.notifier).deleteItem(id, type);
              Navigator.pop(context);
            },
            child: Text(l10n.delete, style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _onToggleVisibility(String type, String id, String currentVisibility) {
    final newVisibility = currentVisibility == 'PRIVATE' ? 'PUBLIC' : 'PRIVATE';
    ref.read(shopManagementControllerProvider.notifier).updateItemStatus(id, type, newVisibility);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final isOwner = widget.shopId == null;
    final shopAsync = isOwner ? ref.watch(shopkeeperDashboardControllerProvider) : ref.watch(shopDetailControllerProvider(widget.shopId!));
    final userAsync = isOwner ? ref.watch(authControllerProvider) : const AsyncValue.data(null);

    return shopAsync.when(
      data: (data) => userAsync.when(
        data: (user) {
          final l10n = AppLocalizations.of(context)!;
          final status = data['status']?.toString().toUpperCase() ?? 'OPEN';

          if (isOwner && data['shopId'] == null) {
            return Scaffold(
              backgroundColor: theme.scaffoldBackgroundColor,
              appBar: AppBar(backgroundColor: theme.scaffoldBackgroundColor, elevation: 0, leading: IconButton(icon: Icon(Icons.arrow_back, color: theme.colorScheme.onSurface), onPressed: () => context.pop())),
              body: Center(
                child: GrowthHookWidget(
                  text: l10n.beFirstInArea,
                  buttonLabel: l10n.createShop,
                  youtubeUrl: 'https://youtube.com/@whoami-amarjeet?si=pPjKqsA_V9j0n2sD',
                  onButtonPressed: () => context.push(AppRoutes.createShop),
                ),
              ),
            );
          }
          
          final List<String> inactiveStatuses = ['CLOSED', 'TEMPORARILY_CLOSED', 'SUSPENDED', 'UNDER_REVIEW'];
          final isInactive = inactiveStatuses.contains(status);

          if (!isOwner && isInactive) {
            return _buildClosedState(status);
          }

          return Scaffold(
            backgroundColor: theme.scaffoldBackgroundColor,
            floatingActionButton: isOwner ? FloatingActionButton(
              onPressed: () => context.push(
                '${AppRoutes.account}/${AppRoutes.createShop}',
                extra: data,
              ),
              backgroundColor: theme.colorScheme.primary,
              child: Icon(Icons.edit, color: theme.colorScheme.onPrimary),
            ) : null,
            body: NestedScrollView(
              controller: _scrollController,
              headerSliverBuilder: (context, _) => [
                _buildSliverBanner(data, isOwner),
                SliverToBoxAdapter(child: _buildHeaderSection(data, isOwner, user?.email, theme)),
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
                        unselectedLabelColor: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                        indicatorColor: theme.colorScheme.primary,
                        indicatorSize: TabBarIndicatorSize.label,
                        tabs: [
                          Tab(icon: const Icon(Icons.play_circle_outline, size: 20), text: l10n.reels), 
                          Tab(icon: const Icon(Icons.shopping_bag_outlined, size: 20), text: isOwner ? l10n.yourProducts : l10n.products), 
                          Tab(icon: const Icon(Icons.miscellaneous_services_outlined, size: 20), text: isOwner ? l10n.yourServices : l10n.services), 
                          Tab(icon: const Icon(Icons.star_outline, size: 20), text: l10n.reviews)
                        ],
                      ),
                    ),
                  ),
                ),
              ],
              body: TabBarView(
                controller: _tabController,
                children: [_buildShortsTab(data), _buildProductsTab(data), _buildServicesTab(data), _buildReviewsTab(data)],
              ),
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('${l10n.somethingWentWrong}: $err')),
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(child: Text('${l10n.somethingWentWrong}: $err')),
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
      appBar: AppBar(backgroundColor: theme.scaffoldBackgroundColor, elevation: 0, leading: IconButton(icon: Icon(Icons.arrow_back, color: theme.colorScheme.onSurface), onPressed: () => context.pop())),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 80, color: color.withValues(alpha: 0.3)),
            const SizedBox(height: 16),
            Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: theme.colorScheme.onSurface)),
            const SizedBox(height: 8),
            Text(subtitle, textAlign: TextAlign.center, style: TextStyle(color: theme.colorScheme.onSurface.withValues(alpha: 0.6))),
          ],
        ),
      ),
    );
  }

  Widget _buildSliverBanner(Map<String, dynamic> data, bool isOwner) {
    final theme = Theme.of(context);
    return SliverAppBar(
      expandedHeight: 180,
      pinned: true,
      backgroundColor: theme.scaffoldBackgroundColor,
      elevation: 0,
      leading: IconButton(
        icon: const CircleAvatar(
          backgroundColor: Colors.black26, 
          child: Icon(Icons.arrow_back, color: Colors.white, size: 20)
        ), 
        onPressed: () {
          if (Navigator.of(context).canPop()) {
            context.pop();
          }
        }
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Padding(
          padding: const EdgeInsets.all(12.0),
          child: ProfileBanner(
            bannerUrl: data['bannerUrl'], 
            isOwner: isOwner, 
            onEdit: () => context.push(
              '${AppRoutes.account}/${AppRoutes.createShop}',
              extra: data,
            )
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderSection(Map<String, dynamic> data, bool isOwner, String? userEmail, ThemeData theme) {
    final l10n = AppLocalizations.of(context)!;
    final shopName = data['shopName'] ?? data['fullName'] ?? l10n.shop;
    final shopkeeperId = data['userId']?.toString() ?? data['email']?.toString() ?? '';
    final shopId = data['shopId']?.toString() ?? data['id']?.toString() ?? (isOwner ? '' : shopkeeperId);
    final status = data['status']?.toString().toUpperCase() ?? 'OPEN';
    
    final currentUserId = ref.watch(authControllerProvider).value?.id ?? '';

    Color statusColor;
    String statusText;

    switch (status) {
      case 'OPEN':
      case 'AUTO':
      case 'ACTIVE':
        statusColor = Colors.green;
        statusText = status == 'OPEN' ? l10n.open : (status == 'ACTIVE' ? l10n.active : l10n.autoMode);
        break;
      case 'CLOSED':
      case 'TEMPORARILY_CLOSED':
      case 'INACTIVE':
        statusColor = Colors.red;
        statusText = status == 'INACTIVE' ? l10n.inactive : l10n.closed;
        break;
      case 'SUSPENDED':
        statusColor = Colors.red[900]!;
        statusText = l10n.suspended;
        break;
      case 'UNDER_REVIEW':
        statusColor = Colors.amber[700]!;
        statusText = l10n.underReview;
        break;
      default:
        statusColor = Colors.grey;
        statusText = StatusTranslator.translate(context, status);
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ProfileHeader(
        name: shopName,
        logoUrl: data['logoUrl'] ?? data['imageUrl'],
        followerCount: data['followerCount'] ?? 0,
        followersWidget: shopId.isNotEmpty ? FollowersCounter(shopId: shopId) : null,
        rating: (data['rating'] as num?)?.toDouble() ?? 0.0,
        address: data['address'],
        description: data['description'] ?? data['shopDescription'],
        isOwner: isOwner,
        onLogoTap: isOwner ? () => context.push(
          '${AppRoutes.account}/${AppRoutes.createShop}',
          extra: data,
        ) : null,
        onEditName: isOwner ? () => _showEditField('shopName', l10n.shop, shopName, shopId) : null,
        statusWidget: isOwner ? DropdownButtonHideUnderline(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: statusColor.withValues(alpha: 0.5))
            ),
            child: DropdownButton<String>(
              value: ['OPEN', 'CLOSED', 'AUTO'].contains(status) ? status : (['ACTIVE', 'INACTIVE'].contains(status) ? status : 'OPEN'),
              icon: Icon(Icons.arrow_drop_down, color: statusColor, size: 18),
              style: TextStyle(color: statusColor, fontSize: 10, fontWeight: FontWeight.bold),
              dropdownColor: theme.colorScheme.surface,
              items: <String>['OPEN', 'CLOSED', 'AUTO', 'TOGGLE_THEME']
                .map<DropdownMenuItem<String>>((String value) {
                  String label = value;
                  IconData icon = Icons.circle;
                  if (value == 'OPEN') { label = l10n.open; icon = Icons.check_circle_outline; }
                  else if (value == 'CLOSED') { label = l10n.closed; icon = Icons.do_not_disturb_on_outlined; }
                  else if (value == 'AUTO') { label = l10n.autoMode; icon = Icons.schedule; }
                  else if (value == 'TOGGLE_THEME') { label = l10n.toggleTheme; icon = theme.brightness == Brightness.dark ? Icons.light_mode : Icons.dark_mode; }

                  return DropdownMenuItem<String>(
                    value: value,
                    child: Row(
                      children: [
                        Icon(icon, size: 14, color: statusColor),
                        const SizedBox(width: 8),
                        Text(label),
                      ],
                    ),
                  );
                }).toList(),
              onChanged: (String? newValue) {
                if (!ModularLogic.validateShopOwnership(context, ref)) return;
                
                if (newValue == 'TOGGLE_THEME') {
                   ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.settings)));
                } else if (newValue != null && shopId.isNotEmpty) {
                  ref.read(shopManagementControllerProvider.notifier).updateShopStatus(shopId, newValue);
                }
              },
            ),
          ),
        ) : Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(color: statusColor.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(20), border: Border.all(color: statusColor.withValues(alpha: 0.5))),
          child: Row(mainAxisSize: MainAxisSize.min, children: [Container(width: 8, height: 8, decoration: BoxDecoration(shape: BoxShape.circle, color: statusColor)), const SizedBox(width: 6), Text(statusText, style: TextStyle(color: statusColor, fontSize: 10, fontWeight: FontWeight.bold))]),
        ),
        actionWidget: isOwner ? null : Row(
          children: [
            if (shopId.isNotEmpty) Expanded(child: FollowButton(shopId: shopId, userId: currentUserId)),
            const SizedBox(width: 12),
            Expanded(child: OutlinedButton(onPressed: () async {
              if (_isNavigating) return;

              if (shopId.isEmpty || shopId == 'null') return;

              setState(() => _isNavigating = true);

              try {
                await ref.read(chatNavigationProvider).navigateToChat(
                  context: context,
                  shopId: shopId,
                  sellerUserId: shopkeeperId,
                  displayName: shopName,
                  displayImage: data['logoUrl'] ?? data['imageUrl'],
                  prefilledItem: data,
                );
              } finally {
                if (mounted) {
                  setState(() => _isNavigating = false);
                }
              }
            }, style: OutlinedButton.styleFrom(shape: const StadiumBorder(), side: BorderSide(color: theme.colorScheme.onSurface.withValues(alpha: 0.3))), child: Text(l10n.chat, style: TextStyle(color: theme.colorScheme.onSurface)))),
            if (shopId.isNotEmpty) ...[
              const SizedBox(width: 8),
              IconButton(
                icon: Icon(Icons.flag_outlined, color: theme.colorScheme.onSurface.withValues(alpha: 0.6)),
                onPressed: () => ReportBottomSheet.show(context, ReportTargetType.SHOP, shopId),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildShortsTab(Map<String, dynamic> data) {
    final l10n = AppLocalizations.of(context)!;
    final isOwner = widget.shopId == null;
    final shorts = data['shorts'] as List? ?? [];

    if (shorts.isEmpty && !isOwner) {
      return Center(child: Text(l10n.noDataFound));
    }

    if (shorts.isEmpty && isOwner) {
      return Center(child: GrowthHookWidget(
        text: l10n.promoteWithReels, 
        buttonLabel: l10n.addReel, 
        youtubeUrl: 'https://youtube.com/@whoami-amarjeet?si=pPjKqsA_V9j0n2sD',
        onButtonPressed: () => context.push('${AppRoutes.account}/${AppRoutes.addReel}'),
      ));
    }

    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, 
        childAspectRatio: 0.7, 
        crossAxisSpacing: 12, 
        mainAxisSpacing: 12
      ),
      itemCount: isOwner ? shorts.length + 1 : shorts.length,
      itemBuilder: (context, index) {
        if (isOwner && index == 0) return DiscoveryAddCard(label: l10n.addReel, onTap: () => context.push('${AppRoutes.account}/${AppRoutes.addReel}'));
        final item = Map<String, dynamic>.from(shorts[isOwner ? index - 1 : index] as Map);
        final id = (item['id'] ?? item['reelId']).toString();
        return DiscoveryReelCard(
          reel: item,
          isOwner: isOwner,
          onEdit: () => _onEdit('REEL', item),
          onDelete: () => _onDelete('REEL', id),
          onToggleVisibility: () => _onToggleVisibility('REEL', id, item['visibility']?.toString() ?? 'PUBLIC'),
        );
      },
    );
  }

  Widget _buildProductsTab(Map<String, dynamic> data) {
    final l10n = AppLocalizations.of(context)!;
    final isOwner = widget.shopId == null;
    final products = data['products'] as List? ?? [];

    if (products.isEmpty && !isOwner) {
      return Center(child: Text(l10n.noDataFound));
    }

    if (products.isEmpty && isOwner) {
      return Center(child: GrowthHookWidget(
        text: l10n.addFirstProductHook, 
        buttonLabel: l10n.addProduct, 
        youtubeUrl: 'https://youtube.com/@whoami-amarjeet?si=pPjKqsA_V9j0n2sD',
        onButtonPressed: () => context.push('${AppRoutes.account}/${AppRoutes.addProduct}'),
      ));
    }

    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, 
        childAspectRatio: 0.7, 
        crossAxisSpacing: 12, 
        mainAxisSpacing: 12
      ),
      itemCount: isOwner ? products.length + 1 : products.length,
      itemBuilder: (context, index) {
        if (isOwner && index == 0) return DiscoveryAddCard(label: l10n.addProduct, onTap: () => context.push('${AppRoutes.account}/${AppRoutes.addProduct}'));
        final item = Map<String, dynamic>.from(products[isOwner ? index - 1 : index] as Map);
        final id = (item['id'] ?? item['productId']).toString();
        return DiscoveryProductCard(
          product: item,
          isOwner: isOwner,
          onEdit: () => _onEdit('PRODUCT', item),
          onDelete: () => _onDelete('PRODUCT', id),
          onToggleVisibility: () => _onToggleVisibility('PRODUCT', id, item['visibility']?.toString() ?? 'PUBLIC'),
        );
      },
    );
  }

  Widget _buildServicesTab(Map<String, dynamic> data) {
    final l10n = AppLocalizations.of(context)!;
    final isOwner = widget.shopId == null;
    final services = data['services'] as List? ?? [];

    if (services.isEmpty && !isOwner) {
      return Center(child: Text(l10n.noDataFound));
    }

    if (services.isEmpty && isOwner) {
      return Center(child: GrowthHookWidget(
        text: l10n.addFirstServiceHook, 
        buttonLabel: l10n.addService, 
        youtubeUrl: 'https://youtube.com/@whoami-amarjeet?si=pPjKqsA_V9j0n2sD',
        onButtonPressed: () => context.push('${AppRoutes.account}/${AppRoutes.addService}'),
      ));
    }

    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, 
        childAspectRatio: 0.7, 
        crossAxisSpacing: 12, 
        mainAxisSpacing: 12
      ),
      itemCount: isOwner ? services.length + 1 : services.length,
      itemBuilder: (context, index) {
        if (isOwner && index == 0) return DiscoveryAddCard(label: l10n.addService, onTap: () => context.push('${AppRoutes.account}/${AppRoutes.addService}'));
        final item = Map<String, dynamic>.from(services[isOwner ? index - 1 : index] as Map);
        final id = (item['id'] ?? item['serviceId']).toString();
        return DiscoveryServiceCard(
          service: item,
          isOwner: isOwner,
          onEdit: () => _onEdit('SERVICE', item),
          onDelete: () => _onDelete('SERVICE', id),
          onToggleVisibility: () => _onToggleVisibility('SERVICE', id, item['visibility']?.toString() ?? 'PUBLIC'),
        );
      },
    );
  }

  Widget _buildReviewsTab(Map<String, dynamic> data) {
    final l10n = AppLocalizations.of(context)!;
    final shopId = (data['shopId'] ?? data['id'] ?? '').toString();
    if (shopId.isEmpty) return Center(child: Text(l10n.noDataFound));
    
    final reviewsAsync = ref.watch(shopReviewsProvider(shopId));

    return reviewsAsync.when(
      data: (reviews) {
        if (reviews.isEmpty) return Center(child: Text(l10n.noReviewsYet));
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: reviews.length,
          itemBuilder: (context, index) {
            final review = reviews[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                title: Row(
                  children: [
                    ...List.generate(5, (i) => Icon(
                      i < (review['rating'] ?? 0) ? Icons.star : Icons.star_border,
                      size: 16,
                      color: Colors.amber,
                    )),
                  ],
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    Text(review['comment'] ?? ''),
                    const SizedBox(height: 4),
                    Text(review['userEmail'] ?? l10n.anonymous, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
              ),
            );
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(child: Text(err.toString())),
    );
  }
}
