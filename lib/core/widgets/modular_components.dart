import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:video_player/video_player.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/l10n/app_localizations.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/error/error_translator.dart';
import 'package:locato/features/cart/presentation/controllers/cart_provider.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/shopping_list/presentation/widgets/list_scanner_bottom_sheet.dart';
import 'package:locato/core/config/environment_config.dart';

class ModularActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool showLabel;
  final double iconSize;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final bool isStadium;

  const ModularActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.showLabel = true,
    this.iconSize = 20,
    this.backgroundColor,
    this.foregroundColor,
    this.isStadium = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: backgroundColor ?? (isDark ? Colors.grey[900] : Colors.grey[100]),
        borderRadius: BorderRadius.circular(isStadium ? 20 : 8),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(isStadium ? 20 : 8),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: showLabel ? 16 : 10, 
            vertical: 10
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: iconSize, color: foregroundColor ?? theme.colorScheme.onSurface),
              if (showLabel) ...[
                const SizedBox(width: 8),
                Text(
                  label, 
                  style: TextStyle(
                    fontWeight: FontWeight.bold, 
                    fontSize: 13, 
                    color: foregroundColor ?? theme.colorScheme.onSurface
                  )
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class ModularTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;
  final IconData? prefixIcon;
  final bool isUnderline;
  final ValueChanged<String>? onChanged;
  final bool isDense;

  const ModularTextField({
    super.key,
    this.controller,
    required this.hintText,
    this.prefixIcon,
    this.isUnderline = false,
    this.onChanged,
    this.isDense = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      style: const TextStyle(fontSize: 14),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: Colors.grey),
        prefixIcon: prefixIcon != null ? Icon(prefixIcon, size: 20, color: Colors.grey) : null,
        border: isUnderline 
            ? const UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey))
            : OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey[300]!)),
        focusedBorder: isUnderline
            ? const UnderlineInputBorder(borderSide: BorderSide(color: Colors.black, width: 2))
            : OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Colors.black, width: 1.5)),
        isDense: isDense,
        filled: !isUnderline,
        fillColor: !isUnderline ? Colors.grey[100] : null,
        contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      ),
    );
  }
}

class ModularSearchBar extends StatelessWidget {
  final ValueChanged<String>? onChanged;
  final String hintText;
  final TextEditingController? controller;
  final Color? backgroundColor;
  final Color? textColor;
  final ValueChanged<String>? onSubmitted;
  
  const ModularSearchBar({
    super.key, 
    this.onChanged, 
    this.hintText = '', 
    this.controller,
    this.backgroundColor,
    this.textColor,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: backgroundColor ?? (isDark ? Colors.grey[900] : Colors.grey[100]), 
        borderRadius: BorderRadius.circular(20), 
        border: backgroundColor == null ? Border.all(color: isDark ? Colors.grey[800]! : Colors.grey[300]!) : null
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        onSubmitted: onSubmitted,
        style: TextStyle(color: textColor ?? theme.colorScheme.onSurface, fontSize: 14),
        decoration: InputDecoration(
          hintText: hintText, 
          hintStyle: TextStyle(color: (textColor ?? Colors.grey).withOpacity(0.7), fontSize: 14),
          prefixIcon: Icon(Icons.search, color: textColor ?? Colors.grey, size: 20), 
          border: InputBorder.none, 
          contentPadding: const EdgeInsets.symmetric(vertical: 10)
        ),
      ),
    );
  }
}

class ModularCategoryBar extends StatelessWidget {
  final List<String> categories;
  final String selectedCategory;
  final Function(String) onCategorySelected;
  final double height;
  final double borderRadius;
  final double fontSize;
  final EdgeInsets padding;

