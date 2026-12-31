double? _toNullableDouble(dynamic value) {
  if (value == null) return null;
  if (value is num) return value.toDouble();
  return double.tryParse(value.toString().trim());
}

double _toDouble(dynamic value, {double fallback = 0.0}) =>
    _toNullableDouble(value) ?? fallback;

int _toInt(dynamic value, {int fallback = 1}) {
  if (value == null) return fallback;
  if (value is num) return value.toInt();
  return int.tryParse(value.toString().trim()) ?? fallback;
}

class Order {
  final String orderId;
  final String customerId;
  final String? customerName;
  final String? customerLogo;
  final String? customerPhone;
  final String shopId;
  final String businessId;
  final String? businessName;
  final String? businessLogo;
  final String? businessBanner;
  final String? businessAddress;
  final String? businessPhone;
  final double? businessLat;
  final double? businessLng;
  final double? customerLat;
  final double? customerLng;
  final String fulfillmentType;
  final double deliveryFee;
  final String? sellerUserId;
  final String status;
  final double subtotal;
  final String? customerNote;
  final String? deliveryAddress;
  final String? deliveryPartner;
  final String? trackingId;
  final String? deliveryStatus;
  final String? deliveryBoyName;
  final String? deliveryBoyPhone;
  final double? deliveryBoyLat;
  final double? deliveryBoyLng;
  final String? estimatedDeliveryTime;
  final String? dispatchApiUrl;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<OrderItem> items;

