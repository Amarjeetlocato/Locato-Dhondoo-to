import 'package:flutter/material.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import '../utils/receipt_state_models.dart';
import 'receipt_action_buttons.dart';

class ReceiptEditForm extends StatelessWidget {
  final TextEditingController customerNameCtrl;
  final TextEditingController customerPhoneCtrl;
  final TextEditingController deliveryAddressCtrl;
  final TextEditingController deliveryFeeCtrl;
  final List<EditableItemRow> editableItems;
  final double grandTotal;
  final int totalQuantity;
  final bool isSaving;
  final bool isOwner;
  final VoidCallback onAddNewItem;
  final Function(int) onRemoveItem;
  final VoidCallback onCancelEdit;
  final VoidCallback onSaveEdit;
  final VoidCallback onStateChanged;

  const ReceiptEditForm({
    super.key,
    required this.customerNameCtrl,
    required this.customerPhoneCtrl,
    required this.deliveryAddressCtrl,
    required this.deliveryFeeCtrl,
    required this.editableItems,
    required this.grandTotal,
    required this.totalQuantity,
    required this.isSaving,
    required this.isOwner,
    required this.onAddNewItem,
    required this.onRemoveItem,
    required this.onCancelEdit,
    required this.onSaveEdit,
    required this.onStateChanged,
  });

  @override
  Widget build(BuildContext context) {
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
            controller: customerNameCtrl,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(
              labelText: context.l10n.customerNameRequired,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: customerPhoneCtrl,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
              labelText: context.l10n.customerPhoneRequired,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: deliveryAddressCtrl,
            decoration: InputDecoration(
              labelText: context.l10n.deliveryAddressOptional,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: deliveryFeeCtrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: context.l10n.deliveryChargeOptional,
              border: const OutlineInputBorder(),
            ),
            onChanged: (_) => onStateChanged(),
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
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 15),
                ),
                ElevatedButton.icon(
                  onPressed: onAddNewItem,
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
          ...editableItems.asMap().entries.map((entry) {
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
                            onChanged: (_) => onStateChanged(),
                          ),
                        ),
                        if (editableItems.length > 1)
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => onRemoveItem(idx),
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
                            onChanged: (_) => onStateChanged(),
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
                                    ? () {
                                        row.quantity -= 1;
                                        onStateChanged();
                                      }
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
                                onPressed: () {
                                  row.quantity += 1;
                                  onStateChanged();
                                },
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
                  '${context.l10n.grandTotal} ($totalQuantity items)',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  '₹${grandTotal.toStringAsFixed(2)}',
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
          ReceiptActionButtons(
            isOwner: isOwner,
            isEditMode: true,
            isSaving: isSaving,
            onEditPressed: () {},
            onSharePressed: () {},
            onCancelEdit: onCancelEdit,
            onSaveEdit: onSaveEdit,
          ),
        ],
      ),
    );
  }
}
