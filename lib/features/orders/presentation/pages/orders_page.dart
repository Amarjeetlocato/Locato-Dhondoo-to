import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/features/orders/presentation/controllers/order_controller.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/l10n/app_localizations.dart';

import 'components/orders_list_tab.dart';

class OrdersPage extends ConsumerWidget {
  final int initialTabIndex;
  final String? highlightOrderId;
  const OrdersPage({
    super.key,
    this.initialTabIndex = 0,
    this.highlightOrderId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final isLoggedIn = ref.watch(isLoggedInProvider);

    if (!isLoggedIn) {
      return Scaffold(
        appBar: AppBar(
          title: Text(l10n.orders),
          centerTitle: true,
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(28.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.receipt_long_outlined,
                      size: 64, color: Colors.blueAccent),
                ),
                const SizedBox(height: 20),
                Text(
                  l10n.authRequired,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.loginToViewOrders,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      color: Colors.grey, fontSize: 13, height: 1.4),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => context.push(AppRoutes.login),
                    icon: const Icon(Icons.login),
                    label: Text(l10n.loginRegisterBtn,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return DefaultTabController(
      length: 2,
      initialIndex: initialTabIndex.clamp(0, 1),
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.orders),
          bottom: TabBar(
            tabs: [
              Tab(text: l10n.myOrdersBuying),
              Tab(text: l10n.yourOrdersSelling),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            OrdersListTab(
              provider: customerOrdersProvider,
              isShopView: false,
              highlightOrderId: highlightOrderId,
            ),
            OrdersListTab(
              provider: shopOrdersProvider,
              isShopView: true,
              highlightOrderId: highlightOrderId,
            ),
          ],
        ),
      ),
    );
  }
}
