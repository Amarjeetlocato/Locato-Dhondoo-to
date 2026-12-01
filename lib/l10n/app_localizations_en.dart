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
}
