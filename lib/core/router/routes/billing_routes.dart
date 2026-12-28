import 'package:go_router/go_router.dart';
import 'package:locato/core/router/route_names.dart';

final List<RouteBase> billingRoutes = [
  GoRoute(
    path: '/billing',
    name: 'billing-redirect',
    redirect: (context, state) => AppRoutes.orders,
  ),
];