  Order({
    required this.orderId,
    required this.customerId,
    this.customerName,
    this.customerLogo,
    this.customerPhone,
    required this.shopId,
    required this.businessId,
    this.businessName,
    this.businessLogo,
    this.businessBanner,
    this.businessAddress,
    this.businessPhone,
    this.businessLat,
    this.businessLng,
    this.customerLat,
    this.customerLng,
    this.fulfillmentType = 'HOME_DELIVERY',
    this.deliveryFee = 0.0,
    this.sellerUserId,
    required this.status,
    required this.subtotal,
    this.customerNote,
    this.deliveryAddress,
    this.deliveryPartner,
    this.trackingId,
    this.deliveryStatus,
    this.deliveryBoyName,
    this.deliveryBoyPhone,
    this.deliveryBoyLat,
    this.deliveryBoyLng,
    this.estimatedDeliveryTime,
    this.dispatchApiUrl,
    required this.createdAt,
    required this.updatedAt,
    required this.items,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    final orderId =
        (json['orderId'] ?? json['order_id'] ?? json['id'] ?? json['_id'])
                ?.toString() ??
            '';
    final customerId = (json['customerId'] ??
                json['customer_id'] ??
                json['userId'] ??
                json['user_id'])
            ?.toString() ??
        '';
    final businessId = (json['businessId'] ??
                json['business_id'] ??
                json['shopId'] ??
                json['shop_id'])
            ?.toString() ??
        '';

    final rawCreatedAt =
        json['createdAt'] ?? json['created_at'] ?? json['createdDate'];
    final rawUpdatedAt =
        json['updatedAt'] ?? json['updated_at'] ?? json['updatedDate'];

    final dynamic rawItems =
        json['items'] ?? json['orderItems'] ?? json['order_items'];
    final List<OrderItem> parsedItems = rawItems is List
        ? rawItems
            .whereType<Map>()
            .map((e) => OrderItem.fromJson(Map<String, dynamic>.from(e)))
            .toList()
        : const <OrderItem>[];

    return Order(
      orderId: orderId,
      customerId: customerId,
      customerName: (json['customerName'] ??
              json['customer_name'] ??
              json['customerNameSnapshot'] ??
              json['userName'] ??
              json['fullName'])
          ?.toString(),
      customerLogo: (json['customerLogoUrl'] ??
              json['customerLogo'] ??
              json['customer_logo'] ??
              json['customerLogoSnapshot'] ??
              json['userLogo'] ??
              json['avatarUrl'])
          ?.toString(),
      customerPhone:
          (json['customerPhone'] ?? json['customer_phone'] ?? json['phone'])
              ?.toString(),
      shopId: businessId,
      businessId: businessId,
      businessName: (json['businessName'] ??
              json['business_name'] ??
              json['businessNameSnapshot'] ??
              json['shopName'])
          ?.toString(),
      businessLogo: (json['businessLogoUrl'] ??
              json['businessLogo'] ??
              json['business_logo'] ??
              json['businessLogoSnapshot'] ??
              json['shopLogo'] ??
              json['logoUrl'])
          ?.toString(),
      businessBanner: (json['bannerUrl'] ??
              json['businessBanner'] ??
              json['business_banner'] ??
              json['businessBannerSnapshot'])
          ?.toString(),
      businessAddress: (json['businessAddress'] ??
              json['business_address'] ??
              json['shopAddress'])
          ?.toString(),
      businessPhone:
          (json['businessPhone'] ?? json['business_phone'] ?? json['shopPhone'])
              ?.toString(),
      businessLat: _toNullableDouble(
          json['businessLat'] ?? json['business_lat'] ?? json['shopLat']),
      businessLng: _toNullableDouble(
          json['businessLng'] ?? json['business_lng'] ?? json['shopLng']),
      customerLat:
          _toNullableDouble(json['customerLat'] ?? json['customer_lat']),
      customerLng:
          _toNullableDouble(json['customerLng'] ?? json['customer_lng']),
      fulfillmentType: (json['fulfillmentType'] ??
                  json['fulfillment_type'] ??
                  json['deliveryType'])
              ?.toString() ??
          'HOME_DELIVERY',
      deliveryFee: _toDouble(
          json['deliveryFee'] ?? json['delivery_fee'] ?? json['shippingFee']),
      sellerUserId: (json['sellerUserId'] ??
              json['seller_user_id'] ??
              json['shopkeeperId'] ??
              json['shopkeeper_id'])
          ?.toString(),
      status: (json['status'] ?? json['orderStatus'] ?? json['order_status'])
              ?.toString() ??
          'REQUESTED',
      subtotal:
          _toDouble(json['subtotal'] ?? json['total'] ?? json['totalAmount']),
      customerNote:
          (json['customerNote'] ?? json['customer_note'] ?? json['notes'])
              ?.toString(),
      deliveryAddress: (json['deliveryAddress'] ??
              json['delivery_address'] ??
              json['address'])
          ?.toString(),
      deliveryPartner: (json['deliveryPartner'] ??
              json['delivery_partner'] ??
              json['courierPartner'])
          ?.toString(),
      trackingId: (json['trackingId'] ??
              json['tracking_id'] ??
              json['courierTrackingId'])
          ?.toString(),
      deliveryStatus:
          (json['deliveryStatus'] ?? json['delivery_status'])?.toString(),
      deliveryBoyName: (json['deliveryBoyName'] ??
              json['delivery_boy_name'] ??
              json['riderName'])
          ?.toString(),
      deliveryBoyPhone: (json['deliveryBoyPhone'] ??
              json['delivery_boy_phone'] ??
              json['riderPhone'])
          ?.toString(),
      deliveryBoyLat: _toNullableDouble(json['deliveryBoyLat'] ??
          json['delivery_boy_lat'] ??
          json['riderLat']),
      deliveryBoyLng: _toNullableDouble(json['deliveryBoyLng'] ??
          json['delivery_boy_lng'] ??
          json['riderLng']),
      estimatedDeliveryTime: (json['estimatedDeliveryTime'] ??
              json['estimated_delivery_time'] ??
              json['eta'])
          ?.toString(),
      dispatchApiUrl: (json['dispatchApiUrl'] ??
              json['dispatch_api_url'] ??
              json['trackingUrl'] ??
              json['tracking_url'] ??
              json['trackingLink'] ??
              json['tracking_link'] ??
              json['uberTrackingUrl'] ??
              json['uber_tracking_url'] ??
              json['trackingPageUrl'] ??
              json['tracking_page_url'])
          ?.toString(),
      createdAt: rawCreatedAt != null
          ? DateTime.tryParse(rawCreatedAt.toString()) ?? DateTime.now()
          : DateTime.now(),
      updatedAt: rawUpdatedAt != null
          ? DateTime.tryParse(rawUpdatedAt.toString()) ?? DateTime.now()
          : DateTime.now(),
      items: parsedItems,
    );
  }

  /// Calculates grand total including subtotal and delivery fee
  double get grandTotal => subtotal + (deliveryFee > 0 ? deliveryFee : 0.0);

  Map<String, dynamic> toJson() => {
        'orderId': orderId,
        'order_id': orderId,
        'customerId': customerId,
        'customer_id': customerId,
        if (customerName != null) 'customerName': customerName,
        if (customerLogo != null) 'customerLogoUrl': customerLogo,
        if (customerLogo != null) 'customerLogo': customerLogo,
        'businessId': shopId,
        'business_id': shopId,
        'shopId': shopId,
        'shop_id': shopId,
        if (businessName != null) 'businessName': businessName,
        if (businessLogo != null) 'businessLogoUrl': businessLogo,
        if (businessLogo != null) 'businessLogo': businessLogo,
        if (businessBanner != null) 'bannerUrl': businessBanner,
        if (businessBanner != null) 'businessBanner': businessBanner,
        'sellerUserId': sellerUserId,
        'status': status,
        'orderStatus': status,
        'subtotal': subtotal,
        'fulfillmentType': fulfillmentType,
        'fulfillment_type': fulfillmentType,
        'deliveryFee': deliveryFee,
        'delivery_fee': deliveryFee,
        if (customerNote != null) 'customerNote': customerNote,
        if (customerNote != null) 'customer_note': customerNote,
        if (deliveryAddress != null) 'deliveryAddress': deliveryAddress,
        if (deliveryAddress != null) 'delivery_address': deliveryAddress,
        if (deliveryPartner != null) 'deliveryPartner': deliveryPartner,
        if (deliveryPartner != null) 'delivery_partner': deliveryPartner,
        if (trackingId != null) 'trackingId': trackingId,
        if (trackingId != null) 'tracking_id': trackingId,
        if (deliveryStatus != null) 'deliveryStatus': deliveryStatus,
        if (deliveryStatus != null) 'delivery_status': deliveryStatus,
        if (deliveryBoyName != null) 'deliveryBoyName': deliveryBoyName,
        if (deliveryBoyPhone != null) 'deliveryBoyPhone': deliveryBoyPhone,
        if (estimatedDeliveryTime != null)
          'estimatedDeliveryTime': estimatedDeliveryTime,
        if (dispatchApiUrl != null) 'dispatchApiUrl': dispatchApiUrl,
        if (dispatchApiUrl != null) 'dispatch_api_url': dispatchApiUrl,
        if (dispatchApiUrl != null) 'trackingUrl': dispatchApiUrl,
        if (dispatchApiUrl != null) 'tracking_url': dispatchApiUrl,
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
      productId:
          (json['productId'] ?? json['product_id'] ?? json['id'])?.toString() ??
              '',
      productName: (json['productNameSnapshot'] ??
                  json['productName'] ??
                  json['product_name'] ??
                  json['name'])
              ?.toString() ??
          '',
      imageUrl: (json['imageSnapshot'] ??
              json['imageUrl'] ??
              json['image_url'] ??
              json['image'])
          ?.toString(),
      price: _toDouble(json['priceSnapshot'] ?? json['price']),
      quantity: _toInt(json['quantity']),
      totalPrice:
          _toDouble(json['totalPrice'] ?? json['total_price'] ?? json['total']),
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
