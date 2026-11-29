import 'dart:convert';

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
  final NotificationType? subType;
  final String? deepLink;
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
    this.subType,
    this.deepLink,
    this.isRead = false,
    this.isDeleted = false,
    required this.createdAt,
    this.updatedAt,
  });

  static Map<String, dynamic> _parseMetadata(dynamic raw) {
    if (raw is Map<String, dynamic>) return raw;
    if (raw is Map) return Map<String, dynamic>.from(raw);
    if (raw is String && raw.trim().isNotEmpty) {
      try {
        final decoded = jsonDecode(raw);
        if (decoded is Map<String, dynamic>) return decoded;
        if (decoded is Map) return Map<String, dynamic>.from(decoded);
      } catch (_) {
        // Ignore malformed metadataJson from legacy notifications
      }
    }
    return const <String, dynamic>{};
  }

  static String? _nonEmptyString(dynamic value) {
    if (value == null) return null;
    final str = value.toString().trim();
    if (str.isEmpty || str == 'null') return null;
    return str;
  }

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    final meta = _parseMetadata(json['metadataJson'] ?? json['metadata']);

    // Metadata Parsing with Modular Cache Enrichment
    final resolvedShopId = _nonEmptyString(
      json['shopId'] ??
          meta['shopId'] ??
          meta['businessId'] ??
          json['channelEmail'] ??
          json['shop']?['id'] ??
          json['shop']?['shopId'],
    );
    final cachedShop = resolvedShopId != null
        ? ShopRepositoryImpl.getCachedShop(resolvedShopId)
        : null;

    final sName = _nonEmptyString(
      json['shopName'] ??
          meta['shopName'] ??
          meta['businessName'] ??
          json['shop']?['shopName'] ??
          json['shop']?['fullName'] ??
          cachedShop?['shopName'] ??
          cachedShop?['businessName'],
    );
    final sLogo = _nonEmptyString(
      json['shopLogo'] ??
          meta['shopLogo'] ??
          meta['businessLogo'] ??
          meta['logoUrl'] ??
          json['shop']?['logoUrl'] ??
          json['shop']?['imageUrl'] ??
          cachedShop?['logoUrl'],
    );
    final sBanner = _nonEmptyString(
      json['shopBanner'] ??
          meta['shopBanner'] ??
          meta['businessBanner'] ??
          meta['bannerUrl'] ??
          json['shop']?['bannerUrl'] ??
          cachedShop?['bannerUrl'],
    );

    final resolvedTargetType =
        _nonEmptyString(json['targetType'] ?? json['type']);
    final resolvedType = NotificationType.fromString(json['type']?.toString());

    final rawEventType = _nonEmptyString(
      meta['eventType'] ?? meta['subType'] ?? resolvedTargetType,
    );
    NotificationType? resolvedSubType;
    if (resolvedTargetType?.toUpperCase() == 'BUSINESS_VERIFICATION' ||
        rawEventType?.toUpperCase() == 'BUSINESS_VERIFICATION') {
      resolvedSubType = NotificationType.BUSINESS_VERIFICATION;
    } else if (rawEventType != null) {
      final candidate = NotificationType.fromString(rawEventType);
      if (candidate != NotificationType.SYSTEM || resolvedType == NotificationType.SYSTEM) {
        resolvedSubType = candidate;
      }
    }

    return NotificationModel(
      notificationId: (json['notificationId'] ?? json['id'] ?? '').toString(),
      userId: (json['userId'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      message: (json['message'] ?? '').toString(),
      imageUrl: _nonEmptyString(
        json['imageUrl'] ??
            json['bannerUrl'] ??
            json['productImage'] ??
            json['serviceImage'] ??
            json['reelThumbnail'] ??
            json['mediaUrl'],
      ),
      targetId: _nonEmptyString(
        json['targetId'] ??
            meta['orderId'] ??
            meta['conversationId'] ??
            json['chatId'] ??
            json['conversationId'] ??
            json['shopId'] ??
            meta['shopId'] ??
            meta['businessId'] ??
            json['productId'] ??
            json['serviceId'] ??
            json['reelId'] ??
            json['orderId'],
      ),
      targetType: resolvedTargetType,
      shopId: resolvedShopId,
      shopName: sName,
      shopLogo: sLogo,
      shopBanner: sBanner,
      productId: _nonEmptyString(
        json['productId'] ?? meta['productId'] ?? json['product']?['id'],
      ),
      productName: _nonEmptyString(
        json['productName'] ??
            meta['productName'] ??
            json['product']?['name'] ??
            json['product']?['productName'],
      ),
      productImage: _nonEmptyString(
        json['productImage'] ?? json['product']?['imageUrl'],
      ),
      productPrice: _nonEmptyString(
        json['productPrice'] ??
            meta['productPrice'] ??
            meta['price'] ??
            json['product']?['price'] ??
            json['product']?['productPrice'],
      ),
      serviceId: _nonEmptyString(
        json['serviceId'] ?? meta['serviceId'] ?? json['service']?['id'],
      ),
      serviceName: _nonEmptyString(
        json['serviceName'] ??
            meta['serviceName'] ??
            json['service']?['name'] ??
            json['service']?['serviceName'],
      ),
      serviceThumbnail: _nonEmptyString(
        json['serviceThumbnail'] ??
            json['service']?['thumbnailUrl'] ??
            json['service']?['imageUrl'],
      ),
      serviceCharge: _nonEmptyString(
        json['serviceCharge'] ?? meta['price'] ?? json['service']?['price'],
      ),
      reelId: _nonEmptyString(
        json['reelId'] ?? meta['reelId'] ?? json['reel']?['id'],
      ),
      reelThumbnail: _nonEmptyString(
        json['reelThumbnail'] ??
            json['reel']?['thumbnailUrl'] ??
            json['reel']?['imageUrl'],
      ),
      senderId: _nonEmptyString(
        json['senderId'] ?? meta['senderId'] ?? json['fromUserId'] ?? json['userId'],
      ),
      senderName: _nonEmptyString(
        json['senderName'] ??
            meta['senderName'] ??
            json['sender']?['fullName'] ??
            json['sender']?['userName'],
      ),
      senderLogo: _nonEmptyString(
        json['senderLogo'] ?? json['sender']?['imageUrl'] ?? json['sender']?['logoUrl'],
      ),
      type: resolvedType,
      subType: resolvedSubType,
      deepLink: _nonEmptyString(json['deepLink']),
      isRead: json['isRead'] ?? false,
      isDeleted: json['isDeleted'] ?? false,
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'].toString()) ?? DateTime.now()
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt'].toString())
          : null,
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
        if (subType != null) 'subType': subType!.name,
        'deepLink': deepLink,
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
    NotificationType? subType,
    String? deepLink,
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
      subType: subType ?? this.subType,
      deepLink: deepLink ?? this.deepLink,
      isRead: isRead ?? this.isRead,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
