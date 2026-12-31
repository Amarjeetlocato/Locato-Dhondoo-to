class ShoppingListItem {
  final String id;
  final String name;
  final double quantity;
  final String unit;

  ShoppingListItem({
    required this.id,
    required this.name,
    this.quantity = 1,
    this.unit = 'pcs',
  });

  ShoppingListItem copyWith({
    String? name,
    double? quantity,
    String? unit,
  }) {
    return ShoppingListItem(
      id: this.id,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'quantity': quantity,
        'unit': unit,
      };
}
