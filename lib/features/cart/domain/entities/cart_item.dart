class CartItem {
  final String id;
  final String productId;
  final String productName;
  final String shopId;
  final String? imageUrl;
  final String? businessName;
  final String? businessLogo;
  final double price;
  final int quantity;

  CartItem({
    required this.id,
    required this.productId,
    required this.productName,
    required this.shopId,
    this.imageUrl,
    this.businessName,
    this.businessLogo,
    required this.price,
    required this.quantity,
  });

  CartItem copyWith({
    String? id,
    String? productId,
    String? productName,
    String? shopId,
    String? imageUrl,
    String? businessName,
    String? businessLogo,
    double? price,
    int? quantity,
  }) {
    return CartItem(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      shopId: shopId ?? this.shopId,
      imageUrl: imageUrl ?? this.imageUrl,
      businessName: businessName ?? this.businessName,
      businessLogo: businessLogo ?? this.businessLogo,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
    );
  }

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['cartId']?.toString() ?? json['id']?.toString() ?? '',
      productId: json['productId']?.toString() ?? '',
      productName: json['productNameSnapshot'] ?? json['productName'] ?? '',
      shopId:
          json['businessId']?.toString() ?? json['shopId']?.toString() ?? '',
      imageUrl: json['imageSnapshot'] ?? json['imageUrl'],
      businessName: json['businessNameSnapshot'] ??
          json['businessName'] ??
          json['shopName'],
      businessLogo: json['businessLogoUrl'] ??
          json['businessLogoSnapshot'] ??
          json['businessLogo'] ??
          json['shopLogo'] ??
          json['logoUrl'],
      price: (json['priceSnapshot'] as num?)?.toDouble() ??
          (json['price'] as num?)?.toDouble() ??
          0.0,
      quantity: (json['quantity'] as num?)?.toInt() ?? 1,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'cartId': id,
        'productId': productId,
        'productName': productName,
        'productNameSnapshot': productName,
        'businessId': shopId,
        'shopId': shopId,
        'imageUrl': imageUrl,
        'imageSnapshot': imageUrl,
        'businessNameSnapshot': businessName,
        'businessLogoUrl': businessLogo,
        'businessLogoSnapshot': businessLogo,
        'businessLogo': businessLogo,
        'price': price,
        'priceSnapshot': price,
        'quantity': quantity,
      };
}
