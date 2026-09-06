import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/features/orders/presentation/controllers/order_controller.dart';
import 'package:locato/features/orders/domain/entities/order.dart';
import 'package:locato/features/chat/presentation/controllers/chat_provider.dart';
import '../../../../l10n/app_localizations.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/error/error_translator.dart';

class OrdersPage extends ConsumerWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return DefaultTabController(
      length: 2,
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
            _OrdersList(provider: customerOrdersProvider, isShopView: false),
            _OrdersList(provider: shopOrdersProvider, isShopView: true),
          ],
        ),
      ),
    );
  }
}

class _OrdersList extends ConsumerWidget {
  final AsyncNotifierProvider<OrderController, List<Order>> provider;
  final bool isShopView;

  const _OrdersList({required this.provider, required this.isShopView});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final isDark = theme.brightness == Brightness.dark;
    final ordersAsync = ref.watch(provider);

    return ordersAsync.when(
      data: (orders) {
        if (orders.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(isShopView ? Icons.inventory_2_outlined : Icons.shopping_cart_outlined, size: 64, color: theme.colorScheme.onSurface.withValues(alpha: 0.2)),
                const SizedBox(height: 16),
                Text(isShopView 
                  ? l10n.noOrdersReceived
                  : l10n.noOrdersYet,
                  style: TextStyle(color: theme.colorScheme.onSurface.withValues(alpha: 0.5)),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () => ref.read(provider.notifier).fetchOrders(),
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order = orders[index];
              return Card(
                elevation: 0,
                margin: const EdgeInsets.only(bottom: 16),
                color: isDark ? Colors.grey[900] : Colors.grey[50],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: isDark ? Colors.grey[800]! : Colors.grey[200]!)
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.tag, size: 14, color: theme.colorScheme.onSurface.withValues(alpha: 0.4)),
                              Text(order.orderId.substring(order.orderId.length > 6 ? order.orderId.length - 6 : 0).toUpperCase(), 
                                   style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: theme.colorScheme.onSurface, letterSpacing: 1)),
                            ],
                          ),
                          _buildStatusChip(context, order.status),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.access_time, size: 12, color: theme.colorScheme.onSurface.withValues(alpha: 0.4)),
                          const SizedBox(width: 4),
                          Text(DateFormat('MMM dd, yyyy • hh:mm a').format(order.createdAt),
                               style: TextStyle(color: theme.colorScheme.onSurface.withValues(alpha: 0.5), fontSize: 11)),
                        ],
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Divider(height: 1),
                      ),
                      ...order.items.map((item) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(color: theme.colorScheme.onSurface.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(4)),
                                  child: Text('${item.quantity}x', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: theme.colorScheme.onSurface.withValues(alpha: 0.7))),
                                ),
                                const SizedBox(width: 8),
                                Text(item.productName, style: TextStyle(color: theme.colorScheme.onSurface, fontWeight: FontWeight.w500)),
                              ],
                            ),
                            Text('₹${item.totalPrice}', style: TextStyle(fontWeight: FontWeight.w600, color: theme.colorScheme.onSurface)),
                          ],
                        ),
                      )),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Divider(height: 1),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.receipt_long_outlined, size: 16, color: theme.colorScheme.onSurface.withValues(alpha: 0.4)),
                              const SizedBox(width: 6),
                              Text(l10n.total, style: const TextStyle(fontWeight: FontWeight.bold)),
                            ],
                          ),
                          Text('₹${order.subtotal}', style: TextStyle(fontWeight: FontWeight.w900, color: theme.colorScheme.primary, fontSize: 18)),
                        ],
                      ),
                      if (order.deliveryAddress != null) ...[
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.onSurface.withValues(alpha: 0.03),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.location_on_outlined, size: 14, color: theme.colorScheme.onSurface.withValues(alpha: 0.5)),
                              const SizedBox(width: 8),
                              Expanded(child: Text(order.deliveryAddress!, style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurface.withValues(alpha: 0.6)))),
                            ],
                          ),
                        ),
                      ],
                      const SizedBox(height: 16),
                      if (isShopView) _buildShopActions(context, ref, order, theme)
                      else _buildCustomerActions(context, ref, order, theme),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text(ErrorTranslator.translate(context, e.toString()))),
    );
  }

  Widget _buildShopActions(BuildContext context, WidgetRef ref, Order order, ThemeData theme) {
    final l10n = context.l10n;
    return Column(
      children: [
        if (order.status != 'DELIVERED' && order.status != 'CANCELLED' && order.status != 'REJECTED')
        Row(
          children: [
            if (order.status == 'REQUESTED') ...[
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => ref.read(provider.notifier).updateOrderStatus(order.orderId, 'ACCEPTED'),
                  icon: const Icon(Icons.check, size: 16),
                  label: Text(l10n.accept),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white, elevation: 0),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => ref.read(provider.notifier).updateOrderStatus(order.orderId, 'REJECTED'),
                  icon: const Icon(Icons.close, size: 16),
                  label: Text(l10n.reject),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red[400], foregroundColor: Colors.white, elevation: 0),
                ),
              ),
            ],
            if (order.status == 'ACCEPTED')
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => ref.read(provider.notifier).updateOrderStatus(order.orderId, 'PREPARING'),
                  icon: const Icon(Icons.restaurant, size: 16),
                  label: Text(l10n.startPreparing),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white, elevation: 0),
                ),
              ),
            if (order.status == 'PREPARING')
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => ref.read(provider.notifier).updateOrderStatus(order.orderId, 'READY'),
                  icon: const Icon(Icons.shopping_bag, size: 16),
                  label: Text(l10n.readyForDelivery),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, foregroundColor: Colors.white, elevation: 0),
                ),
              ),
            if (order.status == 'READY')
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => ref.read(provider.notifier).updateOrderStatus(order.orderId, 'DELIVERED'),
                  icon: const Icon(Icons.done_all, size: 16),
                  label: Text(l10n.markDelivered),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white, elevation: 0),
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: () => _navigateToChat(context, ref, order.customerId, l10n.customer, order),
          icon: Icon(Icons.chat_bubble_outline, size: 16, color: theme.colorScheme.onSurface),
          label: Text(l10n.chat, style: TextStyle(color: theme.colorScheme.onSurface)),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(double.infinity, 44),
            side: BorderSide(color: theme.colorScheme.onSurface.withValues(alpha: 0.1)),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
      ],
    );
  }

  Widget _buildCustomerActions(BuildContext context, WidgetRef ref, Order order, ThemeData theme) {
    final l10n = context.l10n;
    return Row(
      children: [
        if (order.status == 'REQUESTED' || order.status == 'ACCEPTED')
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () => ref.read(provider.notifier).cancelOrder(order.orderId, shopId: order.shopId),
              icon: const Icon(Icons.cancel_outlined, size: 16),
              label: Text(l10n.cancel),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.red, width: 1),
                minimumSize: const Size(0, 44),
              ),
            ),
          ),
        if (order.status == 'REQUESTED' || order.status == 'ACCEPTED') const SizedBox(width: 8),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () => _navigateToChat(context, ref, order.shopId, l10n.shop, order),
            icon: const Icon(Icons.chat_bubble_outline, size: 16),
            label: Text(l10n.chat),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF075E54), 
              foregroundColor: Colors.white,
              minimumSize: const Size(0, 44),
              elevation: 0,
            ),
          ),
        ),
      ],
    );
  }

  void _navigateToChat(BuildContext context, WidgetRef ref, String id, String name, Order order) {
    final l10n = context.l10n;
    final targetId = (name == l10n.shop) ? (order.sellerUserId ?? id) : id;
    final isShop = (name == l10n.shop);

    ref.read(chatNavigationProvider).navigateToChat(
      context: context,
      shopId: isShop ? order.shopId : '', // We don't necessarily have shopId for the customer
      sellerUserId: targetId,
      displayName: isShop ? l10n.seller : l10n.customer,
      displayImage: '',
      prefilledItem: order.toJson(),
    );
  }

  Widget _buildStatusChip(BuildContext context, String status) {
    final l10n = context.l10n;
    Color color;
    IconData icon;
    String label;
    switch (status.toUpperCase()) {
      case 'REQUESTED': 
        color = Colors.orange; 
        icon = Icons.pending_actions;
        label = l10n.orderRequested;
        break;
      case 'ACCEPTED': 
        color = Colors.blue; 
        icon = Icons.check_circle_outline;
        label = l10n.orderAccepted;
        break;
      case 'PREPARING': 
        color = Colors.amber; 
        icon = Icons.restaurant;
        label = l10n.orderPreparing;
        break;
      case 'READY': 
        color = Colors.cyan; 
        icon = Icons.shopping_bag_outlined;
        label = l10n.orderReady;
        break;
      case 'DELIVERED':
      case 'COMPLETED': 
        color = Colors.green; 
        icon = Icons.done_all;
        label = l10n.orderDelivered;
        break;
      case 'CANCELLED':
      case 'REJECTED': 
        color = Colors.red; 
        icon = Icons.cancel;
        label = status.toUpperCase() == 'CANCELLED' ? l10n.orderCancelled : l10n.orderRejected;
        break;
      default: 
        color = Colors.grey;
        icon = Icons.info_outline;
        label = status.toUpperCase();
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}