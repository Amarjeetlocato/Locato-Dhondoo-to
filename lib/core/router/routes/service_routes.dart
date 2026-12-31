import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/router/app_router.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/forms/services/service_form_screen.dart';
import 'package:locato/features/services/presentation/controllers/service_controller.dart';
import 'package:locato/features/services/presentation/pages/service_detail_page.dart';
import 'package:locato/l10n/app_localizations.dart';

final List<RouteBase> serviceRoutes = [
  GoRoute(
    path: '/service/:slug',
    name: 'public-service',
    builder: (context, state) {
      final extra = state.extra;
      if (extra is Map<String, dynamic>) {
        return ServiceDetailPage(service: extra);
      }
      final slug = state.pathParameters['slug'] ?? '';
      return RemoteServiceDetailScreen(serviceId: slug);
    },
  ),
  GoRoute(
    path: '${AppRoutes.account}/${AppRoutes.addService}',
    name: 'add-service',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) =>
        ServiceFormScreen(initialData: state.extra as Map<String, dynamic>?),
  ),
  GoRoute(
    path: '${AppRoutes.account}/${AppRoutes.editService}',
    name: 'edit-service',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) =>
        ServiceFormScreen(initialData: state.extra as Map<String, dynamic>?),
  ),
  GoRoute(
    path: '${AppRoutes.account}/${AppRoutes.formService}',
    name: 'form-service',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) =>
        ServiceFormScreen(initialData: state.extra as Map<String, dynamic>?),
  ),
];

class RemoteServiceDetailScreen extends ConsumerWidget {
  final String serviceId;
  const RemoteServiceDetailScreen({super.key, required this.serviceId});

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