  const ModularCategoryBar({
    super.key, 
    this.categories = const ['all', 'shops', 'products', 'reels', 'services'],
    required this.selectedCategory, 
    required this.onCategorySelected,
    this.height = 50,
    this.borderRadius = 4,
    this.fontSize = 12,
    this.padding = const EdgeInsets.symmetric(horizontal: 12),
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      height: height,
      color: theme.colorScheme.surface,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: padding,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final cat = categories[index];
          final isSelected = selectedCategory.toLowerCase() == cat.toLowerCase();
          return Padding(
            padding: const EdgeInsets.only(right: 8, top: 10, bottom: 10),
            child: InkWell(
              onTap: () => onCategorySelected(cat),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: isSelected ? theme.colorScheme.onSurface : Colors.transparent, 
                  borderRadius: BorderRadius.circular(borderRadius), 
                  border: Border.all(color: isSelected ? theme.colorScheme.onSurface : (isDark ? Colors.grey[800]! : Colors.grey[300]!))
                ),
                alignment: Alignment.center,
                child: Text(
                  _getCategoryLabel(context, cat).toUpperCase(), 
                  style: TextStyle(
                    color: isSelected ? theme.colorScheme.surface : theme.colorScheme.onSurface,
                    fontWeight: FontWeight.bold, 
                    fontSize: fontSize
                  )
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  String _getCategoryLabel(BuildContext context, String category) {
    final l10n = context.l10n;
    final normalized = category.toLowerCase().trim().replaceAll(' ', '_');
    switch (normalized) {
      case 'all': return l10n.all;
      case 'shops': case 'shop': return l10n.shops;
      case 'products': case 'product': return l10n.products;
      case 'reels': case 'reel': return l10n.reels;
      case 'services': case 'service': return l10n.services;
      case 'business': return l10n.business;
      case 'electronics': return l10n.electronics;
      case 'groceries': return l10n.groceries;
      case 'vegetables': return l10n.vegetables;
      case 'fruits': return l10n.fruits;
      case 'dairy': return l10n.dairy;
      case 'bakery': return l10n.bakery;
      case 'medicines': return l10n.medicines;
      case 'fashion': return l10n.fashion;
      case 'home_appliances': case 'homeappliances': return l10n.homeAppliances;
      case 'repairs': return l10n.repairs;
      case 'books': return l10n.books;
      case 'toys': return l10n.toys;
      case 'stationery': return l10n.stationery;
      case 'hardware': return l10n.hardware;
      case 'electricals': return l10n.electricals;
      case 'pet_supplies': return l10n.petSupplies;
      case 'sports': return l10n.sports;
      case 'beauty': return l10n.beauty;
      case 'health': return l10n.health;
      case 'jewelry': return l10n.jewelry;
      case 'automotive': return l10n.automotive;
      case 'furniture': return l10n.furniture;
      case 'mobile_phones': case 'mobilephones': return l10n.mobilePhones;
      case 'laptops': return l10n.laptops;
      default:
        return category[0].toUpperCase() + category.substring(1).toLowerCase();
    }
  }
}

class ModelTypeTranslator {
  static String translate(BuildContext context, String type) {
    final l10n = context.l10n;
    switch (type.toUpperCase()) {
      case 'PRODUCT': return l10n.product;
      case 'SERVICE': return l10n.service;
      case 'REEL': return l10n.notificationReel;
      case 'SHOP': return l10n.shop;
      default: 
        if (type.isEmpty) return l10n.unknown;
        return type[0].toUpperCase() + type.substring(1).toLowerCase();
    }
  }
}

class StatusTranslator {
  static String translate(BuildContext context, String status) {
    final l10n = context.l10n;
    switch (status.toUpperCase()) {
      case 'OPEN': return l10n.open;
      case 'CLOSED': return l10n.closed;
      case 'AUTO': return l10n.autoMode;
      case 'SUSPENDED': return l10n.suspended;
      case 'UNDER_REVIEW': return l10n.underReview;
      case 'TEMPORARILY_CLOSED': return l10n.offline;
      case 'ACTIVE': return l10n.active;
      case 'INACTIVE': return l10n.inactive;
      case 'PENDING': return l10n.pending;
      case 'APPROVED': return l10n.approved;
      case 'REJECTED': return l10n.rejected;
      default: 
        if (status.isEmpty) return l10n.unknown;
        return status[0].toUpperCase() + status.substring(1).toLowerCase();
    }
  }
}

class UnitTranslator {
  static String translate(BuildContext context, String unit) {
    final l10n = context.l10n;
    switch (unit.toLowerCase().trim()) {
      case 'kg': return l10n.unitKg;
      case 'gm': case 'g': return l10n.unitGm;
      case 'ml': return l10n.unitMl;
      case 'ltr': case 'l': return l10n.unitLtr;
      case 'pcs': return l10n.unitPcs;
      case 'pkt': case 'packet': return l10n.unitPkt;
      default: return unit;
    }
  }
}

class GrowthHookWidget extends StatelessWidget {
  final String text;
  final String buttonLabel;
  final VoidCallback onButtonPressed;
  final String? youtubeUrl;

  const GrowthHookWidget({
    super.key,
    required this.text,
    required this.buttonLabel,
    required this.onButtonPressed,
    this.youtubeUrl,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;

    return Container(
      padding: const EdgeInsets.all(24),
      margin: const EdgeInsets.all(16),
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.onSurface.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.auto_graph, size: 48, color: theme.colorScheme.primary),
          const SizedBox(height: 16),
          Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (youtubeUrl != null) ...[
                Column(
                  children: [
                    IconButton(
                      onPressed: () async {
                        final url = Uri.parse(youtubeUrl!);
                        if (await canLaunchUrl(url)) {
                          await launchUrl(url);
                        }
                      },
                      icon: const Icon(Icons.play_circle_fill, color: Colors.red, size: 36),
                      tooltip: l10n.watchGuide,
                    ),
                    Text(l10n.watchGuide, style: const TextStyle(fontSize: 10, color: Colors.grey)),
                  ],
                ),
                const SizedBox(width: 24),
              ],
              ElevatedButton(
                onPressed: onButtonPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: theme.colorScheme.onPrimary,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
                child: Text(buttonLabel, style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ModularSearchHeader extends ConsumerWidget {
  const ModularSearchHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final user = ref.watch(authControllerProvider).value;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      color: theme.colorScheme.surface,
      child: Row(
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: const DecorationImage(
                    image: AssetImage('assets/images/default_logo.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Dhondoo To',
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 18,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  Text(
                    'by whoami',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: theme.colorScheme.onSurface.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const Spacer(),
          _ListScannerIconButton(),
          const SizedBox(width: 8),
          _NearbyIconWithLocationMenu(),
          _icon(context, Icons.shopping_bag_outlined, context.l10n.shoppingCart, () => context.push('/cart'), theme),
          _icon(context, Icons.notifications_none, context.l10n.notifications, () => context.push('/notifications'), theme),
          GestureDetector(
            onTap: () => context.push('/account'),
            child: Container(
              margin: const EdgeInsets.only(left: 4),
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.grey[300]!),
                image: user?.imageUrl != null ? DecorationImage(image: NetworkImage(user!.imageUrl!), fit: BoxFit.cover) : const DecorationImage(image: AssetImage('assets/images/default_logo.png'), fit: BoxFit.cover),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _icon(BuildContext context, IconData i, String l, VoidCallback o, ThemeData theme) => 
    InkWell(
      onTap: o, 
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4), 
        child: Column(
          children: [
            Icon(i, size: 22, color: theme.colorScheme.onSurface),
            const SizedBox(height: 2),
            Text(
              l, 
              style: const TextStyle(fontSize: 8, color: Colors.grey),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
}

class _ListScannerIconButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: () => ListScannerBottomSheet.show(context),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Column(
          children: [
            Icon(Icons.qr_code_scanner, size: 22, color: theme.colorScheme.onSurface),
            Text(context.l10n.scanner, style: const TextStyle(fontSize: 8, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}

class _NearbyIconWithLocationMenu extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return PopupMenuButton<String>(
      tooltip: context.l10n.nearbyLocation,
      color: theme.colorScheme.surface,
      surfaceTintColor: Colors.transparent,
      onSelected: (value) async {
        if (value == 'refresh') {
          _refreshAll(context, ref);
        } else if (value == 'update_location') {
          final error = await ref.read(shopManagementControllerProvider.notifier).updateCustomerLocation();
          if (context.mounted) {
            if (error != null) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(ErrorTranslator.translate(context, error))));
            } else {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.locationUpdated)));
              _refreshAll(context, ref);
            }
          }
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: 'refresh',
          child: Row(
            children: [
              const Icon(Icons.refresh, size: 20, color: Colors.blue),
              const SizedBox(width: 10),
              Text(context.l10n.refreshFeed),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'update_location',
          child: Row(
            children: [
              const Icon(Icons.my_location, size: 20, color: Colors.green),
              const SizedBox(width: 10),
              Text(context.l10n.updateGpsLocation),
            ],
          ),
        ),
      ],
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Column(
          children: [
            Icon(Icons.my_location, size: 22, color: theme.colorScheme.onSurface),
            Text(context.l10n.nearby, style: const TextStyle(fontSize: 8, color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Future<void> _refreshAll(BuildContext context, WidgetRef ref) async {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)),
            const SizedBox(width: 15),
            Text(context.l10n.refreshingFeed),
          ],
        ),
        duration: const Duration(seconds: 1),
      ),
    );
    
    try {
      // Use explicit refresh methods to ensure network calls are made
      await Future.wait([
        ref.read(shopControllerProvider.notifier).refresh(),
        ref.read(nearbyProductsControllerProvider.notifier).refresh(),
        ref.read(nearbyServicesControllerProvider.notifier).refresh(),
        ref.read(nearbyReelsControllerProvider.notifier).refresh(),
      ]);
      
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.feedUpdated), duration: const Duration(seconds: 1)),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.updateFailed(e.toString())), backgroundColor: Colors.red),
        );
      }
    }
  }
}

class ModularImageSlider extends StatefulWidget {
  final List<String> images;
  final double aspectRatio;
  const ModularImageSlider({super.key, required this.images, this.aspectRatio = 1});

  @override
  State<ModularImageSlider> createState() => _ModularImageSliderState();
}

class _ModularImageSliderState extends State<ModularImageSlider> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    if (widget.images.isEmpty) return const SizedBox.shrink();
    
    return AspectRatio(
      aspectRatio: widget.aspectRatio,
      child: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: widget.images.length,
            onPageChanged: (i) => setState(() => _currentIndex = i),
            itemBuilder: (context, index) => Image.network(widget.images[index], fit: BoxFit.cover),
          ),
          if (widget.images.length > 1)
            Positioned(
              bottom: 8,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  widget.images.length,
                  (index) => Container(
                    width: 6,
                    height: 6,
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _currentIndex == index ? Colors.white : Colors.white.withOpacity(0.5),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class ModularVideoPreview extends StatefulWidget {
  final String videoUrl;
  final String? thumbnailUrl;
  const ModularVideoPreview({super.key, required this.videoUrl, this.thumbnailUrl});

  @override
  State<ModularVideoPreview> createState() => _ModularVideoPreviewState();
}

class _ModularVideoPreviewState extends State<ModularVideoPreview> {
  VideoPlayerController? _controller;
  bool _isInitialized = false;

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void _initializeController() {
    if (_controller != null) return;
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))
      ..initialize().then((_) {
        if (mounted) {
          setState(() => _isInitialized = true);
          _controller?.setLooping(true);
          _controller?.setVolume(0); // Mute previews
          _controller?.play();
        }
      });
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key(widget.videoUrl),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0.5) {
          if (!_isInitialized) {
            _initializeController();
          } else {
            _controller?.play();
          }
        } else {
          _controller?.pause();
        }
      },
      child: AspectRatio(
        aspectRatio: 1,
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (widget.thumbnailUrl != null && !_isInitialized)
              Image.network(widget.thumbnailUrl!, fit: BoxFit.cover, width: double.infinity, height: double.infinity),
            if (_isInitialized)
              VideoPlayer(_controller!)
            else
              const Center(child: CircularProgressIndicator(strokeWidth: 2)),
          ],
        ),
      ),
    );
  }
}

class ModularLogic {
  /// Modular Custom SnackBar with message, optional YouTube Guide button, optional Action, and Close/Cut button.
  static void showCustomSnackBar({
    required BuildContext context,
    required String message,
    IconData icon = Icons.info_outline,
    Color iconColor = Colors.white,
    String? youtubeUrl,
    String? actionLabel,
    VoidCallback? onActionPressed,
    Duration duration = const Duration(seconds: 5),
  }) {
    // Hide any current snackbar first
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: duration,
        behavior: SnackBarBehavior.floating,
        content: Row(
          children: [
            Icon(icon, color: iconColor, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(fontSize: 13),
              ),
            ),
            if (youtubeUrl != null && youtubeUrl.isNotEmpty) ...[
              PageGuideIconButton(
                youtubeUrl: youtubeUrl,
                iconSize: 26.0,
              ),
            ],
            if (actionLabel != null && onActionPressed != null) ...[
              TextButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).hideCurrentSnackBar();
                  onActionPressed();
                },
                child: Text(
                  actionLabel.toUpperCase(),
                  style: const TextStyle(
                    color: Colors.amber,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
            const SizedBox(width: 4),
            IconButton(
              icon: const Icon(Icons.close, color: Colors.white70, size: 18),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              tooltip: 'Close',
              onPressed: () {
                ScaffoldMessenger.of(context).hideCurrentSnackBar();
              },
            ),
          ],
        ),
      ),
    );
  }

  /// Validates shop ownership and displays a modular SnackBar if shop is missing.
  static bool validateShopOwnership(BuildContext context, WidgetRef ref, {String? guideUrl}) {
    final dashboard = ref.read(shopkeeperDashboardControllerProvider).value;
    final hasShop = dashboard != null && dashboard['shopId'] != null;

    if (!hasShop) {
      final l10n = context.l10n;
      final url = guideUrl ?? EnvironmentConfig.youtubeCreateShopGuide;
      
      showCustomSnackBar(
        context: context,
        message: l10n.createShopFirst,
        icon: Icons.error_outline,
        iconColor: Colors.orangeAccent,
        youtubeUrl: url,
        actionLabel: l10n.createShop,
        onActionPressed: () => GoRouter.of(context).push('/account/create-shop'),
      );
      return false;
    }
    return true;
  }

  static void addToCart({
    required BuildContext context,
    required WidgetRef ref,
    required String productId,
    required String shopId,
    required String name,
    required String imageUrl,
    required double price,
  }) {
    ref.read(cartControllerProvider.notifier).addItem(
      productId: productId,
      shopId: shopId,
      productName: name,
      imageUrl: imageUrl,
      price: price,
    );
    showCustomSnackBar(
      context: context,
      message: context.l10n.addedToCart(name),
      icon: Icons.check_circle_outline,
      iconColor: Colors.greenAccent,
      duration: const Duration(seconds: 2),
    );
  }

  static void share({required BuildContext context, required String title, required String price}) {
    final l10n = AppLocalizations.of(context)!;
    Share.share(l10n.shareProductText(title, price));
  }
}

class PageGuideIconButton extends StatelessWidget {
  final String youtubeUrl;
  final double iconSize;

  const PageGuideIconButton({
    super.key,
    required this.youtubeUrl,
    this.iconSize = 28.0,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return IconButton(
      icon: Icon(Icons.play_circle_fill, color: Colors.red, size: iconSize),
      tooltip: l10n.watchGuide,
      onPressed: () async {
        final uri = Uri.parse(youtubeUrl);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        }
      },
    );
  }
}
