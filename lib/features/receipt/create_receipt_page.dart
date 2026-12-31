import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/widgets/safe_back_button.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/core/error/error_translator.dart';
import 'package:locato/features/orders/presentation/controllers/order_controller.dart';
import 'package:locato/features/receipt/order_receipt_dialog.dart';
import 'package:locato/features/shop/data/repositories/shop_repository_impl.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/shop/presentation/widgets/verified_badge_avatar.dart';

class _ReceiptDraftItem {
  String productId;
  String? imageSnapshot;
  final TextEditingController nameCtrl;
  final TextEditingController priceCtrl;
  int quantity;

  _ReceiptDraftItem({
    String? productId,
    this.imageSnapshot,
    String name = '',
    String price = '',
  })  : productId =
            productId ?? 'MANUAL_${DateTime.now().millisecondsSinceEpoch}',
        nameCtrl = TextEditingController(text: name),
        priceCtrl = TextEditingController(text: price),
        quantity = 1;

  double get price => double.tryParse(priceCtrl.text.trim()) ?? 0.0;
  double get totalPrice => price * quantity;

  Map<String, dynamic> toPayload() => {
        'productId': productId,
        if (imageSnapshot != null && imageSnapshot!.isNotEmpty)
          'imageSnapshot': imageSnapshot,
        'productNameSnapshot': nameCtrl.text.trim(),
        'priceSnapshot': price,
        'quantity': quantity,
      };

  void dispose() {
    nameCtrl.dispose();
    priceCtrl.dispose();
  }
}

class CreateReceiptPage extends ConsumerStatefulWidget {
  const CreateReceiptPage({super.key});

  @override
  ConsumerState<CreateReceiptPage> createState() => _CreateReceiptPageState();
}

class _CreateReceiptPageState extends ConsumerState<CreateReceiptPage> {
  final _formKey = GlobalKey<FormState>();
  final _customerNameCtrl = TextEditingController();
  final _customerPhoneCtrl = TextEditingController();
  final _deliveryAddressCtrl = TextEditingController();
  final _deliveryFeeCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();

  final List<_ReceiptDraftItem> _items = [_ReceiptDraftItem()];

  String _fulfillmentType = 'COUNTER_PICKUP';
  String _selectedStatus = 'DELIVERED';
  bool _isSubmitting = false;

  @override
  void dispose() {
    _customerNameCtrl.dispose();
    _customerPhoneCtrl.dispose();
    _deliveryAddressCtrl.dispose();
    _deliveryFeeCtrl.dispose();
    _noteCtrl.dispose();
    for (final item in _items) {
      item.dispose();
    }
    super.dispose();
  }

  String _clean(dynamic val) {
    if (val == null) return '';
    final str = val.toString().trim();
    if (str.isEmpty ||
        str.toLowerCase() == 'null' ||
        str.toLowerCase() == 'undefined') {
      return '';
    }
    return str;
  }

  String _firstNonEmpty(List<dynamic> candidates) {
    for (final c in candidates) {
      final cleaned = _clean(c);
      if (cleaned.isNotEmpty) return cleaned;
    }
    return '';
  }

  double get _subtotal =>
      _items.fold(0.0, (sum, item) => sum + item.totalPrice);

  double get _deliveryFee => _fulfillmentType == 'HOME_DELIVERY'
      ? (double.tryParse(_deliveryFeeCtrl.text.trim()) ?? 0.0)
      : 0.0;

  double get _grandTotal => _subtotal + (_deliveryFee > 0 ? _deliveryFee : 0.0);

  int get _totalQuantity => _items.fold(0, (sum, item) => sum + item.quantity);

  void _addBlankItem() {
    setState(() {
      _items.add(_ReceiptDraftItem());
    });
  }

