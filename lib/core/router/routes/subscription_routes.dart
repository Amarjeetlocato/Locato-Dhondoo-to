import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/router/app_router.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/billing/presentation/pages/subscription_plans_page.dart';

final List<RouteBase> subscriptionRoutes = [
  GoRoute(
    path: AppRoutes.subscriptionPlans,
    name: 'subscription-plans',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) {
      final extra = state.extra as Map<String, dynamic>? ?? {};
      return SubscriptionPlansPage(
        dashboard: extra,
      );
    },
  ),
  GoRoute(
    path: '${AppRoutes.account}/subscription-plans',
    name: 'account-subscription-plans',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) {
      final extra = state.extra as Map<String, dynamic>? ?? {};
      return SubscriptionPlansPage(
        dashboard: extra,
      );
    },
  ),
];
