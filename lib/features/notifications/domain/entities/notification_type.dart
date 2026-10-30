enum NotificationType {
  // Core Types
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

  // Advanced Order Types
  ORDER_CREATED,
  ORDER_ACCEPTED,
  ORDER_COMPLETED,
  ORDER_CANCELLED,

  // Business Verification Types
  BUSINESS_VERIFICATION;

  static NotificationType fromString(String type) {
    return NotificationType.values.firstWhere(
      (e) => e.name == type.toUpperCase(),
      orElse: () => NotificationType.SYSTEM,
    );
  }
}
