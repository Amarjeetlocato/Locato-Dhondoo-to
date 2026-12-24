class AppRoutes {
  // Splash
  static const splash = '/';

  // Auth
  static const login = '/login';
  static const register = '/register';
  static const forgotPassword = '/forgot-password';

  // Shell tabs
  static const explore = '/explore';
  static const reels = '/reels';
  static const chat = '/chat';
  static const account = '/account';

  // Sub routes
  static const exploreDetail = 'detail';
  static const comments = 'comments';
  static const share = 'share';
  static const chatDetail = 'detail/:id';
  static const shareToChat = 'share-to-chat';
  static const dashboard = 'dashboard';
  static const analytics = 'analytics';
  static const createShop = 'create-shop';
  static const addProduct = 'add-product';
  static const editProduct = 'edit-product';
  static const addService = 'add-service';
  static const editService = 'edit-service';
  static const addReel = 'add-reel';
  static const editReel = 'edit-reel';
  static const profileQr = 'profile-qr';
  static const verifyBusiness = 'verify-business';
  static const verificationDashboard = 'verification-dashboard';
  static const manageBusiness = 'manage-business';

  // Developer Tools
  static const devTools = '/dev';
  static const devCameraTest = '/dev/camera-test';
  static const devVideoTest = '/dev/video-test';
  static const devGalleryImageTest = '/dev/gallery-image-test';
  static const devGalleryVideoTest = '/dev/gallery-video-test';
  static const devCloudinaryTest = '/dev/cloudinary-test';
  static const devDiagnostics = '/dev/diagnostics';
  static const devLocationTest = '/dev/location-test';
  static const devStoryEditorTest = '/dev/story-editor-test';

  // Global
  static const shop = '/shop';
  static const cart = '/cart';
  static const orders = '/orders';
  static const createReceipt = 'create-receipt';
  static const notifications = '/notifications';
  static const notificationSettings = '/notification-settings';
  static const activityFeed = '/activity-feed';
  static const languageSelection = '/language-selection';
  static const settings = '/settings';
  static const subscriptionPlans = '/subscription-plans';

  // Legal & Compliance
  static const terms = '/terms';
  static const privacy = '/privacy';
  static const helpSupport = '/help-support';

  // Shopping List
  static const shoppingListManual = '/shopping-list/manual';
  static const shoppingListReview = '/shopping-list/review';
  static const shoppingListResults = '/shopping-list/results';
}
