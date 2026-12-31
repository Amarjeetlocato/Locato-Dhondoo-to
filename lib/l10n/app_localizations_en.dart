// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get otp => 'OTP';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get buyProduct => 'Buy Product';

  @override
  String get bookService => 'Book Service';

  @override
  String get justNow => 'JUST NOW';

  @override
  String mAgo(int count) {
    return '${count}M AGO';
  }

  @override
  String hAgo(int count) {
    return '${count}H AGO';
  }

  @override
  String get buyNow => 'Buy Now';

  @override
  String get watchNow => 'Watch Now';

  @override
  String get trackOrder => 'Track Order';

  @override
  String get dismiss => 'Dismiss';

  @override
  String get login => 'Login';

  @override
  String get logout => 'Logout';

  @override
  String get save => 'Save';

  @override
  String saveSomething(String name) {
    return 'Save $name';
  }

  @override
  String get search => 'Search';

  @override
  String get home => 'Home';

  @override
  String get settings => 'Settings';

  @override
  String get notifications => 'Notifications';

  @override
  String get profile => 'Profile';

  @override
  String get followers => 'Followers';

  @override
  String get following => 'Following';

  @override
  String get follow => 'Follow';

  @override
  String get viewShop => 'View Shop';

  @override
  String get addProduct => 'Add Product';

  @override
  String get editProduct => 'Edit Product';

  @override
  String get addReel => 'Add Reel';

  @override
  String get editReel => 'Edit Reel';

  @override
  String get addService => 'Add Service';

  @override
  String get editService => 'Edit Service';

  @override
  String get chat => 'Chat';

  @override
  String get orders => 'Orders';

  @override
  String get dashboard => 'Dashboard';

  @override
  String get reels => 'Reels';

  @override
  String get services => 'Services';

  @override
  String get products => 'Products';

  @override
  String get shops => 'Shops';

  @override
  String get electronics => 'Electronics';

  @override
  String get groceries => 'Groceries';

  @override
  String get vegetables => 'Vegetables';

  @override
  String get fruits => 'Fruits';

  @override
  String get dairy => 'Dairy';

  @override
  String get bakery => 'Bakery';

  @override
  String get medicines => 'Medicines';

  @override
  String get fashion => 'Fashion';

  @override
  String get homeAppliances => 'Home Appliances';

  @override
  String get repairs => 'Repairs';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get copy => 'Copy';

  @override
  String get retry => 'Retry';

  @override
  String get loading => 'Loading...';

  @override
  String get pleaseWait => 'Please wait';

  @override
  String get fetchingData => 'Fetching data...';

  @override
  String get processing => 'Processing...';

  @override
  String get uploading => 'Uploading...';

  @override
  String get downloading => 'Downloading...';

  @override
  String get searching => 'Searching...';

  @override
  String get creatingShop => 'Creating Shop...';

  @override
  String get creatingProduct => 'Creating Product...';

  @override
  String get saving => 'Saving...';

  @override
  String get updating => 'Updating...';

  @override
  String get deleting => 'Deleting...';

  @override
  String get noDataFound => 'No data found';

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get successfullyUpdated => 'Successfully updated';

  @override
  String hello(String name) {
    return 'Hello $name';
  }

  @override
  String followersCount(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString followers',
      one: '1 follower',
      zero: 'No followers',
    );
    return '$_temp0';
  }

  @override
  String get productName => 'Product Name';

  @override
  String get quantity => 'Quantity';

  @override
  String get unit => 'Unit';

  @override
  String get username => 'Username';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get createAccount => 'Create Account';

  @override
  String get alreadyHaveAccount => 'Already have an account? Sign In';

  @override
  String get verification => 'Verification';

  @override
  String get registration => 'Registration';

  @override
  String get otpSent => 'OTP sent to email';

  @override
  String get verify => 'Verify';

  @override
  String get editDetails => 'Edit Details';

  @override
  String get forgotPassword => 'Forgot Password';

  @override
  String get sendResetCode => 'Send Reset Code';

  @override
  String get otpCode => 'OTP Code';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get shoppingCart => 'Shopping Cart';

  @override
  String get startShopping => 'Start Shopping';

  @override
  String get totalAmount => 'Total Amount';

  @override
  String get deliveryAddress => 'Delivery Address';

  @override
  String get placeOrder => 'Place Order';

  @override
  String get clearCart => 'Clear Cart';

  @override
  String get createShoppingList => 'Create Shopping List';

  @override
  String get manualEntry => 'Manual Entry';

  @override
  String get qty => 'Qty';

  @override
  String get addItem => 'Add Item';

  @override
  String get editItem => 'Edit Item';

  @override
  String get update => 'Update';

  @override
  String get viewProfile => 'View Profile';

  @override
  String get blockUser => 'Block User';

  @override
  String get clearChat => 'Clear Chat';

  @override
  String get savedMessages => 'Saved Messages';

  @override
  String get galleryVideo => 'Gallery Video';

  @override
  String get galleryImageTest => 'Gallery Image Test';

  @override
  String get cloudinaryUploadTest => 'Cloudinary Upload Test';

  @override
  String get cropImage => 'Crop Image';

  @override
  String get sessionExpired => 'Session Expired';

  @override
  String get appRecovery => 'App Recovery';

  @override
  String get nearbyLocation => 'Nearby Location';

  @override
  String get refreshFeed => 'Refresh Feed';

  @override
  String get retryNow => 'Retry Now';

  @override
  String get notificationOrder => 'Order';

  @override
  String get notificationChat => 'Chat';

  @override
  String get notificationShop => 'Shop';

  @override
  String get notificationProduct => 'Product';

  @override
  String get notificationReel => 'Reel';

  @override
  String get notificationService => 'Service';

  @override
  String notificationFollow(String name) {
    return '$name started following you';
  }

  @override
  String get notificationAdmin => 'Admin';

  @override
  String get notificationSystem => 'System';

  @override
  String get notificationPromotion => 'Promotion';

  @override
  String get notificationShopCreated => 'Shop Created';

  @override
  String get notificationShopOpened => 'Shop Opened';

  @override
  String get notificationShopClosed => 'Shop Closed';

  @override
  String get notificationProductHidden => 'Product Hidden';

  @override
  String get notificationProductOutOfStock => 'Out of Stock';

  @override
  String get notificationProductBackInStock => 'Back in Stock';

  @override
  String get notificationNewService => 'New Service';

  @override
  String get notificationServiceUnavailable => 'Service Unavailable';

  @override
  String get notificationServiceAvailable => 'Service Available';

  @override
  String get notificationNewReel => 'New Reel';

  @override
  String get notificationReelFeatured => 'Reel Featured';

  @override
  String get notificationReelUpdated => 'Reel Updated';

  @override
  String get notificationChatMessage => 'New Message';

  @override
  String get notificationChatSharedShop => 'Shared Shop';

  @override
  String get notificationChatSharedProduct => 'Shared Product';

  @override
  String get notificationChatSharedService => 'Shared Service';

  @override
  String get notificationChatSharedReel => 'Shared Reel';

  @override
  String get notificationOrderCreated => 'Order Placed';

  @override
  String get notificationOrderAccepted => 'Order Accepted';

  @override
  String get notificationOrderCompleted => 'Order Completed';

  @override
  String get notificationOrderCancelled => 'Order has been cancelled';

  @override
  String notificationNewProductMessage(String productName, String price) {
    return '$productName @ ₹$price';
  }

  @override
  String get loginFailed => 'Login failed';

  @override
  String get registrationFailed => 'Registration failed';

  @override
  String get required => 'Required';

  @override
  String get invalid => 'Invalid';

  @override
  String get min8Chars => 'Min 8 chars';

  @override
  String get cartEmpty => 'Your cart is empty';

  @override
  String get shop => 'Shop';

  @override
  String get addNote => 'Add a note (optional)';

  @override
  String get orderPlacedSuccess => 'Order placed successfully!';

  @override
  String get orderFailed => 'Failed to place order';

  @override
  String get enterAddress => 'Please enter delivery address';

  @override
  String get changeLogo => 'Change Logo';

  @override
  String get changeEmail => 'Change Email';

  @override
  String get changePassword => 'Change Password';

  @override
  String get viewAnalytics => 'View Analytics';

  @override
  String get manageShop => 'Manage Shop';

  @override
  String get createShop => 'Create Shop';

  @override
  String get yourReels => 'Your Reels';

  @override
  String get yourOrders => 'Your Orders';

  @override
  String get yourProducts => 'Your Products';

  @override
  String get yourServices => 'Your Services';

  @override
  String get language => 'Language';

  @override
  String get developerTools => 'Developer Tools';

  @override
  String get deleteAccount => 'Delete Account';

  @override
  String get signOut => 'Sign Out';

  @override
  String get cameraNotSupported => 'Camera not supported on Web';

  @override
  String get failedToSaveProduct => 'Failed to save product';

  @override
  String get priceWithCurrency => 'Price (₹)';

  @override
  String priceDisplay(String price) {
    return '₹$price';
  }

  @override
  String get errorPickingImage => 'Error picking image';

  @override
  String get errorPickingVideo => 'Error picking video';

  @override
  String get pageNotFound => 'Page not found';

  @override
  String get goHome => 'Go Home';

  @override
  String get noData => 'No Data';

  @override
  String get ok => 'OK';

  @override
  String get stayInApp => 'Stay in App';

  @override
  String get openWebVersion => 'Open Web Version';

  @override
  String get locationUpdated => 'Location updated successfully';

  @override
  String get refreshingFeed => 'Refreshing feed...';

  @override
  String get feedUpdated => 'Feed updated!';

  @override
  String addedToCart(String name) {
    return '$name added to cart';
  }

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get otpSentEmail => 'OTP sent to your email';

  @override
  String get otpExact6Digits => 'OTP must be exactly 6 digits';

  @override
  String get copiedToClipboard => 'Copied to clipboard';

  @override
  String get contactInfo => 'Contact Info';

  @override
  String get direction => 'Direction';

  @override
  String distanceKm(String distance) {
    return '$distance km';
  }

  @override
  String get about => 'About';

  @override
  String get markAllAsRead => 'Mark all as read';

  @override
  String get noNotifications => 'No notifications yet';

  @override
  String get activityLog => 'Activity Log';

  @override
  String get noActivity => 'No activity yet';

  @override
  String get accept => 'Accept';

  @override
  String get reject => 'Reject';

  @override
  String get startPreparing => 'Start Preparing';

  @override
  String get readyForDelivery => 'Ready for Delivery';

  @override
  String get markDelivered => 'Mark Delivered';

  @override
  String get newReel => 'New Reel';

  @override
  String get shopTimings => 'Shop Timings';

  @override
  String get opening => 'Opening';

  @override
  String get closing => 'Closing';

  @override
  String get fetchingLocation => 'Fetching location...';

  @override
  String get nearbyShops => 'NearBy Shops';

  @override
  String get noShopsNearby => 'No shops found nearby';

  @override
  String get exploreMore => 'Explore More';

  @override
  String get muteNotifications => 'Mute Notifications';

  @override
  String get mediaLinksDocs => 'Media, Links, and Docs';

  @override
  String get starredMessages => 'Starred Messages';

  @override
  String get reportUser => 'Report User';

  @override
  String get reportContent => 'Report Content';

  @override
  String get whyReporting => 'Why are you reporting this?';

  @override
  String get additionalDetailsOptional => 'Additional details (optional)';

  @override
  String get reportSubmittedSuccessfully => 'Report submitted successfully';

  @override
  String get deleteChat => 'Delete Chat';

  @override
  String get successful => 'Successful';

  @override
  String get replyingTo => 'Replying to';

  @override
  String get explore => 'Explore';

  @override
  String get messages => 'Messages';

  @override
  String get unread => 'Unread';

  @override
  String get favorites => 'Favorites';

  @override
  String get all => 'All';

  @override
  String get business => 'Business';

  @override
  String get noMessagesYet => 'No messages yet';

  @override
  String get startConversation =>
      'Search for a shop or user to start a conversation.';

  @override
  String get searchPeopleMessages => 'Search people or messages';

  @override
  String get typing => 'Typing...';

  @override
  String get online => 'ONLINE';

  @override
  String get failedToSaveService => 'Failed to save service';

  @override
  String get promoVideo => 'Promo Video';

  @override
  String get serviceName => 'Service Name';

  @override
  String get duration => 'Duration';

  @override
  String get suggestions => 'Suggestions';

  @override
  String get badges => 'Badges';

  @override
  String get offline => 'Offline';

  @override
  String lastSeen(String time) {
    return 'Last seen $time';
  }

  @override
  String get seen => 'Seen';

  @override
  String get delivered => 'Delivered';

  @override
  String get sending => 'Sending';

  @override
  String get reply => 'Reply';

  @override
  String get forward => 'Forward';

  @override
  String get searchMessages => 'Search Messages';

  @override
  String get media => 'Media';

  @override
  String get documents => 'Documents';

  @override
  String get camera => 'Camera';

  @override
  String get gallery => 'Gallery';

  @override
  String get validationRequired => 'Required field';

  @override
  String get validationInvalidEmail => 'Invalid email';

  @override
  String get validationInvalidPhone => 'Invalid phone';

  @override
  String get validationPasswordShort => 'Password too short';

  @override
  String get validationNameRequired => 'Name required';

  @override
  String get validationSelectCategory => 'Select category';

  @override
  String get validationSelectLocation => 'Select location';

  @override
  String get validationEnterQuantity => 'Enter quantity';

  @override
  String get validationEnterPrice => 'Enter price';

  @override
  String get errorNetwork => 'Network error';

  @override
  String get errorUnauthorized => 'Unauthorized';

  @override
  String get errorServerOffline =>
      'Server is offline. We are trying to reconnect...';

  @override
  String get errorTimeout => 'Request timed out';

  @override
  String get errorConnection => 'No internet connection or server unreachable';

  @override
  String get errorUserNotFound => 'User not found';

  @override
  String get errorInvalidOtp => 'Invalid OTP';

  @override
  String get errorShopClosed => 'Shop is currently closed';

  @override
  String get errorOutOfStock => 'Product out of stock';

  @override
  String get errorInvalidCredentials => 'Invalid email or password';

  @override
  String get errorEmailExists => 'Email already exists';

  @override
  String get errorWeakPassword => 'Password is too weak';

  @override
  String get errorPermissionDenied => 'Permission denied';

  @override
  String get errorNotFound => 'Resource not found';

  @override
  String get errorInternal => 'Internal server error';

  @override
  String notificationNewMessage(String name) {
    return 'New message from $name';
  }

  @override
  String notificationNewProduct(String shopName) {
    return '$shopName added a new product';
  }

  @override
  String get notificationOrderReceived => 'New order received!';

  @override
  String get notificationOrderConfirmed => 'Your order has been confirmed';

  @override
  String get notificationPaymentSuccess => 'Payment successful';

  @override
  String get cameraNotSupportedOnWeb =>
      'CameraAwesome is not supported on Web. Please test on a physical device.';

  @override
  String errorUsingCamera(String error) {
    return 'Error using camera: $error';
  }

  @override
  String get scanner => 'scanner';

  @override
  String get updateGpsLocation => 'Update GPS Location';

  @override
  String get nearby => 'nearby';

  @override
  String updateFailed(String error) {
    return 'Update failed: $error';
  }

  @override
  String errorWithDetails(String error) {
    return 'Error: $error';
  }

  @override
  String get confirmClearCart => 'Are you sure you want to remove all items?';

  @override
  String addedToCartSuccess(String name) {
    return '$name added to cart!';
  }

  @override
  String failedToAddToCart(String error) {
    return 'Failed to add to cart: $error';
  }

  @override
  String failedToUpdateQuantity(String error) {
    return 'Failed to update quantity: $error';
  }

  @override
  String get downloadStarted => 'Download started...';

  @override
  String sharedTo(String name) {
    return 'Shared to $name';
  }

  @override
  String get shareToChat => 'Share to Chat';

  @override
  String get send => 'Send';

  @override
  String get viewReel => 'View Reel';

  @override
  String get reportReel => 'Report Reel';

  @override
  String get saveReel => 'Save Reel';

  @override
  String get editReelPost => 'Edit Reel';

  @override
  String get whoCanComment => 'Who can comment on your post?';

  @override
  String get editPrivacy => 'Edit Privacy';

  @override
  String get moveToArchive => 'Move to archive';

  @override
  String get moveToTrash => 'Move to trash';

  @override
  String get trashDeletionNotice =>
      'Items in your trash are deleted after 30 days.';

  @override
  String get turnOffStars => 'Turn off Stars for this post';

  @override
  String get turnOffNotifications => 'Turn off notifications for this post';

  @override
  String get copyLink => 'Copy link';

  @override
  String get sharePartnershipCode => 'Share partnership ad code';

  @override
  String get locatoCreator => 'Dhondoo To Creator';

  @override
  String get viewProduct => 'View Product';

  @override
  String get cameraTest => 'Camera Test';

  @override
  String get openCamera => 'Open Camera';

  @override
  String get imagePreviewNotAvailable => 'Image preview not available on Web';

  @override
  String get metadata => 'Metadata';

  @override
  String get retakePhoto => 'Retake Photo';

  @override
  String get capturePhoto => 'Capture Photo';

  @override
  String get recordVideo => 'Record Video';

  @override
  String get retake => 'Retake';

  @override
  String get upload => 'Upload';

  @override
  String get uploadingToCloudinary => 'Uploading to Cloudinary...';

  @override
  String get uploadResult => 'Upload Result';

  @override
  String get startNewTest => 'Start New Test';

  @override
  String get mediaDiagnostics => 'Media Diagnostics';

  @override
  String get permissionsStatus => 'Permissions Status';

  @override
  String get deviceInformation => 'Device Information';

  @override
  String get refreshDiagnostics => 'Refresh Diagnostics';

  @override
  String get reset => 'Reset';

  @override
  String get videoRecordingTest => 'Video Recording Test';

  @override
  String get recordAgain => 'Record Again';

  @override
  String get notificationSettings => 'Notification Settings';

  @override
  String get alerts => 'Alerts';

  @override
  String get orderNotifications => 'Order Notifications';

  @override
  String get orderNotificationsSub => 'Updates about your orders';

  @override
  String get chatNotifications => 'Chat Notifications';

  @override
  String get chatNotificationsSub => 'Direct messages from shops and users';

  @override
  String get reelNotifications => 'Reel Notifications';

  @override
  String get reelNotificationsSub => 'New reels from channels you follow';

  @override
  String get shopping => 'Shopping';

  @override
  String get productUpdates => 'Product Updates';

  @override
  String get productUpdatesSub => 'Price drops and new arrivals';

  @override
  String get shopUpdates => 'Shop Updates';

  @override
  String get shopUpdatesSub => 'Announcements from shops';

  @override
  String get other => 'Other';

  @override
  String get promotions => 'Promotions';

  @override
  String get promotionsSub => 'Special offers and discounts';

  @override
  String get followersNotification => 'Follower Notifications';

  @override
  String get followersNotificationSub => 'When someone follows you';

  @override
  String get adminMessages => 'Admin Messages';

  @override
  String get adminMessagesSub => 'Important updates from Dhondoo To';

  @override
  String get markAsRead => 'Mark as Read';

  @override
  String get total => 'Total';

  @override
  String get comments => 'Comments';

  @override
  String get noCommentsYet => 'Comments for Reel will appear here';

  @override
  String get failedToPostReel => 'Failed to post reel';

  @override
  String get selectVideo => 'Select Video';

  @override
  String get thumbnail => 'Thumbnail';

  @override
  String get writeCaption => 'Write a caption...';

  @override
  String get category => 'Category';

  @override
  String get share => 'Share';

  @override
  String get noShareOptions => 'Share options will appear here';

  @override
  String get reelLinkCopied => 'Reel link copied to clipboard!';

  @override
  String get linkCopied => 'Link copied!';

  @override
  String get logoUpdated => 'Logo updated successfully';

  @override
  String failedToUpdateLogo(String error) {
    return 'Failed to update logo: $error';
  }

  @override
  String get bannerUpdated => 'Banner updated successfully';

  @override
  String failedToUpdateBanner(String error) {
    return 'Failed to update banner: $error';
  }

  @override
  String get themeModeSystem => 'Theme mode follows system settings';

  @override
  String errorLoadingAccount(String error) {
    return 'Error loading account: $error';
  }

  @override
  String failedToUpdateEmail(String error) {
    return 'Failed to update email: $error';
  }

  @override
  String get confirmDeleteAccount =>
      'Are you sure you want to delete your account? This action is permanent and cannot be undone.';

  @override
  String get createShopFirst => 'First you have to create your shop';

  @override
  String get fillRequiredFields => 'Fill required fields';

  @override
  String get productImages => 'Product Images';

  @override
  String get videoAndCaptionRequired => 'Video and Caption are required';

  @override
  String get mediaAssets => 'Media Assets';

  @override
  String get locationPermissionRequired =>
      'Please allow location access to create a shop';

  @override
  String get shopDetails => 'Shop Details';

  @override
  String get addressInformation => 'Address Information';

  @override
  String get operationalSettings => 'Operational Settings';

  @override
  String get open => 'Open';

  @override
  String get closed => 'Closed';

  @override
  String get autoTimeBased => 'Auto (Time Based)';

  @override
  String get acceptingOrders => 'Accepting Orders';

  @override
  String get allowPlaceOrders => 'Allow customers to place orders';

  @override
  String get autoMode => 'Auto Mode';

  @override
  String get autoModeDescription => 'Open/Close based on timings';

  @override
  String get location => 'Location';

  @override
  String get moreFromThisShop => 'More from this Shop';

  @override
  String get noOtherItems => 'No other items.';

  @override
  String get storeClosedOrderingDisabled =>
      'Ordering is disabled. Store is closed.';

  @override
  String get moreFromThisProvider => 'More from this Provider';

  @override
  String get noDescription => 'No description provided.';

  @override
  String get description => 'Description';

  @override
  String get myShopQr => 'My Shop QR';

  @override
  String get myOrdersBuying => 'My Orders (Buying)';

  @override
  String get yourOrdersSelling => 'Your Orders (Selling)';

  @override
  String get noOrdersReceived => 'No orders received yet.';

  @override
  String get noOrdersYet => 'You have no orders yet.';

  @override
  String get seller => 'Seller';

  @override
  String get customer => 'Customer';

  @override
  String get orderRequested => 'REQUESTED';

  @override
  String get orderAccepted => 'ACCEPTED';

  @override
  String get orderPreparing => 'PREPARING';

  @override
  String get orderReady => 'READY';

  @override
  String get orderDelivered => 'DELIVERED';

  @override
  String get orderCancelled => 'CANCELLED';

  @override
  String get orderRejected => 'REJECTED';

  @override
  String qrCodeSaved(String path) {
    return 'QR Code saved to $path';
  }

  @override
  String get download => 'Download';

  @override
  String get createListManually => 'Create List Manually';

  @override
  String get productNameExample => 'e.g. Milk';

  @override
  String get unitExample => 'e.g. kg, pcs, pkt';

  @override
  String get unitKg => 'kg';

  @override
  String get unitGm => 'g';

  @override
  String get unitMl => 'ml';

  @override
  String get unitLtr => 'L';

  @override
  String get unitPcs => 'pcs';

  @override
  String get unitPkt => 'pkt';

  @override
  String get noItemsAddedYet => 'No items added yet';

  @override
  String get confirmList => 'Confirm List';

  @override
  String get reviewList => 'Review List';

  @override
  String get reviews => 'Reviews';

  @override
  String get noReviewsYet =>
      'No reviews yet. Be the first to share your thoughts!';

  @override
  String get writeReview => 'Write a Review';

  @override
  String get shareExperience => 'Share your experience...';

  @override
  String get submitReview => 'Submit Review';

  @override
  String get submitReport => 'Submit Report';

  @override
  String get testKey => 'Test';

  @override
  String get reviewSubmitted => 'Review submitted!';

  @override
  String get anonymous => 'Anonymous';

  @override
  String get matchingProducts => 'Matching Products';

  @override
  String get noItemsInList => 'No items in your list';

  @override
  String get noMatchesFoundNearby => 'No matches found nearby';

  @override
  String shareProductText(String title, String price) {
    return 'Check out this $title for ₹$price on Dhondoo To!';
  }

  @override
  String get pleaseLoginToComment => 'Please login to comment';

  @override
  String get addComment => 'Add a comment...';

  @override
  String get noCommentsYetBeFirst =>
      'No comments yet. Be the first to comment!';

  @override
  String get review => 'Review';

  @override
  String get report => 'Report';

  @override
  String get addToCart => 'Add to Cart';

  @override
  String bookingDisabledStoreClosed(String status) {
    return 'Ordering is disabled. Store is currently $status';
  }

  @override
  String get stockStatus => 'Stock Status';

  @override
  String get visibility => 'Visibility';

  @override
  String get orderType => 'Order Type';

  @override
  String get quality => 'Quality';

  @override
  String get available => 'AVAILABLE';

  @override
  String get lowStock => 'LOW_STOCK';

  @override
  String get outOfStock => 'OUT_OF_STOCK';

  @override
  String get public => 'PUBLIC';

  @override
  String get private => 'PRIVATE';

  @override
  String get hidden => 'HIDDEN';

  @override
  String get preOrder => 'PRE-ORDER';

  @override
  String get standard => 'STANDARD';

  @override
  String get premium => 'PREMIUM';

  @override
  String get luxury => 'LUXURY';

  @override
  String get recommended => 'RECOMMENDED';

  @override
  String get new_badge => 'NEW';

  @override
  String get low_stock => 'LOW STOCK';

  @override
  String get thisWeek => 'This Week';

  @override
  String get older => 'Older';

  @override
  String get messageDeleted => 'Message deleted';

  @override
  String get english => 'English';

  @override
  String get hindi => 'Hindi';

  @override
  String get bengali => 'Bengali';

  @override
  String get marathi => 'Marathi';

  @override
  String get tamil => 'Tamil';

  @override
  String get telugu => 'Telugu';

  @override
  String get kannada => 'Kannada';

  @override
  String get malayalam => 'Malayalam';

  @override
  String get gujarati => 'Gujarati';

  @override
  String get punjabi => 'Punjabi';

  @override
  String get odia => 'Odia';

  @override
  String get assamese => 'Assamese';

  @override
  String get suspended => 'SUSPENDED';

  @override
  String get underReview => 'UNDER REVIEW';

  @override
  String get toggleTheme => 'Toggle Theme';

  @override
  String deleteConfirmation(String type) {
    return 'Are you sure you want to delete this $type?';
  }

  @override
  String get village => 'Village';

  @override
  String get block => 'Block';

  @override
  String get district => 'District';

  @override
  String get state => 'State';

  @override
  String get country => 'Country';

  @override
  String get pincode => 'Pincode';

  @override
  String get mobileNumber => 'Mobile Number';

  @override
  String get businessEmail => 'Business Email';

  @override
  String get manualOverrideStatus => 'Manual Override Status';

  @override
  String get updateShop => 'Update Shop';

  @override
  String get shopUpdated => 'Shop updated successfully!';

  @override
  String get shopCreated => 'Shop created successfully!';

  @override
  String get locationNotDetected => 'Location not detected';

  @override
  String coordinates(Object lat, Object lng) {
    return 'Coordinates: $lat, $lng';
  }

  @override
  String get you => 'You';

  @override
  String get newUser => 'NEW USER?';

  @override
  String get newToLocato => 'New to Dhondoo To?';

  @override
  String get like => 'Like';

  @override
  String get product => 'Product';

  @override
  String get service => 'Service';

  @override
  String get reasonSpam => 'Spam';

  @override
  String get reasonFakeInfo => 'Fake Information';

  @override
  String get reasonHarassment => 'Harassment';

  @override
  String get reasonAbuse => 'Abuse';

  @override
  String get reasonCopyright => 'Copyright';

  @override
  String get reasonAdultContent => 'Adult Content';

  @override
  String get reasonViolence => 'Violence';

  @override
  String get reasonOther => 'Other';

  @override
  String get ocrLanguage => 'OCR Language';

  @override
  String get fromCamera => 'From Camera';

  @override
  String get fromGallery => 'From Gallery';

  @override
  String get testCameraCapture => 'Test CamerAwesome photo capture';

  @override
  String get testVideoRecording => 'Test CamerAwesome video recording';

  @override
  String get testImagePicking => 'Test image picking from gallery';

  @override
  String get testVideoPicking => 'Test video picking from gallery';

  @override
  String get testCloudinaryUpload => 'Test media upload to Cloudinary';

  @override
  String get checkPermissionsInfo => 'Check permissions and device info';

  @override
  String get books => 'Books';

  @override
  String get toys => 'Toys';

  @override
  String get stationery => 'Stationery';

  @override
  String get hardware => 'Hardware';

  @override
  String get electricals => 'Electricals';

  @override
  String get petSupplies => 'Pet Supplies';

  @override
  String get sports => 'Sports';

  @override
  String get beauty => 'Beauty';

  @override
  String get health => 'Health';

  @override
  String get jewelry => 'Jewelry';

  @override
  String get automotive => 'Automotive';

  @override
  String get furniture => 'Furniture';

  @override
  String get mobilePhones => 'Mobile Phones';

  @override
  String get laptops => 'Laptops';

  @override
  String get fileName => 'File Name';

  @override
  String get filePath => 'File Path';

  @override
  String get fileSize => 'File Size';

  @override
  String get captureTime => 'Capture Time';

  @override
  String get resolution => 'Resolution';

  @override
  String get unknown => 'Unknown';

  @override
  String get pickVideo => 'Pick Video';

  @override
  String get pickImage => 'Pick Image';

  @override
  String get sentImage => 'Sent an image';

  @override
  String get sentVideo => 'Sent a video';

  @override
  String get photo => 'Photo';

  @override
  String get video => 'Video';

  @override
  String get pleaseLoginToUpdateLocation => 'Please login to update location';

  @override
  String get couldNotGetLocation => 'Could not get current location';

  @override
  String get pending => 'Pending';

  @override
  String get active => 'Active';

  @override
  String get inactive => 'Inactive';

  @override
  String get approved => 'Approved';

  @override
  String get rejected => 'Rejected';

  @override
  String get sessionExpiredMessage =>
      'Your session has expired. Please log in again to continue.';

  @override
  String get appRecoveredFromCrash =>
      'The app has recovered from an unexpected error.';

  @override
  String get call => 'Call';

  @override
  String shareLocationText(String url) {
    return 'Check out this location: $url';
  }

  @override
  String shareProfileText(String name, String id) {
    return 'Chat with $name on Dhondoo To! ID: $id';
  }

  @override
  String get status => 'Status';

  @override
  String get success => 'Success';

  @override
  String get failed => 'Failed';

  @override
  String get seconds => 'seconds';

  @override
  String get account => 'Account';

  @override
  String get preferences => 'Preferences';

  @override
  String get support => 'Support';

  @override
  String get helpSupport => 'Help & Support';

  @override
  String get dangerZone => 'Danger Zone';

  @override
  String get admin => 'Admin';

  @override
  String get general => 'General';

  @override
  String get beFirstInArea =>
      'Be the first in your area to take your shop online!';

  @override
  String get promoteWithReels =>
      'Create a reel and promote your shop to attract customers!';

  @override
  String get addFirstProductHook => 'Add your first product to start selling!';

  @override
  String get addFirstServiceHook =>
      'Add your first service to offer your expertise!';

  @override
  String get watchGuide => 'Watch Guide';

  @override
  String get createShopNow => 'Create Shop Now';

  @override
  String get analytics => 'Analytics';

  @override
  String get totalRevenue => 'Total Revenue';

  @override
  String get totalOrders => 'Total Orders';

  @override
  String get productsSold => 'Products Sold';

  @override
  String get servicesBooked => 'Services Booked';

  @override
  String get last7Days => 'Last 7 Days';

  @override
  String get last30Days => 'Last 30 Days';

  @override
  String get thisMonth => 'This Month';

  @override
  String get lastMonth => 'Last Month';

  @override
  String get noSalesFound => 'No sales found';

  @override
  String get noSalesFoundDescription =>
      'Sales will appear here once customers place orders.';

  @override
  String get createShopToAccessAnalytics =>
      'Create a shop to access analytics.';

  @override
  String get filter => 'Filter';

  @override
  String get calculator => 'Calculator';

  @override
  String get fullName => 'Full Name';

  @override
  String get managePaymentMethods => 'Manage Payment Methods & QR';

  @override
  String get shopUpiId => 'Shop UPI ID / VPA';

  @override
  String get payViaUpiApp => 'PAY VIA GPay / PhonePe / Paytm ⚡';

  @override
  String get copyUpiId => 'COPY';

  @override
  String upiIdCopied(String upi) {
    return 'UPI ID copied: $upi! 📋';
  }

  @override
  String get scanShopQrCode => 'Or Scan Shop QR Code 📷';

  @override
  String get paymentNotesInstructions =>
      'Payment Notes & Instructions for Customers';

  @override
  String get savePaymentDetails => 'SAVE PAYMENT DETAILS';

  @override
  String get bookCourierDispatch => 'Book Parcel / Dispatch Order 🛵';

  @override
  String get openInGoogleMaps => 'Open in Google Maps / Uber 🗺️';

  @override
  String get customerDeliveryLocation => 'Customer Delivery Location';

  @override
  String get confirmDispatchNotifyCustomer =>
      'CONFIRM DISPATCH & NOTIFY CUSTOMER 🛵';

  @override
  String get payShopViaQrUpi => 'Pay Shop via QR / UPI App ⚡';

  @override
  String get urdu => 'Urdu';

  @override
  String get autoDetectLanguage => 'Auto-Detect Language from Location 🌐';

  @override
  String get autoDetectLanguageSub =>
      'Detect regional language automatically using your GPS location';

  @override
  String get manageBusiness => 'Manage Business';

  @override
  String get createBusiness => 'Create Business';

  @override
  String get authRequired => 'Authentication Required';

  @override
  String get loginToViewOrders =>
      'Please log in to view your orders and track purchase history.';

  @override
  String get loginToViewCart =>
      'Please log in to view your shopping cart, add items, and place orders.';

  @override
  String get loginRegisterBtn => 'LOG IN / REGISTER';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get readPrivacyPolicy => 'Read Privacy Policy';

  @override
  String get viewTermsOfService => 'View Terms of Service';

  @override
  String get acknowledgeAndClose => 'Acknowledge & Close';

  @override
  String get iAgreeToThe => 'I agree to the ';

  @override
  String get andWord => ' and ';

  @override
  String get acceptTermsPrivacyError =>
      'Please accept the Terms of Service and Privacy Policy to continue.';

  @override
  String get governedUnderIndianLaw => 'Governed under the Laws of India';

  @override
  String get dpdpaCompliantBadge => 'DPDPA 2023 & IT Rules 2021 Compliant';

  @override
  String get effectiveDateLabel => 'Effective Date: November 2026';

  @override
  String get lastUpdatedLabel => 'Last Updated: November 30, 2026';

  @override
  String get jurisdictionLabel => 'Jurisdiction: Republic of India';

  @override
  String get allRightsReservedFooter =>
      '© 2026 Dhondoo To. All Rights Reserved.';

  @override
  String get channelChatName => 'Chat Messages';

  @override
  String get channelChatDesc => 'Real-time direct chat messages';

  @override
  String get channelOrdersName => 'Orders';

  @override
  String get channelOrdersDesc => 'Order status and updates';

  @override
  String get channelShopUpdatesName => 'Shop Updates';

  @override
  String get channelShopUpdatesDesc => 'Shop status and announcements';

  @override
  String get channelProductUpdatesName => 'Product Updates';

  @override
  String get channelProductUpdatesDesc =>
      'New products, stock updates, and offers';

  @override
  String get channelServiceUpdatesName => 'Service Updates';

  @override
  String get channelServiceUpdatesDesc =>
      'New services and availability updates';

  @override
  String get channelReelUpdatesName => 'Reel Updates';

  @override
  String get channelReelUpdatesDesc => 'New reels and featured video updates';

  @override
  String get channelFollowUpdatesName => 'Follow Updates';

  @override
  String get channelFollowUpdatesDesc => 'New followers and social activity';

  @override
  String get channelGeneralUpdatesName => 'General Updates';

  @override
  String get channelGeneralUpdatesDesc => 'App notifications and announcements';

  @override
  String brandBulletTime(String time) {
    return 'Dhondoo To • $time';
  }

  @override
  String get userNotLoggedIn => 'User not logged in';

  @override
  String get shopIdRequiredUpdateOrder =>
      'Shop ID is required to update order status';

  @override
  String get invalidResponseFormat => 'Invalid response format';

  @override
  String get otpVerificationFailed => 'OTP verification failed';

  @override
  String get failedToSendOtp => 'Failed to send OTP';

  @override
  String get passwordResetFailed => 'Password reset failed';

  @override
  String get googleUserDetailsFailed =>
      'Failed to get user details from Google';

  @override
  String get firebaseIdTokenFailed => 'Failed to obtain Firebase ID token';

  @override
  String get googleAuthFailed => 'Google authentication failed';

  @override
  String get failedToChangeEmail => 'Failed to change email';

  @override
  String get failedToDeleteAccount => 'Failed to delete account';

  @override
  String get startupCheckingInternet => 'Checking Internet...';

  @override
  String get startupNoInternet => 'No Internet Connection';

  @override
  String get startupAuthenticating => 'Authenticating...';

  @override
  String get startupCheckingPermissions => 'Checking Permissions...';

  @override
  String get startupLoadingSystem => 'Loading System Data...';

  @override
  String get startupPreparingMarketplace => 'Preparing Marketplace...';

  @override
  String get startupLoadingProfile => 'Loading Profile...';

  @override
  String get startupAlmostReady => 'Almost Ready...';

  @override
  String get installPwaTitle => 'Install Dhondoo To Web App';

  @override
  String get installPwaSubtitle =>
      'Add to Home Screen for fast, fullscreen access';

  @override
  String get installBtn => 'INSTALL';

  @override
  String get serverUnreachableRetrying =>
      'Server is currently unreachable. Retrying...';

  @override
  String get newWebsiteDeploymentTitle => 'New Website Deployment Available!';

  @override
  String deploymentCommitsCompare(String current, String latest) {
    return 'Current: $current → Latest: $latest';
  }

  @override
  String get moveToLatestDeployment => 'MOVE TO LATEST DEPLOYMENT';

  @override
  String get selectLocation => 'Select Location';

  @override
  String get confirmLocation => 'Confirm Location';

  @override
  String pincodeLabel(String pincode) {
    return 'Pincode $pincode';
  }

  @override
  String get currentGpsLocation => 'Current GPS Location';

  @override
  String get changeBtn => 'Change';

  @override
  String get pinpointExactLocation => 'Pinpoint Exact Location';

  @override
  String get confirmExactPin => 'Confirm Exact Pin';

  @override
  String get gpsSignalUnavailable => 'GPS Signal Unavailable';

  @override
  String get gpsHardwareDisabledMsg =>
      'Device GPS hardware is off or blocked. Please enable Location Services in settings, or type your Pincode / City in the search bar above.';

  @override
  String get searchAreaExample => 'e.g. 110001 or Jaipur';

  @override
  String get searchArea => 'Search area';

  @override
  String get closeLocationMap => 'Close location map';

  @override
  String get satelliteOn => 'Satellite On';

  @override
  String get satellite => 'Satellite';

  @override
  String get moveMapToPlacePin => 'Move map to place pin';

  @override
  String get exactShopAreaPin => 'Exact shop / area pin';

  @override
  String get searchLocationHint => 'Type 6-digit pincode, city or landmark...';

  @override
  String get liveGpsChip => '📍 Live GPS';

  @override
  String get enterPincodeChip => '📮 Enter Pincode';

  @override
  String get cityDelhiNcr => 'Delhi NCR';

  @override
  String get cityMumbai => 'Mumbai';

  @override
  String get cityBengaluru => 'Bengaluru';

  @override
  String get cityKolkata => 'Kolkata';

  @override
  String get cityChennai => 'Chennai';

  @override
  String get cityHyderabad => 'Hyderabad';

  @override
  String get cityPune => 'Pune';

  @override
  String get cityJaipur => 'Jaipur';

  @override
  String get mapDragGuidance =>
      'Drag the map to place the red pin directly on your area or shop. Use Satellite view to spot buildings.';

  @override
  String get mapTileSlowWarning =>
      'Network is slow — satellite map loading. You can still move the pin freely!';

  @override
  String get zoomIn => 'Zoom in';

  @override
  String get zoomOut => 'Zoom out';

  @override
  String get recenterToLiveGps => 'Recenter to live GPS';

  @override
  String get useAutoGps => 'Use Auto GPS';

  @override
  String get detectingExactAddress => 'Detecting exact address...';

  @override
  String get pinnedMapLocation => 'Pinned Map Location';

  @override
  String get dragMapOrSearchHint => 'Search your area above or drag the map';

  @override
  String get adjustImage => 'Adjust Image';

  @override
  String get adjustImageSub =>
      'Position the image within the frame. What you see inside is cropped clearly.';

  @override
  String get adjustLogoCircle => 'Adjust Logo in Circle';

  @override
  String get adjustLogoCircleSub =>
      'Position your logo inside the circle. The circular area will be cleanly cropped for your shop profile.';

  @override
  String get adjustShopBanner => 'Adjust Shop Banner (16:9)';

  @override
  String get adjustShopBannerSub =>
      'Position your banner within the 16:9 frame so it displays clearly across all screens.';

  @override
  String get adjustReelCover => 'Adjust Reel Cover (9:16)';

  @override
  String get adjustReelCoverSub =>
      'Position your vertical cover inside the 9:16 frame for reel previews.';

  @override
  String get adjustSquare => 'Adjust in Square (1:1)';

  @override
  String get adjustSquareSub =>
      'Position the image in the square box. What you see is exactly what gets cropped & uploaded.';

  @override
  String get croppingProgress => 'Cropping...';

  @override
  String get cropAndConfirm => 'Crop & Confirm';

  @override
  String get selectDiscoveryLocation => 'Select Discovery Location';

  @override
  String get searchAroundThisPin => 'Search Around This Pin';

  @override
  String get pinAreaPincodeOnMap => 'Pin Area / Pincode on Map';

  @override
  String get close => 'Close';

  @override
  String get pleaseLoginToContinue => 'Please login to continue';

  @override
  String get cameraNotAccessible => 'Camera device not accessible';

  @override
  String get cameraPermissionDeniedBrowser =>
      'Camera permission was denied. Please allow camera access in browser settings.';

  @override
  String couldNotConnectCamera(String error) {
    return 'Could not connect to camera: $error';
  }

  @override
  String get tryAgain => 'Try Again';

  @override
  String get orDivider => 'OR';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get accountVerifiedSuccess =>
      'Account verified successfully! Please login.';

  @override
  String get deploymentSystemVersion => 'Deployment & System Version';

  @override
  String get checkForUpdates => 'Check for Updates';

  @override
  String get developerOptions => 'Developer Options';

  @override
  String get updateAvailableTitle => 'Update Available 🚀';

  @override
  String get updateAvailableBody =>
      'A new deployment version is ready. Update now for the latest features and fixes.';

  @override
  String get later => 'Later';

  @override
  String get updateNow => 'Update Now';

  @override
  String get runningLatestVersion => 'You are running the latest version!';

  @override
  String get newDeploymentAvailable => 'New Deployment Available';

  @override
  String get latestDeploymentActive => 'Latest Deployment Active';

  @override
  String runningCommitLabel(String commit) {
    return 'Running Commit: $commit';
  }

  @override
  String get checkDeploymentUpdatesTooltip => 'Check for deployment updates';

  @override
  String get olderCommitBuildNotice => 'You are running an older commit build.';

  @override
  String commitComparisonLines(String current, String latest) {
    return 'Current Commit: $current\nLatest Commit: $latest';
  }

  @override
  String get latestCommitActiveDesc =>
      'Your app/website is running the latest deployed commit build.';

  @override
  String versionBuildLabel(String version, String build) {
    return 'Version $version ($build)';
  }

  @override
  String commitHashLabel(String commit) {
    return 'Commit: $commit';
  }

  @override
  String latestServerCommitLabel(String commit) {
    return 'Latest Server Commit: $commit';
  }

  @override
  String buildDateLabel(String date) {
    return 'Build Date: $date';
  }

  @override
  String environmentLabel(String env) {
    return 'Environment: $env';
  }

  @override
  String get detectingGpsLanguage =>
      'Detecting GPS location & updating regional language... 🌐';

  @override
  String exactDeliveryGpsCaptured(int accuracy) {
    return 'Exact delivery GPS captured (±${accuracy}m) 📍';
  }

  @override
  String get gpsWeakTapPin =>
      'GPS is weak/off. Tap the map pin icon to choose your exact delivery location.';

  @override
  String get backToExplore => 'Back to Explore';

  @override
  String get shopSubtotal => 'Shop Subtotal:';

  @override
  String get homeDeliveryChip => 'Home Delivery 🚗💨';

  @override
  String get selfPickupChip => 'Self-Pickup 🏪';

  @override
  String get itemsSubtotalLabel => 'Items Subtotal:';

  @override
  String get deliveryChargeLabel => 'Delivery Charge';

  @override
  String get addedByShopkeeper => 'Added by shopkeeper';

  @override
  String get deliveryChargeConfirmNotice =>
      'Delivery charge will be added by shopkeeper. Please confirm before paying.';

  @override
  String get itemsTotal => 'Items Total';

  @override
  String get pinDeliveryLocationOnMap => 'Pin Delivery Location on Map';

  @override
  String get useCurrentGpsLocation => 'Use Current GPS Location';

  @override
  String get selfPickupSelectedNotice =>
      'Self-Pickup selected: Visit the shop directly to collect your order. No delivery fee! 🏪';

  @override
  String get confirmAndPlaceOrderBtn => 'Confirm & Place Order 🚗💨';

  @override
  String get placePickupOrderBtn => 'Place Pickup Order 🏪';

  @override
  String gpsPrefixCoords(String lat, String lng) {
    return 'GPS: $lat, $lng';
  }

  @override
  String get removeAttachment => 'Remove Attachment';

  @override
  String unblockedUser(String name) {
    return 'Unblocked $name';
  }

  @override
  String blockedUser(String name) {
    return 'Blocked $name';
  }

  @override
  String blockUserQuestion(String name) {
    return 'Block $name?';
  }

  @override
  String get blockedContactsNotice =>
      'Blocked contacts will no longer be able to call you or send you messages.';

  @override
  String get clearChatConfirm =>
      'Are you sure you want to clear all messages in this conversation?';

  @override
  String unblockUser(String name) {
    return 'Unblock $name';
  }

  @override
  String copiedPhoneClipboard(String phone) {
    return 'Copied $phone to clipboard';
  }

  @override
  String get copyPhone => 'Copy Phone';

  @override
  String muteNotificationsOn(String label) {
    return 'Mute Notifications (On)';
  }

  @override
  String muteNotificationsEnabled(String label) {
    return 'Mute notifications enabled';
  }

  @override
  String muteNotificationsDisabled(String label) {
    return 'Mute notifications disabled';
  }

  @override
  String get deleteChatConfirm =>
      'Are you sure you want to delete this conversation? Messages will be removed from your chat list.';

  @override
  String get analyticsBetaNotice => 'Analytics is currently in Beta version 🚀';

  @override
  String get createReceipt => 'Create Receipt';

  @override
  String get feedSubtitleTagline => 'Local Shopping & Reels Discovery';

  @override
  String get updateGpsLocationTooltip => 'Update GPS Location';

  @override
  String get yourLocation => 'Your Location';

  @override
  String nearbyWithArea(String area) {
    return 'Nearby ($area)';
  }

  @override
  String noShopsNearbyRadius(int radius) {
    return 'No shops found within ${radius}km of your location';
  }

  @override
  String get expandSearchRadiusHint =>
      'Try increasing the distance filter above to expand your search.';

  @override
  String get checkBackLaterHint => 'Check back later or explore another area.';

  @override
  String get noItemsFound => 'No items found';

  @override
  String get tryAdjustingSearchOrCategory =>
      'Try adjusting your search or category';

  @override
  String get verifyYourBusiness => 'Verify Your Business';

  @override
  String get loadingApplicationStatus => 'Loading application status...';

  @override
  String get getVerifiedBadgeDesc =>
      'Get verified badge, video proof & trust on Dhondoo To';

  @override
  String get applicationSubmitted => 'Application Submitted';

  @override
  String get applicationSubmittedDesc =>
      'Upload business registration or identity documents to proceed';

  @override
  String get documentsUnderReview => 'Documents Under Review';

  @override
  String get documentsUnderReviewDesc =>
      'Our team is reviewing your documents (1–2 hrs)';

  @override
  String get recordPremisesVideo => 'Record Premises Video';

  @override
  String get recordPremisesVideoDesc =>
      'Documents approved! Record a 30s shop/workplace video for final approval';

  @override
  String get videoUnderFinalReview => 'Video Under Final Review';

  @override
  String get videoUnderFinalReviewDesc =>
      'Our team is checking your premises video';

  @override
  String get verifiedBusinessStatus => 'Verified Business Status';

  @override
  String get verifiedBusinessStatusDesc =>
      'Official Dhondoo To verification badge & video proof active!';

  @override
  String get reuploadRequired => 'Re-upload Required';

  @override
  String get reuploadRequiredDesc =>
      'Action required: Please re-upload the requested documents or video';

  @override
  String get verificationRejected => 'Verification Rejected';

  @override
  String get verificationRejectedDesc =>
      'Review feedback & reapply for business verification';

  @override
  String get subscriptionExpired => 'Subscription Expired';

  @override
  String get subscriptionExpiredDesc =>
      'Renew your plan to reactivate your verification badge';

  @override
  String get resumePrefix => 'Resume: ';

  @override
  String get verificationLabel => 'Verification';

  @override
  String get reuploadBadge => 'Re-upload';

  @override
  String get uploadDocsBadge => 'Upload Docs';

  @override
  String get recordVideoBadge => 'Record Video';

  @override
  String get inReviewBadge => 'In Review';

  @override
  String get viewStatusBadge => 'View Status';

  @override
  String get verifyNowBadge => 'Verify Now';

  @override
  String businessStatusUpdated(String status) {
    return 'Business status updated to $status';
  }

  @override
  String failedToUpdateStatus(String error) {
    return 'Failed to update status: $error';
  }

  @override
  String errorWithColon(String error) {
    return 'Error: $error';
  }

  @override
  String get editBusinessInfo => 'Edit Business Info';

  @override
  String get switchOrAddBusiness => 'Switch or Add Business';

  @override
  String get noBusinessRegistered => 'No Business Registered';

  @override
  String get createShopPrompt =>
      'Create a shop or service profile to start selling on Dhondoo To';

  @override
  String get createBusinessNow => 'Create Business Now';

  @override
  String get shopOperatingStatus => 'Shop Operating Status';

  @override
  String get autoBasedOnTimings => 'Auto (Based on timings)';

  @override
  String get openManuallyOpened => 'Open (Manually opened)';

  @override
  String get closedManuallyClosed => 'Closed (Manually closed)';

  @override
  String get manualOverrideLabel => 'Manual Override';

  @override
  String get openLabel => 'Open';

  @override
  String get closedLabel => 'Closed';

  @override
  String get autoScheduleLabel => 'Auto Schedule';

  @override
  String acceptingOrdersStatus(String status) {
    return 'Accepting Orders ($status)';
  }

  @override
  String autoTimingsValue(String open, String close) {
    return 'Auto ($open - $close)';
  }

  @override
  String get noPaymentQrNoteAdded => 'No payment QR or note added';

  @override
  String get socialMediaLinks => 'Social Media Links';

  @override
  String socialLinksCount(int count) {
    return '$count links added';
  }

  @override
  String get noSocialLinksAdded => 'No social links added';

  @override
  String get createBillingReceipt => 'Create Billing & Receipt';

  @override
  String get createReceiptSubtitle =>
      'Generate official bills, calculate totals & track orders';

  @override
  String get viewDashboardAndOrders => 'View Dashboard & Orders';

  @override
  String get manageProductsAndServices => 'Manage products, services & orders';

  @override
  String get businessInfoSaved => 'Business Info';

  @override
  String get businessNameLabel => 'Business Name';

  @override
  String get typeLabel => 'Type';

  @override
  String get slugLabel => 'Slug';

  @override
  String get statusLabel => 'Status:';

  @override
  String get changeProfileLogo => 'Change Profile Logo';

  @override
  String get changeShopBanner => 'Change Shop Banner (16:9)';

  @override
  String get deleteBusiness => 'Delete Business';

  @override
  String get areYouSure => 'Are you sure?';

  @override
  String deleteBusinessWarning(String name) {
    return 'This will permanently delete \"$name\" and all associated products, services, and reels. This cannot be undone.';
  }

  @override
  String get businessDeletedSuccess => 'Business deleted successfully';

  @override
  String failedToDelete(String error) {
    return 'Failed to delete: $error';
  }

  @override
  String get primaryUpiRequiredForLink =>
      'Please enter your Primary UPI ID first to generate a link QR code.';

  @override
  String get qrGeneratedFromUpi =>
      'QR Code generated from your UPI ID! Tap Save to upload.';

  @override
  String failedToGenerateQr(String error) {
    return 'Failed to generate QR: $error';
  }

  @override
  String get qr1Uploaded => 'QR 1 uploaded successfully!';

  @override
  String get qr2Uploaded => 'QR 2 uploaded successfully!';

  @override
  String failedToUploadQr(String error) {
    return 'Failed to upload QR: $error';
  }

  @override
  String get paymentDetailsSaved => 'Payment details saved successfully! 💰';

  @override
  String failedToSavePayment(String error) {
    return 'Failed to save payment details: $error';
  }

  @override
  String get primaryQrLabel => 'Primary QR Code';

  @override
  String get primaryQrTitle => 'Adjust Primary Payment QR';

  @override
  String get secondaryQrTitle => 'Adjust Secondary Payment QR';

  @override
  String get upiIdInvalidAt =>
      'Please enter a valid UPI ID containing \"@\" (e.g. name@okaxis)';

  @override
  String get paymentSetupHeaderDesc =>
      'Customers will see your uploaded QR codes & UPI IDs when paying for orders.';

  @override
  String get primaryUpiRequiredHint => 'e.g. myshop@okicici or 9876543210@ybl';

  @override
  String get secondaryUpiOptionalLabel => 'Secondary UPI ID (Optional)';

  @override
  String get secondaryUpiHint => 'e.g. backup@paytm';

  @override
  String get qrCodesSectionTitle => 'Payment QR Codes (Up to 2)';

  @override
  String get qr1Label => 'QR Code 1 (Primary)';

  @override
  String get qr2Label => 'QR Code 2 (Backup / Optional)';

  @override
  String get generateFromUpiBtn => 'Generate from UPI';

  @override
  String get uploadQrBtn => 'Upload QR';

  @override
  String get paymentInstructionsHint =>
      'e.g. Send screenshot on chat after payment, or call for cash on delivery.';

  @override
  String get socialLinksUpdated => 'Social links updated!';

  @override
  String failedToSaveSocialLinks(String error) {
    return 'Failed to save social links: $error';
  }

  @override
  String get manageSocialLinks => 'Manage Social Links';

  @override
  String get socialLinksHeaderDesc =>
      'Add your social profiles to display direct links at the bottom of your shop page.';

  @override
  String get instagramProfileUrl => 'Instagram Profile URL';

  @override
  String get facebookPageUrl => 'Facebook Page URL';

  @override
  String get youtubeChannelUrl => 'YouTube Channel URL';

  @override
  String get whatsappNumberOrLink => 'WhatsApp Number / Link';

  @override
  String get whatsappHint => '10-digit number or https://wa.me/...';

  @override
  String get snapchatProfileUrl => 'Snapchat Profile URL';

  @override
  String get linkedinProfileUrl => 'LinkedIn Profile URL';

  @override
  String get emailAddress => 'Email Address';

  @override
  String get emailHint => 'contact@yourshop.com';

  @override
  String get saveSocialLinksBtn => 'Save Social Links';

  @override
  String get savingDots => 'Saving...';

  @override
  String get qrCodeDownloaded => 'QR Code downloaded!';

  @override
  String failedToSaveQr(String error) {
    return 'Failed to save QR: $error';
  }

  @override
  String shareShopQrText(String name, String url) {
    return 'Scan to check out $name on Dhondoo To!\n$url';
  }

  @override
  String copiedProfileUrl(String url) {
    return 'Copied $url';
  }

  @override
  String get verifiedMerchant => 'Verified Merchant';

  @override
  String get scanQrToOpenShop => 'Scan QR to open shop directly';

  @override
  String get shareLink => 'Share Link';

  @override
  String get saveQr => 'Save QR';

  @override
  String get openShopUrl => 'Open Shop URL';

  @override
  String get selectYourRole => 'Select Your Role';

  @override
  String get roleCustomerTitle => 'Customer';

  @override
  String get roleCustomerSubtitle => 'Explore nearby shops and buy products';

  @override
  String get roleShopkeeperTitle => 'Shopkeeper / Business';

  @override
  String get roleShopkeeperSubtitle => 'Create and manage your digital shop';

  @override
  String get businessTypeRetail => 'Retail Store';

  @override
  String get businessTypeGrocery => 'Grocery / Kirana';

  @override
  String get businessTypeRestaurant => 'Restaurant / Cafe';

  @override
  String get businessTypePharmacy => 'Pharmacy / Medical';

  @override
  String get businessTypeService => 'Service Provider';

  @override
  String get businessTypeB2b => 'B2B Supplier / Wholesale';

  @override
  String get businessTypeOther => 'Other';

  @override
  String failedToPickBanner(String error) {
    return 'Failed to pick banner: $error';
  }

  @override
  String gpsAcquiredHighAccuracy(int accuracy) {
    return 'Live GPS acquired (accuracy: ±${accuracy}m)';
  }

  @override
  String get gpsWeakIndoorNotice =>
      'GPS is weak/indoor. Tap \"Pinpoint Shop on Map\" to select the exact spot on the satellite map.';

  @override
  String failedToGetGps(String error) {
    return 'Failed to get GPS location: $error';
  }

  @override
  String failedToUploadBanner(String error) {
    return 'Failed to upload banner: $error';
  }

  @override
  String get uploadShopBannerRequired =>
      'Please upload a Shop Banner (16:9 landscape)';

  @override
  String get selectLocationRequired =>
      'Please pinpoint your shop location on the map or use Live GPS';

  @override
  String get shopUpdateRequestSubmitted =>
      'Shop update request submitted for admin review!';

  @override
  String failedToSaveShop(String error) {
    return 'Failed to save shop: $error';
  }

  @override
  String get locationAddressMismatch => 'Location & Address Mismatch';

  @override
  String get locationMismatchDesc =>
      'The address you typed does not match your chosen map pin / GPS coordinates.';

  @override
  String get editAddress => 'Edit Address';

  @override
  String get movePinToAddress => 'Move Pin to Address';

  @override
  String get autoFillFromGps => 'Auto-Fill from GPS';

  @override
  String get noticeTitle => 'Notice';

  @override
  String get reviewBtn => 'Review';

  @override
  String get proceedBtn => 'Proceed';

  @override
  String mismatchState(String expected, String entered) {
    return 'State mismatch: Map pin is in $expected, not $entered.';
  }

  @override
  String mismatchPincode(String expected, String entered) {
    return 'Pincode mismatch: Pin location is PIN $expected, not $entered.';
  }

  @override
  String mismatchManualPinDrift(String expected, String entered) {
    return 'Pin location ($expected) doesn\'t match your typed address ($entered). Tap \"Move Pin to Address\" or adjust the pin on the map.';
  }

  @override
  String mismatchDistanceCritical(String distance) {
    return 'Address is $distance km away from your current GPS location.';
  }

  @override
  String mismatchDistanceMinor(String distance) {
    return 'Typed address is ~$distance km from GPS pin. Proceeding with manual pin.';
  }

  @override
  String mismatchDistrict(String expected, String entered) {
    return 'District mismatch: Pin is in $expected district, not $entered.';
  }

  @override
  String get uploadStorefrontBanner => 'Upload Storefront Banner *';

  @override
  String get required16by9 => 'Required (16:9 landscape)';

  @override
  String get shopBanner16by9 => 'Shop Banner (16:9) *';

  @override
  String get shopNameMin3 => 'Shop name must be at least 3 characters';

  @override
  String get valid10DigitMobile => 'Enter valid 10-digit mobile number';

  @override
  String get businessTypeRequired => 'Business Type *';

  @override
  String get shopLocationAndAddress => 'Shop Location & Address';

  @override
  String get autoDetectingAddress => 'Auto-detecting address...';

  @override
  String get pincode6DigitsRequired => '6-digit pincode is required';

  @override
  String get hideProductsWhenClosed => 'Hide Products When Closed';

  @override
  String get hideProductsWhenClosedSub =>
      'Hide catalog from public discovery when store status is CLOSED';

  @override
  String get exactMapPin => 'Exact Map Pin';

  @override
  String get gpsReady => 'GPS Ready';

  @override
  String get refreshLiveGps => 'Refresh Live GPS';

  @override
  String get indoorGpsWarning =>
      'Indoor GPS may drift slightly. Verify the exact mark on your shop on the satellite map below.';

  @override
  String get pinpointShopOnMap => 'Pinpoint Shop on Map (Satellite)';

  @override
  String get adjustExactPinOnMap => 'Adjust Exact Pin on Map (Satellite)';

  @override
  String get verifyingLocation => 'Verifying Location...';

  @override
  String get savingShop => 'Saving Shop...';

  @override
  String get editModeReviewNotice =>
      'Updating details sends a review request to admin.';

  @override
  String get uploadAtLeastOneProductImage =>
      'Please upload at least one product image';

  @override
  String get businessIdMissingCreateFirst =>
      'Business ID missing. Please create a business first.';

  @override
  String get productUpdatedSuccess => 'Product updated successfully';

  @override
  String get productAddedSuccess => 'Product added successfully';

  @override
  String get photos1To4Required => 'Photos (1–4) *';

  @override
  String get addPhoto => 'Add Photo';

  @override
  String get productNameRequired => 'Product Name *';

  @override
  String get productNameMin2 => 'Product name must be at least 2 characters';

  @override
  String get priceRupeesRequired => 'Price (₹) *';

  @override
  String get validPriceRequired => 'Valid price is required';

  @override
  String get validQuantityRequired => 'Valid quantity is required';

  @override
  String get categoryRequiredStar => 'Category *';

  @override
  String get categoryRequired => 'Category is required';

  @override
  String get visibilityRequired => 'Visibility *';

  @override
  String get qualityRequired => 'Quality *';

  @override
  String get orderTypeRequired => 'Order Type *';

  @override
  String get badgeRequired => 'Badge *';

  @override
  String get descriptionRequiredStar => 'Description *';

  @override
  String get descriptionRequired => 'Description is required';

  @override
  String get updateProductBtn => 'Update Product';

  @override
  String get uploadServiceThumbnailRequired =>
      'Please upload a service thumbnail photo';

  @override
  String get serviceUpdatedSuccess => 'Service updated successfully';

  @override
  String get serviceAddedSuccess => 'Service added successfully';

  @override
  String get serviceThumbnailPhotoRequired => 'Service Thumbnail (Photo) *';

  @override
  String get uploadServicePhoto => 'Upload Service Photo';

  @override
  String get servicePromoVideoOptional => 'Service Promo Video (Optional)';

  @override
  String get videoUploaded => 'Video uploaded';

  @override
  String get addShortVideo => 'Add Short Video';

  @override
  String get serviceNameRequired => 'Service Name *';

  @override
  String get serviceNameMin2 => 'Service name must be at least 2 characters';

  @override
  String get startingPriceRupeesRequired => 'Starting Price (₹) *';

  @override
  String get durationExampleRequired => 'Duration * (e.g. 1 hour)';

  @override
  String get durationRequired => 'Duration is required';

  @override
  String get suggestionRequired => 'Suggestion *';

  @override
  String get serviceDescriptionRequired => 'Service Description *';

  @override
  String get updateServiceBtn => 'Update Service';

  @override
  String get uploadReelVideoRequired => 'Please upload a video for the reel';

  @override
  String get uploadReelCoverRequired =>
      'Please upload a cover thumbnail (9:16) for the reel';

  @override
  String get businessIdMissing =>
      'Business ID is missing. Please create or select a shop first.';

  @override
  String get gpsWeakIndoors =>
      'Could not lock sharp GPS indoors. Tap \"Pin on Map\" & switch to Satellite view to pinpoint.';

  @override
  String get addressAutoDetectedGps =>
      'Address auto-detected from physical GPS location.';

  @override
  String get tapGpsButtonToDetect =>
      'Please tap the GPS button to detect your physical shop coordinates.';

  @override
  String get businessVerificationBetaNotice =>
      'Business Verification is currently in Beta version 🔒🚀';

  @override
  String get subscriptionPlansBetaNotice =>
      'Subscription plans are currently in Beta version 🔒🚀';

  @override
  String get storeOpenClosed => 'Store Open / Closed';

  @override
  String get autoModeDesc =>
      'Automate opening and closing based on store schedule';

  @override
  String openingTimeLabel(String time) {
    return 'Opening: $time';
  }

  @override
  String closingTimeLabel(String time) {
    return 'Closing: $time';
  }

  @override
  String get requestChange => 'Request Change';

  @override
  String get regionState => 'Region / State';

  @override
  String get retryConnection => 'Retry Connection';

  @override
  String get verifiedOnPlatform => 'Verified on Dhondoo To Platform';

  @override
  String idLabelPrefix(String id) {
    return 'ID: $id';
  }

  @override
  String get croppedQrUploadedSuccess =>
      'Cropped QR code uploaded successfully! ✅';

  @override
  String get paymentDetailsUpdatedSuccess =>
      'Payment details updated successfully! ✅';

  @override
  String get maxSocialLinksAllowed => 'Maximum 5 social media links allowed.';

  @override
  String get socialLinksSavedSuccess =>
      'Social media links saved successfully! ✅';

  @override
  String errorSharingQr(String error) {
    return 'Error sharing QR code: $error';
  }

  @override
  String errorSavingQr(String error) {
    return 'Error saving QR code: $error';
  }

  @override
  String get courierBookingInProgress =>
      'Courier booking in progress. Tracking link will appear shortly 🚗💨';

  @override
  String get pleaseEnterCustomerName => 'Please enter Customer Name';

  @override
  String get pleaseEnterCustomerPhone => 'Please enter Customer Phone Number';

  @override
  String get pleaseAddAtLeastOneItem => 'Please add at least one item';

  @override
  String get noDeliveryAddressOrGps =>
      'No delivery address or GPS coordinates available for this order.';

  @override
  String get deliveryLocationCopied =>
      'Customer delivery location copied to clipboard! 📋';

  @override
  String get orderMarkedDispatched =>
      'Order marked Dispatched & tracking details updated! 🛵';

  @override
  String failedToUpdateDispatchStatus(String error) {
    return 'Failed to update dispatch status: $error';
  }

  @override
  String get callAgentBtn => 'Call Agent';

  @override
  String get openExternalTrackingBtn =>
      'Open External Delivery Partner Tracking Website 🌐';

  @override
  String couldNotOpenPaymentAppError(String error) {
    return 'Could not open payment app: $error. You can copy the UPI ID below.';
  }

  @override
  String labelCopiedUpiHint(String label) {
    return '$label copied! You can paste in your UPI app.';
  }

  @override
  String get paymentQrDownloadedSuccess =>
      'Payment QR code downloaded successfully! 📥';

  @override
  String paymentQrSavedPath(String path) {
    return 'Payment QR code saved to $path 📥';
  }

  @override
  String get pleaseFillNameAndPhone => 'Please fill in Name and Phone Number.';

  @override
  String get appointmentRequested => 'Appointment Requested!';

  @override
  String submissionFailed(String error) {
    return 'Submission failed: $error';
  }

  @override
  String get selectFileAndUpload => 'Select File & Upload';

  @override
  String get uploadDocumentBtn => 'Upload Document';

  @override
  String get reelUpdatedSuccess => 'Reel updated successfully';

  @override
  String get reelPublishedSuccess => 'Reel published successfully';

  @override
  String failedToSaveReel(String error) {
    return 'Failed to save reel: $error';
  }

  @override
  String get reelVideoRequired => 'Reel Video *';

  @override
  String get videoReady => 'Video ready';

  @override
  String get uploadVideoRequired => 'Upload Video *';

  @override
  String get cover9by16Required => 'Cover (9:16) *';

  @override
  String get uploadCoverRequired => 'Upload Cover *';

  @override
  String get reelTitleRequired => 'Reel Title *';

  @override
  String get reelTitleMin2 => 'Reel title must be at least 2 characters';

  @override
  String get descriptionCaptionRequired => 'Description / Caption *';

  @override
  String get updateReelBtn => 'Update Reel';

  @override
  String get publishReelBtn => 'Publish Reel';

  @override
  String get enumRefurbished => 'Refurbished';

  @override
  String get enumUsed => 'Used (Second-hand)';

  @override
  String get enumEconomy => 'Economy';

  @override
  String get enumCustom => 'Custom';

  @override
  String get enumBulk => 'Bulk';

  @override
  String get enumRegular => 'Regular';

  @override
  String get enumFeatured => 'Featured';

  @override
  String get enumBestseller => 'Bestseller';

  @override
  String get enumNewArrival => 'New Arrival';

  @override
  String get enumDiscount => 'Discount';

  @override
  String get enumBooking => 'Booking';

  @override
  String get enumOnSite => 'On-Site';

  @override
  String get enumRemote => 'Remote';

  @override
  String get enumDefault => 'Default';

  @override
  String get enumPopular => 'Popular';

  @override
  String get enumBestValue => 'Best Value';

  @override
  String get enumTopRated => 'Top Rated';

  @override
  String get scanQrShort => 'Scan QR';

  @override
  String get yourBusiness => 'Your Business';

  @override
  String get businessAlreadyVerified => 'This business is already verified!';

  @override
  String get switchBusinessAccount => 'Switch Business Account';

  @override
  String get addBusiness => 'Add Business';

  @override
  String switchedActiveBusiness(String name) {
    return 'Switched active business to $name';
  }

  @override
  String errorLoadingBusinesses(String error) {
    return 'Error loading businesses: $error';
  }

  @override
  String get addAnotherBusiness => 'Add Another Business';

  @override
  String get businessDocuments => 'Business Documents';

  @override
  String get businessDocsSubtitle => 'Business Registration & Address Proof';

  @override
  String get manageYourAccount => 'Manage Your Account';

  @override
  String get updateInfo => 'Update Info';

  @override
  String get deleteAcc => 'Delete Account';

  @override
  String get verifyYourBusinessBeta => 'Verify Your Business (Beta)';

  @override
  String get viewSubscriptionBeta => 'View Subscription (Beta)';

  @override
  String get viewYourDocument => 'View Your Document';

  @override
  String get radiusLabel => 'Radius:';

  @override
  String get radiusMax => '100km (Max)';

  @override
  String get previewLabel => 'Preview';

  @override
  String get closeShop => 'Close Shop';

  @override
  String get openShop => 'Open Shop';

  @override
  String couldNotOpenLink(String error, Object url) {
    return 'Could not open link: $error';
  }

  @override
  String connectWithName(String name) {
    return 'Connect with $name';
  }

  @override
  String get connectWithUs => 'Connect with us';

  @override
  String get officialVerifiedMerchant => 'Official Verified Merchant ✓';

  @override
  String get unavailableLabel => 'Unavailable';

  @override
  String get businessVerificationPending => 'Business Verification Pending';

  @override
  String get officialPremisesVerificationVideo =>
      'Official Premises Verification Video';

  @override
  String get failedToPlayVerificationVideo =>
      'Failed to play verification video';

  @override
  String get verifiedPremisesIdentity =>
      'Verified physical premises & merchant identity';

  @override
  String get createNewReceiptOrder => 'Create New Receipt & Order';

  @override
  String itemsCount(int count) {
    return '$count items';
  }

  @override
  String get deliverToCustomer => 'Deliver To Customer:';

  @override
  String get deliveryAddressColon => 'Delivery Address:';

  @override
  String get mapsShort => 'Maps';

  @override
  String get acceptOrderAction => 'Accept Order 🟢';

  @override
  String get rejectOrderAction => 'Reject Order 🔴';

  @override
  String get confirmPaymentAction => 'Confirm Payment 🟢';

  @override
  String get cancelOrderAction => 'Cancel Order 🔴';

  @override
  String get markReadyAction => 'Mark Ready 🟢';

  @override
  String get handedOverAction => 'Handed Over 🟢';

  @override
  String get dispatchCourierAction => 'Dispatch / Book Courier 🟢';

  @override
  String get trackOrderAction => 'Track Order 🛵';

  @override
  String get cancelCourierAction => 'Cancel Courier 🔴';

  @override
  String get bookingCourierProgress => 'Booking courier / Updating status... ⏳';

  @override
  String get bookingCourierLabel => 'Booking courier... ⏳';

  @override
  String get markDeliveredAction => 'Mark Delivered 🟢';

  @override
  String get createEditReceiptAction => 'Create / Edit Receipt 📄';

  @override
  String get payShopViaUpiAction => 'Pay Shop via UPI (GPay/PhonePe/Paytm) ⚡';

  @override
  String get viewDownloadReceiptAction => 'View / Download Receipt 📄';

  @override
  String get liveTrackDeliveryAction => 'Live Track Delivery 🛵';

  @override
  String get confirmParcelReceivedAction =>
      'Confirm Parcel Received / Mark Delivered ✅';

  @override
  String get cancelCourierTitle => 'Cancel Courier?';

  @override
  String get cancelCourierConfirmBody =>
      'Are you sure you want to cancel this courier booking? This will notify the customer and revert the order to Ready status.';

  @override
  String get noKeepBooking => 'No, Keep Booking';

  @override
  String get courierBookingCancelled => 'Courier booking cancelled ❌';

  @override
  String failedToCancelCourier(String error) {
    return 'Failed to cancel courier: $error';
  }

  @override
  String get yesCancelCourier => 'Yes, Cancel Courier';

  @override
  String couldNotOpenTrackingUrl(String url) {
    return 'Could not open tracking URL: $url';
  }

  @override
  String get liveTrackingUnavailable =>
      'Live tracking link is not available yet. Contact seller or wait for courier pickup.';

  @override
  String get statusPaymentConfirmed => 'Payment Confirmed';

  @override
  String get statusDispatched => 'Dispatched';

  @override
  String get statusOutForDelivery => 'Out for Delivery';

  @override
  String get statusOrderCancelled => 'Order Cancelled';

  @override
  String get statusOrderRejectedByShop => 'Order Rejected by Shop';

  @override
  String get stepPlaced => 'Placed';

  @override
  String get stepAccepted => 'Accepted';

  @override
  String get stepPreparing => 'Preparing';

  @override
  String get stepOnWay => 'On the Way';

  @override
  String get stepDelivered => 'Delivered';

  @override
  String get catalogEmptyNotice => 'No products in your shop catalog yet.';

  @override
  String get pickProductFromShop => 'Pick Product from Your Shop';

  @override
  String couldNotLoadShopProducts(String error) {
    return 'Could not load shop products: $error';
  }

  @override
  String enterItemNameIndex(int index) {
    return 'Please enter item #$index name';
  }

  @override
  String enterItemPricePositive(String name) {
    return 'Please enter price (> 0) for \"$name\"';
  }

  @override
  String failedToCreateReceiptOrder(String error) {
    return 'Failed to create receipt & order: $error';
  }

  @override
  String get noShopToCreateReceipt =>
      'You need to create a shop first to generate a receipt.';

  @override
  String get createReceiptAndOrder => 'Create Receipt & Order';

  @override
  String get customerDetails => 'Customer Details';

  @override
  String get customerNameRequired => 'Customer Name *';

  @override
  String get enterCustomerName => 'Enter customer name';

  @override
  String get customerPhoneRequired => 'Customer Phone Number *';

  @override
  String get enterValidPhone => 'Enter a valid phone number';

  @override
  String get counterPickup => 'Counter / Pickup';

  @override
  String get homeDelivery => 'Home Delivery 🚗💨';

  @override
  String get deliveryAddressRequired => 'Delivery Address *';

  @override
  String get deliveryChargeOptional => 'Delivery Charge (₹) (Optional)';

  @override
  String get orderPaymentStatus => 'Order / Payment Status';

  @override
  String get deliveredPaid => 'Delivered / Paid';

  @override
  String get acceptedPending => 'Accepted / Pending';

  @override
  String get noteOptional => 'Note (Optional)';

  @override
  String get itemsParticulars => 'Items / Particulars';

  @override
  String get catalogBtn => 'Catalog';

  @override
  String itemIndexNameRequired(int index) {
    return 'Item #$index Name *';
  }

  @override
  String get unitPriceRequired => 'Unit Price (₹) *';

  @override
  String subtotalItemsCount(int count) {
    return 'Subtotal ($count items)';
  }

  @override
  String get noProductsInCatalogYet =>
      'No products found in your shop catalog yet. Type item details manually.';

  @override
  String pleaseEnterItemNamePrefix(int index) {
    return 'Please enter name for item #$index';
  }

  @override
  String get catalogLabel => 'Catalog';

  @override
  String get grandTotal => 'Grand Total';

  @override
  String get creatingOrderAndReceipt => 'Creating Order & Receipt...';

  @override
  String get createOrderAndGenerateReceipt => 'Create Order & Generate Receipt';

  @override
  String get orderReceiptUpdated => 'Order & receipt updated successfully!';

  @override
  String failedToUpdateReceipt(String error) {
    return 'Failed to update receipt: $error';
  }

  @override
  String shareOrderReceiptFromShop(String id, String shop) {
    return 'Order Receipt #$id from $shop';
  }

  @override
  String shareOrderReceiptId(String id) {
    return 'Order Receipt #$id';
  }

  @override
  String couldNotShareReceipt(String error) {
    return 'Could not share receipt: $error';
  }

  @override
  String get editOrderAndReceipt => 'Edit Order & Receipt';

  @override
  String get orderReceiptPreview => 'Order Receipt Preview';

  @override
  String get orderReceipt => 'Order Receipt';

  @override
  String get editItemsDetailsTooltip => 'Edit Items / Details';

  @override
  String get shareDownloadReceiptTooltip => 'Share / Download Receipt';

  @override
  String get shareDownloadReceiptBtn => 'Share / Download Receipt';

  @override
  String get editOrderReceiptDetails => 'Edit Order & Receipt Details';

  @override
  String get deliveryAddressOptional => 'Delivery Address (Optional)';

  @override
  String get saveAndUpdateReceipt => 'Save & Update Receipt';

  @override
  String get officialOrderReceipt => 'OFFICIAL ORDER RECEIPT';

  @override
  String get phonePrefix => 'Phone: ';

  @override
  String get shopQr => 'Shop QR';

  @override
  String get orderIdPrefix => 'ORDER ID: ';

  @override
  String get counterPickupUpper => 'COUNTER / PICKUP';

  @override
  String get homeDeliveryUpper => 'HOME DELIVERY';

  @override
  String get customerNameUpper => 'CUSTOMER NAME';

  @override
  String get customerPhoneUpper => 'CUSTOMER PHONE';

  @override
  String get addressUpper => 'ADDRESS';

  @override
  String get particularsUpper => 'PARTICULARS';

  @override
  String get qtyUpper => 'QTY';

  @override
  String get rateUpper => 'RATE';

  @override
  String get amountUpper => 'AMOUNT';

  @override
  String get totalUpper => 'TOTAL';

  @override
  String get rupeesInWordsPrefix => 'Rupees in words: ';

  @override
  String get notePrefix => 'Note: ';

  @override
  String forShopUpper(String shop) {
    return 'For $shop';
  }

  @override
  String get authorizedSignature => 'Authorized Signature';

  @override
  String get orderPaymentTitle => 'Order Payment';

  @override
  String orderShopSubtitle(String id, String shop) {
    return 'Order #$id • $shop';
  }

  @override
  String get shareQr => 'Share QR';

  @override
  String get downloadQr => 'Download QR';

  @override
  String get totalPayableUpper => 'TOTAL PAYABLE';

  @override
  String get noQrUploadedNotice =>
      'No QR code uploaded by this shopkeeper yet.\nYou can pay using their UPI ID below.';

  @override
  String get scanAndPayAnyUpi =>
      'Scan & Pay using any UPI app (GPay, PhonePe, Paytm, BHIM)';

  @override
  String get payViaUpiAppTitle => 'Pay via UPI App (GPay / PhonePe / Paytm)';

  @override
  String payViaSecondaryUpiWithId(String upi) {
    return 'Pay via Secondary UPI ($upi)';
  }

  @override
  String get payViaSecondaryUpi => 'Pay via Secondary UPI';

  @override
  String get primaryUpiId => 'Primary UPI ID';

  @override
  String get secondaryUpiId => 'Secondary UPI ID';

  @override
  String get shopPaymentNote => 'Shop Payment Note';

  @override
  String get copied => 'Copied';

  @override
  String copiedPasteUpi(String label) {
    return '$label copied! You can paste it in your UPI app.';
  }

  @override
  String get couldNotOpenPaymentApp =>
      'Could not open payment app automatically. Please use the QR code or copy the UPI ID.';

  @override
  String get mainScannerQr => 'Main Scanner QR';

  @override
  String get scannerQr1TapFlip => 'Scanner QR 1 (Tap to flip 🔄)';

  @override
  String get scannerQr2TapFlip => 'Scanner QR 2 (Tap to flip 🔄)';

  @override
  String get noAddressStringProvided => 'No address provided';

  @override
  String gpsCoordinatesValue(String coords) {
    return 'GPS Coordinates: $coords';
  }

  @override
  String get customTrackingLinkOptional =>
      'Custom Tracking Link / URL (Optional)';

  @override
  String get customTrackingHint => 'e.g. Uber/Porter/Dunzo tracking link...';

  @override
  String get driverPartnerName => 'Driver / Partner Name';

  @override
  String get driverNameExample => 'e.g. Ramesh';

  @override
  String get driverPhoneNumber => 'Driver Phone Number';

  @override
  String get statusMessageDeliveryNote => 'Status Message / Delivery Note';

  @override
  String get statusMessageExample =>
      'e.g. On the way! Estimated delivery 20 mins.';

  @override
  String get updatingStatusDots => 'Updating status...';

  @override
  String get liveDeliveryTrackingTitle => 'Live Delivery Tracking 🛵';

  @override
  String orderPartnerSubtitle(String id, String partner) {
    return 'Order: #$id • Partner: $partner';
  }

  @override
  String statusWithColon(String status) {
    return 'Status: $status';
  }

  @override
  String trackingIdEtaSubtitle(String id, String eta) {
    return 'Tracking ID: $id • ETA: $eta';
  }

  @override
  String get storePickupLocation => 'Store Pickup Location';

  @override
  String get customerDropoffDestination => 'Customer Dropoff Destination';

  @override
  String get callAgent => 'Call Agent';

  @override
  String get liveGpsMapSimulationActive => 'Live GPS Map Simulation Active 📍';

  @override
  String get riderPositionBroadcast =>
      'Rider Position: Live GPS Broadcast Active';

  @override
  String get openExternalTrackingWebsite =>
      'Open External Delivery Partner Tracking Website 🌐';

  @override
  String get defaultPartnerSelf => 'Shop / Self-Delivery';

  @override
  String get defaultRiderAgent => 'Delivery Agent';

  @override
  String get defaultDeliveryNote => 'Order dispatched and out for delivery! 🛵';

  @override
  String get guidelinesRequiredError =>
      'Please accept the verification guidelines before proceeding';

  @override
  String get paymentFailedCancelledError => 'Payment failed or was cancelled';

  @override
  String get paymentInitFailedError => 'Payment initialization failed';

  @override
  String get documentUploadFailedError => 'Document upload failed';

  @override
  String get videoSubmissionFailedError => 'Video submission failed';

  @override
  String get tomorrowAt2Pm => 'Tomorrow at 2:00 PM';

  @override
  String get requestEnterpriseAppointment => 'Request Enterprise Appointment';

  @override
  String get contactPersonNameRequired => 'Contact Person Name *';

  @override
  String get mobilePhoneRequired => 'Mobile / Phone Number *';

  @override
  String get preferredMeetingDateTime => 'Preferred Meeting Date & Time';

  @override
  String get businessSizeSpecialReq => 'Business Size & Special Requirements';

  @override
  String get enterpriseRequirementsHint =>
      'e.g. 5 store chain integration, ERP setup';

  @override
  String get fillNameAndPhoneError =>
      'Please fill in your name and phone number.';

  @override
  String get appointmentRequestedTitle => 'Appointment Requested!';

  @override
  String get appointmentRequestedBody =>
      'Your Enterprise appointment request has been submitted successfully. Our Enterprise team will contact you shortly.';

  @override
  String get submittingRequest => 'Submitting Request...';

  @override
  String get submitAppointmentRequest => 'Submit Appointment Request';

  @override
  String get subscriptionPlans => 'Subscription Plans';

  @override
  String get businessVerificationRequired =>
      'Business Verification Required 🛡️';

  @override
  String get verificationRequiredForSubDesc =>
      'Your business identity must be officially verified before you can purchase or activate a subscription plan.';

  @override
  String get goToBusinessVerification => 'Go to Business Verification';

  @override
  String get mostPopular => 'MOST POPULAR';

  @override
  String get premiumPlan => 'Premium Plan';

  @override
  String get perMonthSuffix => '/ month';

  @override
  String get planFeatureUnlimitedListings =>
      'Unlimited product, service & reel listings';

  @override
  String get planFeaturePriorityGps =>
      'Priority GPS search & verified merchant badge';

  @override
  String get planFeatureAnalyticsOrders =>
      'Advanced analytics & direct customer orders';

  @override
  String get planFeaturePrioritySupport => '24/7 priority support';

  @override
  String get subscribePremiumBtn => 'Subscribe for ₹299.00 / month';

  @override
  String get enterpriseUpper => 'ENTERPRISE';

  @override
  String get enterprisePlan => 'Enterprise Plan';

  @override
  String get customMultiStorePricing => 'Custom Multi-Store Pricing';

  @override
  String get enterpriseFeatureMultiStore =>
      'Multi-store & chain business management';

  @override
  String get enterpriseFeatureAccountManager =>
      'Dedicated account manager & custom onboarding';

  @override
  String get enterpriseFeatureApiErp =>
      'Custom API, ERP & billing system integrations';

  @override
  String get enterpriseFeatureMarketing =>
      'Tailored marketing & local campaigns';

  @override
  String get businessVerificationTitle => 'Business Verification';

  @override
  String businessIdPrefix(String id) {
    return 'Business ID: $id';
  }

  @override
  String get unverifiedLabel => 'Unverified';

  @override
  String get selectVerificationPlan => 'Select Verification Plan';

  @override
  String get recommendedSave49 => 'RECOMMENDED • SAVE ₹49';

  @override
  String get verificationComboTitle =>
      'Verification + 1-Month Subscription Combo';

  @override
  String get verificationComboBullets =>
      '• Official verification badge review\n• 1 month full access: unlimited products, reels & delivery\n• Refund Policy: ₹250.00 refunded on cancellation (₹149 verification fee retained)';

  @override
  String get verificationOnly => 'Verification Only';

  @override
  String get verificationOnlyBullets =>
      '• One-time verification processing fee\n• Admin review for verified badge\n• Strictly non-refundable';

  @override
  String get benefitsOfVerification => 'Benefits of Verification';

  @override
  String get benefitVerifiedStatusDesc =>
      'Gain Official Verified Merchant status after successful admin approval.';

  @override
  String get benefitIdentityValidationTitle => 'Identity & Proof Validation';

  @override
  String get benefitIdentityValidationDesc =>
      'Validates your business registration, address proof, and shop premises video.';

  @override
  String get benefitSubscriptionGrowthTitle => 'Subscription & Growth';

  @override
  String get benefitSubscriptionGrowthDesc =>
      'Unlock unlimited products, reels, and delivery features.';

  @override
  String get comboRefundPolicyTitle => 'Combo Offer Refund Policy';

  @override
  String get nonRefundablePolicyTitle => 'Non-Refundable Policy';

  @override
  String get comboRefundPolicyDesc =>
      'If you cancel the subscription plan, ₹250.00 will be refunded to your original payment method. The ₹149 verification processing fee is non-refundable and will be retained.';

  @override
  String get nonRefundablePolicyDesc =>
      'The ₹149 verification fee is non-refundable, even if your verification application is rejected. If admin requests corrected proof, you can resubmit without paying again.';

  @override
  String get verificationProcess => 'Verification Process';

  @override
  String get verifStep1 => 'Read guidelines & choose your plan.';

  @override
  String get verifStep2Combo =>
      'Pay ₹399.00 (Verification + 1 Month Subscription) via Razorpay.';

  @override
  String get verifStep2Standard => 'Pay ₹149.00 verification fee via Razorpay.';

  @override
  String get verifStep3 =>
      'Submit business documents (GST/Registration/Identity proof).';

  @override
  String get verifStep4 =>
      'Once documents are approved, upload a 15-30s shop premises video.';

  @override
  String get verifStep5 =>
      'Admin review & official Business Verification Badge!';

  @override
  String get guidelinesCheckboxCombo =>
      'I have read and agree to the guidelines. I understand that ₹250 of ₹399 is refundable if the subscription is cancelled, while the ₹149 verification fee is non-refundable.';

  @override
  String get guidelinesCheckboxStandard =>
      'I have read and understood the verification guidelines. I understand that the ₹149 verification fee is non-refundable even if my application is not approved.';

  @override
  String get processingBillingTransaction =>
      'Processing Billing Transaction...';

  @override
  String get pay399Continue => 'Pay ₹399.00 & Continue';

  @override
  String get pay149Continue => 'Pay ₹149.00 & Continue';

  @override
  String get paymentInitiationVerified => 'Payment Initiation Verified';

  @override
  String transactionIdLabel(String id) {
    return 'Transaction ID: $id';
  }

  @override
  String get createdStatus => 'CREATED';

  @override
  String gatewayOrderIdLabel(String id) {
    return 'Gateway Order ID: $id';
  }

  @override
  String paymentInitiatedNextPhaseDesc(String amount) {
    return '₹$amount payment initiated. In the next verification phase, you will submit your business documents and premises video proof for admin review.';
  }

  @override
  String get continueToVerificationDashboard =>
      'Continue to Verification Dashboard';

  @override
  String get backToBusinessManagement => 'Back to Business Management';

  @override
  String get docTypeBusinessReg => 'Business Registration / License';

  @override
  String get docTypeTaxCert => 'Tax / GST Certificate';

  @override
  String get docTypeIdentityProof => 'Government Identity Proof';

  @override
  String get docTypeAddressProof => 'Business Address Proof';

  @override
  String get docTypeTradeLicense => 'Trade / FSSAI License';

  @override
  String get docTypeOther => 'Other Supporting Document';

  @override
  String get addBusinessDocument => 'Add Business Document';

  @override
  String get selectDocumentType => 'Select Document Type:';

  @override
  String get documentNameOptional => 'Document Name (Optional)';

  @override
  String get documentNumberOptional => 'Document Number / ID (Optional)';

  @override
  String get verificationDashboard => 'Verification Dashboard';

  @override
  String get refreshStatusTooltip => 'Refresh status';

  @override
  String appIdPrefix(String id) {
    return 'Application ID: $id';
  }

  @override
  String get step1VerificationFee => 'Step 1: Verification Fee';

  @override
  String get oneTimeFee149 => '₹149.00 One-time Fee';

  @override
  String get pay149UnlockDesc =>
      'Pay ₹149 processing fee to unlock business document uploads and premises video verification.';

  @override
  String get pay149ViaRazorpay => 'Pay ₹149.00 via Razorpay';

  @override
  String get reviewerFeedback => 'Reviewer Feedback';

  @override
  String get uploadingVerificationVideo => 'Uploading verification video...';

  @override
  String get uploadingDocumentFile => 'Uploading document file...';

  @override
  String get step2BusinessDocuments => 'Step 2: Business Documents';

  @override
  String get addDocumentTooltip => 'Add document';

  @override
  String get step2LockedDesc =>
      'Step 2 Locked: Pay the ₹149 verification fee in Step 1 to unlock document uploads.';

  @override
  String get noDocumentsUploadedYet => 'No documents uploaded yet.';

  @override
  String get step3VerificationVideo => 'Step 3: Premises Video';

  @override
  String get verificationVideoUploaded => 'Premises Video Uploaded';

  @override
  String get recordSelectShopVideo => 'Record/Select a 15-30s Shop Video';

  @override
  String get shopVideoInstructions =>
      'Show your physical storefront, shop name board, and owner/premises clearly in the video.';

  @override
  String get step3LockedFeeDesc =>
      'Step 3 Locked: Pay the ₹149 verification fee in Step 1 first.';

  @override
  String get step3LockedDocsDesc =>
      'Step 3 Locked: Upload required business documents in Step 2 above and wait for admin approval to unlock video verification.';

  @override
  String get verificationCompleteApprovedDesc =>
      'Verification Complete & Approved 🛡️ No additional video or document uploads are required.';

  @override
  String get videoSubmittedUnderReviewDesc =>
      'Video submitted and under admin review. You will be notified once verified.';

  @override
  String get rerecordLiveShopVideo => 'Re-record & Submit Live Shop Video';

  @override
  String get record15to30sShopVideo => '🎥 Record 15-30s Live Shop Video';

  @override
  String get verifStatusApprovedDesc =>
      'Congratulations! Your business identity is officially verified.';

  @override
  String get verifStatusRejectedDesc =>
      'Your verification request was rejected. Please review the feedback below.';

  @override
  String get videoReuploadRequired => 'Video Re-upload Required';

  @override
  String get videoReuploadRequiredDesc =>
      'Reviewer has requested a new premises verification video.';

  @override
  String get videoUnderAdminReview => 'Video Under Admin Review';

  @override
  String get videoUnderAdminReviewDesc =>
      'Your submitted video is currently being verified by an admin.';

  @override
  String get videoSubmitted => 'Video Submitted';

  @override
  String get videoSubmittedDesc =>
      'Premises video submitted successfully. Waiting for admin review.';

  @override
  String get uploadVerificationVideoTitle => 'Upload Verification Video';

  @override
  String get uploadVerificationVideoDesc =>
      'Please record and submit a 15-30s shop premises video below.';

  @override
  String get verificationExpiredTitle => 'Verification Expired';

  @override
  String get verificationExpiredDesc =>
      'Your verification session expired. Please refresh to restart.';

  @override
  String get verificationStarted => 'Verification Started';

  @override
  String get verificationStartedDesc =>
      'Verification started. Record and submit your shop video below.';

  @override
  String typePrefix(String type) {
    return 'Type: $type';
  }

  @override
  String rejectionReasonPrefix(String reason) {
    return 'Rejection Reason: $reason';
  }

  @override
  String get paymentInitiated => 'Payment Initiated';

  @override
  String get paymentCompleted => 'Payment Completed';

  @override
  String get documentUploadRequired => 'Document Upload Required';

  @override
  String get documentUploaded => 'Document Uploaded';

  @override
  String get adminUnderReview => 'Admin Under Review';

  @override
  String get documentApproved => 'Document Approved';

  @override
  String get trackerStep1Title => '1. Verification Started';

  @override
  String get trackerStep1Sub => 'Business identity process initiated.';

  @override
  String get trackerStep2Title => '2. Fee Paid - Upload Docs';

  @override
  String get trackerStep2Sub =>
      '₹149.00 payment complete. Step 2 (Documents) unlocked.';

  @override
  String get trackerStep3Title => '3. Documents Submitted';

  @override
  String get trackerStep3Sub =>
      'Documents uploaded, awaiting admin review and approval.';

  @override
  String get trackerStep4Title => '4. Documents Approved';

  @override
  String get trackerStep4Sub => 'Documents approved! Step 3 (Video) unlocked.';

  @override
  String get trackerStep5Title => '5. Video Submitted';

  @override
  String get trackerStep5Sub =>
      'Shop premises video submitted, in final admin review.';

  @override
  String get trackerStep6Title => '6. Business Verified';

  @override
  String get trackerStep6Sub => 'Official Verified Merchant badge active.';

  @override
  String get verificationProgress => 'Verification Progress';

  @override
  String get rejectedFallbackDesc =>
      'Verification rejected by admin review. Please contact support.';

  @override
  String get reuploadFallbackDesc =>
      'Re-upload required: Please record and submit a new premises video.';

  @override
  String get expiredFallbackDesc =>
      'Verification session expired. Please refresh to restart verification.';

  @override
  String get youAreHere => 'You are here';

  @override
  String stateMismatchError(String detectedState, String enteredState) {
    return 'State mismatch: Selected pin is in \"$detectedState\", but you entered state \"$enteredState\".';
  }

  @override
  String pincodeMismatchError(String enteredPin, String detectedPin) {
    return 'Pincode mismatch: Pincode \"$enteredPin\" belongs to a different postal region than the pinned location ($detectedPin).';
  }

  @override
  String manualPinDriftWarning(String distance) {
    return 'You placed the shop pin $distance km away from your current GPS location. Please confirm this pin is your exact physical shop.';
  }

  @override
  String locationMismatchError(String distance) {
    return 'Location mismatch: Entered address is ~$distance km from detected GPS. Please use \"Pin on Map\" to verify your exact shop location.';
  }

  @override
  String locationDistanceNotice(String distance) {
    return 'Notice: Entered address is $distance km from your GPS pin. Use Satellite Map Pin to fine-tune if needed.';
  }

  @override
  String districtMismatchNotice(
      String detectedDistrict, String enteredDistrict) {
    return 'Notice: Detected district is \"$detectedDistrict\", but you entered \"$enteredDistrict\". Please verify on map.';
  }

  @override
  String get manageSocialMediaLinks => 'Manage Social Media Links';

  @override
  String get refreshLiveLinks => 'Refresh Live Links';

  @override
  String get pleaseAddAtLeastOneSocialLink =>
      'Please add at least one social media link before saving.';

  @override
  String pleaseEnterValidLinkForPlatform(String platform) {
    return 'Please enter a valid link for $platform. Field cannot be blank.';
  }

  @override
  String get loginSessionExpired =>
      'Your login session has expired. Please log in again to save changes.';

  @override
  String get addSocialLinksBannerText =>
      'Add up to 5 social media or website links. Official brand logos will be rendered at the footer of your public shop page!';

  @override
  String get socialMediaLinksMax5 => 'Social Media Links (Max 5)';

  @override
  String socialLinksAddedCount(Object count) {
    return '$count/5 Added';
  }

  @override
  String get noSocialLinksAddedYet =>
      'No social media links added yet.\nTap \"+ Add Social Link\" below to get started!';

  @override
  String get addSocialLinkBtn => '+ Add Social Link';

  @override
  String get savingChanges => 'Saving Changes...';

  @override
  String get saveSocialLinks => 'SAVE SOCIAL LINKS';

  @override
  String get noBusinessRegisteredYet => 'No business registered yet';

  @override
  String get storeStatus => 'Store Status';

  @override
  String get currentlyOpenAcceptingOrders =>
      'Currently Open & Accepting Orders';

  @override
  String get currentlyClosed => 'Currently Closed';

  @override
  String get shopQrCode => 'Shop QR Code';

  @override
  String get manageSubscriptionPlans => 'Manage Subscription Plans';

  @override
  String get paymentMethodsAndQr => 'Payment Methods & QR';

  @override
  String get socialLinksSettings => 'Social Links Settings';

  @override
  String get businessQrCode => 'Business QR Code';

  @override
  String failedToShareQr(String error) {
    return 'Failed to share QR: $error';
  }

  @override
  String get scanToViewBusinessProfile =>
      'Scan to view business profile & catalog';

  @override
  String get poweredByDhondooTo => 'Powered by Dhondoo To';

  @override
  String get shareQrCode => 'Share QR Code';

  @override
  String get editProfileName => 'Edit Profile Name';

  @override
  String get deploymentAndSystemVersion => 'Deployment & System Version';

  @override
  String get updateAvailable => 'Update Available 🚀';

  @override
  String get newDeploymentVersionReady =>
      'A new deployment version is ready. Update now to access the latest features and fixes.';

  @override
  String get checkForDeploymentUpdates => 'Check for deployment updates';

  @override
  String get runningOlderCommitBuild =>
      'You are running an older commit build.';

  @override
  String get appRunningLatestDeployedBuild =>
      'Your app/website is running the latest deployed commit build.';

  @override
  String get helpSupportHub => 'Help & Support Hub';

  @override
  String get howCanWeHelpYou => 'How can we help you?';

  @override
  String get helpHubSubtitle =>
      'Connect with our support team or explore video guides & social channels.';

  @override
  String get directSupportChannels => 'Direct Support Channels';

  @override
  String get officialVideoGuidesAndSocials => 'Official Video Guides & Socials';

  @override
  String get whatsAppSupport => 'WhatsApp Support';

  @override
  String get whatsAppSupportSub =>
      'Chat directly with our support team on WhatsApp';

  @override
  String get emailSupport => 'Email Support';

  @override
  String get emailSupportSub =>
      'Send us a detailed message at dhondooto@gmail.com';

  @override
  String get youTubeChannelAndGuides => 'YouTube Channel & Guides';

  @override
  String get youTubeChannelSub =>
      'Watch step-by-step video tutorials and app walkthroughs';

  @override
  String get instagramHandle => 'Instagram Handle';

  @override
  String get instagramHandleSub =>
      'Follow us on Instagram for offers and updates (@whoami_amarjeet)';

  @override
  String get facebookPage => 'Facebook Page';

  @override
  String get facebookPageSub =>
      'Connect with our Facebook community & announcements';

  @override
  String get merchantSubscriptions => 'Merchant Subscriptions';

  @override
  String get merchantFeatureOnly => 'Merchant Feature Only';

  @override
  String get merchantFeatureOnlySub =>
      'Subscription plans are designed for Shopkeepers & Business Owners to post unlimited products, reels, and services.';

  @override
  String get createBusinessRegisterShop => 'Create Business / Register Shop';

  @override
  String get subscriptionActivatedTitle => 'Subscription Activated!';

  @override
  String get subscriptionActivatedContent =>
      'Your payment succeeded and your subscription is now ACTIVE.';

  @override
  String get paymentNotProcessed => 'Payment Not Processed';

  @override
  String get unlimitedSubscriptionPlans => 'Unlimited Subscription Plans';

  @override
  String get unableToFetchPlanPrices =>
      'We are unable to fetch plan prices from server. Please try again later.';

  @override
  String get officialVerifiedAccountSubInfo =>
      'Official Verified Account: Subscription unlocks unlimited creation.';

  @override
  String get unverifiedAccountSubInfo =>
      'Unverified Account: Activate a subscription below to post beyond free limits!';

  @override
  String get dailyPass24Hours => 'DAILY PASS • 24 HOURS UNLIMITED';

  @override
  String get dailyAccessPass => 'Daily Access Pass';

  @override
  String get perDay => '/ day';

  @override
  String get dailyPassFeature1 =>
      '24 Hours Unlimited Product, Service & Reel Posting';

  @override
  String get dailyPassFeature2 => 'Post beyond free tier limits immediately';

  @override
  String get dailyPassFeature3 => 'No long-term commitment required';

  @override
  String subscriptionActiveUntil(String date) {
    return 'SUBSCRIPTION ACTIVE (UNTIL $date)';
  }

  @override
  String payAndActivateDailyPass(String price) {
    return 'PAY & ACTIVATE DAILY PASS (₹$price / DAY)';
  }

  @override
  String get mostPopularBestValue => 'MOST POPULAR • BEST VALUE';

  @override
  String get monthlySubscription => 'Monthly Subscription';

  @override
  String get perMonth => '/ month';

  @override
  String get monthlyPassFeature1 =>
      '30 Days Unlimited Product, Service & Reel Posting';

  @override
  String get monthlyPassFeature2 =>
      'Create beyond free limits for 30 full days';

  @override
  String get monthlyPassFeature3 => 'Priority GPS Search & Feed placement';

  @override
  String get monthlyPassFeature4 => 'Direct Customer Order Management';

  @override
  String payAndSubscribeMonthly(String price) {
    return 'PAY & SUBSCRIBE FOR ₹$price / MONTH';
  }

  @override
  String get unlimitedPlanBenefits => 'UNLIMITED PLAN BENEFITS';

  @override
  String get unlimitedProductCreation => 'Unlimited Product Creation';

  @override
  String get unlimitedProductCreationSub =>
      'Add & showcase unlimited products on your storefront without limits.';

  @override
  String get unlimitedServiceCreation => 'Unlimited Service Creation';

  @override
  String get unlimitedServiceCreationSub =>
      'Create and offer unlimited business services to local customers.';

  @override
  String get unlimitedReelPosting => 'Unlimited Reel Posting';

  @override
  String get unlimitedReelPostingSub =>
      'Post unlimited promotional video reels to engage customers.';

  @override
  String get unlimitedOrderCreation => 'Unlimited Order Creation';

  @override
  String get unlimitedOrderCreationSub =>
      'Accept and manage unlimited customer orders seamlessly.';

  @override
  String get unlimitedReceiptCreation => 'Unlimited Receipt Creation';

  @override
  String get unlimitedReceiptCreationSub =>
      'Generate & share unlimited GST / digital sales receipts.';

  @override
  String get officialVerificationBadge => 'OFFICIAL VERIFICATION';

  @override
  String get businessVerificationPlan => 'Business Verification Plan';

  @override
  String get officialVerificationFeatures =>
      '• Official Verified Checkmark Badge review\n• Full identity, GST/Document & Video validation\n• One-time verification processing fee';

  @override
  String get verifiedBusinessStatusSub =>
      'Gain official verified merchant status after successful admin approval.';

  @override
  String get identityEvidenceValidation => 'Identity & Evidence Validation';

  @override
  String get identityEvidenceValidationSub =>
      'Authenticates your business registration, address proof, and shop video.';

  @override
  String get trustCustomerConversion => 'Trust & Customer Conversion';

  @override
  String get trustCustomerConversionSub =>
      'Build strong trust with nearby customers on GPS search and shop profile.';

  @override
  String get verificationProcessingPolicy => 'Verification Processing Policy';

  @override
  String verificationPolicySub(String price) {
    return 'The ₹$price verification fee covers administrative review and validation. If the admin requests corrected evidence, you may resubmit documents without extra charge.';
  }

  @override
  String get verificationProcessTitle => 'Verification Process';

  @override
  String get verificationStep1 => 'Review guidelines and terms.';

  @override
  String verificationStep2(String price) {
    return 'Pay ₹$price verification processing fee via Razorpay.';
  }

  @override
  String get verificationStep3 =>
      'Submit business documents (GST/Registration/ID proof).';

  @override
  String get verificationStep4 =>
      'Once documents approved, upload 15-30s shop video.';

  @override
  String get verificationStep5 =>
      'Admin review & official business verification badge!';

  @override
  String get verificationGuidelinesAgreement =>
      'I have read and understood the verification guidelines. I agree to submit required business documents and shop video for admin review.';

  @override
  String payAndContinueVerification(String price) {
    return 'Pay ₹$price & Continue';
  }

  @override
  String get unverifiedBadge => 'Unverified';

  @override
  String get upgradePlan => 'UPGRADE PLAN ⚡';

  @override
  String get checkoutOrder => 'Checkout Order';

  @override
  String get selfPickup => 'Self-Pickup 🏪';

  @override
  String get selfPickupSelectedSub =>
      'Self-Pickup Selected: Visit store directly to collect your order. No delivery fee! 🏪';

  @override
  String get confirmAndPlaceOrder => 'CONFIRM & PLACE ORDER 🚗💨';

  @override
  String get placePickupOrder => 'PLACE PICKUP ORDER 🏪';

  @override
  String get createNewReceiptAndOrder => 'Create New Receipt & Order';

  @override
  String get orderItems => 'Order Items';

  @override
  String get deliveryAddressLabel => 'Delivery Address:';

  @override
  String get maps => 'MAPS';

  @override
  String get acceptOrder => 'Accept Order 🟢';

  @override
  String get rejectOrder => 'Reject Order 🔴';

  @override
  String get confirmPayment => 'Confirm Payment 🟢';

  @override
  String get cancelOrder => 'Cancel Order 🔴';

  @override
  String get markReady => 'Mark Ready 🟢';

  @override
  String get confirmParcelReceived =>
      'Confirm Parcel Received / Mark Delivered ✅';

  @override
  String get noQrCodeOrUpiUploaded =>
      'No QR code or UPI ID uploaded by shop yet.\nPlease pay directly using UPI ID or in person.';

  @override
  String get scanAndPayWithUpiApps =>
      'Scan & Pay with any UPI app (GPay, PhonePe, Paytm, BHIM)';

  @override
  String get amountQr => 'Amount QR';

  @override
  String get pleaseUpdateUpiDetailsFirst =>
      'Please update your UPI ID payment details first before generating custom amount QR codes.';

  @override
  String get updateUpi => 'Update UPI';

  @override
  String get generateAmountQr => 'Generate Amount QR';

  @override
  String get enterCustomPayableAmount =>
      'Enter custom payable amount (₹). Scanning this QR will auto-populate the exact amount in customer\'s UPI app.';

  @override
  String get payableAmountRupees => 'Payable Amount (₹)';

  @override
  String get generateQrCode => 'Generate QR Code';

  @override
  String deleteSelectedMessagesConfirm(Object count) {
    return 'Are you sure you want to delete $count selected message(s)?';
  }

  @override
  String deletedMessagesSuccess(Object count) {
    return 'Deleted $count message(s) successfully!';
  }

  @override
  String selectedCount(Object count) {
    return '$count Selected';
  }

  @override
  String get copySelectedMessages => 'Copy Selected Messages';

  @override
  String get deleteSelectedMessages => 'Delete Selected Messages';

  @override
  String get selectMessages => 'Select Messages';

  @override
  String get statusUpdate => 'Status Update';

  @override
  String customPaymentAmount(String amount) {
    return 'Custom Payment • ₹$amount';
  }

  @override
  String get deleteShop => 'Delete Shop';

  @override
  String get subtotal => 'Subtotal';

  @override
  String get deliveryFee => 'Delivery Fee';

  @override
  String get billedTo => 'Billed To';

  @override
  String get priceHeader => 'Price';

  @override
  String get totalHeader => 'Total';

  @override
  String get qtyHeader => 'QTY';

  @override
  String get receiptNo => 'Receipt No:';

  @override
  String get fulfillmentLabel => 'Fulfillment:';

  @override
  String get notesLabel => 'Notes:';

  @override
  String get dynamicGeneratedQrPreview => 'Dynamic Generated QR Preview';

  @override
  String get pleaseEnterValidUpiFirst =>
      'Please enter a valid UPI ID first to test payment launch.';

  @override
  String get refreshQrCode => 'Refresh QR Code';

  @override
  String get gotIt => 'Got It';

  @override
  String get openingTime => 'Opening Time';

  @override
  String get closingTime => 'Closing Time';

  @override
  String get acceptingCustomerOrders => 'Accepting Customer Orders';

  @override
  String get turnOnAcceptOrdersSub =>
      'Turn on to accept customer orders through app.';

  @override
  String get autoOperationalStatus => 'Auto Operational Status';

  @override
  String get openNow => 'OPEN NOW';

  @override
  String get visitStorefront => 'Visit Storefront';

  @override
  String get removeLogo => 'Remove Logo';

  @override
  String get stockAvailabilityStatus => 'Stock Availability Status';

  @override
  String get qualityTier => 'Quality Tier';

  @override
  String get displayBadge => 'Display Badge';

  @override
  String get suggestionTag => 'Suggestion Tag';

  @override
  String get customDurationClock => 'Custom Duration Clock';

  @override
  String get setDuration => 'Set Duration';

  @override
  String get setCustomTimeRequired =>
      'Set custom time required for this service:';

  @override
  String get deleteStatusTitle => 'Delete Status?';

  @override
  String get deleteStatusConfirm =>
      'Are you sure you want to remove your live status?';

  @override
  String get dailyStatusRemoved => 'Daily status removed';

  @override
  String get applyTextToCanvas => 'Apply Text to Canvas';

  @override
  String get fontStyle => 'Font Style:';

  @override
  String get textColor => 'Text Color:';

  @override
  String get textBackgroundTag => 'Text Background Tag:';

  @override
  String get pleaseEnterStatusOrPhoto =>
      'Please enter status text or attach a photo';

  @override
  String get dailyStatusPublished =>
      'Daily Status published! Animated ring activated.';
}
