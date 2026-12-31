import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../controllers/shopping_list_controller.dart';
import '../../domain/entities/shopping_list_item.dart';
import 'package:locato/l10n/app_localizations.dart';

import 'package:locato/core/widgets/modular_components.dart';

class ListReviewPage extends ConsumerWidget {
  const ListReviewPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(shoppingListControllerProvider);
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.reviewList),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep_outlined),
            onPressed: () {
              ref.read(shoppingListControllerProvider.notifier).clear();
              Navigator.pop(context);
            },
            tooltip: l10n.clearCart,
          ),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showAddItemDialog(context, ref),
          ),
        ],
      ),
      body: items.isEmpty
          ? Center(child: Text(l10n.noDataFound))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              separatorBuilder: (context, index) => const Divider(),
              itemBuilder: (context, index) {
                final item = items[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: Material(
                    color: Colors.transparent,
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 4),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                            color: Colors.grey.withValues(alpha: 0.2)),
                      ),
                      onTap: () => _showEditItemDialog(context, ref, item),
                      title: Text(
                        item.name,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      subtitle: Text(
                        UnitTranslator.translate(context, item.unit),
                        style: TextStyle(
                            color: theme.colorScheme.onSurface
                                .withValues(alpha: 0.6)),
                      ),
                      trailing: Container(
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainerHighest
                              .withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              icon: const Icon(Icons.remove, size: 20),
                              onPressed: item.quantity > 1
                                  ? () => ref
                                      .read(shoppingListControllerProvider
                                          .notifier)
                                      .updateItem(
                                        item.id,
                                        quantity: item.quantity - 1,
                                      )
                                  : null,
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 4),
                              child: Text(
                                item.quantity % 1 == 0
                                    ? item.quantity.toInt().toString()
                                    : item.quantity.toString(),
                                style: const TextStyle(
                                    fontSize: 15, fontWeight: FontWeight.bold),
                              ),
                            ),
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              icon: const Icon(Icons.add, size: 20),
                              onPressed: () => ref
                                  .read(shoppingListControllerProvider.notifier)
                                  .updateItem(
                                    item.id,
                                    quantity: item.quantity + 1,
                                  ),
                            ),
                            const VerticalDivider(
                                width: 1, indent: 10, endIndent: 10),
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              icon: const Icon(Icons.delete_outline,
                                  size: 20, color: Colors.red),
                              onPressed: () => ref
                                  .read(shoppingListControllerProvider.notifier)
                                  .removeItem(item.id),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ElevatedButton(
            onPressed: items.isEmpty
                ? null
                : () {
                    // Trigger product search
                    context.push('/shopping-list/results');
                  },
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 50),
              backgroundColor: theme.colorScheme.onSurface,
              foregroundColor: theme.colorScheme.surface,
            ),
            child: Text(l10n.search.toUpperCase(),
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
        ),
      ),
    );
  }

  void _showAddItemDialog(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final nameController = TextEditingController();
    final qtyController = TextEditingController(text: '1');
    final unitController = TextEditingController(text: l10n.unitPcs);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.addItem),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
                controller: nameController,
                decoration: InputDecoration(labelText: l10n.productName)),
            Row(
              children: [
                Expanded(
                    child: TextField(
                        controller: qtyController,
                        decoration: InputDecoration(labelText: l10n.qty),
                        keyboardType: TextInputType.number)),
                const SizedBox(width: 10),
                Expanded(
                    child: TextField(
                        controller: unitController,
                        decoration: InputDecoration(labelText: l10n.unit))),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancel)),
          TextButton(
            onPressed: () {
              if (nameController.text.isNotEmpty) {
                ref.read(shoppingListControllerProvider.notifier).addItem(
                      nameController.text,
                      quantity: double.tryParse(qtyController.text) ?? 1.0,
                      unit: unitController.text,
                    );
                Navigator.pop(context);
              }
            },
            child: Text(l10n.save),
          ),
        ],
      ),
    );
  }

  void _showEditItemDialog(
      BuildContext context, WidgetRef ref, ShoppingListItem item) {
    final l10n = AppLocalizations.of(context)!;
    final nameController = TextEditingController(text: item.name);
    final qtyController = TextEditingController(text: item.quantity.toString());
    final unitController = TextEditingController(
        text: UnitTranslator.translate(context, item.unit));

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.editItem),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
                controller: nameController,
                decoration: InputDecoration(labelText: l10n.productName)),
            Row(
              children: [
                Expanded(
                    child: TextField(
                        controller: qtyController,
                        decoration: InputDecoration(labelText: l10n.qty),
                        keyboardType: TextInputType.number)),
                const SizedBox(width: 10),
                Expanded(
                    child: TextField(
                        controller: unitController,
                        decoration: InputDecoration(labelText: l10n.unit))),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancel)),
          TextButton(
            onPressed: () {
              if (nameController.text.isNotEmpty) {
                ref.read(shoppingListControllerProvider.notifier).updateItem(
                      item.id,
                      name: nameController.text,
                      quantity: double.tryParse(qtyController.text) ?? 1.0,
                      unit: unitController.text,
                    );
                Navigator.pop(context);
              }
            },
            child: Text(l10n.update),
          ),
        ],
      ),
    );
  }
}
