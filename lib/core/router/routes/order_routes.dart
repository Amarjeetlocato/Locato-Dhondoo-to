import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/router/app_router.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/orders/presentation/pages/orders_page.dart';
import 'package:locato/features/receipt/create_receipt_page.dart';

final List<RouteBase> orderRoutes = [
  GoRoute(
    path: AppRoutes.orders,
    name: 'orders',
    builder: (context, state) {
      final tab = state.uri.queryParameters['tab']?.toLowerCase();
      return OrdersPage(
        key: ValueKey('orders_${tab ?? ''}'),
        initialTabIndex: tab == 'selling' ? 1 : 0,
      );
    },
  ),
  GoRoute(
    path: '${AppRoutes.orders}/create-receipt',
    name: 'create-receipt',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) => const CreateReceiptPage(),
  ),
  GoRoute(
    path: '/orders/:id',
    name: 'order-detail',
    builder: (context, state) {
      final tab = state.uri.queryParameters['tab']?.toLowerCase();
      final orderId = state.pathParameters['id'];
      return OrdersPage(
        key: ValueKey('orders_${tab ?? ''}_${orderId ?? ''}'),
        initialTabIndex: tab == 'selling' ? 1 : 0,
        highlightOrderId: orderId,
      );
    },
  ),
];
