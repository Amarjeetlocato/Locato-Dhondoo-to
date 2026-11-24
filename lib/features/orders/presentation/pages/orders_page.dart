import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:locato/core/utils/navigation_launcher.dart';
import 'package:locato/features/orders/presentation/controllers/order_controller.dart';
import 'package:locato/features/orders/domain/entities/order.dart';
import 'package:locato/features/orders/presentation/pages/live_delivery_tracking_modal.dart';
import 'package:locato/features/orders/presentation/pages/order_receipt_dialog.dart';
import 'package:locato/features/orders/presentation/pages/shop_payment_qr_modal.dart';
import 'package:locato/features/chat/presentation/controllers/chat_provider.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/error/error_translator.dart';

class OrdersPage extends ConsumerWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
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
                  child: const Icon(Icons.receipt_long_outlined, size: 64, color: Colors.blueAccent),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Authentication Required',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Please log in to view your orders and track purchase history.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 13, height: 1.4),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => context.push('/login'),
                    icon: const Icon(Icons.login),
                    label: const Text('LOG IN / REGISTER', style: TextStyle(fontWeight: FontWeight.bold)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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
          return RefreshIndicator(
            onRefresh: () => ref.read(provider.notifier).fetchOrders(),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                SizedBox(height: MediaQuery.of(context).size.height * 0.25),
                Center(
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
                        const SizedBox(height: 12),
                        InkWell(
                          onTap: () {
                            final targetLat = isShopView ? order.customerLat : order.businessLat;
                            final targetLng = isShopView ? order.customerLng : order.businessLng;
                            final targetName = isShopView
                                ? 'Customer Delivery #${order.orderId.length > 6 ? order.orderId.substring(order.orderId.length - 6).toUpperCase() : order.orderId}'
                                : (order.businessName ?? 'Shop Location');
                            final targetAddress = isShopView ? order.deliveryAddress : (order.businessAddress ?? order.deliveryAddress);

                            NavigationLauncher.navigateToDestination(
                              latitude: targetLat ?? 0.0,
                              longitude: targetLng ?? 0.0,
                              name: targetName,
                              address: targetAddress,
                            );
                          },
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.onSurface.withValues(alpha: 0.03),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.blue.withValues(alpha: 0.2)),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.location_on, size: 16, color: Colors.blue),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        isShopView ? 'Deliver To Customer:' : 'Delivery Address:',
                                        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.blue),
                                      ),
                                      Text(
                                        order.deliveryAddress!,
                                        style: TextStyle(fontSize: 12, color: theme.colorScheme.onSurface.withValues(alpha: 0.8)),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.blue.shade50,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: const Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.directions, size: 12, color: Colors.blue),
                                      SizedBox(width: 2),
                                      Text('MAPS', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.blue)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                      // Visual Real Order Flow Stepper Bar
                      OrderProgressStepper(status: order.status),
                      const SizedBox(height: 8),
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
    final fulfillment = order.fulfillmentType.toUpperCase();
    final isSelfPickup = fulfillment == 'SELF_PICKUP' ||
        fulfillment == 'PICKUP' ||
        fulfillment == 'STORE_PICKUP' ||
        order.deliveryAddress == 'SELF_PICKUP_STORE';
    final isHomeDelivery = !isSelfPickup;
    final hasTrackingUrl = order.dispatchApiUrl != null && order.dispatchApiUrl!.trim().isNotEmpty;

    return Column(
      children: [
        // 1. Two-Way Progressive Decision Buttons (Green for Next Step / Red for Cancel-Close Step)
        if (order.status == 'REQUESTED')
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => ref.read(provider.notifier).updateOrderStatus(order.orderId, 'ACCEPTED'),
                  icon: const Icon(Icons.check_circle_outline, size: 16),
                  label: const Text('Accept Order 🟢', style: TextStyle(fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green.shade700, foregroundColor: Colors.white, elevation: 0),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => ref.read(provider.notifier).updateOrderStatus(order.orderId, 'REJECTED'),
                  icon: const Icon(Icons.cancel_outlined, size: 16),
                  label: const Text('Reject Order 🔴', style: TextStyle(fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red.shade600, foregroundColor: Colors.white, elevation: 0),
                ),
              ),
            ],
          )
        else if (order.status == 'ACCEPTED')
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => ref.read(provider.notifier).updateOrderStatus(order.orderId, 'PREPARING'),
                  icon: const Icon(Icons.payment_rounded, size: 16),
                  label: const Text('Confirm Payment 🟢', style: TextStyle(fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green.shade700, foregroundColor: Colors.white, elevation: 0),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => ref.read(provider.notifier).updateOrderStatus(order.orderId, 'CANCELLED'),
                  icon: const Icon(Icons.close_rounded, size: 16),
                  label: const Text('Cancel Order 🔴', style: TextStyle(fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red.shade600, foregroundColor: Colors.white, elevation: 0),
                ),
              ),
            ],
          )
        else if (order.status == 'PREPARING' || order.status == 'PAYMENT_CONFIRMED')
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => ref.read(provider.notifier).updateOrderStatus(order.orderId, 'READY'),
                  icon: const Icon(Icons.soup_kitchen_rounded, size: 16),
                  label: const Text('Mark Ready 🟢', style: TextStyle(fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green.shade700, foregroundColor: Colors.white, elevation: 0),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => ref.read(provider.notifier).updateOrderStatus(order.orderId, 'CANCELLED'),
                  icon: const Icon(Icons.close_rounded, size: 16),
                  label: const Text('Cancel Order 🔴', style: TextStyle(fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red.shade600, foregroundColor: Colors.white, elevation: 0),
                ),
              ),
            ],
          )
        else if (order.status == 'READY' || order.status == 'OUT_FOR_DELIVERY' || order.status == 'DISPATCHED') ...[
          if (!isHomeDelivery)
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => ref.read(provider.notifier).updateOrderStatus(order.orderId, 'DELIVERED'),
                    icon: const Icon(Icons.done_all, size: 16),
                    label: const Text('Handed Over 🟢', style: TextStyle(fontWeight: FontWeight.bold)),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green.shade700, foregroundColor: Colors.white, elevation: 0),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => ref.read(provider.notifier).updateOrderStatus(order.orderId, 'CANCELLED'),
                    icon: const Icon(Icons.close_rounded, size: 16),
                    label: const Text('Cancel Order 🔴', style: TextStyle(fontWeight: FontWeight.bold)),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red.shade600, foregroundColor: Colors.white, elevation: 0),
                  ),
                ),
              ],
            )
          else ...[
            if (order.status == 'READY')
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        ParcelDispatchModal.show(
                          context,
                          orderId: order.orderId,
                          businessId: order.shopId,
                          deliveryAddress: order.deliveryAddress,
                          customerLat: order.customerLat,
                          customerLng: order.customerLng,
                          customerPhone: order.customerPhone,
                          onDispatched: () => ref.read(provider.notifier).fetchOrders(),
                        );
                      },
                      icon: const Icon(Icons.directions_car, size: 16),
                      label: const Text('Dispatch / Courier 🟢', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.black, foregroundColor: Colors.white, elevation: 0),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => ref.read(provider.notifier).updateOrderStatus(order.orderId, 'CANCELLED'),
                      icon: const Icon(Icons.close_rounded, size: 16),
                      label: const Text('Cancel Order 🔴', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.red.shade600, foregroundColor: Colors.white, elevation: 0),
                    ),
                  ),
                ],
              )
            else if (order.status == 'OUT_FOR_DELIVERY' || order.status == 'DISPATCHED') ...[
              if (hasTrackingUrl)
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => _openTrackingUrl(context, order),
                        icon: const Icon(Icons.directions_bike, size: 16),
                        label: const Text('Track Order 🛵', style: TextStyle(fontWeight: FontWeight.bold)),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.blue.shade800, foregroundColor: Colors.white, elevation: 0),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _showCancelCourierDialog(context, ref, order),
                        icon: const Icon(Icons.cancel, size: 16),
                        label: const Text('Cancel Courier 🔴', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.red,
                          side: const BorderSide(color: Colors.red),
                          minimumSize: const Size(0, 40),
                        ),
                      ),
                    ),
                  ],
                )
              else
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Courier booking in progress. Tracking link will appear shortly 🚗💨'),
                            ),
                          );
                        },
                        icon: const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                        ),
                        label: const Text('Booking Courier... ⏳', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.amber.shade900, foregroundColor: Colors.white, elevation: 0),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _showCancelCourierDialog(context, ref, order),
                        icon: const Icon(Icons.cancel, size: 16),
                        label: const Text('Cancel Courier 🔴', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.red,
                          side: const BorderSide(color: Colors.red),
                          minimumSize: const Size(0, 40),
                        ),
                      ),
                    ),
                  ],
                ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => ref.read(provider.notifier).updateOrderStatus(order.orderId, 'DELIVERED'),
                      icon: const Icon(Icons.done_all, size: 16),
                      label: const Text('Mark Delivered 🟢', style: TextStyle(fontWeight: FontWeight.bold)),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.green.shade700, foregroundColor: Colors.white, elevation: 0),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => ref.read(provider.notifier).updateOrderStatus(order.orderId, 'CANCELLED'),
                      icon: const Icon(Icons.close_rounded, size: 16),
                      label: const Text('Cancel Order 🔴', style: TextStyle(fontWeight: FontWeight.bold)),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.red.shade600, foregroundColor: Colors.white, elevation: 0),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ],

        const SizedBox(height: 8),

        // 2. Receipt Action Button
        if (order.status != 'CANCELLED' && order.status != 'REJECTED') ...[
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                OrderReceiptDialog.show(
                  context,
                  order: order,
                  isOwner: true,
                  onReceiptSaved: () => ref.read(provider.notifier).fetchOrders(),
                );
              },
              icon: const Icon(Icons.receipt_long, size: 16),
              label: const Text('Create / Edit Receipt 📄', style: TextStyle(fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade900,
                foregroundColor: Colors.white,
                minimumSize: const Size(0, 42),
                elevation: 0,
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],

        // 3. Chat Action Button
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
    final fulfillment = order.fulfillmentType.toUpperCase();
    final isSelfPickup = fulfillment == 'SELF_PICKUP' ||
        fulfillment == 'PICKUP' ||
        fulfillment == 'STORE_PICKUP' ||
        order.deliveryAddress == 'SELF_PICKUP_STORE';
    final isHomeDelivery = !isSelfPickup;
    final hasTrackingUrl = order.dispatchApiUrl != null && order.dispatchApiUrl!.trim().isNotEmpty;

    return Column(
      children: [
        // 1. Pay Shop via UPI App (GPay/PhonePe/Paytm) Button for Customer
        if (order.status != 'CANCELLED' && order.status != 'REJECTED') ...[
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => NavigationLauncher.payOrderViaUpi(
                context,
                ref: ref,
                shopId: order.shopId,
                shopName: order.businessName ?? 'Shop',
                orderId: order.orderId,
                amount: order.grandTotal > 0 ? order.grandTotal : order.subtotal,
              ),
              icon: const Icon(Icons.flash_on_rounded, size: 18),
              label: const Text('Pay Shop via UPI (GPay/PhonePe/Paytm) ⚡', style: TextStyle(fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1B5E20),
                foregroundColor: Colors.white,
                minimumSize: const Size(0, 44),
                elevation: 0,
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],

        // 2. Download / View Receipt Button for Customer
        if (order.status != 'REQUESTED' && order.status != 'CANCELLED' && order.status != 'REJECTED') ...[
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                OrderReceiptDialog.show(
                  context,
                  order: order,
                  isOwner: false,
                );
              },
              icon: const Icon(Icons.receipt, size: 16),
              label: const Text('View / Download Receipt 📄', style: TextStyle(fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black87,
                foregroundColor: Colors.white,
                minimumSize: const Size(0, 42),
                elevation: 0,
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],

        if (isHomeDelivery && (order.trackingId != null || order.status == 'OUT_FOR_DELIVERY' || order.status == 'DISPATCHED' || order.status == 'DELIVERED')) ...[
          SizedBox(
            width: double.infinity,
            child: hasTrackingUrl
                ? ElevatedButton.icon(
                    onPressed: () => _openTrackingUrl(context, order),
                    icon: const Icon(Icons.directions_bike, size: 16),
                    label: const Text('Live Track Delivery 🛵', style: TextStyle(fontWeight: FontWeight.bold)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade800,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(0, 42),
                      elevation: 0,
                    ),
                  )
                : ElevatedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Courier booking in progress. Tracking link will appear shortly 🚗💨'),
                        ),
                      );
                    },
                    icon: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                        ),
                        SizedBox(width: 8),
                        Text('Booking Courier... ⏳', style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    label: const SizedBox.shrink(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber.shade900,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(0, 42),
                      elevation: 0,
                    ),
                  ),
          ),
          const SizedBox(height: 8),
        ],

        if (order.status == 'OUT_FOR_DELIVERY' || order.status == 'DISPATCHED') ...[
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => ref.read(provider.notifier).updateOrderStatus(order.orderId, 'DELIVERED'),
              icon: const Icon(Icons.check_circle_outline, size: 16),
              label: const Text('Confirm Parcel Received / Mark Delivered ✅', style: TextStyle(fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                minimumSize: const Size(0, 42),
                elevation: 0,
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
        Row(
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
        ),
      ],
    );
  }

  void _showCancelCourierDialog(BuildContext context, WidgetRef ref, Order order) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: Colors.red),
            SizedBox(width: 8),
            Text('Cancel Courier?'),
          ],
        ),
        content: const Text(
          'Are you sure you want to cancel the courier booking for this order?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('No, Keep Booking'),
          ),
          ElevatedButton.icon(
            onPressed: () async {
              Navigator.pop(ctx);
              try {
                final provider = ref.read(shopOrdersProvider.notifier);
                await provider.cancelCourier(order.orderId, order.shopId);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Courier booking cancelled ❌'),
                      backgroundColor: Colors.orange,
                    ),
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Failed to cancel courier: $e')),
                  );
                }
              }
            },
            icon: const Icon(Icons.cancel, size: 16),
            label: const Text('Yes, Cancel Courier'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _openTrackingUrl(BuildContext context, Order order) async {
    final messenger = ScaffoldMessenger.of(context);
    final trackingUrl = order.dispatchApiUrl;

    if (trackingUrl != null && trackingUrl.trim().isNotEmpty) {
      final uri = Uri.tryParse(trackingUrl.trim());
      if (uri != null) {
        try {
          final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
          if (launched) return;
        } catch (e) {
          debugPrint('⚠️ [ORDERS] Failed to launch tracking URL: $e');
        }
      }
      messenger.showSnackBar(
        SnackBar(content: Text('Could not open tracking URL: $trackingUrl')),
      );
    } else {
      messenger.showSnackBar(
        const SnackBar(
          content: Text('Live tracking link is not available yet for this order 🛵'),
        ),
      );
    }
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

class OrderProgressStepper extends StatelessWidget {
  final String status;

  const OrderProgressStepper({super.key, required this.status});

  int _getStepIndex(String s) {
    switch (s.toUpperCase()) {
      case 'REQUESTED':
        return 0;
      case 'ACCEPTED':
        return 1;
      case 'PAYMENT_CONFIRMED':
      case 'PREPARING':
        return 2;
      case 'READY':
      case 'DISPATCHED':
      case 'OUT_FOR_DELIVERY':
        return 3;
      case 'DELIVERED':
      case 'COMPLETED':
        return 4;
      case 'CANCELLED':
      case 'REJECTED':
      default:
        return -1;
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentStep = _getStepIndex(status);

    if (currentStep == -1) {
      final isCancelled = status.toUpperCase() == 'CANCELLED';
      return Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.red.shade50,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.red.shade200),
        ),
        child: Row(
          children: [
            const Icon(Icons.cancel_rounded, color: Colors.red, size: 18),
            const SizedBox(width: 8),
            Text(
              isCancelled ? 'Order Cancelled' : 'Order Rejected by Shop',
              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.red, fontSize: 12),
            ),
          ],
        ),
      );
    }

    final steps = [
      {'title': 'Placed', 'icon': Icons.shopping_cart_outlined},
      {'title': 'Accepted', 'icon': Icons.check_circle_outline},
      {'title': 'Preparing', 'icon': Icons.soup_kitchen_rounded},
      {'title': 'On Way', 'icon': Icons.directions_bike_rounded},
      {'title': 'Delivered', 'icon': Icons.task_alt_rounded},
    ];

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(steps.length, (index) {
          final isCompleted = index <= currentStep;
          final isCurrent = index == currentStep;
          final color = isCompleted ? (isCurrent ? Colors.green.shade700 : Colors.green) : Colors.grey.shade400;

          return Expanded(
            child: Column(
              children: [
                Row(
                  children: [
                    if (index > 0)
                      Expanded(
                        child: Container(
                          height: 2.5,
                          color: index <= currentStep ? Colors.green : Colors.grey.shade300,
                        ),
                      ),
                    Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: isCompleted ? color.withValues(alpha: 0.15) : Colors.grey.shade200,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: color,
                          width: isCurrent ? 2 : 1,
                        ),
                      ),
                      child: Icon(
                        steps[index]['icon'] as IconData,
                        size: 13,
                        color: color,
                      ),
                    ),
                    if (index < steps.length - 1)
                      Expanded(
                        child: Container(
                          height: 2.5,
                          color: index < currentStep ? Colors.green : Colors.grey.shade300,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  steps[index]['title'] as String,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 9.5,
                    fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                    color: isCompleted ? Colors.black87 : Colors.grey,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}