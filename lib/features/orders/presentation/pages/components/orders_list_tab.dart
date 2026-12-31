import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/core/widgets/app_footer.dart';
import 'package:locato/core/error/error_translator.dart';
import 'package:locato/features/orders/domain/entities/order.dart';
import 'package:locato/features/orders/presentation/controllers/order_controller.dart';
import 'package:locato/features/order_payment/presentation/controllers/order_payment_controller.dart';
import 'package:locato/features/orders/presentation/widgets/order_details_bottom_sheet.dart';
import 'package:locato/features/orders/presentation/widgets/order_status_components.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/shop/presentation/widgets/universal_shop_preview_card.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/l10n/app_localizations.dart';

class _OrderDateHeader {
  final DateTime day;
  final int count;
  final double totalAmount;

  const _OrderDateHeader({
    required this.day,
    required this.count,
    required this.totalAmount,
  });
}

class OrdersListTab extends ConsumerWidget {
  final AsyncNotifierProvider<OrderController, List<Order>> provider;
  final bool isShopView;
  final String? highlightOrderId;

  const OrdersListTab({
    super.key,
    required this.provider,
    required this.isShopView,
    this.highlightOrderId,
  });

  bool _hasOwnedShop(WidgetRef ref) {
    final dashboard = ref.watch(shopkeeperDashboardControllerProvider).value;
    final channel = ref.watch(userChannelControllerProvider).value;
    final bId = (dashboard?['businessId'] ??
            dashboard?['shopId'] ??
            dashboard?['id'] ??
            channel?['businessId'] ??
            channel?['shopId'] ??
            channel?['id'])
        ?.toString()
        .trim();
    return bId != null && bId.isNotEmpty && bId != 'null';
  }

