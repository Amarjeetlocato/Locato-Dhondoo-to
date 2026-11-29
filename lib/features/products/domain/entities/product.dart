class Product {
  final String id;
  final String productId;
  final String businessId;
  final String name;
  final List<String> images;
  final String description;
  final double price;
  final int quantity;
  final String stock; // AVAILABLE, OUT_OF_STOCK
  final String quality;
  final String orderType;
  final String visibility; // PUBLIC, PRIVATE
  final String badges;
  final String category;

  const Product({
    required this.id,
    required this.productId,
    required this.businessId,
    required this.name,
    required this.images,
    required this.description,
    required this.price,
    required this.quantity,
    this.stock = 'AVAILABLE',
    required this.quality,
    required this.orderType,
    this.visibility = 'PUBLIC',
    required this.badges,
    required this.category,
  });

  /// First/primary display image helper
  String get imageUrl => images.isNotEmpty ? images.first : '';

  factory Product.fromJson(Map<String, dynamic> json) {
    final pid = (json['productId'] ?? json['id'] ?? '').toString();
    final bid = (json['businessId'] ?? json['shopId'] ?? '').toString();
    final pName = (json['name'] ?? json['productName'] ?? '').toString();

    List<String> parseImages(dynamic raw) {
      if (raw is List) {
        return raw.map((e) => e.toString().trim()).where((e) => e.isNotEmpty).toList();
      } else if (raw is String && raw.trim().isNotEmpty) {
        if (raw.startsWith('[') && raw.endsWith(']')) {
          final clean = raw.substring(1, raw.length - 1);
          return clean.split(',').map((e) => e.replaceAll('"', '').replaceAll("'", '').trim()).where((e) => e.isNotEmpty).toList();
        }
        return [raw.trim()];
      }
      return const [];
    }

    final parsedImages = parseImages(json['images'] ?? json['productImages'] ?? json['imageUrls']);
    if (parsedImages.isEmpty && json['image'] != null && json['image'].toString().trim().isNotEmpty) {
      parsedImages.add(json['image'].toString().trim());
    } else if (parsedImages.isEmpty && json['imageUrl'] != null && json['imageUrl'].toString().trim().isNotEmpty) {
      parsedImages.add(json['imageUrl'].toString().trim());
    }

    return Product(
      id: pid,
      productId: pid,
      businessId: bid,
      name: pName,
      images: parsedImages,
      description: (json['description'] ?? json['productDescription'] ?? '').toString(),
      price: (json['price'] ?? json['productPrice'] ?? 0.0).toDouble(),
      quantity: (json['quantity'] ?? 0).toInt(),
      stock: (json['stock'] ?? json['stockStatus'] ?? 'AVAILABLE').toString().toUpperCase(),
      quality: (json['quality'] ?? '').toString(),
      orderType: (json['orderType'] ?? '').toString(),
      visibility: (json['visibility'] ?? 'PUBLIC').toString().toUpperCase(),
      badges: (json['badges'] ?? '').toString(),
      category: (json['category'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'productId': productId,
      'businessId': businessId,
      'name': name,
      'productName': name,
      'images': images,
      'productImages': images,
      'description': description,
      'productDescription': description,
      'price': price,
      'productPrice': price,
      'quantity': quantity,
      'stock': stock,
      'stockStatus': stock,
      'quality': quality,
      'orderType': orderType,
      'visibility': visibility,
      'badges': badges,
      'category': category,
    };
  }

  Product copyWith({
    String? id,
    String? productId,
    String? businessId,
    String? name,
    List<String>? images,
    String? description,
    double? price,
    int? quantity,
    String? stock,
    String? quality,
    String? orderType,
    String? visibility,
    String? badges,
    String? category,
  }) {
    return Product(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      businessId: businessId ?? this.businessId,
      name: name ?? this.name,
      images: images ?? this.images,
      description: description ?? this.description,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      stock: stock ?? this.stock,
      quality: quality ?? this.quality,
      orderType: orderType ?? this.orderType,
      visibility: visibility ?? this.visibility,
      badges: badges ?? this.badges,
      category: category ?? this.category,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Product &&
          runtimeType == other.runtimeType &&
          productId == other.productId &&
          businessId == other.businessId &&
          name == other.name &&
          price == other.price &&
          quantity == other.quantity &&
          stock == other.stock &&
          visibility == other.visibility;

  @override
  int get hashCode =>
      productId.hashCode ^
      businessId.hashCode ^
      name.hashCode ^
      price.hashCode ^
      quantity.hashCode ^
      stock.hashCode ^
      visibility.hashCode;
}
