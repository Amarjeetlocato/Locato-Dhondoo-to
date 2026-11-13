import 'package:locato/features/notifications/domain/entities/notification_type.dart';
import 'package:locato/features/shop/data/repositories/shop_repository_impl.dart';

class NotificationModel {
  final String notificationId;
  final String userId;
  final String title;
  final String message;
  final String? imageUrl;
  final String? targetId;
  final String? targetType;
  
  // Metadata for Rich Cards
  final String? shopId;
  final String? shopName;
  final String? shopLogo;
  final String? shopBanner;
  
  final String? productId;
  final String? productName;
  final String? productImage;
  final String? productPrice;
  
  final String? serviceId;
  final String? serviceName;
  final String? serviceThumbnail;
  final String? serviceCharge;
  
  final String? reelId;
  final String? reelThumbnail;
  
  final String? senderId;
  final String? senderName;
  final String? senderLogo;

  final NotificationType type;
  final bool isRead;
  final bool isDeleted;
  final DateTime createdAt;
  final DateTime? updatedAt;

  NotificationModel({
    required this.notificationId,
    required this.userId,
    required this.title,
    required this.message,
    this.imageUrl,
    this.targetId,
    this.targetType,
    this.shopId,
    this.shopName,
    this.shopLogo,
    this.shopBanner,
    this.productId,
    this.productName,
    this.productImage,
    this.productPrice,
    this.serviceId,
    this.serviceName,
    this.serviceThumbnail,
    this.serviceCharge,
    this.reelId,
    this.reelThumbnail,
    this.senderId,
    this.senderName,
    this.senderLogo,
    this.type = NotificationType.SYSTEM,
    this.isRead = false,
    this.isDeleted = false,
    required this.createdAt,
    this.updatedAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
      // Metadata Parsing with Modular Cache Enrichment
      final resolvedShopId = (json['shopId'] ?? json['channelEmail'] ?? json['shop']?['id'] ?? json['shop']?['shopId'])?.toString();
      final cachedShop = (resolvedShopId != null && resolvedShopId.isNotEmpty) ? ShopRepositoryImpl.getCachedShop(resolvedShopId) : null;

      final sName = (json['shopName'] ?? json['shop']?['shopName'] ?? json['shop']?['fullName'] ?? cachedShop?['shopName'] ?? cachedShop?['businessName'])?.toString();
      final sLogo = (json['shopLogo'] ?? json['shop']?['logoUrl'] ?? json['shop']?['imageUrl'] ?? cachedShop?['logoUrl'])?.toString();
      final sBanner = (json['shopBanner'] ?? json['shop']?['bannerUrl'] ?? cachedShop?['bannerUrl'])?.toString();

      return NotificationModel(
        notificationId: (json['notificationId'] ?? json['id'] ?? '').toString(),
        userId: (json['userId'] ?? '').toString(),
        title: (json['title'] ?? '').toString(),
        message: (json['message'] ?? '').toString(),
        imageUrl: (json['imageUrl'] ?? json['bannerUrl'] ?? json['productImage'] ?? json['serviceImage'] ?? json['reelThumbnail'] ?? json['mediaUrl'])?.toString(),
        targetId: (json['targetId'] ?? json['chatId'] ?? json['conversationId'] ?? json['shopId'] ?? json['productId'] ?? json['serviceId'] ?? json['reelId'] ?? json['orderId'])?.toString(),
        targetType: (json['targetType'] ?? json['type'])?.toString(),
        
        shopId: resolvedShopId,
        shopName: sName,
        shopLogo: sLogo,
        shopBanner: sBanner,
      
      productId: (json['productId'] ?? json['product']?['id'])?.toString(),
      productName: (json['productName'] ?? json['product']?['name'] ?? json['product']?['productName'])?.toString(),
      productImage: (json['productImage'] ?? json['product']?['imageUrl'])?.toString(),
      productPrice: (json['productPrice'] ?? json['product']?['price'] ?? json['product']?['productPrice'])?.toString(),
      
      serviceId: (json['serviceId'] ?? json['service']?['id'])?.toString(),
      serviceName: (json['serviceName'] ?? json['service']?['name'] ?? json['service']?['serviceName'])?.toString(),
      serviceThumbnail: (json['serviceThumbnail'] ?? json['service']?['thumbnailUrl'] ?? json['service']?['imageUrl'])?.toString(),
      serviceCharge: (json['serviceCharge'] ?? json['service']?['price'])?.toString(),
      
      reelId: (json['reelId'] ?? json['reel']?['id'])?.toString(),
      reelThumbnail: (json['reelThumbnail'] ?? json['reel']?['thumbnailUrl'] ?? json['reel']?['imageUrl'])?.toString(),
      
      senderId: (json['senderId'] ?? json['fromUserId'] ?? json['userId'])?.toString(),
      senderName: (json['senderName'] ?? json['sender']?['fullName'] ?? json['sender']?['userName'])?.toString(),
      senderLogo: (json['senderLogo'] ?? json['sender']?['imageUrl'] ?? json['sender']?['logoUrl'])?.toString(),
      
      type: NotificationType.values.firstWhere(
        (e) => e.name == json['type']?.toString().toUpperCase(),
        orElse: () => NotificationType.SYSTEM,
      ),
      isRead: json['isRead'] ?? false,
      isDeleted: json['isDeleted'] ?? false,
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt']) 
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null ? DateTime.parse(json['updatedAt']) : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'notificationId': notificationId,
    'userId': userId,
    'title': title,
    'message': message,
    'imageUrl': imageUrl,
    'targetId': targetId,
    'targetType': targetType,
    'shopId': shopId,
    'shopName': shopName,
    'shopLogo': shopLogo,
    'shopBanner': shopBanner,
    'productId': productId,
    'productName': productName,
    'productImage': productImage,
    'productPrice': productPrice,
    'serviceId': serviceId,
    'serviceName': serviceName,
    'serviceThumbnail': serviceThumbnail,
    'serviceCharge': serviceCharge,
    'reelId': reelId,
    'reelThumbnail': reelThumbnail,
    'senderId': senderId,
    'senderName': senderName,
    'senderLogo': senderLogo,
    'type': type.name,
    'isRead': isRead,
    'isDeleted': isDeleted,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt?.toIso8601String(),
  };

  NotificationModel copyWith({
    String? notificationId,
    String? userId,
    String? title,
    String? message,
    String? imageUrl,
    String? targetId,
    String? targetType,
    String? shopId,
    String? shopName,
    String? shopLogo,
    String? shopBanner,
    String? productId,
    String? productName,
    String? productImage,
    String? productPrice,
    String? serviceId,
    String? serviceName,
    String? serviceThumbnail,
    String? serviceCharge,
    String? reelId,
    String? reelThumbnail,
    String? senderId,
    String? senderName,
    String? senderLogo,
    NotificationType? type,
    bool? isRead,
    bool? isDeleted,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return NotificationModel(
      notificationId: notificationId ?? this.notificationId,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      message: message ?? this.message,
      imageUrl: imageUrl ?? this.imageUrl,
      targetId: targetId ?? this.targetId,
      targetType: targetType ?? this.targetType,
      shopId: shopId ?? this.shopId,
      shopName: shopName ?? this.shopName,
      shopLogo: shopLogo ?? this.shopLogo,
      shopBanner: shopBanner ?? this.shopBanner,
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      productImage: productImage ?? this.productImage,
      productPrice: productPrice ?? this.productPrice,
      serviceId: serviceId ?? this.serviceId,
      serviceName: serviceName ?? this.serviceName,
      serviceThumbnail: serviceThumbnail ?? this.serviceThumbnail,
      serviceCharge: serviceCharge ?? this.serviceCharge,
      reelId: reelId ?? this.reelId,
      reelThumbnail: reelThumbnail ?? this.reelThumbnail,
      senderId: senderId ?? this.senderId,
      senderName: senderName ?? this.senderName,
      senderLogo: senderLogo ?? this.senderLogo,
      type: type ?? this.type,
      isRead: isRead ?? this.isRead,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
