class SaleItem {
  final String id;
  final String name;
  final String type; // PRODUCT or SERVICE
  final int quantity;
  final double amount;
  final DateTime soldTime;
  final String? imageUrl;

  const SaleItem({
    required this.id,
    required this.name,
    required this.type,
    required this.quantity,
    required this.amount,
    required this.soldTime,
    this.imageUrl,
  });

  factory SaleItem.fromJson(Map<String, dynamic> json) {
    return SaleItem(
      id: (json['id'] ?? json['saleId'] ?? '').toString(),
      name: json['name']?.toString() ?? '',
      type: json['type']?.toString() ?? 'PRODUCT',
      quantity: (json['quantity'] ?? 0).toInt(),
      amount: (json['amount'] ?? 0.0).toDouble(),
      soldTime: json['soldTime'] != null 
          ? DateTime.parse(json['soldTime'].toString()) 
          : DateTime.now(),
      imageUrl: json['imageUrl']?.toString(),
    );
  }
}
