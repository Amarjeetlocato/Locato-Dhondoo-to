class NotificationPreferenceModel {
  final bool orderNotification;
  final bool chatNotification;
  final bool promotionNotification;
  final bool reelNotification;
  final bool productNotification;
  final bool shopNotification;
  final bool serviceNotification;
  final bool adminNotification;
  final bool followNotification;

  NotificationPreferenceModel({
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

  factory NotificationPreferenceModel.fromJson(Map<String, dynamic> json) {
    return NotificationPreferenceModel(
      orderNotification: json['orderNotification'] ?? true,
      chatNotification: json['chatNotification'] ?? true,
      promotionNotification: json['promotionNotification'] ?? true,
      reelNotification: json['reelNotification'] ?? true,
      productNotification: json['productNotification'] ?? true,
      shopNotification: json['shopNotification'] ?? true,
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
    'shopNotification': shopNotification,
    'serviceNotification': serviceNotification,
    'adminNotification': adminNotification,
    'followNotification': followNotification,
  };

  NotificationPreferenceModel copyWith({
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
    return NotificationPreferenceModel(
      orderNotification: orderNotification ?? this.orderNotification,
      chatNotification: chatNotification ?? this.chatNotification,
      promotionNotification: promotionNotification ?? this.promotionNotification,
      reelNotification: reelNotification ?? this.reelNotification,
      productNotification: productNotification ?? this.productNotification,
      shopNotification: shopNotification ?? this.shopNotification,
      serviceNotification: serviceNotification ?? this.serviceNotification,
      adminNotification: adminNotification ?? this.adminNotification,
      followNotification: followNotification ?? this.followNotification,
    );
  }
}
