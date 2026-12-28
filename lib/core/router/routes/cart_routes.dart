import 'package:go_router/go_router.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/cart/presentation/pages/cart_page.dart';

final List<RouteBase> cartRoutes = [
  GoRoute(
    path: AppRoutes.cart,
    name: 'cart',
    builder: (context, state) => const CartPage(),
  ),
];
