import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/router/app_router.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/customer_profile/presentation/pages/edit_customer_profile_screen.dart';
import 'package:locato/features/forms/common/creator_studio_screen.dart';
import 'package:locato/features/forms/product/product_form_screen.dart';
import 'package:locato/features/products/presentation/controllers/product_controller.dart';
import 'package:locato/features/products/presentation/pages/product_detail_page.dart';
import 'package:locato/features/services/presentation/pages/service_detail_page.dart';
import 'package:locato/l10n/app_localizations.dart';

final List<RouteBase> productRoutes = [
  GoRoute(
    path: '/product/:slug',
    name: 'public-product',
    builder: (context, state) {
      final extra = state.extra;
      if (extra is Map<String, dynamic>) {
        return ProductDetailPage(product: extra);
      }
      final slug = state.pathParameters['slug'] ?? '';
      return RemoteProductDetailScreen(productId: slug);
    },
  ),
  GoRoute(
    path: '${AppRoutes.account}/${AppRoutes.creatorStudio}',
    name: 'creator-studio',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) => CreatorStudioScreen(
      initialMode: state.extra is TargetFormMode
          ? state.extra as TargetFormMode
          : TargetFormMode.product,
    ),
  ),
  GoRoute(
    path: '${AppRoutes.account}/${AppRoutes.editCustomerProfile}',
    name: 'edit-customer-profile',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) => const EditCustomerProfileScreen(),
  ),
  GoRoute(
    path: '${AppRoutes.account}/${AppRoutes.addProduct}',
    name: 'add-product',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) =>
        ProductFormScreen(initialData: state.extra as Map<String, dynamic>?),
  ),
  GoRoute(
    path: '${AppRoutes.account}/${AppRoutes.editProduct}',
    name: 'edit-product',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) =>
        ProductFormScreen(initialData: state.extra as Map<String, dynamic>?),
  ),
  GoRoute(
    path: '${AppRoutes.account}/${AppRoutes.formProduct}',
    name: 'form-product',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) =>
        ProductFormScreen(initialData: state.extra as Map<String, dynamic>?),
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
          : (data is Map
              ? Map<String, dynamic>.from(data)
              : <String, dynamic>{});
      final isService = map['duration'] != null || map['serviceName'] != null;

      if (isService) {
        return ServiceDetailPage(service: map);
      }

      return ProductDetailPage(product: map);
    },
  ),
];

class RemoteProductDetailScreen extends ConsumerWidget {
  final String productId;
  const RemoteProductDetailScreen({super.key, required this.productId});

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
