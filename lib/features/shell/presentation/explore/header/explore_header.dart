import 'package:flutter/material.dart';
import 'search_bar_widget.dart';
// import 'scanner_widget.dart';
import 'feed_widget.dart';
import 'shopping_cart_widget.dart';
import 'notification_widget.dart';
import 'account_widget.dart';

class ExploreHeader extends StatelessWidget {
  const ExploreHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width >= 768;

    return Container(
      width: double.infinity,
      color: theme.scaffoldBackgroundColor,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isDesktop)
            // ==================== DESKTOP LAYOUT (Single Row) ====================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // 1. Logo & App Name
                  InkWell(
                    onTap: () {},
                    borderRadius: BorderRadius.circular(8),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          'assets/images/app_logo.png',
                          width: 28,
                          height: 28,
                          errorBuilder: (_, __, ___) => Icon(
                            Icons.storefront_rounded,
                            color: theme.colorScheme.primary,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Dhondoo To',
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 16,
                            letterSpacing: -0.3,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),

                  // 2. Location Selector
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 220),
                    child: const FeedWidget(),
                  ),

                  // 3. Search Bar (Expands in middle)
                  const SizedBox(width: 16),
                  const Expanded(
                    child: SearchBarWidget(),
                  ),
                  const SizedBox(width: 16),

                  // 4. Cart, Notification, Account Icons
                  const ShoppingCartWidget(),
                  const SizedBox(width: 8),
                  const NotificationWidget(),
                  const SizedBox(width: 8),
                  // const ScannerWidget(), // comment added: this feature is not ready.
                  const AccountWidget(),
                ],
              ),
            )
          else
            // ==================== MOBILE LAYOUT (2 Clean Rows, Zero Overflow) ====================
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Row 1: Logo + Location (Left) | Cart + Notification + Account (Right)
                  Row(
                    children: [
                      // Logo
                      Image.asset(
                        'assets/images/app_logo.png',
                        width: 24,
                        height: 24,
                        errorBuilder: (_, __, ___) => Icon(
                          Icons.storefront_rounded,
                          color: theme.colorScheme.primary,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 4),

                      // Location (Flexible so it scales down on small phones)
                      Flexible(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 160),
                          child: const FeedWidget(),
                        ),
                      ),

                      const Spacer(),

                      // Action Icons
                      const ShoppingCartWidget(),
                      const SizedBox(width: 4),
                      const NotificationWidget(),
                      const SizedBox(width: 4),
                      // const ScannerWidget(), // comment added: this feature is not ready.
                      const AccountWidget(),
                    ],
                  ),

                  const SizedBox(height: 6),

                  // Row 2: Full-Width Search Bar
                  const SearchBarWidget(),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
