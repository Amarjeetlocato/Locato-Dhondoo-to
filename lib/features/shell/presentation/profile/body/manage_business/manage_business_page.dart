import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/widgets/app_footer.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/l10n/app_localizations.dart';
import 'package:locato/features/shell/presentation/special/validation/create_shop_platform_validator.dart';
import 'business_info_card.dart';
import 'business_status_card.dart';
import 'business_actions_widget.dart';

class ManageBusinessPage extends ConsumerWidget {
  const ManageBusinessPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final dashboardAsync = ref.watch(shopkeeperDashboardControllerProvider);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(l10n.manageBusiness,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        elevation: 0,
        backgroundColor: theme.scaffoldBackgroundColor,
      ),
      body: dashboardAsync.when(
        data: (dashboard) {
          if (dashboard.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.store_outlined,
                        size: 64, color: Colors.grey),
                    const SizedBox(height: 16),
                    Text(l10n.noBusinessRegisteredYet,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        if (!CreateShopPlatformValidator
                            .validateMobileForShopCreation(context)) {
                          return;
                        }
                        context.push('/account/create-shop');
                      },
                      child: Text(l10n.createShopNow),
                    ),
                  ],
                ),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(shopkeeperDashboardControllerProvider);
              await ref.read(shopkeeperDashboardControllerProvider.future);
            },
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BusinessInfoCard(dashboard: dashboard),
                  const SizedBox(height: 16),
                  BusinessStatusCard(dashboard: dashboard),
                  const SizedBox(height: 16),
                  BusinessActionsWidget(dashboard: dashboard),
                  const SizedBox(height: 24),
                  const AppFooter(),
                ],
              ),
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) =>
            Center(child: Text('${l10n.somethingWentWrong}: $err')),
      ),
    );
  }
}
