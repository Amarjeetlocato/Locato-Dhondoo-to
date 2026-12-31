import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../controllers/shop_role_controller.dart';
import 'package:locato/core/router/route_names.dart';

class RoleSelectionOverlay extends ConsumerStatefulWidget {
  final Widget child;
  const RoleSelectionOverlay({super.key, required this.child});

  @override
  ConsumerState<RoleSelectionOverlay> createState() =>
      _RoleSelectionOverlayState();
}

class _RoleSelectionOverlayState extends ConsumerState<RoleSelectionOverlay> {
  bool _hasSelected = false;

  @override
  Widget build(BuildContext context) {
    if (_hasSelected) return widget.child;

    return Stack(
      children: [
        widget.child,
        Container(
          color: Colors.black.withValues(alpha: 0.85),
          child: Center(
            child: Container(
              padding: const EdgeInsets.all(24),
              margin: const EdgeInsets.symmetric(horizontal: 40),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Welcome to Locato!',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'How would you like to continue today?',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 24),
                  _buildOption(
                    title: 'Option 1: Customer',
                    subtitle: 'Browse local shops and order',
                    icon: Icons.shopping_bag_outlined,
                    color: Colors.blue,
                    onTap: () {
                      ref
                          .read(shopRoleControllerProvider.notifier)
                          .setRole(ShopRole.customer);
                      setState(() => _hasSelected = true);
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildOption(
                    title: 'Option 2: Shopkeeper',
                    subtitle: 'Manage orders and inventory',
                    icon: Icons.storefront_outlined,
                    color: Colors.green,
                    onTap: () {
                      ref
                          .read(shopRoleControllerProvider.notifier)
                          .setRole(ShopRole.shopkeeper);
                      setState(() => _hasSelected = true);
                      context.go(AppRoutes.account);
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOption({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(subtitle,
                      style: const TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
