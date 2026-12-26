import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:locato/features/chat/presentation/pages/chat_profile_page.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/auth/presentation/pages/login_page.dart';
import 'package:locato/features/auth/presentation/pages/register_page.dart';
import 'package:locato/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:locato/features/chat/presentation/pages/chat_detail_page.dart';
import 'package:locato/features/chat/presentation/pages/chat_list_page.dart';
import 'package:locato/features/chat/presentation/pages/media_viewer_page.dart';
import 'package:locato/features/chat/presentation/pages/share_to_chat_page.dart';
import 'package:locato/features/reels/presentation/pages/interactions/comments_page.dart';
import 'package:locato/features/reels/presentation/pages/interactions/share_page.dart';
import 'package:locato/features/reels/presentation/pages/reels_page.dart';
import 'package:locato/features/shell/presentation/pages/shell_page.dart';
import 'package:locato/features/cart/presentation/pages/cart_page.dart';
import 'package:locato/features/orders/presentation/pages/orders_page.dart';
import 'package:locato/features/orders/presentation/pages/create_receipt_page.dart';
import 'package:locato/features/shop/presentation/pages/account_page.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/products/presentation/pages/add_product_page.dart';
import 'package:locato/features/services/presentation/pages/add_service_page.dart';
import 'package:locato/features/reels/presentation/pages/add_reels_page.dart';
import 'package:locato/features/products/presentation/pages/product_detail_page.dart';
import 'package:locato/features/services/presentation/pages/service_detail_page.dart';
import 'package:locato/features/shop/presentation/pages/explore_feed_page.dart';
import 'package:locato/features/shop/presentation/pages/shop_page.dart';
import 'package:locato/features/shop/presentation/pages/create_shop_page.dart';
import 'package:locato/features/shop/presentation/pages/manage_business_page.dart';
import 'package:locato/features/shop/presentation/pages/profile_qr_page.dart';
import 'package:locato/features/shop/presentation/pages/analytics_page.dart';
import 'package:locato/features/billing/presentation/pages/business_verification_info_page.dart';
import 'package:locato/features/billing/presentation/pages/subscription_plans_page.dart';
import 'package:locato/features/business_verification/presentation/pages/verification_video_upload_page.dart';
import 'package:locato/features/business_verification/presentation/pages/verification_application_steps_page.dart';
import 'package:locato/features/business_verification/presentation/pages/verification_history_page.dart';
import 'package:locato/features/business_verification/presentation/pages/verification_dashboard_page.dart';
import 'package:locato/features/notifications/presentation/screens/notification_screen.dart';
import 'package:locato/features/notifications/presentation/screens/notification_settings_screen.dart';
import 'package:locato/features/notifications/presentation/screens/activity_feed_screen.dart';
import 'package:locato/features/settings/presentation/pages/language_selection_screen.dart';
import 'package:locato/features/settings/presentation/pages/settings_page.dart';
import 'package:locato/features/settings/presentation/pages/help_support_page.dart';
import 'package:locato/features/legal/presentation/pages/terms_of_service_page.dart';
import 'package:locato/features/legal/presentation/pages/privacy_policy_page.dart';
import 'package:locato/location_test.dart';
import 'package:locato/features/developer/presentation/pages/developer_tools_page.dart';
import 'package:locato/features/developer/presentation/pages/camera_test_screen.dart';
import 'package:locato/features/developer/presentation/pages/video_test_screen.dart';
import 'package:locato/features/developer/presentation/pages/gallery_test_screen.dart';
import 'package:locato/features/developer/presentation/pages/cloudinary_test_screen.dart';
import 'package:locato/features/developer/presentation/pages/diagnostics_screen.dart';
import 'package:locato/features/developer/presentation/pages/story_editor_test_screen.dart';
import 'package:locato/features/shopping_list/presentation/pages/list_manual_entry_page.dart';
import 'package:locato/features/shopping_list/presentation/pages/list_review_page.dart';
import 'package:locato/features/shopping_list/presentation/pages/list_search_results_page.dart';
import 'package:locato/features/shop/presentation/pages/public_shop_screen.dart';
import 'package:locato/features/splash/presentation/screens/splash_screen.dart';
import 'package:locato/l10n/app_localizations.dart';
import 'package:locato/core/router/route_names.dart';

