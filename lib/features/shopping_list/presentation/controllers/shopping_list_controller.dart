import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/shopping_list_item.dart';
import '../../data/services/list_parser_service.dart';
import 'package:uuid/uuid.dart';

class ShoppingListNotifier extends Notifier<List<ShoppingListItem>> {
  @override
  List<ShoppingListItem> build() => [];

  void setItems(List<ShoppingListItem> items) {
    state = items;
  }

  void addItem(String name, {double quantity = 1, String unit = 'pcs'}) {
    state = [
      ...state,
      ShoppingListItem(
        id: const Uuid().v4(),
        name: name,
        quantity: quantity,
        unit: unit,
      ),
    ];
  }

  void updateItem(String id, {String? name, double? quantity, String? unit}) {
    state = [
      for (final item in state)
        if (item.id == id)
          item.copyWith(name: name, quantity: quantity, unit: unit)
        else
          item,
    ];
  }

  void removeItem(String id) {
    state = state.where((item) => item.id != id).toList();
  }

  void clear() {
    state = [];
  }

  void parseAndSet(String text) {
    final parser = ListParserService();
    state = parser.parseText(text);
  }
}

final shoppingListControllerProvider =
    NotifierProvider<ShoppingListNotifier, List<ShoppingListItem>>(
        ShoppingListNotifier.new);
