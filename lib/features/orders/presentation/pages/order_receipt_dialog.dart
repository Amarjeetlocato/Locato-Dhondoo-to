import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:intl/intl.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screenshot/screenshot.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:locato/features/orders/domain/entities/order.dart';
import 'package:locato/features/orders/presentation/controllers/order_controller.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/features/shop/presentation/widgets/verified_badge_avatar.dart';
import 'package:locato/features/shop/data/repositories/shop_repository_impl.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/core/widgets/safe_back_button.dart';
import 'package:locato/core/api/api_client.dart';

class _EditableItemRow {
  final String productId;
  final String? imageSnapshot;
  final TextEditingController nameCtrl;
  final TextEditingController priceCtrl;
  int quantity;

  _EditableItemRow({
    required this.productId,
    this.imageSnapshot,
    required String name,
    required String price,
    required this.quantity,
  })  : nameCtrl = TextEditingController(text: name),
        priceCtrl = TextEditingController(text: price);

  double get price => double.tryParse(priceCtrl.text.trim()) ?? 0.0;
  double get totalPrice => price * quantity;

  Map<String, dynamic> toPayload() => {
        'productId': productId,
        if (imageSnapshot != null && imageSnapshot!.isNotEmpty)
          'imageSnapshot': imageSnapshot,
        'productNameSnapshot': nameCtrl.text.trim(),
        'priceSnapshot': price,
        'quantity': quantity,
        'totalPrice': totalPrice,
      };

  void dispose() {
    nameCtrl.dispose();
    priceCtrl.dispose();
  }
}

class OrderReceiptDialog extends ConsumerStatefulWidget {
  final Order order;
  final bool isOwner;
  final VoidCallback? onReceiptSaved;

  const OrderReceiptDialog({
    super.key,
    required this.order,
    this.isOwner = false,
    this.onReceiptSaved,
  });

  static Future<void> show(
    BuildContext context, {
    required Order order,
    bool isOwner = false,
    VoidCallback? onReceiptSaved,
  }) {
    return showDialog<void>(
      context: context,
      builder: (context) => Dialog.fullscreen(
        child: OrderReceiptDialog(
          order: order,
          isOwner: isOwner,
          onReceiptSaved: onReceiptSaved,
        ),
      ),
    );
  }

  @override
  ConsumerState<OrderReceiptDialog> createState() => _OrderReceiptDialogState();
}

class _OrderReceiptDialogState extends ConsumerState<OrderReceiptDialog> {
  final ScreenshotController _screenshotController = ScreenshotController();
  final _customerNameCtrl = TextEditingController();
  final _customerPhoneCtrl = TextEditingController();
  final _deliveryAddressCtrl = TextEditingController();
  final _deliveryFeeCtrl = TextEditingController();

  late Order _currentOrder;
  late List<_EditableItemRow> _editableItems;
  bool _isSaving = false;
  bool _isEditMode = false;

  @override
  void initState() {
    super.initState();
    _currentOrder = widget.order;
    _syncControllersFromOrder(_currentOrder);
  }

  void _syncControllersFromOrder(Order order) {
    final note = order.customerNote ?? '';
    _customerNameCtrl.text = _extractMeta(note, 'Name:');
    _customerPhoneCtrl.text = _cleanString(order.customerPhone);
    final rawAddr = _cleanString(order.deliveryAddress);
    _deliveryAddressCtrl.text =
        rawAddr == 'SELF_PICKUP_STORE' ? '' : rawAddr;
    _deliveryFeeCtrl.text =
        order.deliveryFee > 0 ? _formatNumber(order.deliveryFee) : '';

    _editableItems = order.items
        .map(
          (i) => _EditableItemRow(
            productId: i.productId,
            imageSnapshot: i.imageUrl,
            name: i.productName,
            price: _formatNumber(i.price),
            quantity: i.quantity > 0 ? i.quantity : 1,
          ),
        )
        .toList();
  }

