enum NotificationTypeEnum {
  ORDER('Order Notification'),
  CHAT('Chat Notification'),
  SHOP('Shop Notification'),
  PRODUCT('Product Notification'),
  REEL('Reel Notification'),
  SERVICE('Service Notification'),
  ADMIN('Admin Notification'),
  SYSTEM('System Notification'),
  PROMOTION('Promotion Notification'),
  FOLLOW('Follow Notification');

  final String displayName;
  const NotificationTypeEnum(this.displayName);

  static NotificationTypeEnum fromString(String? type) {
    if (type == null) return NotificationTypeEnum.SYSTEM;
    final upper = type.trim().toUpperCase();
    for (final val in NotificationTypeEnum.values) {
      if (val.name == upper) return val;
    }
    return NotificationTypeEnum.SYSTEM;
  }
}

class NotificationEntity {
  final String notificationId;
  final String userId;
  final String title;
  final String message;
  final String? imageUrl;
  final String? targetId;
  final String? targetType;
  final NotificationTypeEnum type;
  NotificationTypeEnum? get subType => type;
  final String? metadataJson;
  final String? actionsJson;
  final String? deepLink;
  final bool isRead;
  final bool isDeleted;
  final DateTime createdAt;
  final DateTime updatedAt;

  const NotificationEntity({
    required this.notificationId,
    required this.userId,
    required this.title,
    required this.message,
    this.imageUrl,
    this.targetId,
    this.targetType,
    required this.type,
    this.metadataJson,
    this.actionsJson,
    this.deepLink,
    required this.isRead,
    required this.isDeleted,
    required this.createdAt,
    required this.updatedAt,
  });

  factory NotificationEntity.fromJson(Map<String, dynamic> json) {
    return NotificationEntity(
      notificationId: (json['notificationId'] ?? json['id'] ?? '').toString(),
      userId: (json['userId'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      message: (json['message'] ?? '').toString(),
      imageUrl: json['imageUrl']?.toString(),
      targetId: json['targetId']?.toString(),
      targetType: json['targetType']?.toString(),
      type: NotificationTypeEnum.fromString(json['type']?.toString()),
      metadataJson: json['metadataJson']?.toString(),
      actionsJson: json['actionsJson']?.toString(),
      deepLink: json['deepLink']?.toString(),
      isRead: json['isRead'] == true || json['read'] == true,
      isDeleted: json['isDeleted'] == true || json['deleted'] == true,
      createdAt: parseUtcDateTime(json['createdAt']),
      updatedAt: parseUtcDateTime(json['updatedAt']),
    );
  }

  static DateTime parseUtcDateTime(dynamic raw) {
    if (raw == null) return DateTime.now();
    final str = raw.toString().trim();
    if (str.isEmpty || str == 'null') return DateTime.now();

    String iso = str;
    if (!iso.endsWith('Z') &&
        !iso.contains('+') &&
        !RegExp(r'T\d{2}:\d{2}:\d{2}-\d{2}').hasMatch(iso)) {
      iso = '${iso}Z';
    }

    final parsed = DateTime.tryParse(iso);
    if (parsed == null) return DateTime.now();
    return parsed.toLocal();
  }

  NotificationEntity copyWith({
    String? notificationId,
    String? userId,
    String? title,
    String? message,
    String? imageUrl,
    String? targetId,
    String? targetType,
    NotificationTypeEnum? type,
    String? metadataJson,
    String? actionsJson,
    String? deepLink,
    bool? isRead,
    bool? isDeleted,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return NotificationEntity(
      notificationId: notificationId ?? this.notificationId,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      message: message ?? this.message,
      imageUrl: imageUrl ?? this.imageUrl,
      targetId: targetId ?? this.targetId,
      targetType: targetType ?? this.targetType,
      type: type ?? this.type,
      metadataJson: metadataJson ?? this.metadataJson,
      actionsJson: actionsJson ?? this.actionsJson,
      deepLink: deepLink ?? this.deepLink,
      isRead: isRead ?? this.isRead,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class UnreadCountEntity {
  final int unreadCount;
  final int totalCount;

  const UnreadCountEntity({
    required this.unreadCount,
    required this.totalCount,
  });

  factory UnreadCountEntity.fromJson(Map<String, dynamic> json) {
    return UnreadCountEntity(
      unreadCount: (json['unreadCount'] ?? json['unread'] ?? 0) as int,
      totalCount: (json['totalCount'] ?? json['total'] ?? 0) as int,
    );
  }
}

class NotificationPreferencesEntity {
  final String preferenceId;
  final String userId;
  final bool orderNotification;
  final bool chatNotification;
  final bool promotionNotification;
  final bool reelNotification;
  final bool productNotification;
  final bool shopNotification;
  final bool serviceNotification;
  final bool adminNotification;
  final bool followNotification;

  const NotificationPreferencesEntity({
    required this.preferenceId,
    required this.userId,
    this.orderNotification = true,
    this.chatNotification = true,
    this.promotionNotification = true,
    this.reelNotification = true,
    this.productNotification = true,
    this.shopNotification = true,
    this.serviceNotification = true,
    this.adminNotification = true,
    this.followNotification = true,
  });

  factory NotificationPreferencesEntity.fromJson(Map<String, dynamic> json) {
    return NotificationPreferencesEntity(
      preferenceId: (json['preferenceId'] ?? '').toString(),
      userId: (json['userId'] ?? '').toString(),
      orderNotification: json['orderNotification'] ?? true,
      chatNotification: json['chatNotification'] ?? true,
      promotionNotification: json['promotionNotification'] ?? true,
      reelNotification: json['reelNotification'] ?? true,
      productNotification: json['productNotification'] ?? true,
      shopNotification:
          json['shopNotification'] ?? json['businessNotification'] ?? true,
      serviceNotification: json['serviceNotification'] ?? true,
      adminNotification: json['adminNotification'] ?? true,
      followNotification: json['followNotification'] ?? true,
    );
  }

  Map<String, dynamic> toJson() => {
        'orderNotification': orderNotification,
        'chatNotification': chatNotification,
        'promotionNotification': promotionNotification,
        'reelNotification': reelNotification,
        'productNotification': productNotification,
        'businessNotification': shopNotification,
        'shopNotification': shopNotification,
        'serviceNotification': serviceNotification,
        'adminNotification': adminNotification,
        'followNotification': followNotification,
      };

  NotificationPreferencesEntity copyWith({
    String? preferenceId,
    String? userId,
    bool? orderNotification,
    bool? chatNotification,
    bool? promotionNotification,
    bool? reelNotification,
    bool? productNotification,
    bool? shopNotification,
    bool? serviceNotification,
    bool? adminNotification,
    bool? followNotification,
  }) {
    return NotificationPreferencesEntity(
      preferenceId: preferenceId ?? this.preferenceId,
      userId: userId ?? this.userId,
      orderNotification: orderNotification ?? this.orderNotification,
      chatNotification: chatNotification ?? this.chatNotification,
      promotionNotification:
          promotionNotification ?? this.promotionNotification,
      reelNotification: reelNotification ?? this.reelNotification,
      productNotification: productNotification ?? this.productNotification,
      shopNotification: shopNotification ?? this.shopNotification,
      serviceNotification: serviceNotification ?? this.serviceNotification,
      adminNotification: adminNotification ?? this.adminNotification,
      followNotification: followNotification ?? this.followNotification,
    );
  }
}
