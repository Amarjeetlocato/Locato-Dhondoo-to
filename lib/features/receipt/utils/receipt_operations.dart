import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:screenshot/screenshot.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:locato/features/orders/domain/entities/order.dart';
import 'package:locato/core/api/api_client.dart';
import 'receipt_state_models.dart';

class ReceiptOperations {
  static Future<Order?> saveOrderDetails({
    required BuildContext context,
    required WidgetRef ref,
    required Order currentOrder,
    required String customerName,
    required String customerPhone,
    required String deliveryAddress,
    required double deliveryFee,
    required double subtotal,
    required List<EditableItemRow> editableItems,
  }) async {
    if (customerName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.pleaseEnterCustomerName)),
      );
      return null;
    }
    if (customerPhone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.pleaseEnterCustomerPhone)),
      );
      return null;
    }
    if (editableItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.pleaseAddAtLeastOneItem)),
      );
      return null;
    }
    for (int i = 0; i < editableItems.length; i++) {
      final row = editableItems[i];
      if (row.nameCtrl.text.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(context.l10n.pleaseEnterItemNamePrefix(i + 1))),
        );
        return null;
      }
      if (row.price <= 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Please enter a valid price (> 0) for "${row.nameCtrl.text.trim()}"',
            ),
          ),
        );
        return null;
      }
    }

    try {
      final dio = ref.read(dioProvider);
      final fee = deliveryFee > 0 ? deliveryFee : 0.0;
      final payload = {
        'customerName': customerName,
        'customerPhone': customerPhone,
        'deliveryAddress': deliveryAddress.trim(),
        'subtotal': subtotal,
        'deliveryFee': fee,
        'items': editableItems.map((e) => e.toPayload()).toList(),
      };

      final url =
          '/api/orders/${currentOrder.orderId}/update-order-details?businessId=${currentOrder.businessId}';
      final res = await dio.put(url, data: payload);

      final raw = res.data;
      if (raw is Map) {
        final dataMap = raw.containsKey('data') && raw['data'] is Map
            ? Map<String, dynamic>.from(raw['data'] as Map)
            : Map<String, dynamic>.from(raw as Map);
        return Order.fromJson(dataMap);
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(context.l10n.failedToUpdateReceipt(e.toString()))),
        );
      }
    }
    return null;
  }

  static Future<void> shareReceiptImage({
    required BuildContext context,
    required ScreenshotController screenshotController,
    required Order currentOrder,
  }) async {
    try {
      final imageBytes = await screenshotController.capture(pixelRatio: 2.5);
      if (imageBytes != null) {
        final shopName = ReceiptHelpers.cleanString(currentOrder.businessName);
        final shareText = shopName.isNotEmpty
            ? 'Order Receipt #${currentOrder.orderId} from $shopName'
            : 'Order Receipt #${currentOrder.orderId}';
        final fileName = 'Receipt_${currentOrder.orderId}.png';

        if (kIsWeb) {
          await Share.shareXFiles(
            [
              XFile.fromData(
                imageBytes,
                name: fileName,
                mimeType: 'image/png',
              ),
            ],
            text: shareText,
          );
        } else {
          final tempDir = await getTemporaryDirectory();
          final file = await File('${tempDir.path}/$fileName').create();
          await file.writeAsBytes(imageBytes);

          await Share.shareXFiles(
            [XFile(file.path)],
            text: shareText,
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(context.l10n.couldNotShareReceipt(e.toString()))),
        );
      }
    }
  }
}
