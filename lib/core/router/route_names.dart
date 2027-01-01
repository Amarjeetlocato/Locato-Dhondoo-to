/// Centralized App Route Constants for GoRouter Navigation
class AppRoutes {
  AppRoutes._();

  // Splash
  static const String splash = '/';

  // Auth
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';

  // Shell Tabs (Main Bottom Navigation Bar Branches)
  static const String explore = '/explore';
  static const String reels = '/reels';
  static const String chat = '/chat';
  static const String account = '/account';

  // Public Deep Links
  static const String publicShop = '/s/:slug';
  static const String businessDetail = '/business/:slug';
  static const String publicProduct = '/product/:slug';
  static const String publicService = '/service/:slug';
  static const String publicReel = '/reel/:id';
  static const String productDetail = '/product-detail';

  // Merchant & Shopkeeper Dashboard Sub-Routes
  static const String dashboard = 'dashboard';
  static const String analytics = 'analytics';
  static const String createShop = 'create-shop';
  static const String formShop = 'form-shop';
  static const String creatorStudio = 'creator-studio';
  static const String editCustomerProfile = 'edit-customer-profile';
  static const String addProduct = 'add-product';
  static const String editProduct = 'edit-product';
  static const String formProduct = 'form-product';
  static const String addService = 'add-service';
  static const String editService = 'edit-service';
  static const String formService = 'form-service';
  static const String addReel = 'add-reel';
  static const String editReel = 'edit-reel';
  static const String formReel = 'form-reel';
  static const String profileQr = 'profile-qr';
  static const String manageBusiness = 'manage-business';
  static const String managePaymentMethods = 'manage-payment-methods';
  static const String manageSocialLinks = 'manage-social-links';

  // Verification & Subscriptions Sub-Routes
  static const String verifyBusiness = 'verify-business';
  static const String verificationDashboard = 'verification-dashboard';
  static const String verificationVideoUpload = 'verification-video-upload';
  static const String applicationSteps = 'application-steps';
  static const String verificationHistory = 'verification-history';
  static const String subscriptionPlans = '/subscription-plans';

  // Chat Sub-Routes & Media
  static const String exploreDetail = 'detail';
  static const String chatDetail = 'detail/:id';
  static const String shareToChat = 'share-to-chat';
  static const String chatProfile = 'profile/:userId';
  static const String chatImageViewer = 'media/image';
  static const String chatVideoPlayer = 'media/video';

  // Reels Sub-Routes
  static const String comments = 'comments';
  static const String share = 'share';

  // Orders, Cart & Billing
  static const String shop = '/shop';
  static const String cart = '/cart';
  static const String orders = '/orders';
  static const String orderDetail = '/orders/:id';
  static const String createReceipt = 'create-receipt';
  static const String billing = '/billing';

  // Notifications & Activity
  static const String notifications = '/notifications';
  static const String notificationSettings = '/notification-settings';
  static const String activityFeed = '/activity-feed';

  // Settings & Legal
  static const String settings = '/settings';
  static const String languageSelection = '/language-selection';
  static const String helpSupport = '/help-support';
  static const String terms = '/terms';
  static const String privacy = '/privacy';
  static const String termsLegacy = '/terms-of-service';
  static const String privacyLegacy = '/privacy-policy';

  // Shopping List
  static const String shoppingListManual = '/shopping-list/manual';
  static const String shoppingListReview = '/shopping-list/review';
  static const String shoppingListResults = '/shopping-list/results';

  // Developer & Diagnostic Tools
  static const String devTools = '/dev';
  static const String devCameraTest = '/dev/camera-test';
  static const String devVideoTest = '/dev/video-test';
  static const String devGalleryImageTest = '/dev/gallery-image-test';
  static const String devGalleryVideoTest = '/dev/gallery-video-test';
  static const String devCloudinaryTest = '/dev/cloudinary-test';
  static const String devDiagnostics = '/dev/diagnostics';
  static const String devLocationTest = '/dev/location-test';
  static const String devStoryEditorTest = '/dev/story-editor-test';
  static const String locationTest = '/location-test';
}