GlobalKey<NavigatorState> _activeRootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');
GlobalKey<NavigatorState> get rootNavigatorKey => _activeRootNavigatorKey;

final appRouterProvider = Provider<GoRouter>((ref) {
  _activeRootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');
  final notifier = ref.read(routerNotifierProvider.notifier);

  final router = GoRouter(
    navigatorKey: _activeRootNavigatorKey,
    initialLocation: AppRoutes.splash,
    refreshListenable: notifier,
    redirect: (context, state) {
      final loggedIn = ref.read(isLoggedInProvider);
      final isSplash = state.matchedLocation == AppRoutes.splash;
      final isAuthPage =
          state.matchedLocation == AppRoutes.login ||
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
        return null; // Show splash screen animation first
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
              Text('${l10n.pageNotFound}: ${state.uri.path}', style: const TextStyle(fontWeight: FontWeight.bold)),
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
            key: state.pageKey,
            child: ShopPage(shopId: slug, initialTab: index),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
          );
        },
      ),
      GoRoute(
        path: '/product/:slug',
        name: 'public-product',
        builder: (context, state) {
          final extra = state.extra;
          if (extra is Map<String, dynamic>) {
            return ProductDetailPage(product: extra);
          }
          final slug = state.pathParameters['slug'] ?? '';
          return _RemoteProductDetailScreen(productId: slug);
        },
      ),
      GoRoute(
        path: '/service/:slug',
        name: 'public-service',
        builder: (context, state) {
          final extra = state.extra;
          if (extra is Map<String, dynamic>) {
            return ServiceDetailPage(service: extra);
          }
          final slug = state.pathParameters['slug'] ?? '';
          return _RemoteServiceDetailScreen(serviceId: slug);
        },
      ),
      GoRoute(
        path: '/reel/:id',
        name: 'public-reel',
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          return ReelsPage(initialReelId: id);
        },
      ),
      GoRoute(
        path: AppRoutes.login,
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: AppRoutes.register,
        name: 'register',
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        name: 'forgotPassword',
        builder: (context, state) => const ForgotPasswordPage(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navShell) {
          return ShellPage(navigationShell: navShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.explore,
                name: 'explore',
                builder: (context, state) => const ExploreFeedPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.reels,
                name: 'reels',
                pageBuilder: (context, state) {
                  final reelId = state.uri.queryParameters['reelId'];
                  return CustomTransitionPage(
                    key: state.pageKey,
                    child: ReelsPage(initialReelId: reelId),
                    transitionsBuilder: (context, animation, secondaryAnimation, child) {
                      return SlideTransition(
                        position: animation.drive(
                          Tween<Offset>(
                            begin: const Offset(0, 1),
                            end: Offset.zero,
                          ).chain(CurveTween(curve: Curves.easeOut)),
                        ),
                        child: child,
                      );
                    },
                  );
                },
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.chat,
                name: 'chat',
                builder: (context, state) => const ChatListPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.account,
                name: 'account',
                builder: (context, state) => const AccountPage(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '${AppRoutes.reels}/${AppRoutes.comments}/:reelId',
        name: 'reel-comments',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => CommentsPage(reelId: state.pathParameters['reelId'] ?? ''),
      ),
      GoRoute(
        path: '${AppRoutes.reels}/${AppRoutes.share}/:reelId',
        name: 'reel-share',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => SharePage(reelId: state.pathParameters['reelId'] ?? ''),
      ),
      GoRoute(
        path: '${AppRoutes.chat}/detail/:id',
        name: 'chat-detail',
        parentNavigatorKey: rootNavigatorKey,
        pageBuilder: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          final extra = state.extra as Map<String, dynamic>?;
          return CustomTransitionPage(
            key: state.pageKey,
            child: ChatDetailPage(
              conversationId: id,
              receiverId: extra?['receiverId'],
              name: extra?['name'] ?? id.split('@')[0],
              imageUrl: extra?['image'] ?? '',
              prefilledItem: extra?['product'] ?? extra?['service'] ?? extra?['order'] ?? extra?['reel'] ?? extra?['shop'],
            ),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return SlideTransition(
                position: animation.drive(Tween(begin: const Offset(1, 0), end: Offset.zero).chain(CurveTween(curve: Curves.easeOut))),
                child: child,
              );
            },
          );
        },
      ),
      GoRoute(
        path: '${AppRoutes.chat}/profile/:userId',
        name: 'chat-profile',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) {
          final userId = state.pathParameters['userId'] ?? '';
          final extra = state.extra as Map<String, dynamic>?;
          return ChatProfilePage(
            userId: userId,
            name: extra?['name'],
            imageUrl: extra?['image'],
          );
        },
      ),
      GoRoute(
        path: '${AppRoutes.chat}/media/image',
        name: 'chat-image-viewer',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return FullScreenImageViewer(
            url: extra['url'],
            messageId: extra['messageId'],
          );
        },
      ),
      GoRoute(
        path: '${AppRoutes.chat}/media/video',
        name: 'chat-video-player',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return VideoPlayerPage(url: extra['url']);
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
          final dashboard = ref.read(shopkeeperDashboardControllerProvider).value;
          if (dashboard == null || dashboard['shopId'] == null) {
            return AppRoutes.account;
          }
          return null;
        },
      ),
      GoRoute(
        path: '${AppRoutes.account}/${AppRoutes.createShop}',
        name: 'create-shop',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => CreateShopPage(initialData: state.extra as Map<String, dynamic>?),
      ),
      GoRoute(
        path: '${AppRoutes.account}/${AppRoutes.addProduct}',
        name: 'add-product',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const AddProductPage(),
      ),
      GoRoute(
        path: '${AppRoutes.account}/${AppRoutes.addService}',
        name: 'add-service',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const AddServicePage(),
      ),
      GoRoute(
        path: '${AppRoutes.account}/${AppRoutes.addReel}',
        name: 'add-reel',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const AddReelsPage(),
      ),
      GoRoute(
        path: '${AppRoutes.account}/${AppRoutes.editReel}',
        name: 'edit-reel',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => AddReelsPage(initialData: state.extra as Map<String, dynamic>?),
      ),
      GoRoute(
        path: '${AppRoutes.account}/${AppRoutes.editProduct}',
        name: 'edit-product',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => AddProductPage(initialData: state.extra as Map<String, dynamic>?),
      ),
      GoRoute(
        path: '${AppRoutes.account}/${AppRoutes.editService}',
        name: 'edit-service',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => AddServicePage(initialData: state.extra as Map<String, dynamic>?),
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
      GoRoute(
        path: '${AppRoutes.account}/${AppRoutes.verifyBusiness}',
        name: 'verify-business',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>? ?? {};
          final businessId = extra['businessId']?.toString() ?? extra['shopId']?.toString() ?? state.uri.queryParameters['businessId'] ?? '';
          final businessName = extra['businessName']?.toString() ?? extra['shopName']?.toString() ?? AppLocalizations.of(context)?.business ?? 'Business';
          return BusinessVerificationInfoPage(
            businessId: businessId,
            businessName: businessName,
            dashboard: extra,
          );
        },
      ),
      GoRoute(
        path: '${AppRoutes.account}/verification-video-upload',
        name: 'verification-video-upload',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>? ?? {};
          final businessId = extra['businessId']?.toString() ?? extra['shopId']?.toString() ?? state.uri.queryParameters['businessId'] ?? '';
          final businessName = extra['businessName']?.toString() ?? extra['shopName']?.toString() ?? AppLocalizations.of(context)?.business ?? 'Business';
          return VerificationVideoUploadPage(
            businessId: businessId,
            businessName: businessName,
            dashboard: extra,
          );
        },
      ),
      GoRoute(
        path: '${AppRoutes.account}/application-steps',
        name: 'application-steps',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>? ?? {};
          final businessId = extra['businessId']?.toString() ?? extra['shopId']?.toString() ?? state.uri.queryParameters['businessId'] ?? '';
          final businessName = extra['businessName']?.toString() ?? extra['shopName']?.toString() ?? AppLocalizations.of(context)?.business ?? 'Business';
          return VerificationApplicationStepsPage(
            businessId: businessId,
            businessName: businessName,
            dashboard: extra,
            paymentId: extra['paymentId']?.toString(),
          );
        },
      ),
      GoRoute(
        path: '${AppRoutes.account}/verification-history',
        name: 'verification-history',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>? ?? {};
          final businessId = extra['businessId']?.toString() ?? extra['shopId']?.toString() ?? state.uri.queryParameters['businessId'] ?? '';
          final businessName = extra['businessName']?.toString() ?? extra['shopName']?.toString() ?? AppLocalizations.of(context)?.business ?? 'Business';
          return VerificationHistoryPage(
            businessId: businessId,
            businessName: businessName,
            dashboard: extra,
          );
        },
      ),
      GoRoute(
        path: '${AppRoutes.account}/${AppRoutes.verificationDashboard}',
        name: 'verification-dashboard',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>? ?? {};
          final businessId = extra['businessId']?.toString() ?? extra['shopId']?.toString() ?? state.uri.queryParameters['businessId'] ?? '';
          final businessName = extra['businessName']?.toString() ?? extra['shopName']?.toString() ?? AppLocalizations.of(context)?.business ?? 'Business';
          return VerificationDashboardPage(
            businessId: businessId,
            businessName: businessName,
            applicationId: extra['applicationId']?.toString(),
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
            key: state.pageKey,
            child: ShopPage(shopId: shopId, initialTab: index),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
          );
        },
      ),
      GoRoute(
        path: '/chat/${AppRoutes.shareToChat}',
        name: 'share-to-chat',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;
          return ShareToChatPage(
            item: extra['item'],
            type: extra['type'],
          );
        },
      ),
      GoRoute(
        path: AppRoutes.cart,
        name: 'cart',
        builder: (context, state) => const CartPage(),
      ),
      GoRoute(
        path: '/product-detail',
        name: 'product-detail',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) {
          final l10n = AppLocalizations.of(context)!;
          final data = state.extra;
          if (data == null) return Scaffold(body: Center(child: Text(l10n.noData)));
          
          final map = data is Map<String, dynamic> 
              ? data 
              : (data is Map ? Map<String, dynamic>.from(data) : <String, dynamic>{});
          final isService = map['duration'] != null || map['serviceName'] != null;
          
          if (isService) {
            return ServiceDetailPage(service: map);
          }
          
          return ProductDetailPage(product: map);
        },
      ),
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
      GoRoute(
        path: '/billing',
        name: 'billing-redirect',
        redirect: (context, state) => AppRoutes.orders,
      ),
      GoRoute(
        path: AppRoutes.notifications,
        name: 'notifications',
        builder: (context, state) => const NotificationScreen(),
      ),
      GoRoute(
        path: AppRoutes.notificationSettings,
        name: 'notification-settings',
        builder: (context, state) => const NotificationSettingsScreen(),
      ),
      GoRoute(
        path: AppRoutes.activityFeed,
        name: 'activity-feed',
        builder: (context, state) => const ActivityFeedScreen(),
      ),
      GoRoute(
        path: AppRoutes.settings,
        name: 'settings',
        builder: (context, state) => const SettingsPage(),
      ),
      GoRoute(
        path: AppRoutes.terms,
        name: 'terms-of-service',
        builder: (context, state) => const TermsOfServicePage(),
      ),
      GoRoute(
        path: '/terms-of-service',
        redirect: (context, state) => AppRoutes.terms,
      ),
      GoRoute(
        path: AppRoutes.privacy,
        name: 'privacy-policy',
        builder: (context, state) => const PrivacyPolicyPage(),
      ),
      GoRoute(
        path: '/privacy-policy',
        redirect: (context, state) => AppRoutes.privacy,
      ),
      GoRoute(
        path: AppRoutes.languageSelection,
        name: 'language-selection',
        builder: (context, state) => const LanguageSelectionScreen(),
      ),
      GoRoute(
        path: AppRoutes.helpSupport,
        name: 'help-support',
        builder: (context, state) => const HelpSupportPage(),
      ),
      // Developer Tools Routes
      GoRoute(
        path: AppRoutes.devTools,
        name: 'dev-tools',
        builder: (context, state) => const DeveloperToolsPage(),
      ),
      GoRoute(
        path: AppRoutes.devCameraTest,
        name: 'dev-camera-test',
        builder: (context, state) => const CameraTestScreen(),
      ),
      GoRoute(
        path: AppRoutes.devVideoTest,
        name: 'dev-video-test',
        builder: (context, state) => const VideoTestScreen(),
      ),
      GoRoute(
        path: AppRoutes.devGalleryImageTest,
        name: 'dev-gallery-image-test',
        builder: (context, state) => const GalleryTestScreen(isVideo: false),
      ),
      GoRoute(
        path: AppRoutes.devGalleryVideoTest,
        name: 'dev-gallery-video-test',
        builder: (context, state) => const GalleryTestScreen(isVideo: true),
      ),
      GoRoute(
        path: AppRoutes.devCloudinaryTest,
        name: 'dev-cloudinary-test',
        builder: (context, state) => const CloudinaryTestScreen(),
      ),
      GoRoute(
        path: AppRoutes.devDiagnostics,
        name: 'dev-diagnostics',
        builder: (context, state) => const DiagnosticsScreen(),
      ),
      GoRoute(
        path: AppRoutes.devStoryEditorTest,
        name: 'dev-story-editor-test',
        builder: (context, state) => const StoryEditorTestScreen(),
      ),
      GoRoute(
        path: AppRoutes.shoppingListManual,
        name: 'shopping-list-manual',
        builder: (context, state) => const ListManualEntryPage(),
      ),
      GoRoute(
        path: AppRoutes.shoppingListReview,
        name: 'shopping-list-review',
        builder: (context, state) => const ListReviewPage(),
      ),
      GoRoute(
        path: AppRoutes.shoppingListResults,
        name: 'shopping-list-results',
        builder: (context, state) => const ListSearchResultsPage(),
      ),
      GoRoute(
        path: '/location-test',
        name: 'location-test',
        builder: (context, state) => const LocationTestScreen(),
      ),
      GoRoute(
        path: AppRoutes.devLocationTest,
        name: 'dev-location-test',
        builder: (context, state) => const LocationTestScreen(),
      ),
    ],
  );

  ref.onDispose(() {
    router.dispose();
  });

  return router;
});

final routerNotifierProvider = NotifierProvider<RouterNotifier, void>(RouterNotifier.new);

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

class _RemoteProductDetailScreen extends ConsumerWidget {
  final String productId;
  const _RemoteProductDetailScreen({required this.productId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncProduct = ref.watch(productDetailProvider(productId));
    return asyncProduct.when(
      data: (data) => ProductDetailPage(product: data),
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (_, __) {
        final l10n = AppLocalizations.of(context)!;
        return Scaffold(
          appBar: AppBar(),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 48, color: Colors.grey),
                const SizedBox(height: 12),
                Text(l10n.somethingWentWrong),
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
    );
  }
}

class _RemoteServiceDetailScreen extends ConsumerWidget {
  final String serviceId;
  const _RemoteServiceDetailScreen({required this.serviceId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncService = ref.watch(serviceDetailProvider(serviceId));
    return asyncService.when(
      data: (data) => ServiceDetailPage(service: data),
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (_, __) {
        final l10n = AppLocalizations.of(context)!;
        return Scaffold(
          appBar: AppBar(),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 48, color: Colors.grey),
                const SizedBox(height: 12),
                Text(l10n.somethingWentWrong),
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
    );
  }
}
