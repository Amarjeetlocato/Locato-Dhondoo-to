import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:locato/features/orders/domain/entities/order.dart';
import 'package:locato/features/shop/data/repositories/shop_repository_impl.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';

import '../utils/receipt_state_models.dart';
import 'receipt_shop_info.dart';
import 'receipt_customer_info.dart';
import 'receipt_items_table.dart';
import 'receipt_footer_summary.dart';

class ReceiptTemplate extends ConsumerWidget {
  final Order order;
  final TextEditingController customerNameCtrl;
  final TextEditingController customerPhoneCtrl;
  final TextEditingController deliveryAddressCtrl;
  final String Function(String) formatStatusLabel;
  final String Function(String) formatFulfillmentLabel;

  const ReceiptTemplate({
    super.key,
    required this.order,
    required this.customerNameCtrl,
    required this.customerPhoneCtrl,
    required this.deliveryAddressCtrl,
    required this.formatStatusLabel,
    required this.formatFulfillmentLabel,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboard = ref.watch(shopkeeperDashboardControllerProvider).value;
    final cachedShop = order.businessId.isNotEmpty
        ? ShopRepositoryImpl.getCachedShop(order.businessId)
        : null;

    final shopName = ReceiptHelpers.firstNonEmpty([
      order.businessName,
      dashboard?['businessName'],
      dashboard?['shopName'],
      cachedShop?['shopName'],
    ]);
    final shopLogo = ReceiptHelpers.firstNonEmpty([
      order.businessLogo,
      dashboard?['logoUrl'],
      cachedShop?['logoUrl'],
    ]);
    final shopAddress = ReceiptHelpers.firstNonEmpty([
      order.businessAddress,
      dashboard?['address'],
      cachedShop?['address'],
    ]);
    final shopPhone = ReceiptHelpers.firstNonEmpty([
      order.businessPhone,
      dashboard?['mobileNumber'],
      dashboard?['phone'],
      cachedShop?['phone'],
    ]);
    final shopSlug = ReceiptHelpers.firstNonEmpty([
      dashboard?['slug'],
      dashboard?['shopSlug'],
      cachedShop?['slug'],
      cachedShop?['shopSlug'],
    ]);
    final cleanSlug = shopSlug.replaceAll('/', '').trim();

    final shortOrderId = order.orderId.length > 6
        ? order.orderId.substring(order.orderId.length - 6).toUpperCase()
        : order.orderId.toUpperCase();

    final formattedDate =
        DateFormat('dd MMM yyyy, hh:mm a').format(order.createdAt);

    final customerName = customerNameCtrl.text.trim();
    final customerPhone = customerPhoneCtrl.text.trim();
    final customerAddress = deliveryAddressCtrl.text.trim();
    final extraNote = ReceiptHelpers.extractExtraNote(order.customerNote ?? '');
    final numberInWords = ReceiptHelpers.numberToWords(order.grandTotal);

    final qrData = cleanSlug.isNotEmpty
        ? 'https://dhondoo.com/$cleanSlug'
        : (order.businessId.isNotEmpty
            ? 'https://dhondoo.com/shop/${order.businessId}'
            : '');

    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 1. Shop Header & QR Code
          ReceiptShopInfo(
            shopLogo: shopLogo,
            shopId: order.businessId,
            shopName: shopName,
            shopAddress: shopAddress,
            shopPhone: shopPhone,
            qrData: qrData,
            cleanSlug: cleanSlug,
          ),
          const SizedBox(height: 16),
          const Divider(thickness: 1, color: Colors.black12),
          const SizedBox(height: 12),

          // 2. Receipt Customer Info
          ReceiptCustomerInfo(
            shortOrderId: shortOrderId,
            formattedDate: formattedDate,
            customerName: customerName,
            customerPhone: customerPhone,
            customerAddress: customerAddress,
          ),
          const SizedBox(height: 16),

          // 3. Items Table
          ReceiptItemsTable(
            order: order,
            formatNumber: ReceiptHelpers.formatNumber,
          ),

          // 4. Footer Summary
          ReceiptFooterSummary(
            subtotal: order.subtotal,
            deliveryFee: order.deliveryFee,
            grandTotal: order.grandTotal,
            statusLabel: formatStatusLabel(order.status),
            fulfillmentLabel: formatFulfillmentLabel(order.fulfillmentType),
            numberInWords: numberInWords,
            extraNote: extraNote,
            formatNumber: ReceiptHelpers.formatNumber,
          ),
        ],
      ),
    );
  }
}
