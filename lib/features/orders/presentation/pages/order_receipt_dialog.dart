import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screenshot/screenshot.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:locato/features/orders/domain/entities/order.dart';
import 'package:locato/features/orders/presentation/controllers/order_controller.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/core/api/api_client.dart';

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

  static void show(
    BuildContext context, {
    required Order order,
    bool isOwner = false,
    VoidCallback? onReceiptSaved,
  }) {
    showDialog(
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

  late List<Map<String, dynamic>> _editableItems;
  double _deliveryFee = 0.0;
  bool _isSaving = false;
  bool _isEditMode = false;

  @override
  void initState() {
    super.initState();
    final note = widget.order.customerNote ?? '';
    _customerNameCtrl.text = note.contains('Name:') 
        ? _extractMeta(note, 'Name:') 
        : 'Customer';
    _customerPhoneCtrl.text = widget.order.customerPhone ?? '';
    _deliveryAddressCtrl.text = widget.order.deliveryAddress ?? '';
    _deliveryFee = widget.order.deliveryFee;

    _editableItems = widget.order.items.map((i) => {
      'productId': i.productId,
      'productNameSnapshot': i.productName,
      'imageSnapshot': i.imageUrl,
      'priceSnapshot': i.price,
      'quantity': i.quantity,
      'totalPrice': i.totalPrice,
    }).toList();
  }

  String _extractMeta(String note, String key) {
    for (final line in note.split('\n')) {
      if (line.startsWith(key)) return line.replaceFirst(key, '').trim();
    }
    return '';
  }

  @override
  void dispose() {
    _customerNameCtrl.dispose();
    _customerPhoneCtrl.dispose();
    _deliveryAddressCtrl.dispose();
    super.dispose();
  }

  double get _subtotal {
    return _editableItems.fold(0.0, (sum, i) {
      final pr = ((i['priceSnapshot']) as num?)?.toDouble() ?? 0.0;
      final qty = ((i['quantity']) as num?)?.toInt() ?? 1;
      return sum + (pr * qty);
    });
  }

  double get _grandTotal => _subtotal + _deliveryFee;

  String _numberToWords(double amount) {
    final int value = amount.round();
    if (value <= 0) return 'Zero Rupees Only';
    
    final units = ['', 'One', 'Two', 'Three', 'Four', 'Five', 'Six', 'Seven', 'Eight', 'Nine', 'Ten',
      'Eleven', 'Twelve', 'Thirteen', 'Fourteen', 'Fifteen', 'Sixteen', 'Seventeen', 'Eighteen', 'Nineteen'];
    final tens = ['', '', 'Twenty', 'Thirty', 'Forty', 'Fifty', 'Sixty', 'Seventy', 'Eighty', 'Ninety'];

    String convertLessThanThousand(int n) {
      if (n < 20) return units[n];
      if (n < 100) return '${tens[n ~/ 10]} ${units[n % 10]}'.trim();
      return '${units[n ~/ 100]} Hundred ${convertLessThanThousand(n % 100)}'.trim();
    }

    if (value < 1000) return '${convertLessThanThousand(value)} Rupees Only';
    if (value < 100000) {
      final thousands = value ~/ 1000;
      final remainder = value % 1000;
      return '${convertLessThanThousand(thousands)} Thousand ${convertLessThanThousand(remainder)} Rupees Only'.trim();
    }
    return '$value Rupees Only';
  }

  Future<void> _saveOrderDetails() async {
    setState(() => _isSaving = true);
    try {
      final dio = ref.read(dioProvider);
      final payload = {
        'customerName': _customerNameCtrl.text.trim(),
        'customerPhone': _customerPhoneCtrl.text.trim(),
        'deliveryAddress': _deliveryAddressCtrl.text.trim(),
        'subtotal': _subtotal,
        'deliveryFee': _deliveryFee,
        'items': _editableItems,
      };

      final url = '/api/orders/${widget.order.orderId}/update-order-details?businessId=${widget.order.businessId}';
      await dio.put(url, data: payload);

      if (mounted) {
        setState(() {
          _isSaving = false;
          _isEditMode = false;
        });
        widget.onReceiptSaved?.call();
        ref.read(shopOrdersProvider.notifier).fetchOrders(isBackground: true);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Order & Receipt updated successfully! 📄'), backgroundColor: Colors.green),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isSaving = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to update receipt: $e')));
      }
    }
  }

  Future<void> _shareReceiptImage() async {
    try {
      final imageBytes = await _screenshotController.capture();
      if (imageBytes != null) {
        final tempDir = await getTemporaryDirectory();
        final file = await File('${tempDir.path}/Receipt_${widget.order.orderId}.png').create();
        await file.writeAsBytes(imageBytes);

        await Share.shareXFiles(
          [XFile(file.path)],
          text: 'Official Order Receipt #${widget.order.orderId} from ${widget.order.businessName ?? "Dhondoo To Store"}',
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Could not share receipt: $e')));
      }
    }
  }

  void _addNewItem() {
    setState(() {
      _editableItems.add({
        'productId': 'CUSTOM_${DateTime.now().millisecondsSinceEpoch}',
        'productNameSnapshot': 'Custom Item',
        'imageSnapshot': '',
        'priceSnapshot': 50.0,
        'quantity': 1,
        'totalPrice': 50.0,
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? Colors.grey[950] : Colors.grey[200],
      appBar: AppBar(
        title: Text(
          widget.isOwner ? (_isEditMode ? 'Edit Order & Receipt ✏️' : 'Order Receipt Preview 📄') : 'Order Receipt 📄',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          if (widget.isOwner && !_isEditMode)
            IconButton(
              icon: const Icon(Icons.edit_note, size: 28, color: Colors.blue),
              tooltip: 'Edit Items / Particulars',
              onPressed: () => setState(() => _isEditMode = true),
            ),
          IconButton(
            icon: const Icon(Icons.share, color: Colors.green),
            tooltip: 'Share / Download Receipt',
            onPressed: _shareReceiptImage,
          ),
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.pop(context),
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
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _shareReceiptImage,
                      icon: const Icon(Icons.download),
                      label: const Text('SHARE / DOWNLOAD RECEIPT 📄', style: TextStyle(fontWeight: FontWeight.bold)),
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
          const Text('Edit Order Details & Particulars:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),
          TextField(
            controller: _customerNameCtrl,
            decoration: const InputDecoration(labelText: 'Customer Name', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _customerPhoneCtrl,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: 'Customer Phone Number', border: OutlineInputBorder()),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _deliveryAddressCtrl,
            decoration: const InputDecoration(labelText: 'Delivery Address', border: OutlineInputBorder()),
          ),
          const Divider(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Items / Particulars:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              ElevatedButton.icon(
                onPressed: _addNewItem,
                icon: const Icon(Icons.add, size: 16),
                label: const Text('Add Particular'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue.shade50, foregroundColor: Colors.blue.shade900),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ..._editableItems.asMap().entries.map((entry) {
            final idx = entry.key;
            final item = entry.value;
            final nameCtrl = TextEditingController(text: item['productNameSnapshot']);
            final priceCtrl = TextEditingController(text: item['priceSnapshot']?.toString());

            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Expanded(
                      flex: 4,
                      child: TextField(
                        controller: nameCtrl,
                        decoration: const InputDecoration(labelText: 'Item Name', border: OutlineInputBorder()),
                        onChanged: (val) => item['productNameSnapshot'] = val,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 2,
                      child: TextField(
                        controller: priceCtrl,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: const InputDecoration(labelText: 'Price (₹)', border: OutlineInputBorder()),
                        onChanged: (val) {
                          final pr = double.tryParse(val) ?? 0.0;
                          item['priceSnapshot'] = pr;
                          item['totalPrice'] = pr * (item['quantity'] as int);
                          setState(() {});
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove_circle_outline),
                          onPressed: () {
                            if ((item['quantity'] as int) > 1) {
                              setState(() {
                                item['quantity'] = (item['quantity'] as int) - 1;
                                item['totalPrice'] = (item['priceSnapshot'] as double) * (item['quantity'] as int);
                              });
                            }
                          },
                        ),
                        Text('${item['quantity']}', style: const TextStyle(fontWeight: FontWeight.bold)),
                        IconButton(
                          icon: const Icon(Icons.add_circle_outline),
                          onPressed: () {
                            setState(() {
                              item['quantity'] = (item['quantity'] as int) + 1;
                              item['totalPrice'] = (item['priceSnapshot'] as double) * (item['quantity'] as int);
                            });
                          },
                        ),
                      ],
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        setState(() {
                          _editableItems.removeAt(idx);
                        });
                      },
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _isSaving ? null : _saveOrderDetails,
                  icon: _isSaving ? const CircularProgressIndicator(color: Colors.white) : const Icon(Icons.save),
                  label: Text(_isSaving ? 'Updating Order...' : 'SAVE & GENERATE RECEIPT 💾', style: const TextStyle(fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 16)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReceiptTemplate(BuildContext context) {
    final order = widget.order;
    final shopName = (order.businessName ?? 'DHONDOO STORE').toUpperCase();
    final shopAddress = order.businessAddress ?? 'Merchant Store Location';
    final shopPhone = order.businessPhone ?? '+91-9876543210';
    final shopLogo = order.businessLogo;
    final shopBanner = order.businessBanner;
    final qrData = 'http://whoamishop.in/s/${order.businessId}';

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black, width: 3),
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Top Header Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Top Left: Platform Logo & SHOP QR Code below it
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.blue.shade800, width: 2),
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/logo.png',
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const Icon(Icons.handshake, size: 28, color: Colors.blue),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black, width: 1.5),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: QrImageView(
                      data: qrData,
                      version: QrVersions.auto,
                      size: 54.0,
                    ),
                  ),
                  const Text('SHOP QR', style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold)),
                ],
              ),

              // Center: ORDER RECEIPT Title, SHOP NAME, Address
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Column(
                    children: [
                      const Text(
                        'ORDER RECEIPT',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, letterSpacing: 1.5, decoration: TextDecoration.underline),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        shopName,
                        style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 20, letterSpacing: 0.5),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        shopAddress,
                        style: const TextStyle(fontSize: 11, color: Colors.black87),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),

              // Top Right: Cell Phone & Business Owner Logo
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text('Cell: $shopPhone', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Container(
                    width: 54,
                    height: 54,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.black, width: 2),
                    ),
                    child: ClipOval(
                      child: (shopLogo != null && shopLogo.isNotEmpty)
                          ? CommonNetworkImage(imageUrl: shopLogo, fit: BoxFit.cover)
                          : Image.asset('assets/images/default_avatar.png', fit: BoxFit.cover, errorBuilder: (_, __, ___) => const Icon(Icons.store, size: 28)),
                    ),
                  ),
                  const Text('OWNER LOGO', style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(color: Colors.black, thickness: 2),
          const SizedBox(height: 8),

          // Metadata Block
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('ORDER ID: #${order.orderId.substring(order.orderId.length > 8 ? order.orderId.length - 8 : 0).toUpperCase()}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              Text('DATE: ${order.createdAt.day}/${order.createdAt.month}/${order.createdAt.year}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            ],
          ),
          const SizedBox(height: 6),
          Text('CUSTOMER NAME : ${_customerNameCtrl.text}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
          Text('CUSTOMER PHONE: ${_customerPhoneCtrl.text}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
          Text('CUSTOMER ID   : ${order.customerId}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
          Text('CUSTOMER LOCATION : ${_deliveryAddressCtrl.text}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
          const SizedBox(height: 12),

          // Particulars Table with Watermark Stack
          Stack(
            alignment: Alignment.center,
            children: [
              // Real Business Banner Image Watermark (or default banner)
              Opacity(
                opacity: 0.18,
                child: Container(
                  height: 180,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: (shopBanner != null && shopBanner.isNotEmpty)
                        ? CommonNetworkImage(imageUrl: shopBanner, fit: BoxFit.cover)
                        : Container(
                            color: Colors.lightBlueAccent,
                            child: Center(
                              child: Text(
                                shopName,
                                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Colors.blue.shade900, letterSpacing: 2),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                  ),
                ),
              ),

              // Particulars Table
              Table(
                border: TableBorder.all(color: Colors.black, width: 2),
                columnWidths: const {
                  0: FlexColumnWidth(4),
                  1: FlexColumnWidth(1),
                  2: FlexColumnWidth(2),
                  3: FlexColumnWidth(2),
                },
                children: [
                  TableRow(
                    decoration: BoxDecoration(color: Colors.grey.shade200),
                    children: const [
                      Padding(padding: EdgeInsets.all(6), child: Text('PARTICULARS', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(6), child: Text('QTY.', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(6), child: Text('UNIT PRICE', textAlign: TextAlign.right, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11))),
                      Padding(padding: EdgeInsets.all(6), child: Text('AMOUNT', textAlign: TextAlign.right, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11))),
                    ],
                  ),
                  ..._editableItems.map((item) {
                    final pr = ((item['priceSnapshot']) as num?)?.toDouble() ?? 0.0;
                    final qty = ((item['quantity']) as num?)?.toInt() ?? 1;
                    final amt = pr * qty;
                    return TableRow(
                      children: [
                        Padding(padding: const EdgeInsets.all(6), child: Text(item['productNameSnapshot'] ?? 'Item', style: const TextStyle(fontSize: 11))),
                        Padding(padding: const EdgeInsets.all(6), child: Text('$qty', textAlign: TextAlign.center, style: const TextStyle(fontSize: 11))),
                        Padding(padding: const EdgeInsets.all(6), child: Text('₹${pr.toStringAsFixed(2)}', textAlign: TextAlign.right, style: const TextStyle(fontSize: 11))),
                        Padding(padding: const EdgeInsets.all(6), child: Text('₹${amt.toStringAsFixed(2)}', textAlign: TextAlign.right, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold))),
                      ],
                    );
                  }),
                  if (_deliveryFee > 0)
                    TableRow(
                      children: [
                        const Padding(padding: EdgeInsets.all(6), child: Text('Uber Direct Delivery Fee', style: TextStyle(fontSize: 11, fontStyle: FontStyle.italic))),
                        const Padding(padding: EdgeInsets.all(6), child: Text('1', textAlign: TextAlign.center, style: TextStyle(fontSize: 11))),
                        Padding(padding: const EdgeInsets.all(6), child: Text('₹${_deliveryFee.toStringAsFixed(2)}', textAlign: TextAlign.right, style: const TextStyle(fontSize: 11))),
                        Padding(padding: const EdgeInsets.all(6), child: Text('₹${_deliveryFee.toStringAsFixed(2)}', textAlign: TextAlign.right, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold))),
                      ],
                    ),
                  TableRow(
                    decoration: BoxDecoration(color: Colors.grey.shade100),
                    children: [
                      const Padding(padding: EdgeInsets.all(6), child: Text('TOTAL', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
                      const SizedBox(),
                      const SizedBox(),
                      Padding(padding: const EdgeInsets.all(6), child: Text('₹${_grandTotal.toStringAsFixed(2)}', textAlign: TextAlign.right, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13, color: Colors.red))),
                    ],
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Footer
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('RUPPES IN WORDS: ${_numberToWords(_grandTotal)}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11)),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const SizedBox(height: 20),
                  Text('FOR $shopName', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11)),
                  const Text('Authorized Signature', style: TextStyle(fontSize: 9, color: Colors.grey)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
