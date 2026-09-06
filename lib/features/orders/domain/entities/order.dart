class Order {
  final String orderId;
  final String customerId;
  final String shopId;
  final String? sellerUserId;
  final String status;
  final double subtotal;
  final String? customerNote;
  final String? deliveryAddress;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<OrderItem> items;

  Order({
    required this.orderId,
    required this.customerId,
    required this.shopId,
    this.sellerUserId,
    required this.status,
    required this.subtotal,
    this.customerNote,
    this.deliveryAddress,
    required this.createdAt,
    required this.updatedAt,
    required this.items,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      orderId: json['orderId']?.toString() ?? '',
      customerId: json['customerId']?.toString() ?? '',
      shopId: json['shopId']?.toString() ?? '',
      sellerUserId: json['sellerUserId']?.toString() ?? json['shopkeeperId']?.toString(),
      status: json['status'] ?? 'REQUESTED',
      subtotal: (json['subtotal'] as num?)?.toDouble() ?? 0.0,
      customerNote: json['customerNote'],
      deliveryAddress: json['deliveryAddress'],
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : DateTime.now(),
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : DateTime.now(),
      items: (json['items'] as List?)?.map((e) => OrderItem.fromJson(e)).toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() => {
    'orderId': orderId,
    'customerId': customerId,
    'shopId': shopId,
    'sellerUserId': sellerUserId,
    'status': status,
    'subtotal': subtotal,
    'customerNote': customerNote,
    'deliveryAddress': deliveryAddress,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
    'items': items.map((e) => e.toJson()).toList(),
    'isOrder': true,
  };
}

class OrderItem {
  final String productId;
  final String productName;
  final String? imageUrl;
  final double price;
  final int quantity;
  final double totalPrice;

  OrderItem({
    required this.productId,
    required this.productName,
    this.imageUrl,
    required this.price,
    required this.quantity,
    required this.totalPrice,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      productId: json['productId']?.toString() ?? '',
      productName: json['productNameSnapshot'] ?? json['productName'] ?? '',
      imageUrl: json['imageSnapshot'] ?? json['imageUrl'],
      price: (json['priceSnapshot'] as num?)?.toDouble() ?? (json['price'] as num?)?.toDouble() ?? 0.0,
      quantity: json['quantity'] ?? 0,
      totalPrice: (json['totalPrice'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() => {
    'productId': productId,
    'productName': productName,
    'imageUrl': imageUrl,
    'price': price,
    'quantity': quantity,
    'totalPrice': totalPrice,
  };
}
