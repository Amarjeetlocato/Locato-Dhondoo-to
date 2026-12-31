import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:locato/core/utils/navigation_launcher.dart';
import 'package:locato/core/widgets/common_circle_avatar.dart';
import 'package:locato/features/orders/domain/entities/order.dart';
import 'package:locato/features/orders/presentation/pages/customer/customer_order_actions.dart';
import 'package:locato/features/orders/presentation/pages/shopkeeper/shopkeeper_order_actions.dart';
import 'package:locato/features/orders/presentation/widgets/order_status_components.dart';
import 'package:locato/features/shell/presentation/special/avatar/customer_avatar_widget.dart';
import 'package:locato/features/shop/presentation/widgets/universal_shop_preview_card.dart';
import 'package:locato/l10n/app_localizations.dart';

void showOrderDetailsBottomSheet(
  BuildContext context,
  WidgetRef ref,
  Order order,
  bool isShopView,
  ThemeData theme,
) {
  final isDark = theme.brightness == Brightness.dark;
  final locale = Localizations.localeOf(context).toLanguageTag();
  final l10n = AppLocalizations.of(context)!;
  final shortOrderId = order.orderId.length > 6
      ? order.orderId.substring(order.orderId.length - 6).toUpperCase()
      : order.orderId.toUpperCase();
  final orderTotal = order.grandTotal > 0 ? order.grandTotal : order.subtotal;

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) => Consumer(
      builder: (context, ref, _) {
        return DraggableScrollableSheet(
          initialChildSize: 0.85,
          minChildSize: 0.4,
          maxChildSize: 0.95,
          builder: (_, scrollController) {
            return Container(
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1E293B) : Colors.white,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                children: [
                  // Top Drag Handle
                  const SizedBox(height: 12),
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Sheet Header
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              CommonCircleAvatar(
                                order.businessLogo,
                                radius: 18,
                                placeholderAsset:
                                    'assets/images/default_logo.png',
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (order.businessName != null &&
                                        order.businessName!
                                            .trim()
                                            .isNotEmpty) ...[
                                      Text(
                                        order.businessName!.trim(),
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                          color: theme.colorScheme.onSurface,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 2),
                                    ],
                                    Row(
                                      children: [
                                        Icon(Icons.tag,
                                            size: 13,
                                            color: theme.colorScheme.onSurface
                                                .withValues(alpha: 0.5)),
                                        const SizedBox(width: 2),
                                        Text(
                                          shortOrderId,
                                          style: TextStyle(
                                            fontWeight: FontWeight.w900,
                                            fontSize: 14,
                                            letterSpacing: 0.8,
                                            color: theme.colorScheme.onSurface
                                                .withValues(alpha: 0.8),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            buildOrderStatusChip(context, order.status),
                            const SizedBox(width: 12),
                            IconButton(
                              icon: const Icon(Icons.close_rounded),
                              onPressed: () => Navigator.pop(ctx),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 24),

                  // Scrollable Body
                  Expanded(
                    child: ListView(
                      controller: scrollController,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      children: [
                        // Universal Shop Preview Card (Logo, Verified Badge, Rating, Followers, Distance, Status)
                        if (order.businessId.isNotEmpty ||
                            order.shopId.isNotEmpty) ...[
                          UniversalShopPreviewCard(
                            shopId: order.businessId.isNotEmpty
                                ? order.businessId
                                : order.shopId,
                            fallbackAddress: order.businessAddress,
                            fallbackLatitude: order.businessLat,
                            fallbackLongitude: order.businessLng,
                          ),
                          const SizedBox(height: 14),
                        ],

                        // Date & Time
                        Row(
                          children: [
                            Icon(Icons.access_time,
                                size: 14,
                                color: theme.colorScheme.onSurface
                                    .withValues(alpha: 0.4)),
                            const SizedBox(width: 6),
                            Text(
                              DateFormat('MMM dd, yyyy • hh:mm a', locale)
                                  .format(order.createdAt.toLocal()),
                              style: TextStyle(
                                  color: theme.colorScheme.onSurface
                                      .withValues(alpha: 0.6),
                                  fontSize: 12),
                            ),
                          ],
                        ),

                        // Customer Info if shop view
                        if (isShopView) ...[
                          Builder(
                            builder: (_) {
                              String cName = '';
                              for (final line
                                  in (order.customerNote ?? '').split('\n')) {
                                if (line.startsWith('Name:')) {
                                  cName = line.replaceFirst('Name:', '').trim();
                                  break;
                                }
                              }
                              final cPhone = (order.customerPhone ?? '').trim();
                              if (cName.isEmpty && cPhone.isEmpty) {
                                return const SizedBox.shrink();
                              }
                              final label = [
                                if (cName.isNotEmpty) cName,
                                if (cPhone.isNotEmpty) cPhone,
                              ].join(' • ');
                              return Padding(
                                padding: const EdgeInsets.only(top: 8),
                                child: Row(
                                  children: [
                                    const CustomerAvatarWidget(
                                      radius: 12,
                                      showName: false,
                                      showBadge: true,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        label,
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                          color: theme.colorScheme.onSurface
                                              .withValues(alpha: 0.8),
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ],

                        const SizedBox(height: 16),
                        const Divider(height: 1),
                        const SizedBox(height: 16),

                        // Items List
                        Text(l10n.orderItems,
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: theme.colorScheme.onSurface)),
                        const SizedBox(height: 8),
                        ...order.items.map((item) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 6),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 6, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: theme.colorScheme.onSurface
                                                .withValues(alpha: 0.06),
                                            borderRadius:
                                                BorderRadius.circular(4),
                                          ),
                                          child: Text(
                                            '${item.quantity}x',
                                            style: TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.bold,
                                                color: theme
                                                    .colorScheme.onSurface
                                                    .withValues(alpha: 0.7)),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: Text(
                                            item.productName,
                                            style: TextStyle(
                                                color:
                                                    theme.colorScheme.onSurface,
                                                fontWeight: FontWeight.w500,
                                                fontSize: 13),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text('₹${item.totalPrice}',
                                      style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: theme.colorScheme.onSurface,
                                          fontSize: 13)),
                                ],
                              ),
                            )),

                        const SizedBox(height: 16),
                        const Divider(height: 1),
                        const SizedBox(height: 12),

                        // Total Price Breakdown
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.receipt_long_outlined,
                                    size: 18,
                                    color: theme.colorScheme.onSurface
                                        .withValues(alpha: 0.5)),
                                const SizedBox(width: 6),
                                Text(l10n.total,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15)),
                              ],
                            ),
                            Text('₹$orderTotal',
                                style: TextStyle(
                                    fontWeight: FontWeight.w900,
                                    color: theme.colorScheme.primary,
                                    fontSize: 20)),
                          ],
                        ),

                        // Delivery Address & Map Navigation
                        if (order.deliveryAddress != null) ...[
                          const SizedBox(height: 16),
                          InkWell(
                            onTap: () {
                              final targetLat = isShopView
                                  ? order.customerLat
                                  : order.businessLat;
                              final targetLng = isShopView
                                  ? order.customerLng
                                  : order.businessLng;
                              final targetName = isShopView
                                  ? 'Customer Delivery #$shortOrderId'
                                  : (order.businessName ?? 'Shop Location');
                              final targetAddress = isShopView
                                  ? order.deliveryAddress
                                  : (order.businessAddress ??
                                      order.deliveryAddress);

                              NavigationLauncher.navigateToDestination(
                                latitude: targetLat ?? 0.0,
                                longitude: targetLng ?? 0.0,
                                name: targetName,
                                address: targetAddress,
                              );
                            },
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: theme.colorScheme.onSurface
                                    .withValues(alpha: 0.03),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                    color: Colors.blue.withValues(alpha: 0.2)),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.location_on,
                                      size: 18, color: Colors.blue),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          isShopView
                                              ? l10n.deliverToCustomer
                                              : l10n.deliveryAddressLabel,
                                          style: const TextStyle(
                                              fontSize: 10,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.blue),
                                        ),
                                        Text(
                                          order.deliveryAddress!,
                                          style: TextStyle(
                                              fontSize: 12,
                                              color: theme.colorScheme.onSurface
                                                  .withValues(alpha: 0.8)),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: Colors.blue.shade50,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(Icons.directions,
                                            size: 12, color: Colors.blue),
                                        const SizedBox(width: 2),
                                        Text(l10n.maps,
                                            style: const TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.blue)),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],

                        const SizedBox(height: 16),
                        OrderProgressStepper(status: order.status),
                        const SizedBox(height: 16),

                        // Action Buttons
                        if (isShopView)
                          ShopkeeperOrderActions(order: order)
                        else
                          CustomerOrderActions(order: order),

                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    ),
  );
}
