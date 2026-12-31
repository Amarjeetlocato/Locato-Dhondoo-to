import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/router/app_router.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/analytics/presentation/pages/analytics_page.dart';
import 'package:locato/features/customer_profile/presentation/pages/profile_qr_page.dart';
import 'package:locato/features/forms/shop/shop_form_screen.dart';
import 'package:locato/features/shell/presentation/profile/body/manage_business/manage_business_page.dart';
import 'package:locato/features/shell/presentation/profile/body/manage_payment_methods/manage_payment_methods_page.dart';
import 'package:locato/features/shell/presentation/profile/body/manage_social_links/manage_social_links_page.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/shop/presentation/pages/create_shop_page.dart';
import 'package:locato/features/shop/presentation/pages/public_shop_screen.dart';
import 'package:locato/features/shop/presentation/pages/shop_page.dart';

final List<RouteBase> shopRoutes = [
  GoRoute(
    path: '/s/:slug',
    name: 'public-shop',
    builder: (context, state) {
      final slug = state.pathParameters['slug'] ?? '';
      return PublicShopScreen(slug: slug);
    },
  ),
  GoRoute(
    path: '/business/:slug',
    name: 'business-detail',
    pageBuilder: (context, state) {
      final slug = state.pathParameters['slug'] ?? '';
      final tab = state.uri.queryParameters['tab'];
      int index = 0;
      if (tab == 'reels' || tab == 'shorts') index = 0;
      if (tab == 'products') index = 1;
      if (tab == 'services') index = 2;
      if (tab == 'reviews') index = 3;

      return CustomTransitionPage(
        key: ValueKey('biz_${slug}_$index'),
        child: ShopPage(
            key: ValueKey('shop_${slug}_$index'),
            shopId: slug,
            initialTab: index),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      );
    },
  ),
  GoRoute(
    path: '${AppRoutes.account}/${AppRoutes.dashboard}',
    name: 'dashboard',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) => const ShopPage(),
  ),
  GoRoute(
    path: '${AppRoutes.account}/${AppRoutes.analytics}',
    name: 'analytics',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) => const AnalyticsPage(),
    redirect: (context, state) {
      final dashboard = ProviderScope.containerOf(context)
          .read(shopkeeperDashboardControllerProvider)
          .value;
      final bId =
          (dashboard?['businessId'] ?? dashboard?['shopId'] ?? dashboard?['id'])
              ?.toString()
              .trim();
      if (bId == null || bId.isEmpty || bId == 'null') {
        return AppRoutes.account;
      }
      return null;
    },
  ),
  GoRoute(
    path: '${AppRoutes.account}/${AppRoutes.createShop}',
    name: 'create-shop',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) =>
        ShopFormScreen(initialData: state.extra as Map<String, dynamic>?),
  ),
  GoRoute(
    path: '${AppRoutes.account}/${AppRoutes.formShop}',
    name: 'form-shop',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) =>
        ShopFormScreen(initialData: state.extra as Map<String, dynamic>?),
  ),
  GoRoute(
    path: '${AppRoutes.account}/${AppRoutes.profileQr}',
    name: 'profile-qr',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) {
      final data = state.extra as Map<String, dynamic>;
      return ProfileQrPage(
        name: data['name'],
        shopId: data['shopId'],
        slug: data['slug'],
        logoUrl: data['logoUrl'],
      );
    },
  ),
  GoRoute(
    path: '${AppRoutes.account}/${AppRoutes.manageBusiness}',
    name: 'manage-business',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) => const ManageBusinessPage(),
  ),
  GoRoute(
    path: '${AppRoutes.account}/${AppRoutes.managePaymentMethods}',
    name: 'manage-payment-methods',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) {
      final dashboard = ProviderScope.containerOf(context)
              .read(shopkeeperDashboardControllerProvider)
              .value ??
          {};
      final bId =
          (dashboard['businessId'] ?? dashboard['shopId'])?.toString() ?? '';
      return ManagePaymentMethodsPage(
        businessId: bId,
        initialUpiId: (dashboard['upiId'] ?? dashboard['upi'] ?? '').toString(),
        initialUpiId2:
            (dashboard['upiId2'] ?? dashboard['upi2'] ?? '').toString(),
        initialNotes:
            (dashboard['paymentNotes'] ?? dashboard['notes'] ?? '').toString(),
      );
    },
  ),
  GoRoute(
    path: '${AppRoutes.account}/${AppRoutes.manageSocialLinks}',
    name: 'manage-social-links',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) {
      final dashboard = ProviderScope.containerOf(context)
              .read(shopkeeperDashboardControllerProvider)
              .value ??
          {};
      final bId =
          (dashboard['businessId'] ?? dashboard['shopId'])?.toString() ?? '';
      return ManageSocialLinksPage(businessId: bId);
    },
  ),
  GoRoute(
    path: '${AppRoutes.shop}/:shopId',
    name: 'shop-detail',
    redirect: (context, state) {
      final shopId = state.pathParameters['shopId'];
      if (shopId == 'account') return AppRoutes.account;
      return null;
    },
    pageBuilder: (context, state) {
      final shopId = state.pathParameters['shopId'] ?? '';
      final tab = state.uri.queryParameters['tab'];
      int index = 0;
      if (tab == 'reels' || tab == 'shorts') index = 0;
      if (tab == 'products') index = 1;
      if (tab == 'services') index = 2;
      if (tab == 'reviews') index = 3;

      return CustomTransitionPage(
        key: ValueKey('shop_route_${shopId}_$index'),
        child: ShopPage(
            key: ValueKey('shop_page_${shopId}_$index'),
            shopId: shopId,
            initialTab: index),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      );
    },
  ),
];
