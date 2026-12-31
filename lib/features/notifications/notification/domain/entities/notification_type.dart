enum NotificationType {
  // Core Types (match backend DB enum NotificationType)
  ORDER,
  CHAT,
  SHOP,
  PRODUCT,
  REEL,
  SERVICE,
  FOLLOW,
  ADMIN,
  SYSTEM,
  PROMOTION,

  // Advanced Shop Types
  SHOP_CREATED,
  SHOP_OPENED,
  SHOP_CLOSED,

  // Advanced Product Types
  NEW_PRODUCT,
  PRODUCT_HIDDEN,
  PRODUCT_OUT_OF_STOCK,
  PRODUCT_BACK_IN_STOCK,

  // Advanced Service Types
  NEW_SERVICE,
  SERVICE_UNAVAILABLE,
  SERVICE_AVAILABLE,

  // Advanced Reel Types
  NEW_REEL,
  REEL_FEATURED,
  REEL_UPDATED,

  // Advanced Chat Types
  CHAT_MESSAGE,
  CHAT_SHARED_SHOP,
  CHAT_SHARED_PRODUCT,
  CHAT_SHARED_SERVICE,
  CHAT_SHARED_REEL,

  // Advanced Order Types (match OrderEventType & payment/status events)
  ORDER_CREATED,
  ORDER_ACCEPTED,
  ORDER_DETAILS_UPDATED,
  ORDER_PAYMENT_CONFIRMED,
  ORDER_PREPARING,
  ORDER_READY,
  ORDER_DISPATCHED,
  ORDER_OUT_FOR_DELIVERY,
  ORDER_DELIVERED,
  ORDER_COMPLETED,
  ORDER_REJECTED,
  ORDER_CANCELLED,

  // Business Verification Types
  BUSINESS_VERIFICATION;

  /// Core types supported by backend GET /api/notifications/user/{userId}/type?type=...
  static const List<NotificationType> filterTabs = [
    ORDER,
    CHAT,
    SHOP,
    PRODUCT,
    SERVICE,
    REEL,
    FOLLOW,
    PROMOTION,
    SYSTEM,
    ADMIN,
  ];

  bool get isOrder =>
      this == ORDER ||
      this == ORDER_CREATED ||
      this == ORDER_ACCEPTED ||
      this == ORDER_DETAILS_UPDATED ||
      this == ORDER_PAYMENT_CONFIRMED ||
      this == ORDER_PREPARING ||
      this == ORDER_READY ||
      this == ORDER_DISPATCHED ||
      this == ORDER_OUT_FOR_DELIVERY ||
      this == ORDER_DELIVERED ||
      this == ORDER_COMPLETED ||
      this == ORDER_REJECTED ||
      this == ORDER_CANCELLED;

  bool get isChat =>
      this == CHAT ||
      this == CHAT_MESSAGE ||
      this == CHAT_SHARED_SHOP ||
      this == CHAT_SHARED_PRODUCT ||
      this == CHAT_SHARED_SERVICE ||
      this == CHAT_SHARED_REEL;

  bool get isShop =>
      this == SHOP ||
      this == SHOP_CREATED ||
      this == SHOP_OPENED ||
      this == SHOP_CLOSED;

  bool get isProduct =>
      this == PRODUCT ||
      this == NEW_PRODUCT ||
      this == PRODUCT_HIDDEN ||
      this == PRODUCT_OUT_OF_STOCK ||
      this == PRODUCT_BACK_IN_STOCK;

  bool get isService =>
      this == SERVICE ||
      this == NEW_SERVICE ||
      this == SERVICE_UNAVAILABLE ||
      this == SERVICE_AVAILABLE;

  bool get isReel =>
      this == REEL ||
      this == NEW_REEL ||
      this == REEL_FEATURED ||
      this == REEL_UPDATED;

  bool get isVerification => this == BUSINESS_VERIFICATION;

  static NotificationType fromString(String? type) {
    if (type == null || type.trim().isEmpty) {
      return NotificationType.SYSTEM;
    }
    final normalized = type.trim().toUpperCase();

    for (final value in NotificationType.values) {
      if (value.name == normalized) {
        return value;
      }
    }

    switch (normalized) {
      case 'PRODUCT_CREATED':
      case 'PRODUCT_UPDATED':
        return NotificationType.NEW_PRODUCT;
      case 'SERVICE_CREATED':
      case 'SERVICE_UPDATED':
        return NotificationType.NEW_SERVICE;
      case 'REEL_CREATED':
        return NotificationType.NEW_REEL;
      case 'ORDER_SHIPPED':
        return NotificationType.ORDER_DISPATCHED;
      case 'ORDER_FAILED':
        return NotificationType.ORDER_CANCELLED;
      case 'PAYMENT_COMPLETED':
      case 'PAYMENT_FAILED':
      case 'REFUND_COMPLETED':
        return NotificationType.ORDER;
      case 'DOCUMENT_APPROVED':
      case 'DOCUMENT_REJECTED':
      case 'VERIFICATION_APPROVED':
      case 'VERIFICATION_REJECTED':
      case 'VERIFICATION_REUPLOAD_REQUIRED':
        return NotificationType.BUSINESS_VERIFICATION;
    }

    if (normalized.startsWith('ORDER')) return NotificationType.ORDER;
    if (normalized.startsWith('CHAT')) return NotificationType.CHAT;
    if (normalized.contains('VERIFICATION') ||
        normalized.startsWith('DOCUMENT_')) {
      return NotificationType.BUSINESS_VERIFICATION;
    }
    if (normalized.startsWith('SHOP') || normalized.startsWith('BUSINESS')) {
      return NotificationType.SHOP;
    }
    if (normalized.contains('PRODUCT')) return NotificationType.PRODUCT;
    if (normalized.contains('SERVICE')) return NotificationType.SERVICE;
    if (normalized.contains('REEL')) return NotificationType.REEL;
    if (normalized.contains('FOLLOW')) return NotificationType.FOLLOW;
    if (normalized.contains('PROMO')) return NotificationType.PROMOTION;
    if (normalized.contains('ADMIN')) return NotificationType.ADMIN;

    return NotificationType.SYSTEM;
  }
}
