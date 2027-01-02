import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/core/storage/storage_service.dart';
import 'package:locato/features/splash/presentation/screens/splash_screen.dart';
import 'package:locato/l10n/app_localizations.dart';
import 'package:locato/core/router/route_names.dart';

import 'routes/auth_routes.dart';
import 'routes/billing_routes.dart';
import 'routes/cart_routes.dart';
import 'routes/chat_routes.dart';
import 'routes/developer_routes.dart';
import 'routes/notification_routes.dart';
import 'routes/order_routes.dart';
import 'routes/product_routes.dart';
import 'routes/reel_routes.dart';
import 'routes/service_routes.dart';
import 'routes/settings_and_legal_routes.dart';
import 'routes/shell_routes.dart';
import 'routes/shop_routes.dart';
import 'routes/subscription_routes.dart';
import 'routes/verification_routes.dart';

GlobalKey<NavigatorState> _activeRootNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'root');
GlobalKey<NavigatorState> get rootNavigatorKey => _activeRootNavigatorKey;

final appRouterProvider = Provider<GoRouter>((ref) {
  _activeRootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');
  final notifier = ref.read(routerNotifierProvider.notifier);

  final router = GoRouter(
    navigatorKey: _activeRootNavigatorKey,
    initialLocation: AppRoutes.splash,
    restorationScopeId: 'dhondoo_router_scope',
    refreshListenable: notifier,
    redirect: (context, state) {
      // 🔑 Token Handoff (QR Code Mobile Scan Auto-Login)
      final tokenParam = state.uri.queryParameters['token'];
      final userIdParam = state.uri.queryParameters['userId'];
      final hasTokenHandoff = tokenParam != null && tokenParam.isNotEmpty;

      if (hasTokenHandoff) {
        Future.microtask(() async {
          final storage = ref.read(storageServiceProvider);
          await storage.setToken(tokenParam);
          if (userIdParam != null && userIdParam.isNotEmpty) {
            await storage.setUserId(userIdParam);
          }
          ref.read(isLoggedInProvider.notifier).setLoggedIn(true);
          ref.invalidate(authControllerProvider);
        });
      }

      final loggedIn = ref.read(isLoggedInProvider) || hasTokenHandoff;
      final isSplash = state.matchedLocation == AppRoutes.splash;
      final isAuthPage = state.matchedLocation == AppRoutes.login ||
          state.matchedLocation == AppRoutes.register;
      final isPasswordResetPage =
          state.matchedLocation == AppRoutes.forgotPassword;

      final isPublicPage = state.matchedLocation == '/' ||
          state.matchedLocation == AppRoutes.explore ||
          state.matchedLocation == AppRoutes.reels ||
          state.matchedLocation == AppRoutes.terms ||
          state.matchedLocation == AppRoutes.privacy ||
          state.matchedLocation == '/terms-of-service' ||
          state.matchedLocation == '/privacy-policy' ||
          state.matchedLocation.startsWith('/s/') ||
          state.matchedLocation.startsWith('/shop/') ||
          state.matchedLocation.startsWith('/business/') ||
          state.matchedLocation.startsWith('/product/') ||
          state.matchedLocation.startsWith('/service/') ||
          state.matchedLocation.startsWith('/reel/') ||
          state.matchedLocation.startsWith('${AppRoutes.explore}/');

      if (isSplash) {
        return null;
      }

      if (!loggedIn && !isAuthPage && !isPasswordResetPage && !isPublicPage) {
        return AppRoutes.login;
      }

      if (loggedIn && isAuthPage) {
        return AppRoutes.explore;
      }

      return null;
    },
    errorBuilder: (context, state) {
      final l10n = AppLocalizations.of(context)!;
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              Text('${l10n.pageNotFound}: ${state.uri.path}',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => context.go(AppRoutes.explore),
                child: Text(l10n.goHome),
              ),
            ],
          ),
        ),
      );
    },
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      shellRoutes,
      ...authRoutes,
      ...shopRoutes,
      ...productRoutes,
      ...serviceRoutes,
      ...reelRoutes,
      ...chatRoutes,
      ...orderRoutes,
      ...cartRoutes,
      ...billingRoutes,
      ...subscriptionRoutes,
      ...verificationRoutes,
      ...notificationRoutes,
      ...settingsAndLegalRoutes,
      ...developerRoutes,
    ],
  );

  ref.onDispose(() {
    router.dispose();
  });

  return router;
});

final routerNotifierProvider =
    NotifierProvider<RouterNotifier, void>(RouterNotifier.new);

class RouterNotifier extends Notifier<void> implements Listenable {
  final Set<VoidCallback> _listeners = {};

  @override
  void build() {
    ref.listen(isLoggedInProvider, (previous, next) {
      if (previous != next) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          for (final listener in _listeners.toList()) {
            listener();
          }
        });
      }
    });
  }

  @override
  void addListener(VoidCallback listener) => _listeners.add(listener);

  @override
  void removeListener(VoidCallback listener) => _listeners.remove(listener);
}
