class CartItem {
  final String id;
  final String productId;
  final String productName;
  final String shopId;
  final String? imageUrl;
  final double price;
  final int quantity;

  CartItem({
    required this.id,
    required this.productId,
    required this.productName,
    required this.shopId,
    this.imageUrl,
    required this.price,
    required this.quantity,
  });

  CartItem copyWith({
    String? id,
    String? productId,
    String? productName,
    String? shopId,
    String? imageUrl,
    double? price,
    int? quantity,
  }) {
    return CartItem(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      shopId: shopId ?? this.shopId,
      imageUrl: imageUrl ?? this.imageUrl,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
    );
  }

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['cartId']?.toString() ?? json['id']?.toString() ?? '',
      productId: json['productId']?.toString() ?? '',
      productName: json['productNameSnapshot'] ?? json['productName'] ?? '',
      shopId: json['businessId']?.toString() ?? json['shopId']?.toString() ?? '',
      imageUrl: json['imageSnapshot'] ?? json['imageUrl'],
      price: (json['priceSnapshot'] as num?)?.toDouble() ?? (json['price'] as num?)?.toDouble() ?? 0.0,
      quantity: (json['quantity'] as num?)?.toInt() ?? 1,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'productId': productId,
    'productName': productName,
    'businessId': shopId,
    'shopId': shopId,
    'imageUrl': imageUrl,
    'price': price,
    'quantity': quantity,
  };
}