  Future<void> _pickFromShopCatalog(String businessId) async {
    try {
      final dashboard = ref.read(shopkeeperDashboardControllerProvider).value;
      dynamic rawProducts = dashboard?['products'];
      if (rawProducts is! List || rawProducts.isEmpty) {
        final detail =
            await ref.read(shopRepositoryProvider).getShopDetail(businessId);
        rawProducts = detail['products'];
      }
      final products = (rawProducts is List)
          ? rawProducts
              .whereType<Map>()
              .map((e) => Map<String, dynamic>.from(e))
              .toList()
          : <Map<String, dynamic>>[];
      if (!mounted) return;

      if (products.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.noProductsInCatalogYet),
          ),
        );
        return;
      }

      await showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (ctx) => DraggableScrollableSheet(
          initialChildSize: 0.55,
          minChildSize: 0.35,
          maxChildSize: 0.85,
          expand: false,
          builder: (_, scrollCtrl) => Column(
            children: [
              const SizedBox(height: 12),
              const Text(
                'Pick Product from Your Shop',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const Divider(),
              Expanded(
                child: ListView.separated(
                  controller: scrollCtrl,
                  itemCount: products.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (_, index) {
                    final p = products[index];
                    final pId = _firstNonEmpty([p['productId'], p['id']]);
                    final pName = _firstNonEmpty([
                      p['productName'],
                      p['name'],
                      p['title'],
                    ]);
                    final rawPrice = p['sellingPrice'] ?? p['price'];
                    final priceNum = rawPrice is num
                        ? rawPrice.toDouble()
                        : (double.tryParse(rawPrice?.toString() ?? '') ?? 0.0);
                    final img = _firstNonEmpty([
                      p['imageUrl'],
                      if (p['images'] is List &&
                          (p['images'] as List).isNotEmpty)
                        (p['images'] as List).first,
                    ]);

                    return ListTile(
                      title: Text(
                        pName,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: priceNum > 0
                          ? Text('₹${priceNum.toStringAsFixed(2)}')
                          : null,
                      trailing: const Icon(Icons.add_circle_outline),
                      onTap: () {
                        Navigator.pop(ctx);
                        if (pName.isEmpty) return;
                        setState(() {
                          final emptyIdx = _items.indexWhere(
                            (row) =>
                                row.nameCtrl.text.trim().isEmpty &&
                                row.priceCtrl.text.trim().isEmpty,
                          );
                          final priceText = priceNum > 0
                              ? (priceNum.truncateToDouble() == priceNum
                                  ? priceNum.toInt().toString()
                                  : priceNum.toStringAsFixed(2))
                              : '';
                          if (emptyIdx != -1) {
                            _items[emptyIdx].productId = pId.isNotEmpty
                                ? pId
                                : _items[emptyIdx].productId;
                            _items[emptyIdx].imageSnapshot = img;
                            _items[emptyIdx].nameCtrl.text = pName;
                            _items[emptyIdx].priceCtrl.text = priceText;
                          } else {
                            _items.add(
                              _ReceiptDraftItem(
                                productId: pId.isNotEmpty ? pId : null,
                                imageSnapshot: img,
                                name: pName,
                                price: priceText,
                              ),
                            );
                          }
                        });
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content:
                  Text(context.l10n.couldNotLoadShopProducts(e.toString()))),
        );
      }
    }
  }

  Future<void> _submit({
    required String businessId,
    required String businessName,
    required String businessLogo,
    required String businessBanner,
    required String businessPhone,
    required String businessAddress,
  }) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    for (int i = 0; i < _items.length; i++) {
      final item = _items[i];
      if (item.nameCtrl.text.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(context.l10n.pleaseEnterItemNamePrefix(i + 1))),
        );
        return;
      }
      if (item.price <= 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Please enter price (> 0) for "${item.nameCtrl.text.trim()}"',
            ),
          ),
        );
        return;
      }
    }

    setState(() => _isSubmitting = true);
    try {
      final createdOrder =
          await ref.read(shopOrdersProvider.notifier).createReceiptOrder(
                businessId: businessId,
                customerName: _customerNameCtrl.text.trim(),
                customerPhone: _customerPhoneCtrl.text.trim(),
                items: _items.map((e) => e.toPayload()).toList(),
                fulfillmentType: _fulfillmentType,
                deliveryAddress: _fulfillmentType == 'HOME_DELIVERY'
                    ? _deliveryAddressCtrl.text.trim()
                    : null,
                deliveryFee: _deliveryFee,
                status: _selectedStatus,
                note: _noteCtrl.text.trim(),
                businessName: businessName,
                businessLogo: businessLogo,
                businessBanner: businessBanner,
                businessPhone: businessPhone,
                businessAddress: businessAddress,
              );

      if (!mounted) return;
      final navigator = Navigator.of(context);
      navigator.pop();
      await OrderReceiptDialog.show(
        navigator.context,
        order: createdOrder,
        isOwner: true,
      );
    } catch (e) {
      if (mounted) {
        setState(() => _isSubmitting = false);
        final errText = getDioError(e);
        final lower = errText.toLowerCase();
        final isLimitError = lower.contains('limit') ||
            lower.contains('subscrib') ||
            lower.contains('plan') ||
            errText.toUpperCase().contains('LIMIT');

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.failedToCreateReceiptOrder(
                ErrorTranslator.translate(context, errText))),
            backgroundColor: isLimitError ? Colors.amber.shade900 : null,
            action: isLimitError
                ? SnackBarAction(
                    label: 'UPGRADE PLAN ⚡',
                    textColor: Colors.amber.shade100,
                    onPressed: () => context.push(AppRoutes.subscriptionPlans),
                  )
                : null,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dashboard = ref.watch(shopkeeperDashboardControllerProvider).value;
    final userChannel = ref.watch(userChannelControllerProvider).value;

    final businessId = _firstNonEmpty([
      dashboard?['businessId'],
      dashboard?['shopId'],
      dashboard?['id'],
      userChannel?['businessId'],
      userChannel?['shopId'],
      userChannel?['id'],
    ]);

    final cachedShop = businessId.isNotEmpty
        ? ShopRepositoryImpl.getCachedShop(businessId)
        : null;

    final businessName = _firstNonEmpty([
      dashboard?['businessName'],
      dashboard?['shopName'],
      dashboard?['name'],
      userChannel?['businessName'],
      userChannel?['shopName'],
      cachedShop?['shopName'],
      cachedShop?['businessName'],
    ]);
    final businessLogo = _firstNonEmpty([
      dashboard?['logoUrl'],
      userChannel?['logoUrl'],
      cachedShop?['logoUrl'],
    ]);
    final businessBanner = _firstNonEmpty([
      dashboard?['bannerUrl'],
      userChannel?['bannerUrl'],
      cachedShop?['bannerUrl'],
    ]);
    final businessPhone = _firstNonEmpty([
      dashboard?['mobileNumber'],
      dashboard?['phone'],
      userChannel?['mobileNumber'],
      userChannel?['phone'],
      cachedShop?['phone'],
      cachedShop?['mobileNumber'],
    ]);
    final businessAddress = _firstNonEmpty([
      dashboard?['address'],
      userChannel?['address'],
      cachedShop?['address'],
    ]);

    if (businessId.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(context.l10n.createReceipt)),
        body: const Center(
          child: Padding(
            padding: EdgeInsets.all(24.0),
            child: Text(
              'Please create or select your shop first before creating receipts.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        leading: const SafeBackButton(fallbackRoute: '/orders'),
        title: Text(
          context.l10n.createReceiptAndOrder,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Shop Owner Identity Preview (Strict shopkeeper details only)
            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(color: theme.colorScheme.outlineVariant),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    VerifiedBadgeAvatar(
                      logoUrl: businessLogo.isNotEmpty ? businessLogo : null,
                      radius: 26,
                      shopId: businessId,
                      shopName: businessName,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (businessName.isNotEmpty)
                            Text(
                              businessName,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          if (businessAddress.isNotEmpty) ...[
                            const SizedBox(height: 2),
                            Text(
                              businessAddress,
                              style: TextStyle(
                                fontSize: 12,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                          if (businessPhone.isNotEmpty) ...[
                            const SizedBox(height: 2),
                            Text(
                              businessPhone,
                              style: TextStyle(
                                fontSize: 12,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Customer Details Section
            Text(
              context.l10n.customerDetails,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _customerNameCtrl,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: context.l10n.customerNameRequired,
                prefixIcon: const Icon(Icons.person_outline),
                border: const OutlineInputBorder(),
              ),
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? context.l10n.enterCustomerName
                  : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _customerPhoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: context.l10n.customerPhoneRequired,
                prefixIcon: const Icon(Icons.phone_outlined),
                border: const OutlineInputBorder(),
              ),
              validator: (v) {
                final clean = (v ?? '').replaceAll(RegExp(r'[^0-9]'), '');
                if (clean.length < 10) {
                  return context.l10n.enterValidPhone;
                }
                return null;
              },
            ),
            const SizedBox(height: 12),

            // Order Type
            Row(
              children: [
                Expanded(
                  child: ChoiceChip(
                    label: Center(
                      child: Text(
                        context.l10n.counterPickup,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    selected: _fulfillmentType == 'COUNTER_PICKUP',
                    onSelected: (_) =>
                        setState(() => _fulfillmentType = 'COUNTER_PICKUP'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ChoiceChip(
                    label: Center(
                      child: Text(
                        context.l10n.homeDelivery,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    selected: _fulfillmentType == 'HOME_DELIVERY',
                    onSelected: (_) =>
                        setState(() => _fulfillmentType = 'HOME_DELIVERY'),
                  ),
                ),
              ],
            ),
            if (_fulfillmentType == 'HOME_DELIVERY') ...[
              const SizedBox(height: 12),
              TextFormField(
                controller: _deliveryAddressCtrl,
                decoration: InputDecoration(
                  labelText: context.l10n.deliveryAddressRequired,
                  prefixIcon: const Icon(Icons.location_on_outlined),
                  border: const OutlineInputBorder(),
                ),
                validator: (v) {
                  if (_fulfillmentType == 'HOME_DELIVERY' &&
                      (v == null || v.trim().isEmpty)) {
                    return context.l10n.deliveryAddressRequired;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _deliveryFeeCtrl,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: context.l10n.deliveryChargeOptional,
                  prefixIcon: const Icon(Icons.local_shipping_outlined),
                  border: const OutlineInputBorder(),
                ),
                onChanged: (_) => setState(() {}),
              ),
            ],
            const SizedBox(height: 12),

            // Order Status Selection
            Text(
              context.l10n.orderPaymentStatus,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              children: [
                ChoiceChip(
                  label: Text(context.l10n.deliveredPaid),
                  selected: _selectedStatus == 'DELIVERED',
                  onSelected: (_) =>
                      setState(() => _selectedStatus = 'DELIVERED'),
                ),
                ChoiceChip(
                  label: Text(context.l10n.statusPaymentConfirmed),
                  selected: _selectedStatus == 'PAYMENT_CONFIRMED',
                  onSelected: (_) =>
                      setState(() => _selectedStatus = 'PAYMENT_CONFIRMED'),
                ),
                ChoiceChip(
                  label: Text(context.l10n.acceptedPending),
                  selected: _selectedStatus == 'ACCEPTED',
                  onSelected: (_) =>
                      setState(() => _selectedStatus = 'ACCEPTED'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _noteCtrl,
              decoration: InputDecoration(
                labelText: context.l10n.noteOptional,
                prefixIcon: const Icon(Icons.notes_outlined),
                border: const OutlineInputBorder(),
              ),
            ),
            const Divider(height: 28),

            // Items Section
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
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextButton.icon(
                        onPressed: () => _pickFromShopCatalog(businessId),
                        icon: const Icon(Icons.inventory_2_outlined, size: 16),
                        label: Text(context.l10n.catalogLabel),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 6,
                          ),
                          visualDensity: VisualDensity.compact,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                      ),
                      const SizedBox(width: 6),
                      ElevatedButton.icon(
                        onPressed: _addBlankItem,
                        icon: const Icon(Icons.add, size: 16),
                        label: Text(context.l10n.addItem),
                        style: ElevatedButton.styleFrom(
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
                ],
              ),
            ),
            const SizedBox(height: 10),
            ..._items.asMap().entries.map((entry) {
              final idx = entry.key;
              final item = entry.value;
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: item.nameCtrl,
                              textCapitalization: TextCapitalization.words,
                              decoration: InputDecoration(
                                labelText:
                                    context.l10n.itemIndexNameRequired(idx + 1),
                                border: const OutlineInputBorder(),
                              ),
                              onChanged: (_) => setState(() {}),
                            ),
                          ),
                          if (_items.length > 1)
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                setState(() {
                                  final removed = _items.removeAt(idx);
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
                              controller: item.priceCtrl,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                decimal: true,
                              ),
                              decoration: InputDecoration(
                                labelText: context.l10n.unitPriceRequired,
                                border: const OutlineInputBorder(),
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
                                  onPressed: item.quantity > 1
                                      ? () => setState(() => item.quantity -= 1)
                                      : null,
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 4,
                                  ),
                                  child: Text(
                                    '${item.quantity}',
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
                                      setState(() => item.quantity += 1),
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
            // Summary Card
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest
                    .withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: theme.colorScheme.outlineVariant),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(context.l10n.subtotalItemsCount(_totalQuantity)),
                      Text(
                        '₹${_subtotal.toStringAsFixed(2)}',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  if (_deliveryFee > 0) ...[
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(context.l10n.deliveryChargeLabel),
                        Text(
                          '₹${_deliveryFee.toStringAsFixed(2)}',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ],
                  const Divider(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        context.l10n.grandTotal,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        '₹${_grandTotal.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 18,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _isSubmitting
                    ? null
                    : () => _submit(
                          businessId: businessId,
                          businessName: businessName,
                          businessLogo: businessLogo,
                          businessBanner: businessBanner,
                          businessPhone: businessPhone,
                          businessAddress: businessAddress,
                        ),
                icon: _isSubmitting
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Icon(Icons.receipt_long),
                label: Text(
                  _isSubmitting
                      ? context.l10n.creatingOrderAndReceipt
                      : context.l10n.createOrderAndGenerateReceipt,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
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
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
