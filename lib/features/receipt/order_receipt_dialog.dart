import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:screenshot/screenshot.dart';
import 'package:locato/features/orders/domain/entities/order.dart';
import 'package:locato/features/orders/presentation/controllers/order_controller.dart';
import 'package:locato/core/widgets/safe_back_button.dart';

import 'utils/receipt_state_models.dart';
import 'utils/receipt_operations.dart';
import 'widgets/receipt_action_buttons.dart';
import 'widgets/receipt_edit_form.dart';
import 'widgets/receipt_template.dart';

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
  late List<EditableItemRow> _editableItems;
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
    _customerNameCtrl.text = ReceiptHelpers.extractMeta(note, 'Name:');
    _customerPhoneCtrl.text = ReceiptHelpers.cleanString(order.customerPhone);
    final rawAddr = ReceiptHelpers.cleanString(order.deliveryAddress);
    _deliveryAddressCtrl.text = rawAddr == 'SELF_PICKUP_STORE' ? '' : rawAddr;
    _deliveryFeeCtrl.text = order.deliveryFee > 0
        ? ReceiptHelpers.formatNumber(order.deliveryFee)
        : '';

    _editableItems = order.items
        .map(
          (i) => EditableItemRow(
            productId: i.productId,
            imageSnapshot: i.imageUrl,
            name: i.productName,
            price: ReceiptHelpers.formatNumber(i.price),
            quantity: i.quantity > 0 ? i.quantity : 1,
          ),
        )
        .toList();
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

  Future<void> _handleSaveOrderDetails() async {
    setState(() => _isSaving = true);
    final updatedOrder = await ReceiptOperations.saveOrderDetails(
      context: context,
      ref: ref,
      currentOrder: _currentOrder,
      customerName: _customerNameCtrl.text.trim(),
      customerPhone: _customerPhoneCtrl.text.trim(),
      deliveryAddress: _deliveryAddressCtrl.text.trim(),
      deliveryFee: _deliveryFee,
      subtotal: _subtotal,
      editableItems: _editableItems,
    );

    if (updatedOrder != null && mounted) {
      setState(() {
        _currentOrder = updatedOrder;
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
    if (mounted) {
      setState(() => _isSaving = false);
    }
  }

  void _addNewItem() {
    setState(() {
      _editableItems.add(
        EditableItemRow(
          productId: 'MANUAL_${DateTime.now().millisecondsSinceEpoch}',
          name: '',
          price: '',
          quantity: 1,
        ),
      );
    });
  }

  void _removeItem(int index) {
    setState(() {
      final removed = _editableItems.removeAt(index);
      removed.dispose();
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
              ? (_isEditMode
                  ? context.l10n.editOrderAndReceipt
                  : context.l10n.orderReceiptPreview)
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
              onPressed: () => ReceiptOperations.shareReceiptImage(
                context: context,
                screenshotController: _screenshotController,
                currentOrder: _currentOrder,
              ),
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
            if (_isEditMode)
              ReceiptEditForm(
                customerNameCtrl: _customerNameCtrl,
                customerPhoneCtrl: _customerPhoneCtrl,
                deliveryAddressCtrl: _deliveryAddressCtrl,
                deliveryFeeCtrl: _deliveryFeeCtrl,
                editableItems: _editableItems,
                grandTotal: _grandTotal,
                totalQuantity: _totalQuantity,
                isSaving: _isSaving,
                isOwner: widget.isOwner,
                onAddNewItem: _addNewItem,
                onRemoveItem: _removeItem,
                onCancelEdit: () => setState(() => _isEditMode = false),
                onSaveEdit: _handleSaveOrderDetails,
                onStateChanged: () => setState(() {}),
              ),
            if (!_isEditMode) ...[
              Screenshot(
                controller: _screenshotController,
                child: ReceiptTemplate(
                  order: _currentOrder,
                  customerNameCtrl: _customerNameCtrl,
                  customerPhoneCtrl: _customerPhoneCtrl,
                  deliveryAddressCtrl: _deliveryAddressCtrl,
                  formatStatusLabel: _formatStatusLabel,
                  formatFulfillmentLabel: _formatFulfillmentLabel,
                ),
              ),
              ReceiptActionButtons(
                isOwner: widget.isOwner,
                isEditMode: _isEditMode,
                isSaving: _isSaving,
                onEditPressed: () => setState(() => _isEditMode = true),
                onSharePressed: () => ReceiptOperations.shareReceiptImage(
                  context: context,
                  screenshotController: _screenshotController,
                  currentOrder: _currentOrder,
                ),
                onCancelEdit: () => setState(() => _isEditMode = false),
                onSaveEdit: _handleSaveOrderDetails,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
