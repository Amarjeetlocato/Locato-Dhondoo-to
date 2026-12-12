import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'discovery_components.dart';
import 'package:locato/core/utils/auto_semantics.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/cart/presentation/controllers/cart_provider.dart';
import 'package:locato/features/notifications/presentation/providers/notifications_provider.dart';
import '../../../notifications/domain/entities/notification_type.dart';
import '../../../notifications/presentation/screens/notification_screen.dart';
import 'package:locato/features/social/domain/entities/review.dart';
import 'package:locato/features/social/presentation/widgets/review_components.dart';

import 'package:locato/core/l10n/l10n_extension.dart';

class DetailAppBar extends ConsumerWidget implements PreferredSizeWidget {
  final NotificationType notificationType;
  final String? title;

  const DetailAppBar({
    super.key, 
    required this.notificationType,
    this.title,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartItems = ref.watch(cartControllerProvider).value ?? [];
    final cartCount = cartItems.fold<int>(0, (sum, item) => sum + item.quantity);

    final unreadCountAsync = ref.watch(unreadCountProvider);
    final notificationCount = unreadCountAsync.value ?? 0;

    return AppBar(
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back), 
        onPressed: () {
          if (Navigator.of(context).canPop()) {
            context.pop();
          }
        }
      ),
      title: title != null && title!.isNotEmpty 
          ? Text(title!, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black))
          : null,
      actions: [
        AutoSemantics(
          label: 'cart_button',
          isButton: true,
          child: IconButton(
            onPressed: () => context.push('/cart'),
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.shopping_cart_outlined, size: 22),
                if (cartCount > 0)
                  Positioned(
                    right: -5,
                    top: -5,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(minWidth: 14, minHeight: 14),
                      child: Text(
                        cartCount > 99 ? '99+' : '$cartCount',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        AutoSemantics(
          label: 'notifications_button',
          isButton: true,
          child: IconButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => NotificationScreen(initialType: notificationType))),
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.notifications_none_outlined, size: 22),
                if (notificationCount > 0)
                  Positioned(
                    right: -5,
                    top: -5,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      constraints: const BoxConstraints(minWidth: 14, minHeight: 14),
                      child: Text(
                        notificationCount > 99 ? '99+' : '$notificationCount',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class DetailDescription extends StatelessWidget {
  final String? description;
  final bool isYouTubeStyle;
  const DetailDescription({super.key, this.description, this.isYouTubeStyle = false});
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final content = Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: isYouTubeStyle ? BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(12)) : null,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(l10n.description, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        Text(description ?? l10n.noDescription, style: const TextStyle(fontSize: 14, height: 1.5, color: Colors.black87)),
      ]),
    );
    return isYouTubeStyle ? Padding(padding: const EdgeInsets.only(top: 12), child: content) : Padding(padding: const EdgeInsets.all(16.0), child: content);
  }
}

class DetailReviewsSection extends StatelessWidget {
  final String targetId;
  final ReviewTargetType targetType;
  final bool isYouTubeStyle;
  
  const DetailReviewsSection({
    super.key, 
    required this.targetId, 
    required this.targetType,
    this.isYouTubeStyle = false
  });

  @override
  Widget build(BuildContext context) {
    return ReviewListSection(
      targetType: targetType,
      targetId: targetId,
      isYouTubeStyle: isYouTubeStyle,
    );
  }
}

class DetailRecommendationStrip extends ConsumerStatefulWidget {
  final String currentId;
  const DetailRecommendationStrip({super.key, required this.currentId});
  @override
  ConsumerState<DetailRecommendationStrip> createState() => _DetailRecommendationStripState();
}

class _DetailRecommendationStripState extends ConsumerState<DetailRecommendationStrip> {
  String _selected = 'all';
  @override
  Widget build(BuildContext context) {
    final pAsync = ref.watch(nearbyProductsControllerProvider);
    final sAsync = ref.watch(nearbyServicesControllerProvider);
    final rAsync = ref.watch(nearbyReelsControllerProvider);
    final List<Widget> cards = [];
    if (_selected == 'all' || _selected == 'products') pAsync.whenData((l) => cards.addAll(l.where((p) => (p['id'] ?? p['productId'] ?? '').toString() != widget.currentId).take(3).map((p) => DiscoveryProductCard(product: p))));
    if (_selected == 'all' || _selected == 'services') sAsync.whenData((l) => cards.addAll(l.where((s) => (s['id'] ?? s['serviceId'] ?? '').toString() != widget.currentId).take(2).map((s) => DiscoveryServiceCard(service: s))));
    if (_selected == 'all' || _selected == 'reels') rAsync.whenData((l) => cards.addAll(l.take(3).map((r) => DiscoveryReelCard(reel: r))));
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      ModularCategoryBar(categories: const ['all', 'products', 'services', 'reels'], selectedCategory: _selected, onCategorySelected: (cat) => setState(() => _selected = cat), height: 50, borderRadius: 20, fontSize: 13, padding: const EdgeInsets.symmetric(horizontal: 16)),
      const SizedBox(height: 16),
      if (cards.isNotEmpty) 
        SizedBox(
          height: 200, 
          child: ListView.builder(
            scrollDirection: Axis.horizontal, 
            padding: const EdgeInsets.symmetric(horizontal: 16), 
            itemCount: cards.length, 
            itemBuilder: (c, i) => Padding(
              padding: const EdgeInsets.only(right: 12), 
              child: SizedBox(width: 120, child: cards[i]),
            ),
          ),
        ),
    ]);
  }
}