  String _cleanString(String? value) {
    if (value == null) return '';
    final trimmed = value.trim();
    if (trimmed.isEmpty ||
        trimmed.toLowerCase() == 'null' ||
        trimmed.toLowerCase() == 'undefined') {
      return '';
    }
    return trimmed;
  }

  String _firstNonEmpty(List<dynamic> candidates) {
    for (final c in candidates) {
      final cleaned = _cleanString(c?.toString());
      if (cleaned.isNotEmpty) return cleaned;
    }
    return '';
  }

  String _formatNumber(double val) {
    return val.truncateToDouble() == val
        ? val.toInt().toString()
        : val.toStringAsFixed(2);
  }

  String _extractMeta(String note, String key) {
    for (final line in note.split('\n')) {
      if (line.startsWith(key)) {
        return line.replaceFirst(key, '').trim();
      }
    }
    return '';
  }

  String _extractExtraNote(String note) {
    final lines = <String>[];
    for (final line in note.split('\n')) {
      final trimmed = line.trim();
      if (trimmed.isEmpty || trimmed.startsWith('Name:')) continue;
      if (trimmed.startsWith('Note:')) {
        final cleaned = trimmed.replaceFirst('Note:', '').trim();
        if (cleaned.isNotEmpty) lines.add(cleaned);
      } else {
        lines.add(trimmed);
      }
    }
    return lines.join('\n');
  }

  @override
  void dispose() {
    _customerNameCtrl.dispose();
    _customerPhoneCtrl.dispose();
    _deliveryAddressCtrl.dispose();
    _deliveryFeeCtrl.dispose();
    for (final row in _editableItems) {
      row.dispose();
    }
    super.dispose();
  }

  double get _deliveryFee =>
      double.tryParse(_deliveryFeeCtrl.text.trim()) ?? 0.0;

  double get _subtotal =>
      _editableItems.fold(0.0, (sum, row) => sum + row.totalPrice);

  double get _grandTotal => _subtotal + (_deliveryFee > 0 ? _deliveryFee : 0.0);

  int get _totalQuantity =>
      _editableItems.fold(0, (sum, row) => sum + row.quantity);

  String _numberToWords(double amount) {
    final int value = amount.round();
    if (value <= 0) return 'Zero Rupees Only';

    const units = [
      '',
      'One',
      'Two',
      'Three',
      'Four',
      'Five',
      'Six',
      'Seven',
      'Eight',
      'Nine',
      'Ten',
      'Eleven',
      'Twelve',
      'Thirteen',
      'Fourteen',
      'Fifteen',
      'Sixteen',
      'Seventeen',
      'Eighteen',
      'Nineteen',
    ];
    const tens = [
      '',
      '',
      'Twenty',
      'Thirty',
      'Forty',
      'Fifty',
      'Sixty',
      'Seventy',
      'Eighty',
      'Ninety',
    ];

    String convertUnderThousand(int n) {
      if (n == 0) return '';
      if (n < 20) return units[n];
      if (n < 100) return '${tens[n ~/ 10]} ${units[n % 10]}'.trim();
      return '${units[n ~/ 100]} Hundred ${convertUnderThousand(n % 100)}'.trim();
    }

    String convertIndian(int n) {
      if (n == 0) return '';
      final parts = <String>[];
      final crore = n ~/ 10000000;
      n %= 10000000;
      final lakh = n ~/ 100000;
      n %= 100000;
      final thousand = n ~/ 1000;
      n %= 1000;
      if (crore > 0) parts.add('${convertIndian(crore)} Crore');
      if (lakh > 0) parts.add('${convertUnderThousand(lakh)} Lakh');
      if (thousand > 0) parts.add('${convertUnderThousand(thousand)} Thousand');
      if (n > 0) parts.add(convertUnderThousand(n));
      return parts.join(' ').trim();
    }

    return '${convertIndian(value)} Rupees Only';
  }