  Widget _buildCreateReceiptBanner(
      BuildContext context, ThemeData theme, dynamic l10n) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      child: ElevatedButton.icon(
        onPressed: () => context.push('${AppRoutes.orders}/create-receipt'),
        icon: const Icon(Icons.receipt_long_rounded, size: 18),
        label: Text(
          l10n.createNewReceiptAndOrder,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: theme.colorScheme.primary,
          foregroundColor: theme.colorScheme.onPrimary,
          padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 16),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 0,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final isDark = theme.brightness == Brightness.dark;
    final ordersAsync = ref.watch(provider);
    final canCreateReceipt = isShopView && _hasOwnedShop(ref);

    return ordersAsync.when(
      data: (orders) {
        if (orders.isEmpty) {
          return RefreshIndicator(
            onRefresh: () => ref.read(provider.notifier).fetchOrders(),
            child: ListView(
              padding: const EdgeInsets.all(16),
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                if (canCreateReceipt)
                  _buildCreateReceiptBanner(context, theme, l10n),
                SizedBox(height: MediaQuery.of(context).size.height * 0.2),
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                          isShopView
                              ? Icons.inventory_2_outlined
                              : Icons.shopping_cart_outlined,
                          size: 64,
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.2)),
                      const SizedBox(height: 16),
                      Text(
                        isShopView ? l10n.noOrdersReceived : l10n.noOrdersYet,
                        style: TextStyle(
                            color: theme.colorScheme.onSurface
                                .withValues(alpha: 0.5)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }

        final sortedOrders = List<Order>.from(orders)
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day);
        final yesterday = today.subtract(const Duration(days: 1));
        final locale = Localizations.localeOf(context).toLanguageTag();

        final Map<DateTime, List<Order>> groupedByDate = {};
        for (final order in sortedOrders) {
          final localCreated = order.createdAt.toLocal();
          final dayKey =
              DateTime(localCreated.year, localCreated.month, localCreated.day);
          groupedByDate.putIfAbsent(dayKey, () => []).add(order);
        }

        final dateKeys = groupedByDate.keys.toList()
          ..sort((a, b) => b.compareTo(a));
        final List<Object> entries = [];
        for (final day in dateKeys) {
          final dayOrders = groupedByDate[day]!;
          final activeTotal = dayOrders.where((o) {
            final s = o.status.toUpperCase();
            return s != 'CANCELLED' && s != 'REJECTED';
          }).fold<double>(0.0,
              (sum, o) => sum + (o.grandTotal > 0 ? o.grandTotal : o.subtotal));
          entries.add(_OrderDateHeader(
            day: day,
            count: dayOrders.length,
            totalAmount: activeTotal,
          ));
          entries.addAll(dayOrders);
        }
        entries.add(const AppFooter());

        return RefreshIndicator(
          onRefresh: () => ref.read(provider.notifier).fetchOrders(),
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: entries.length + (canCreateReceipt ? 1 : 0),
            itemBuilder: (context, rawIndex) {
              if (canCreateReceipt && rawIndex == 0) {
                return _buildCreateReceiptBanner(context, theme, l10n);
              }
              final index = canCreateReceipt ? rawIndex - 1 : rawIndex;
              final entry = entries[index];
              if (entry is AppFooter) {
                return entry;
              }
              if (entry is _OrderDateHeader) {
                final String dateLabel;
                if (entry.day == today) {
                  dateLabel =
                      '${l10n.today} • ${DateFormat('MMM dd, yyyy', locale).format(entry.day)}';
                } else if (entry.day == yesterday) {
                  dateLabel =
                      '${l10n.yesterday} • ${DateFormat('MMM dd, yyyy', locale).format(entry.day)}';
                } else {
                  dateLabel = DateFormat('EEEE, MMM dd, yyyy', locale)
                      .format(entry.day);
                }

                final countLabel =
                    '${entry.count} ${entry.count == 1 ? l10n.notificationOrder : l10n.orders}';
                final totalLabel =
                    entry.totalAmount.truncateToDouble() == entry.totalAmount
                        ? '₹${entry.totalAmount.toInt()}'
                        : '₹${entry.totalAmount.toStringAsFixed(2)}';

                return Padding(
                  padding: EdgeInsets.only(top: index == 0 ? 0 : 8, bottom: 10),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: isDark
                          ? theme.colorScheme.primary.withValues(alpha: 0.14)
                          : theme.colorScheme.primary.withValues(alpha: 0.07),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color:
                            theme.colorScheme.primary.withValues(alpha: 0.18),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.calendar_today_rounded,
                          size: 14,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            dateLabel,
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                              color: theme.colorScheme.onSurface,
                            ),
                          ),
                        ),
                        if (isShopView && entry.totalAmount > 0) ...[
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: Colors.green.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              totalLabel,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: isDark
                                    ? Colors.green.shade300
                                    : Colors.green.shade800,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                        ],
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary
                                .withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            countLabel,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }

              final order = entry as Order;
              final isHighlighted = highlightOrderId != null &&
                  highlightOrderId!.isNotEmpty &&
                  order.orderId == highlightOrderId;
              final totalItemsCount =
                  order.items.fold<int>(0, (sum, i) => sum + i.quantity);
              final shortOrderId = order.orderId.length > 6
                  ? order.orderId
                      .substring(order.orderId.length - 6)
                      .toUpperCase()
                  : order.orderId.toUpperCase();
              final orderTotal =
                  order.grandTotal > 0 ? order.grandTotal : order.subtotal;

              return Card(
                elevation: 0,
                margin: const EdgeInsets.only(bottom: 12),
                color: isHighlighted
                    ? theme.colorScheme.primary.withValues(alpha: 0.08)
                    : (isDark ? Colors.grey[900] : Colors.grey[50]),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(
                    color: isHighlighted
                        ? theme.colorScheme.primary
                        : (isDark ? Colors.grey[800]! : Colors.grey[200]!),
                    width: isHighlighted ? 2 : 1,
                  ),
                ),
                child: InkWell(
                  onTap: () {
                    final targetBusinessId = order.businessId.isNotEmpty
                        ? order.businessId
                        : order.shopId;
                    if (targetBusinessId.isNotEmpty &&
                        targetBusinessId != 'null') {
                      ref
                          .read(orderPaymentRepositoryProvider)
                          .fetchShopPaymentDetails(targetBusinessId);
                    }
                    showOrderDetailsBottomSheet(
                        context, ref, order, isShopView, theme);
                  },
                  borderRadius: BorderRadius.circular(16),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Universal Shop Preview Card for Business Info (Logo, Name, Rating, Distance, Status)
                        if (order.businessId.isNotEmpty ||
                            order.shopId.isNotEmpty) ...[
                          UniversalShopPreviewCard(
                            shopId: order.businessId.isNotEmpty
                                ? order.businessId
                                : order.shopId,
                            disableTap: true,
                            fallbackAddress: order.businessAddress,
                            fallbackLatitude: order.businessLat,
                            fallbackLongitude: order.businessLng,
                          ),
                          const SizedBox(height: 10),
                          const Divider(height: 1),
                          const SizedBox(height: 10),
                        ],
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.tag,
                                        size: 13,
                                        color: theme.colorScheme.onSurface
                                            .withValues(alpha: 0.4)),
                                    Text(
                                      shortOrderId,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w900,
                                        fontSize: 13,
                                        color: theme.colorScheme.onSurface
                                            .withValues(alpha: 0.8),
                                        letterSpacing: 0.6,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 6, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: theme.colorScheme.onSurface
                                            .withValues(alpha: 0.06),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        '$totalItemsCount ${totalItemsCount == 1 ? 'item' : 'items'}',
                                        style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                          color: theme.colorScheme.onSurface
                                              .withValues(alpha: 0.7),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  DateFormat('MMM dd, yyyy • hh:mm a', locale)
                                      .format(order.createdAt.toLocal()),
                                  style: TextStyle(
                                    color: theme.colorScheme.onSurface
                                        .withValues(alpha: 0.5),
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  '₹$orderTotal',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w900,
                                    fontSize: 16,
                                    color: theme.colorScheme.primary,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    buildOrderStatusChip(context, order.status),
                                    const SizedBox(width: 4),
                                    Icon(
                                      Icons.chevron_right_rounded,
                                      size: 18,
                                      color: theme.colorScheme.onSurface
                                          .withValues(alpha: 0.4),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) =>
          Center(child: Text(ErrorTranslator.translate(context, e.toString()))),
    );
  }
}
