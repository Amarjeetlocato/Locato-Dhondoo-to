import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/cart/presentation/controllers/cart_provider.dart';

class ShoppingCartWidget extends ConsumerWidget {
  const ShoppingCartWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final cartItems = ref.watch(cartControllerProvider).value ?? [];
    final count = cartItems.fold<int>(0, (sum, i) => sum + i.quantity);

    return Badge(
      isLabelVisible: count > 0,
      label: Text('$count',
          style: const TextStyle(fontSize: 10, color: Colors.white)),
      backgroundColor: theme.colorScheme.primary,
      child: IconButton(
        tooltip: 'Cart',
        icon: Icon(Icons.shopping_cart_outlined,
            color: theme.colorScheme.onSurface, size: 24),
        onPressed: () => context.push(AppRoutes.cart),
      ),
    );
  }
}