  Future<void> _saveOrderDetails() async {
    final customerName = _customerNameCtrl.text.trim();
    final customerPhone = _customerPhoneCtrl.text.trim();

    if (customerName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.pleaseEnterCustomerName)),
      );
      return;
    }
    if (customerPhone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.pleaseEnterCustomerPhone)),
      );
      return;
    }
    if (_editableItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.pleaseAddAtLeastOneItem)),
      );
      return;
    }
    for (int i = 0; i < _editableItems.length; i++) {
      final row = _editableItems[i];
      if (row.nameCtrl.text.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.pleaseEnterItemNamePrefix(i + 1))),
        );
        return;
      }
      if (row.price <= 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Please enter a valid price (> 0) for "${row.nameCtrl.text.trim()}"',
            ),
          ),
        );
        return;
      }
    }

    setState(() => _isSaving = true);
    try {
      final dio = ref.read(dioProvider);
      final fee = _deliveryFee > 0 ? _deliveryFee : 0.0;
      final payload = {
        'customerName': customerName,
        'customerPhone': customerPhone,
        'deliveryAddress': _deliveryAddressCtrl.text.trim(),
        'subtotal': _subtotal,
        'deliveryFee': fee,
        'items': _editableItems.map((e) => e.toPayload()).toList(),
      };

      final url =
          '/api/orders/${_currentOrder.orderId}/update-order-details?businessId=${_currentOrder.businessId}';
      final res = await dio.put(url, data: payload);

      Order? updatedOrder;
      final raw = res.data;
      if (raw is Map) {
        final dataMap = raw.containsKey('data') && raw['data'] is Map
            ? Map<String, dynamic>.from(raw['data'] as Map)
            : Map<String, dynamic>.from(raw);
        updatedOrder = Order.fromJson(dataMap);
      }

      if (mounted) {
        setState(() {
          if (updatedOrder != null) {
            _currentOrder = updatedOrder;
          }
          _isSaving = false;
          _isEditMode = false;
        });
        widget.onReceiptSaved?.call();
        ref.read(shopOrdersProvider.notifier).fetchOrders(isBackground: true);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.orderReceiptUpdated),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isSaving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.failedToUpdateReceipt(e.toString()))),
        );
      }
    }
  }

  Future<void> _shareReceiptImage() async {
    try {
      final imageBytes = await _screenshotController.capture(pixelRatio: 2.5);
      if (imageBytes != null) {
        final shopName = _cleanString(_currentOrder.businessName);
        final shareText = shopName.isNotEmpty
            ? 'Order Receipt #${_currentOrder.orderId} from $shopName'
            : 'Order Receipt #${_currentOrder.orderId}';
        final fileName = 'Receipt_${_currentOrder.orderId}.png';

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
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.couldNotShareReceipt(e.toString()))),
        );
      }
    }
  }

  void _addNewItem() {
    setState(() {
      _editableItems.add(
        _EditableItemRow(
          productId: 'MANUAL_${DateTime.now().millisecondsSinceEpoch}',
          name: '',
          price: '',
          quantity: 1,
        ),
      );
    });
  }

  String _formatStatusLabel(String status) {
    switch (status.toUpperCase()) {
      case 'DELIVERED':
        return 'DELIVERED / COMPLETED';
      case 'PAYMENT_CONFIRMED':
        return 'PAYMENT CONFIRMED';
      case 'OUT_FOR_DELIVERY':
        return 'OUT FOR DELIVERY';
      default:
        return status.replaceAll('_', ' ').toUpperCase();
    }
  }

  String _formatFulfillmentLabel(String fulfillmentType) {
    switch (fulfillmentType.toUpperCase()) {
      case 'COUNTER_PICKUP':
      case 'SELF_PICKUP':
      case 'PICKUP':
      case 'STORE_PICKUP':
        return 'COUNTER / PICKUP';
      case 'HOME_DELIVERY':
        return 'HOME DELIVERY';
      default:
        return fulfillmentType.replaceAll('_', ' ').toUpperCase();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? Colors.grey[950] : Colors.grey[200],
      appBar: AppBar(
        title: Text(
          widget.isOwner
              ? (_isEditMode ? context.l10n.editOrderAndReceipt : context.l10n.orderReceiptPreview)
              : context.l10n.orderReceipt,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          if (widget.isOwner && !_isEditMode)
            IconButton(
              icon: const Icon(Icons.edit_note, size: 28, color: Colors.blue),
              tooltip: context.l10n.editItemsDetailsTooltip,
              onPressed: () => setState(() => _isEditMode = true),
            ),
          if (!_isEditMode)
            IconButton(
              icon: const Icon(Icons.share, color: Colors.green),
              tooltip: context.l10n.shareDownloadReceiptTooltip,
              onPressed: _shareReceiptImage,
            ),
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => context.safePop(fallback: '/orders'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (_isEditMode) _buildEditForm(),
            if (!_isEditMode) ...[
              Screenshot(
                controller: _screenshotController,
                child: _buildReceiptTemplate(context),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _shareReceiptImage,
                  icon: const Icon(Icons.download_rounded),
                  label: Text(
                    context.l10n.shareDownloadReceiptBtn,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildEditForm() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.editOrderReceiptDetails,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _customerNameCtrl,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(
              labelText: context.l10n.customerNameRequired,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _customerPhoneCtrl,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
              labelText: context.l10n.customerPhoneRequired,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _deliveryAddressCtrl,
            decoration: InputDecoration(
              labelText: context.l10n.deliveryAddressOptional,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _deliveryFeeCtrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: context.l10n.deliveryChargeOptional,
              border: const OutlineInputBorder(),
            ),
            onChanged: (_) => setState(() {}),
          ),
          const Divider(height: 24),
          SizedBox(
            width: double.infinity,
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: [
                Text(
                  context.l10n.itemsParticulars,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                ElevatedButton.icon(
                  onPressed: _addNewItem,
                  icon: const Icon(Icons.add, size: 16),
                  label: Text(context.l10n.addItem),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade50,
                    foregroundColor: Colors.blue.shade900,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                    visualDensity: VisualDensity.compact,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          ..._editableItems.asMap().entries.map((entry) {
            final idx = entry.key;
            final row = entry.value;

            return Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: row.nameCtrl,
                            textCapitalization: TextCapitalization.words,
                            decoration: InputDecoration(
                              labelText: 'Item #${idx + 1} Name *',
                              border: const OutlineInputBorder(),
                            ),
                            onChanged: (_) => setState(() {}),
                          ),
                        ),
                        if (_editableItems.length > 1)
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              setState(() {
                                final removed = _editableItems.removeAt(idx);
                                removed.dispose();
                              });
                            },
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: row.priceCtrl,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            decoration: const InputDecoration(
                              labelText: 'Unit Price (₹) *',
                              border: OutlineInputBorder(),
                            ),
                            onChanged: (_) => setState(() {}),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade400),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                constraints: const BoxConstraints(
                                  minWidth: 34,
                                  minHeight: 36,
                                ),
                                padding: EdgeInsets.zero,
                                icon: const Icon(
                                  Icons.remove_circle_outline,
                                  size: 20,
                                ),
                                onPressed: row.quantity > 1
                                    ? () => setState(() => row.quantity -= 1)
                                    : null,
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                ),
                                child: Text(
                                  '${row.quantity}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                              IconButton(
                                constraints: const BoxConstraints(
                                  minWidth: 34,
                                  minHeight: 36,
                                ),
                                padding: EdgeInsets.zero,
                                icon: const Icon(
                                  Icons.add_circle_outline,
                                  size: 20,
                                ),
                                onPressed: () =>
                                    setState(() => row.quantity += 1),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${context.l10n.grandTotal} ($_totalQuantity items)',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  '₹${_grandTotal.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _isSaving
                      ? null
                      : () => setState(() => _isEditMode = false),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: Text(
                    context.l10n.cancel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 2,
                child: ElevatedButton.icon(
                  onPressed: _isSaving ? null : _saveOrderDetails,
                  icon: _isSaving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.save),
                  label: Text(
                    _isSaving ? 'Updating...' : context.l10n.saveAndUpdateReceipt,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReceiptTemplate(BuildContext context) {
    final order = _currentOrder;
    final shopName = _cleanString(order.businessName);
    final shopAddress = _cleanString(order.businessAddress);
    final shopPhone = _cleanString(order.businessPhone);
    final shopLogo = _cleanString(order.businessLogo);
    final shopBanner = _cleanString(order.businessBanner);
    final shopId = _cleanString(order.businessId);

    final cachedShop =
        shopId.isNotEmpty ? ShopRepositoryImpl.getCachedShop(shopId) : null;
    final shopAsync =
        shopId.isNotEmpty ? ref.watch(shopDetailControllerProvider(shopId)) : null;
    final resolvedShopData = shopAsync?.value;

    final rawSlug = _firstNonEmpty([
      resolvedShopData?['slug'],
      resolvedShopData?['shopSlug'],
      cachedShop?['slug'],
      cachedShop?['shopSlug'],
    ]);

    final cleanSlug = rawSlug.isNotEmpty
        ? rawSlug
        : (shopId.isNotEmpty ? shopId : _cleanString(order.shopId));
    final qrData = cleanSlug.isNotEmpty ? '$qrBaseUrl/s/$cleanSlug' : '';

    final customerName = _customerNameCtrl.text.trim();
    final customerPhone = _customerPhoneCtrl.text.trim();
    final customerAddress = _deliveryAddressCtrl.text.trim();
    final extraNote = _extractExtraNote(order.customerNote ?? '');
    final localDate = order.createdAt.toLocal();
    final formattedDate = DateFormat('dd/MM/yyyy • hh:mm a').format(localDate);
    final shortOrderId = order.orderId.length > 8
        ? order.orderId.substring(order.orderId.length - 8).toUpperCase()
        : order.orderId.toUpperCase();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.black, width: 2.5),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Top Header Row: 100% Shop Owner Branding
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Top Left: Real Shop Owner Logo
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  VerifiedBadgeAvatar(
                    logoUrl: shopLogo.isNotEmpty ? shopLogo : null,
                    radius: 28,
                    shopId: shopId.isNotEmpty ? shopId : order.shopId,
                    shopName: shopName,
                  ),
                ],
              ),

              // Center: OFFICIAL ORDER RECEIPT + Shop Name, Address, Phone
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Column(
                    children: [
                      const Text(
                        'OFFICIAL ORDER RECEIPT',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          letterSpacing: 1.2,
                          decoration: TextDecoration.underline,
                          color: Colors.black,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      if (shopName.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(
                          shopName.toUpperCase(),
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 18,
                            letterSpacing: 0.4,
                            color: Colors.black,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                      if (shopAddress.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          shopAddress,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.black87,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                      if (shopPhone.isNotEmpty) ...[
                        const SizedBox(height: 3),
                        Text(
                          'Ph: $shopPhone',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ],
                  ),
                ),
              ),

              // Top Right: Shop QR Code (with @slug below so users can search by slug)
              if (qrData.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black, width: 1.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: QrImageView(
                        data: qrData,
                        version: QrVersions.auto,
                        size: 52.0,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      rawSlug.isNotEmpty ? '@$rawSlug' : 'SHOP QR',
                      style: const TextStyle(
                        fontSize: 8,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
            ],
          ),

          const SizedBox(height: 14),
          const Divider(color: Colors.black, thickness: 2),
          const SizedBox(height: 8),

          // Receipt / Order Metadata Block
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'ORDER ID: #$shortOrderId',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  color: Colors.black,
                ),
              ),
              Text(
                formattedDate,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 11,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Colors.black54, width: 0.8),
                ),
                child: Text(
                  _formatStatusLabel(order.status),
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Colors.black45, width: 0.8),
                ),
                child: Text(
                  _formatFulfillmentLabel(order.fulfillmentType),
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),

          if (customerName.isNotEmpty ||
              customerPhone.isNotEmpty ||
              customerAddress.isNotEmpty) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.black26),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (customerName.isNotEmpty)
                    Text(
                      'CUSTOMER NAME  : $customerName',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                        color: Colors.black,
                      ),
                    ),
                  if (customerPhone.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      'CUSTOMER PHONE : $customerPhone',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                  if (customerAddress.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      'ADDRESS        : $customerAddress',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],

          const SizedBox(height: 12),

          // Particulars Table with Shop Banner Watermark
          Stack(
            alignment: Alignment.center,
            children: [
              if (shopBanner.isNotEmpty || shopName.isNotEmpty)
                Opacity(
                  opacity: 0.12,
                  child: Container(
                    height: 160,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: shopBanner.isNotEmpty
                          ? CommonNetworkImage(
                              imageUrl: shopBanner,
                              fit: BoxFit.cover,
                            )
                          : Center(
                              child: Text(
                                shopName.toUpperCase(),
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.black87,
                                  letterSpacing: 2,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                    ),
                  ),
                ),

              Table(
                border: TableBorder.all(color: Colors.black, width: 1.5),
                columnWidths: const {
                  0: FlexColumnWidth(0.9),
                  1: FlexColumnWidth(3.8),
                  2: FlexColumnWidth(1.1),
                  3: FlexColumnWidth(1.8),
                  4: FlexColumnWidth(2.0),
                },
                children: [
                  TableRow(
                    decoration: BoxDecoration(color: Colors.grey.shade200),
                    children: const [
                      Padding(
                        padding: EdgeInsets.all(6),
                        child: Text(
                          '#',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(6),
                        child: Text(
                          'PARTICULARS',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(6),
                        child: Text(
                          'QTY',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(6),
                        child: Text(
                          'RATE',
                          textAlign: TextAlign.right,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(6),
                        child: Text(
                          'AMOUNT',
                          textAlign: TextAlign.right,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                  ..._editableItems.asMap().entries.map((entry) {
                    final index = entry.key + 1;
                    final row = entry.value;
                    return TableRow(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(6),
                          child: Text(
                            '$index',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 11,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(6),
                          child: Text(
                            row.nameCtrl.text.trim(),
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(6),
                          child: Text(
                            '${row.quantity}',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 11,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(6),
                          child: Text(
                            '₹${row.price.toStringAsFixed(2)}',
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              fontSize: 11,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(6),
                          child: Text(
                            '₹${row.totalPrice.toStringAsFixed(2)}',
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    );
                  }),
                  if (_deliveryFee > 0)
                    TableRow(
                      children: [
                        const SizedBox(),
                        const Padding(
                          padding: EdgeInsets.all(6),
                          child: Text(
                            'Delivery Charge',
                            style: TextStyle(
                              fontSize: 11,
                              fontStyle: FontStyle.italic,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.all(6),
                          child: Text(
                            '1',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 11, color: Colors.black),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(6),
                          child: Text(
                            '₹${_deliveryFee.toStringAsFixed(2)}',
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              fontSize: 11,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(6),
                          child: Text(
                            '₹${_deliveryFee.toStringAsFixed(2)}',
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  TableRow(
                    decoration: BoxDecoration(color: Colors.grey.shade100),
                    children: [
                      const SizedBox(),
                      const Padding(
                        padding: EdgeInsets.all(6),
                        child: Text(
                          'TOTAL',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(6),
                        child: Text(
                          '$_totalQuantity',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      const SizedBox(),
                      Padding(
                        padding: const EdgeInsets.all(6),
                        child: Text(
                          '₹${_grandTotal.toStringAsFixed(2)}',
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 12.5,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 14),

          // Footer
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'RUPEES IN WORDS: ${_numberToWords(_grandTotal)}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 11,
                        color: Colors.black,
                      ),
                    ),
                    if (extraNote.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        'NOTE: $extraNote',
                        style: const TextStyle(
                          fontSize: 10.5,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const SizedBox(height: 18),
                  if (shopName.isNotEmpty)
                    Text(
                      'FOR ${shopName.toUpperCase()}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 11,
                        color: Colors.black,
                      ),
                    ),
                  const Text(
                    'Authorized Signature',
                    style: TextStyle(fontSize: 9, color: Colors.black54),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
