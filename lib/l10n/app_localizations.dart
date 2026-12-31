import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_as.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_en.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_kn.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_or.dart';
import 'app_localizations_pa.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';
import 'app_localizations_ur.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('as'),
    Locale('bn'),
    Locale('en'),
    Locale('gu'),
    Locale('hi'),
    Locale('kn'),
    Locale('ml'),
    Locale('mr'),
    Locale('or'),
    Locale('pa'),
    Locale('ta'),
    Locale('te'),
    Locale('ur')
  ];

  /// No description provided for @otp.
  ///
  /// In en, this message translates to:
  /// **'OTP'**
  String get otp;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @buyProduct.
  ///
  /// In en, this message translates to:
  /// **'Buy Product'**
  String get buyProduct;

  /// No description provided for @bookService.
  ///
  /// In en, this message translates to:
  /// **'Book Service'**
  String get bookService;

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'JUST NOW'**
  String get justNow;

  /// No description provided for @mAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}M AGO'**
  String mAgo(int count);

  /// No description provided for @hAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}H AGO'**
  String hAgo(int count);

  /// No description provided for @buyNow.
  ///
  /// In en, this message translates to:
  /// **'Buy Now'**
  String get buyNow;

  /// No description provided for @watchNow.
  ///
  /// In en, this message translates to:
  /// **'Watch Now'**
  String get watchNow;

  /// No description provided for @trackOrder.
  ///
  /// In en, this message translates to:
  /// **'Track Order'**
  String get trackOrder;

  /// No description provided for @dismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get dismiss;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @saveSomething.
  ///
  /// In en, this message translates to:
  /// **'Save {name}'**
  String saveSomething(String name);

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @followers.
  ///
  /// In en, this message translates to:
  /// **'Followers'**
  String get followers;

  /// No description provided for @following.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get following;

  /// No description provided for @follow.
  ///
  /// In en, this message translates to:
  /// **'Follow'**
  String get follow;

  /// No description provided for @viewShop.
  ///
  /// In en, this message translates to:
  /// **'View Shop'**
  String get viewShop;

  /// No description provided for @addProduct.
  ///
  /// In en, this message translates to:
  /// **'Add Product'**
  String get addProduct;

  /// No description provided for @editProduct.
  ///
  /// In en, this message translates to:
  /// **'Edit Product'**
  String get editProduct;

  /// No description provided for @addReel.
  ///
  /// In en, this message translates to:
  /// **'Add Reel'**
  String get addReel;

  /// No description provided for @editReel.
  ///
  /// In en, this message translates to:
  /// **'Edit Reel'**
  String get editReel;

  /// No description provided for @addService.
  ///
  /// In en, this message translates to:
  /// **'Add Service'**
  String get addService;

  /// No description provided for @editService.
  ///
  /// In en, this message translates to:
  /// **'Edit Service'**
  String get editService;

  /// No description provided for @chat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get chat;

  /// No description provided for @orders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get orders;

  /// No description provided for @dashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboard;

  /// No description provided for @reels.
  ///
  /// In en, this message translates to:
  /// **'Reels'**
  String get reels;

  /// No description provided for @services.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get services;

  /// No description provided for @products.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get products;

  /// No description provided for @shops.
  ///
  /// In en, this message translates to:
  /// **'Shops'**
  String get shops;

  /// No description provided for @electronics.
  ///
  /// In en, this message translates to:
  /// **'Electronics'**
  String get electronics;

  /// No description provided for @groceries.
  ///
  /// In en, this message translates to:
  /// **'Groceries'**
  String get groceries;

  /// No description provided for @vegetables.
  ///
  /// In en, this message translates to:
  /// **'Vegetables'**
  String get vegetables;

  /// No description provided for @fruits.
  ///
  /// In en, this message translates to:
  /// **'Fruits'**
  String get fruits;

  /// No description provided for @dairy.
  ///
  /// In en, this message translates to:
  /// **'Dairy'**
  String get dairy;

  /// No description provided for @bakery.
  ///
  /// In en, this message translates to:
  /// **'Bakery'**
  String get bakery;

  /// No description provided for @medicines.
  ///
  /// In en, this message translates to:
  /// **'Medicines'**
  String get medicines;

  /// No description provided for @fashion.
  ///
  /// In en, this message translates to:
  /// **'Fashion'**
  String get fashion;

  /// No description provided for @homeAppliances.
  ///
  /// In en, this message translates to:
  /// **'Home Appliances'**
  String get homeAppliances;

  /// No description provided for @repairs.
  ///
  /// In en, this message translates to:
  /// **'Repairs'**
  String get repairs;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @pleaseWait.
  ///
  /// In en, this message translates to:
  /// **'Please wait'**
  String get pleaseWait;

  /// No description provided for @fetchingData.
  ///
  /// In en, this message translates to:
  /// **'Fetching data...'**
  String get fetchingData;

  /// No description provided for @processing.
  ///
  /// In en, this message translates to:
  /// **'Processing...'**
  String get processing;

  /// No description provided for @uploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading...'**
  String get uploading;

  /// No description provided for @downloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading...'**
  String get downloading;

  /// No description provided for @searching.
  ///
  /// In en, this message translates to:
  /// **'Searching...'**
  String get searching;

  /// No description provided for @creatingShop.
  ///
  /// In en, this message translates to:
  /// **'Creating Shop...'**
  String get creatingShop;

  /// No description provided for @creatingProduct.
  ///
  /// In en, this message translates to:
  /// **'Creating Product...'**
  String get creatingProduct;

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get saving;

  /// No description provided for @updating.
  ///
  /// In en, this message translates to:
  /// **'Updating...'**
  String get updating;

  /// No description provided for @deleting.
  ///
  /// In en, this message translates to:
  /// **'Deleting...'**
  String get deleting;

  /// No description provided for @noDataFound.
  ///
  /// In en, this message translates to:
  /// **'No data found'**
  String get noDataFound;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get somethingWentWrong;

  /// No description provided for @successfullyUpdated.
  ///
  /// In en, this message translates to:
  /// **'Successfully updated'**
  String get successfullyUpdated;

  /// No description provided for @hello.
  ///
  /// In en, this message translates to:
  /// **'Hello {name}'**
  String hello(String name);

  /// No description provided for @followersCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No followers} =1{1 follower} other{{count} followers}}'**
  String followersCount(num count);

  /// No description provided for @productName.
  ///
  /// In en, this message translates to:
  /// **'Product Name'**
  String get productName;

  /// No description provided for @quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantity;

  /// No description provided for @unit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get unit;

  /// No description provided for @username.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get username;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Sign In'**
  String get alreadyHaveAccount;

  /// No description provided for @verification.
  ///
  /// In en, this message translates to:
  /// **'Verification'**
  String get verification;

  /// No description provided for @registration.
  ///
  /// In en, this message translates to:
  /// **'Registration'**
  String get registration;

  /// No description provided for @otpSent.
  ///
  /// In en, this message translates to:
  /// **'OTP sent to email'**
  String get otpSent;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @editDetails.
  ///
  /// In en, this message translates to:
  /// **'Edit Details'**
  String get editDetails;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get forgotPassword;

  /// No description provided for @sendResetCode.
  ///
  /// In en, this message translates to:
  /// **'Send Reset Code'**
  String get sendResetCode;

  /// No description provided for @otpCode.
  ///
  /// In en, this message translates to:
  /// **'OTP Code'**
  String get otpCode;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// No description provided for @shoppingCart.
  ///
  /// In en, this message translates to:
  /// **'Shopping Cart'**
  String get shoppingCart;

  /// No description provided for @startShopping.
  ///
  /// In en, this message translates to:
  /// **'Start Shopping'**
  String get startShopping;

  /// No description provided for @totalAmount.
  ///
  /// In en, this message translates to:
  /// **'Total Amount'**
  String get totalAmount;

  /// No description provided for @deliveryAddress.
  ///
  /// In en, this message translates to:
  /// **'Delivery Address'**
  String get deliveryAddress;

  /// No description provided for @placeOrder.
  ///
  /// In en, this message translates to:
  /// **'Place Order'**
  String get placeOrder;

  /// No description provided for @clearCart.
  ///
  /// In en, this message translates to:
  /// **'Clear Cart'**
  String get clearCart;

  /// No description provided for @createShoppingList.
  ///
  /// In en, this message translates to:
  /// **'Create Shopping List'**
  String get createShoppingList;

  /// No description provided for @manualEntry.
  ///
  /// In en, this message translates to:
  /// **'Manual Entry'**
  String get manualEntry;

  /// No description provided for @qty.
  ///
  /// In en, this message translates to:
  /// **'Qty'**
  String get qty;

  /// No description provided for @addItem.
  ///
  /// In en, this message translates to:
  /// **'Add Item'**
  String get addItem;

  /// No description provided for @editItem.
  ///
  /// In en, this message translates to:
  /// **'Edit Item'**
  String get editItem;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @viewProfile.
  ///
  /// In en, this message translates to:
  /// **'View Profile'**
  String get viewProfile;

  /// No description provided for @blockUser.
  ///
  /// In en, this message translates to:
  /// **'Block User'**
  String get blockUser;

  /// No description provided for @clearChat.
  ///
  /// In en, this message translates to:
  /// **'Clear Chat'**
  String get clearChat;

  /// No description provided for @savedMessages.
  ///
  /// In en, this message translates to:
  /// **'Saved Messages'**
  String get savedMessages;

  /// No description provided for @galleryVideo.
  ///
  /// In en, this message translates to:
  /// **'Gallery Video'**
  String get galleryVideo;

  /// No description provided for @galleryImageTest.
  ///
  /// In en, this message translates to:
  /// **'Gallery Image Test'**
  String get galleryImageTest;

  /// No description provided for @cloudinaryUploadTest.
  ///
  /// In en, this message translates to:
  /// **'Cloudinary Upload Test'**
  String get cloudinaryUploadTest;

  /// No description provided for @cropImage.
  ///
  /// In en, this message translates to:
  /// **'Crop Image'**
  String get cropImage;

  /// No description provided for @sessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Session Expired'**
  String get sessionExpired;

  /// No description provided for @appRecovery.
  ///
  /// In en, this message translates to:
  /// **'App Recovery'**
  String get appRecovery;

  /// No description provided for @nearbyLocation.
  ///
  /// In en, this message translates to:
  /// **'Nearby Location'**
  String get nearbyLocation;

  /// No description provided for @refreshFeed.
  ///
  /// In en, this message translates to:
  /// **'Refresh Feed'**
  String get refreshFeed;

  /// No description provided for @retryNow.
  ///
  /// In en, this message translates to:
  /// **'Retry Now'**
  String get retryNow;

  /// No description provided for @notificationOrder.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get notificationOrder;

  /// No description provided for @notificationChat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get notificationChat;

  /// No description provided for @notificationShop.
  ///
  /// In en, this message translates to:
  /// **'Shop'**
  String get notificationShop;

  /// No description provided for @notificationProduct.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get notificationProduct;

  /// No description provided for @notificationReel.
  ///
  /// In en, this message translates to:
  /// **'Reel'**
  String get notificationReel;

  /// No description provided for @notificationService.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get notificationService;

  /// No description provided for @notificationFollow.
  ///
  /// In en, this message translates to:
  /// **'{name} started following you'**
  String notificationFollow(String name);

  /// No description provided for @notificationAdmin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get notificationAdmin;

  /// No description provided for @notificationSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get notificationSystem;

  /// No description provided for @notificationPromotion.
  ///
  /// In en, this message translates to:
  /// **'Promotion'**
  String get notificationPromotion;

  /// No description provided for @notificationShopCreated.
  ///
  /// In en, this message translates to:
  /// **'Shop Created'**
  String get notificationShopCreated;

  /// No description provided for @notificationShopOpened.
  ///
  /// In en, this message translates to:
  /// **'Shop Opened'**
  String get notificationShopOpened;

  /// No description provided for @notificationShopClosed.
  ///
  /// In en, this message translates to:
  /// **'Shop Closed'**
  String get notificationShopClosed;

  /// No description provided for @notificationProductHidden.
  ///
  /// In en, this message translates to:
  /// **'Product Hidden'**
  String get notificationProductHidden;

  /// No description provided for @notificationProductOutOfStock.
  ///
  /// In en, this message translates to:
  /// **'Out of Stock'**
  String get notificationProductOutOfStock;

  /// No description provided for @notificationProductBackInStock.
  ///
  /// In en, this message translates to:
  /// **'Back in Stock'**
  String get notificationProductBackInStock;

  /// No description provided for @notificationNewService.
  ///
  /// In en, this message translates to:
  /// **'New Service'**
  String get notificationNewService;

  /// No description provided for @notificationServiceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Service Unavailable'**
  String get notificationServiceUnavailable;

  /// No description provided for @notificationServiceAvailable.
  ///
  /// In en, this message translates to:
  /// **'Service Available'**
  String get notificationServiceAvailable;

  /// No description provided for @notificationNewReel.
  ///
  /// In en, this message translates to:
  /// **'New Reel'**
  String get notificationNewReel;

  /// No description provided for @notificationReelFeatured.
  ///
  /// In en, this message translates to:
  /// **'Reel Featured'**
  String get notificationReelFeatured;

  /// No description provided for @notificationReelUpdated.
  ///
  /// In en, this message translates to:
  /// **'Reel Updated'**
  String get notificationReelUpdated;

  /// No description provided for @notificationChatMessage.
  ///
  /// In en, this message translates to:
  /// **'New Message'**
  String get notificationChatMessage;

  /// No description provided for @notificationChatSharedShop.
  ///
  /// In en, this message translates to:
  /// **'Shared Shop'**
  String get notificationChatSharedShop;

  /// No description provided for @notificationChatSharedProduct.
  ///
  /// In en, this message translates to:
  /// **'Shared Product'**
  String get notificationChatSharedProduct;

  /// No description provided for @notificationChatSharedService.
  ///
  /// In en, this message translates to:
  /// **'Shared Service'**
  String get notificationChatSharedService;

  /// No description provided for @notificationChatSharedReel.
  ///
  /// In en, this message translates to:
  /// **'Shared Reel'**
  String get notificationChatSharedReel;

  /// No description provided for @notificationOrderCreated.
  ///
  /// In en, this message translates to:
  /// **'Order Placed'**
  String get notificationOrderCreated;

  /// No description provided for @notificationOrderAccepted.
  ///
  /// In en, this message translates to:
  /// **'Order Accepted'**
  String get notificationOrderAccepted;

  /// No description provided for @notificationOrderCompleted.
  ///
  /// In en, this message translates to:
  /// **'Order Completed'**
  String get notificationOrderCompleted;

  /// No description provided for @notificationOrderCancelled.
  ///
  /// In en, this message translates to:
  /// **'Order has been cancelled'**
  String get notificationOrderCancelled;

  /// No description provided for @notificationNewProductMessage.
  ///
  /// In en, this message translates to:
  /// **'{productName} @ ₹{price}'**
  String notificationNewProductMessage(String productName, String price);

  /// No description provided for @loginFailed.
  ///
  /// In en, this message translates to:
  /// **'Login failed'**
  String get loginFailed;

  /// No description provided for @registrationFailed.
  ///
  /// In en, this message translates to:
  /// **'Registration failed'**
  String get registrationFailed;

  /// No description provided for @required.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get required;

  /// No description provided for @invalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid'**
  String get invalid;

  /// No description provided for @min8Chars.
  ///
  /// In en, this message translates to:
  /// **'Min 8 chars'**
  String get min8Chars;

  /// No description provided for @cartEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your cart is empty'**
  String get cartEmpty;

  /// No description provided for @shop.
  ///
  /// In en, this message translates to:
  /// **'Shop'**
  String get shop;

  /// No description provided for @addNote.
  ///
  /// In en, this message translates to:
  /// **'Add a note (optional)'**
  String get addNote;

  /// No description provided for @orderPlacedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Order placed successfully!'**
  String get orderPlacedSuccess;

  /// No description provided for @orderFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to place order'**
  String get orderFailed;

  /// No description provided for @enterAddress.
  ///
  /// In en, this message translates to:
  /// **'Please enter delivery address'**
  String get enterAddress;

  /// No description provided for @changeLogo.
  ///
  /// In en, this message translates to:
  /// **'Change Logo'**
  String get changeLogo;

  /// No description provided for @changeEmail.
  ///
  /// In en, this message translates to:
  /// **'Change Email'**
  String get changeEmail;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePassword;

  /// No description provided for @viewAnalytics.
  ///
  /// In en, this message translates to:
  /// **'View Analytics'**
  String get viewAnalytics;

  /// No description provided for @manageShop.
  ///
  /// In en, this message translates to:
  /// **'Manage Shop'**
  String get manageShop;

  /// No description provided for @createShop.
  ///
  /// In en, this message translates to:
  /// **'Create Shop'**
  String get createShop;

  /// No description provided for @yourReels.
  ///
  /// In en, this message translates to:
  /// **'Your Reels'**
  String get yourReels;

  /// No description provided for @yourOrders.
  ///
  /// In en, this message translates to:
  /// **'Your Orders'**
  String get yourOrders;

  /// No description provided for @yourProducts.
  ///
  /// In en, this message translates to:
  /// **'Your Products'**
  String get yourProducts;

  /// No description provided for @yourServices.
  ///
  /// In en, this message translates to:
  /// **'Your Services'**
  String get yourServices;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @developerTools.
  ///
  /// In en, this message translates to:
  /// **'Developer Tools'**
  String get developerTools;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get signOut;

  /// No description provided for @cameraNotSupported.
  ///
  /// In en, this message translates to:
  /// **'Camera not supported on Web'**
  String get cameraNotSupported;

  /// No description provided for @failedToSaveProduct.
  ///
  /// In en, this message translates to:
  /// **'Failed to save product'**
  String get failedToSaveProduct;

  /// No description provided for @priceWithCurrency.
  ///
  /// In en, this message translates to:
  /// **'Price (₹)'**
  String get priceWithCurrency;

  /// No description provided for @priceDisplay.
  ///
  /// In en, this message translates to:
  /// **'₹{price}'**
  String priceDisplay(String price);

  /// No description provided for @errorPickingImage.
  ///
  /// In en, this message translates to:
  /// **'Error picking image'**
  String get errorPickingImage;

  /// No description provided for @errorPickingVideo.
  ///
  /// In en, this message translates to:
  /// **'Error picking video'**
  String get errorPickingVideo;

  /// No description provided for @pageNotFound.
  ///
  /// In en, this message translates to:
  /// **'Page not found'**
  String get pageNotFound;

  /// No description provided for @goHome.
  ///
  /// In en, this message translates to:
  /// **'Go Home'**
  String get goHome;

  /// No description provided for @noData.
  ///
  /// In en, this message translates to:
  /// **'No Data'**
  String get noData;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @stayInApp.
  ///
  /// In en, this message translates to:
  /// **'Stay in App'**
  String get stayInApp;

  /// No description provided for @openWebVersion.
  ///
  /// In en, this message translates to:
  /// **'Open Web Version'**
  String get openWebVersion;

  /// No description provided for @locationUpdated.
  ///
  /// In en, this message translates to:
  /// **'Location updated successfully'**
  String get locationUpdated;

  /// No description provided for @refreshingFeed.
  ///
  /// In en, this message translates to:
  /// **'Refreshing feed...'**
  String get refreshingFeed;

  /// No description provided for @feedUpdated.
  ///
  /// In en, this message translates to:
  /// **'Feed updated!'**
  String get feedUpdated;

  /// No description provided for @addedToCart.
  ///
  /// In en, this message translates to:
  /// **'{name} added to cart'**
  String addedToCart(String name);

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @otpSentEmail.
  ///
  /// In en, this message translates to:
  /// **'OTP sent to your email'**
  String get otpSentEmail;

  /// No description provided for @otpExact6Digits.
  ///
  /// In en, this message translates to:
  /// **'OTP must be exactly 6 digits'**
  String get otpExact6Digits;

  /// No description provided for @copiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get copiedToClipboard;

  /// No description provided for @contactInfo.
  ///
  /// In en, this message translates to:
  /// **'Contact Info'**
  String get contactInfo;

  /// No description provided for @direction.
  ///
  /// In en, this message translates to:
  /// **'Direction'**
  String get direction;

  /// No description provided for @distanceKm.
  ///
  /// In en, this message translates to:
  /// **'{distance} km'**
  String distanceKm(String distance);

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @markAllAsRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get markAllAsRead;

  /// No description provided for @noNotifications.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet'**
  String get noNotifications;

  /// No description provided for @activityLog.
  ///
  /// In en, this message translates to:
  /// **'Activity Log'**
  String get activityLog;

  /// No description provided for @noActivity.
  ///
  /// In en, this message translates to:
  /// **'No activity yet'**
  String get noActivity;

  /// No description provided for @accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get accept;

  /// No description provided for @reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get reject;

  /// No description provided for @startPreparing.
  ///
  /// In en, this message translates to:
  /// **'Start Preparing'**
  String get startPreparing;

  /// No description provided for @readyForDelivery.
  ///
  /// In en, this message translates to:
  /// **'Ready for Delivery'**
  String get readyForDelivery;

  /// No description provided for @markDelivered.
  ///
  /// In en, this message translates to:
  /// **'Mark Delivered'**
  String get markDelivered;

  /// No description provided for @newReel.
  ///
  /// In en, this message translates to:
  /// **'New Reel'**
  String get newReel;

  /// No description provided for @shopTimings.
  ///
  /// In en, this message translates to:
  /// **'Shop Timings'**
  String get shopTimings;

  /// No description provided for @opening.
  ///
  /// In en, this message translates to:
  /// **'Opening'**
  String get opening;

  /// No description provided for @closing.
  ///
  /// In en, this message translates to:
  /// **'Closing'**
  String get closing;

  /// No description provided for @fetchingLocation.
  ///
  /// In en, this message translates to:
  /// **'Fetching location...'**
  String get fetchingLocation;

  /// No description provided for @nearbyShops.
  ///
  /// In en, this message translates to:
  /// **'NearBy Shops'**
  String get nearbyShops;

  /// No description provided for @noShopsNearby.
  ///
  /// In en, this message translates to:
  /// **'No shops found nearby'**
  String get noShopsNearby;

  /// No description provided for @exploreMore.
  ///
  /// In en, this message translates to:
  /// **'Explore More'**
  String get exploreMore;

  /// No description provided for @muteNotifications.
  ///
  /// In en, this message translates to:
  /// **'Mute Notifications'**
  String get muteNotifications;

  /// No description provided for @mediaLinksDocs.
  ///
  /// In en, this message translates to:
  /// **'Media, Links, and Docs'**
  String get mediaLinksDocs;

  /// No description provided for @starredMessages.
  ///
  /// In en, this message translates to:
  /// **'Starred Messages'**
  String get starredMessages;

  /// No description provided for @reportUser.
  ///
  /// In en, this message translates to:
  /// **'Report User'**
  String get reportUser;

  /// No description provided for @reportContent.
  ///
  /// In en, this message translates to:
  /// **'Report Content'**
  String get reportContent;

  /// No description provided for @whyReporting.
  ///
  /// In en, this message translates to:
  /// **'Why are you reporting this?'**
  String get whyReporting;

  /// No description provided for @additionalDetailsOptional.
  ///
  /// In en, this message translates to:
  /// **'Additional details (optional)'**
  String get additionalDetailsOptional;

  /// No description provided for @reportSubmittedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Report submitted successfully'**
  String get reportSubmittedSuccessfully;

  /// No description provided for @deleteChat.
  ///
  /// In en, this message translates to:
  /// **'Delete Chat'**
  String get deleteChat;

  /// No description provided for @successful.
  ///
  /// In en, this message translates to:
  /// **'Successful'**
  String get successful;

  /// No description provided for @replyingTo.
  ///
  /// In en, this message translates to:
  /// **'Replying to'**
  String get replyingTo;

  /// No description provided for @explore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get explore;

  /// No description provided for @messages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get messages;

  /// No description provided for @unread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get unread;

  /// No description provided for @favorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorites;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @business.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get business;

  /// No description provided for @noMessagesYet.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get noMessagesYet;

  /// No description provided for @startConversation.
  ///
  /// In en, this message translates to:
  /// **'Search for a shop or user to start a conversation.'**
  String get startConversation;

  /// No description provided for @searchPeopleMessages.
  ///
  /// In en, this message translates to:
  /// **'Search people or messages'**
  String get searchPeopleMessages;

  /// No description provided for @typing.
  ///
  /// In en, this message translates to:
  /// **'Typing...'**
  String get typing;

  /// No description provided for @online.
  ///
  /// In en, this message translates to:
  /// **'ONLINE'**
  String get online;

  /// No description provided for @failedToSaveService.
  ///
  /// In en, this message translates to:
  /// **'Failed to save service'**
  String get failedToSaveService;

  /// No description provided for @promoVideo.
  ///
  /// In en, this message translates to:
  /// **'Promo Video'**
  String get promoVideo;

  /// No description provided for @serviceName.
  ///
  /// In en, this message translates to:
  /// **'Service Name'**
  String get serviceName;

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// No description provided for @suggestions.
  ///
  /// In en, this message translates to:
  /// **'Suggestions'**
  String get suggestions;

  /// No description provided for @badges.
  ///
  /// In en, this message translates to:
  /// **'Badges'**
  String get badges;

  /// No description provided for @offline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get offline;

  /// No description provided for @lastSeen.
  ///
  /// In en, this message translates to:
  /// **'Last seen {time}'**
  String lastSeen(String time);

  /// No description provided for @seen.
  ///
  /// In en, this message translates to:
  /// **'Seen'**
  String get seen;

  /// No description provided for @delivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get delivered;

  /// No description provided for @sending.
  ///
  /// In en, this message translates to:
  /// **'Sending'**
  String get sending;

  /// No description provided for @reply.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get reply;

  /// No description provided for @forward.
  ///
  /// In en, this message translates to:
  /// **'Forward'**
  String get forward;

  /// No description provided for @searchMessages.
  ///
  /// In en, this message translates to:
  /// **'Search Messages'**
  String get searchMessages;

  /// No description provided for @media.
  ///
  /// In en, this message translates to:
  /// **'Media'**
  String get media;

  /// No description provided for @documents.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get documents;

  /// No description provided for @camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @validationRequired.
  ///
  /// In en, this message translates to:
  /// **'Required field'**
  String get validationRequired;

  /// No description provided for @validationInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid email'**
  String get validationInvalidEmail;

  /// No description provided for @validationInvalidPhone.
  ///
  /// In en, this message translates to:
  /// **'Invalid phone'**
  String get validationInvalidPhone;

  /// No description provided for @validationPasswordShort.
  ///
  /// In en, this message translates to:
  /// **'Password too short'**
  String get validationPasswordShort;

  /// No description provided for @validationNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Name required'**
  String get validationNameRequired;

  /// No description provided for @validationSelectCategory.
  ///
  /// In en, this message translates to:
  /// **'Select category'**
  String get validationSelectCategory;

  /// No description provided for @validationSelectLocation.
  ///
  /// In en, this message translates to:
  /// **'Select location'**
  String get validationSelectLocation;

  /// No description provided for @validationEnterQuantity.
  ///
  /// In en, this message translates to:
  /// **'Enter quantity'**
  String get validationEnterQuantity;

  /// No description provided for @validationEnterPrice.
  ///
  /// In en, this message translates to:
  /// **'Enter price'**
  String get validationEnterPrice;

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network error'**
  String get errorNetwork;

  /// No description provided for @errorUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Unauthorized'**
  String get errorUnauthorized;

  /// No description provided for @errorServerOffline.
  ///
  /// In en, this message translates to:
  /// **'Server is offline. We are trying to reconnect...'**
  String get errorServerOffline;

  /// No description provided for @errorTimeout.
  ///
  /// In en, this message translates to:
  /// **'Request timed out'**
  String get errorTimeout;

  /// No description provided for @errorConnection.
  ///
  /// In en, this message translates to:
  /// **'No internet connection or server unreachable'**
  String get errorConnection;

  /// No description provided for @errorUserNotFound.
  ///
  /// In en, this message translates to:
  /// **'User not found'**
  String get errorUserNotFound;

  /// No description provided for @errorInvalidOtp.
  ///
  /// In en, this message translates to:
  /// **'Invalid OTP'**
  String get errorInvalidOtp;

  /// No description provided for @errorShopClosed.
  ///
  /// In en, this message translates to:
  /// **'Shop is currently closed'**
  String get errorShopClosed;

  /// No description provided for @errorOutOfStock.
  ///
  /// In en, this message translates to:
  /// **'Product out of stock'**
  String get errorOutOfStock;

  /// No description provided for @errorInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid email or password'**
  String get errorInvalidCredentials;

  /// No description provided for @errorEmailExists.
  ///
  /// In en, this message translates to:
  /// **'Email already exists'**
  String get errorEmailExists;

  /// No description provided for @errorWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'Password is too weak'**
  String get errorWeakPassword;

  /// No description provided for @errorPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Permission denied'**
  String get errorPermissionDenied;

  /// No description provided for @errorNotFound.
  ///
  /// In en, this message translates to:
  /// **'Resource not found'**
  String get errorNotFound;

  /// No description provided for @errorInternal.
  ///
  /// In en, this message translates to:
  /// **'Internal server error'**
  String get errorInternal;

  /// No description provided for @notificationNewMessage.
  ///
  /// In en, this message translates to:
  /// **'New message from {name}'**
  String notificationNewMessage(String name);

  /// No description provided for @notificationNewProduct.
  ///
  /// In en, this message translates to:
  /// **'{shopName} added a new product'**
  String notificationNewProduct(String shopName);

  /// No description provided for @notificationOrderReceived.
  ///
  /// In en, this message translates to:
  /// **'New order received!'**
  String get notificationOrderReceived;

  /// No description provided for @notificationOrderConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Your order has been confirmed'**
  String get notificationOrderConfirmed;

  /// No description provided for @notificationPaymentSuccess.
  ///
  /// In en, this message translates to:
  /// **'Payment successful'**
  String get notificationPaymentSuccess;

  /// No description provided for @cameraNotSupportedOnWeb.
  ///
  /// In en, this message translates to:
  /// **'CameraAwesome is not supported on Web. Please test on a physical device.'**
  String get cameraNotSupportedOnWeb;

  /// No description provided for @errorUsingCamera.
  ///
  /// In en, this message translates to:
  /// **'Error using camera: {error}'**
  String errorUsingCamera(String error);

  /// No description provided for @scanner.
  ///
  /// In en, this message translates to:
  /// **'scanner'**
  String get scanner;

  /// No description provided for @updateGpsLocation.
  ///
  /// In en, this message translates to:
  /// **'Update GPS Location'**
  String get updateGpsLocation;

  /// No description provided for @nearby.
  ///
  /// In en, this message translates to:
  /// **'nearby'**
  String get nearby;

  /// No description provided for @updateFailed.
  ///
  /// In en, this message translates to:
  /// **'Update failed: {error}'**
  String updateFailed(String error);

  /// No description provided for @errorWithDetails.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String errorWithDetails(String error);

  /// No description provided for @confirmClearCart.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to remove all items?'**
  String get confirmClearCart;

  /// No description provided for @addedToCartSuccess.
  ///
  /// In en, this message translates to:
  /// **'{name} added to cart!'**
  String addedToCartSuccess(String name);

  /// No description provided for @failedToAddToCart.
  ///
  /// In en, this message translates to:
  /// **'Failed to add to cart: {error}'**
  String failedToAddToCart(String error);

  /// No description provided for @failedToUpdateQuantity.
  ///
  /// In en, this message translates to:
  /// **'Failed to update quantity: {error}'**
  String failedToUpdateQuantity(String error);

  /// No description provided for @downloadStarted.
  ///
  /// In en, this message translates to:
  /// **'Download started...'**
  String get downloadStarted;

  /// No description provided for @sharedTo.
  ///
  /// In en, this message translates to:
  /// **'Shared to {name}'**
  String sharedTo(String name);

  /// No description provided for @shareToChat.
  ///
  /// In en, this message translates to:
  /// **'Share to Chat'**
  String get shareToChat;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @viewReel.
  ///
  /// In en, this message translates to:
  /// **'View Reel'**
  String get viewReel;

  /// No description provided for @reportReel.
  ///
  /// In en, this message translates to:
  /// **'Report Reel'**
  String get reportReel;

  /// No description provided for @saveReel.
  ///
  /// In en, this message translates to:
  /// **'Save Reel'**
  String get saveReel;

  /// No description provided for @editReelPost.
  ///
  /// In en, this message translates to:
  /// **'Edit Reel'**
  String get editReelPost;

  /// No description provided for @whoCanComment.
  ///
  /// In en, this message translates to:
  /// **'Who can comment on your post?'**
  String get whoCanComment;

  /// No description provided for @editPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Edit Privacy'**
  String get editPrivacy;

  /// No description provided for @moveToArchive.
  ///
  /// In en, this message translates to:
  /// **'Move to archive'**
  String get moveToArchive;

  /// No description provided for @moveToTrash.
  ///
  /// In en, this message translates to:
  /// **'Move to trash'**
  String get moveToTrash;

  /// No description provided for @trashDeletionNotice.
  ///
  /// In en, this message translates to:
  /// **'Items in your trash are deleted after 30 days.'**
  String get trashDeletionNotice;

  /// No description provided for @turnOffStars.
  ///
  /// In en, this message translates to:
  /// **'Turn off Stars for this post'**
  String get turnOffStars;

  /// No description provided for @turnOffNotifications.
  ///
  /// In en, this message translates to:
  /// **'Turn off notifications for this post'**
  String get turnOffNotifications;

  /// No description provided for @copyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get copyLink;

  /// No description provided for @sharePartnershipCode.
  ///
  /// In en, this message translates to:
  /// **'Share partnership ad code'**
  String get sharePartnershipCode;

  /// No description provided for @locatoCreator.
  ///
  /// In en, this message translates to:
  /// **'Dhondoo To Creator'**
  String get locatoCreator;

  /// No description provided for @viewProduct.
  ///
  /// In en, this message translates to:
  /// **'View Product'**
  String get viewProduct;

  /// No description provided for @cameraTest.
  ///
  /// In en, this message translates to:
  /// **'Camera Test'**
  String get cameraTest;

  /// No description provided for @openCamera.
  ///
  /// In en, this message translates to:
  /// **'Open Camera'**
  String get openCamera;

  /// No description provided for @imagePreviewNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'Image preview not available on Web'**
  String get imagePreviewNotAvailable;

  /// No description provided for @metadata.
  ///
  /// In en, this message translates to:
  /// **'Metadata'**
  String get metadata;

  /// No description provided for @retakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Retake Photo'**
  String get retakePhoto;

  /// No description provided for @capturePhoto.
  ///
  /// In en, this message translates to:
  /// **'Capture Photo'**
  String get capturePhoto;

  /// No description provided for @recordVideo.
  ///
  /// In en, this message translates to:
  /// **'Record Video'**
  String get recordVideo;

  /// No description provided for @retake.
  ///
  /// In en, this message translates to:
  /// **'Retake'**
  String get retake;

  /// No description provided for @upload.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get upload;

  /// No description provided for @uploadingToCloudinary.
  ///
  /// In en, this message translates to:
  /// **'Uploading to Cloudinary...'**
  String get uploadingToCloudinary;

  /// No description provided for @uploadResult.
  ///
  /// In en, this message translates to:
  /// **'Upload Result'**
  String get uploadResult;

  /// No description provided for @startNewTest.
  ///
  /// In en, this message translates to:
  /// **'Start New Test'**
  String get startNewTest;

  /// No description provided for @mediaDiagnostics.
  ///
  /// In en, this message translates to:
  /// **'Media Diagnostics'**
  String get mediaDiagnostics;

  /// No description provided for @permissionsStatus.
  ///
  /// In en, this message translates to:
  /// **'Permissions Status'**
  String get permissionsStatus;

  /// No description provided for @deviceInformation.
  ///
  /// In en, this message translates to:
  /// **'Device Information'**
  String get deviceInformation;

  /// No description provided for @refreshDiagnostics.
  ///
  /// In en, this message translates to:
  /// **'Refresh Diagnostics'**
  String get refreshDiagnostics;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @videoRecordingTest.
  ///
  /// In en, this message translates to:
  /// **'Video Recording Test'**
  String get videoRecordingTest;

  /// No description provided for @recordAgain.
  ///
  /// In en, this message translates to:
  /// **'Record Again'**
  String get recordAgain;

  /// No description provided for @notificationSettings.
  ///
  /// In en, this message translates to:
  /// **'Notification Settings'**
  String get notificationSettings;

  /// No description provided for @alerts.
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get alerts;

  /// No description provided for @orderNotifications.
  ///
  /// In en, this message translates to:
  /// **'Order Notifications'**
  String get orderNotifications;

  /// No description provided for @orderNotificationsSub.
  ///
  /// In en, this message translates to:
  /// **'Updates about your orders'**
  String get orderNotificationsSub;

  /// No description provided for @chatNotifications.
  ///
  /// In en, this message translates to:
  /// **'Chat Notifications'**
  String get chatNotifications;

  /// No description provided for @chatNotificationsSub.
  ///
  /// In en, this message translates to:
  /// **'Direct messages from shops and users'**
  String get chatNotificationsSub;

  /// No description provided for @reelNotifications.
  ///
  /// In en, this message translates to:
  /// **'Reel Notifications'**
  String get reelNotifications;

  /// No description provided for @reelNotificationsSub.
  ///
  /// In en, this message translates to:
  /// **'New reels from channels you follow'**
  String get reelNotificationsSub;

  /// No description provided for @shopping.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get shopping;

  /// No description provided for @productUpdates.
  ///
  /// In en, this message translates to:
  /// **'Product Updates'**
  String get productUpdates;

  /// No description provided for @productUpdatesSub.
  ///
  /// In en, this message translates to:
  /// **'Price drops and new arrivals'**
  String get productUpdatesSub;

  /// No description provided for @shopUpdates.
  ///
  /// In en, this message translates to:
  /// **'Shop Updates'**
  String get shopUpdates;

  /// No description provided for @shopUpdatesSub.
  ///
  /// In en, this message translates to:
  /// **'Announcements from shops'**
  String get shopUpdatesSub;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @promotions.
  ///
  /// In en, this message translates to:
  /// **'Promotions'**
  String get promotions;

  /// No description provided for @promotionsSub.
  ///
  /// In en, this message translates to:
  /// **'Special offers and discounts'**
  String get promotionsSub;

  /// No description provided for @followersNotification.
  ///
  /// In en, this message translates to:
  /// **'Follower Notifications'**
  String get followersNotification;

  /// No description provided for @followersNotificationSub.
  ///
  /// In en, this message translates to:
  /// **'When someone follows you'**
  String get followersNotificationSub;

  /// No description provided for @adminMessages.
  ///
  /// In en, this message translates to:
  /// **'Admin Messages'**
  String get adminMessages;

  /// No description provided for @adminMessagesSub.
  ///
  /// In en, this message translates to:
  /// **'Important updates from Dhondoo To'**
  String get adminMessagesSub;

  /// No description provided for @markAsRead.
  ///
  /// In en, this message translates to:
  /// **'Mark as Read'**
  String get markAsRead;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @comments.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get comments;

  /// No description provided for @noCommentsYet.
  ///
  /// In en, this message translates to:
  /// **'Comments for Reel will appear here'**
  String get noCommentsYet;

  /// No description provided for @failedToPostReel.
  ///
  /// In en, this message translates to:
  /// **'Failed to post reel'**
  String get failedToPostReel;

  /// No description provided for @selectVideo.
  ///
  /// In en, this message translates to:
  /// **'Select Video'**
  String get selectVideo;

  /// No description provided for @thumbnail.
  ///
  /// In en, this message translates to:
  /// **'Thumbnail'**
  String get thumbnail;

  /// No description provided for @writeCaption.
  ///
  /// In en, this message translates to:
  /// **'Write a caption...'**
  String get writeCaption;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @noShareOptions.
  ///
  /// In en, this message translates to:
  /// **'Share options will appear here'**
  String get noShareOptions;

  /// No description provided for @reelLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Reel link copied to clipboard!'**
  String get reelLinkCopied;

  /// No description provided for @linkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied!'**
  String get linkCopied;

  /// No description provided for @logoUpdated.
  ///
  /// In en, this message translates to:
  /// **'Logo updated successfully'**
  String get logoUpdated;

  /// No description provided for @failedToUpdateLogo.
  ///
  /// In en, this message translates to:
  /// **'Failed to update logo: {error}'**
  String failedToUpdateLogo(String error);

  /// No description provided for @bannerUpdated.
  ///
  /// In en, this message translates to:
  /// **'Banner updated successfully'**
  String get bannerUpdated;

  /// No description provided for @failedToUpdateBanner.
  ///
  /// In en, this message translates to:
  /// **'Failed to update banner: {error}'**
  String failedToUpdateBanner(String error);

  /// No description provided for @themeModeSystem.
  ///
  /// In en, this message translates to:
  /// **'Theme mode follows system settings'**
  String get themeModeSystem;

  /// No description provided for @errorLoadingAccount.
  ///
  /// In en, this message translates to:
  /// **'Error loading account: {error}'**
  String errorLoadingAccount(String error);

  /// No description provided for @failedToUpdateEmail.
  ///
  /// In en, this message translates to:
  /// **'Failed to update email: {error}'**
  String failedToUpdateEmail(String error);

  /// No description provided for @confirmDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete your account? This action is permanent and cannot be undone.'**
  String get confirmDeleteAccount;

  /// No description provided for @createShopFirst.
  ///
  /// In en, this message translates to:
  /// **'First you have to create your shop'**
  String get createShopFirst;

  /// No description provided for @fillRequiredFields.
  ///
  /// In en, this message translates to:
  /// **'Fill required fields'**
  String get fillRequiredFields;

  /// No description provided for @productImages.
  ///
  /// In en, this message translates to:
  /// **'Product Images'**
  String get productImages;

  /// No description provided for @videoAndCaptionRequired.
  ///
  /// In en, this message translates to:
  /// **'Video and Caption are required'**
  String get videoAndCaptionRequired;

  /// No description provided for @mediaAssets.
  ///
  /// In en, this message translates to:
  /// **'Media Assets'**
  String get mediaAssets;

  /// No description provided for @locationPermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Please allow location access to create a shop'**
  String get locationPermissionRequired;

  /// No description provided for @shopDetails.
  ///
  /// In en, this message translates to:
  /// **'Shop Details'**
  String get shopDetails;

  /// No description provided for @addressInformation.
  ///
  /// In en, this message translates to:
  /// **'Address Information'**
  String get addressInformation;

  /// No description provided for @operationalSettings.
  ///
  /// In en, this message translates to:
  /// **'Operational Settings'**
  String get operationalSettings;

  /// No description provided for @open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// No description provided for @closed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get closed;

  /// No description provided for @autoTimeBased.
  ///
  /// In en, this message translates to:
  /// **'Auto (Time Based)'**
  String get autoTimeBased;

  /// No description provided for @acceptingOrders.
  ///
  /// In en, this message translates to:
  /// **'Accepting Orders'**
  String get acceptingOrders;

  /// No description provided for @allowPlaceOrders.
  ///
  /// In en, this message translates to:
  /// **'Allow customers to place orders'**
  String get allowPlaceOrders;

  /// No description provided for @autoMode.
  ///
  /// In en, this message translates to:
  /// **'Auto Mode'**
  String get autoMode;

  /// No description provided for @autoModeDescription.
  ///
  /// In en, this message translates to:
  /// **'Open/Close based on timings'**
  String get autoModeDescription;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @moreFromThisShop.
  ///
  /// In en, this message translates to:
  /// **'More from this Shop'**
  String get moreFromThisShop;

  /// No description provided for @noOtherItems.
  ///
  /// In en, this message translates to:
  /// **'No other items.'**
  String get noOtherItems;

  /// No description provided for @storeClosedOrderingDisabled.
  ///
  /// In en, this message translates to:
  /// **'Ordering is disabled. Store is closed.'**
  String get storeClosedOrderingDisabled;

  /// No description provided for @moreFromThisProvider.
  ///
  /// In en, this message translates to:
  /// **'More from this Provider'**
  String get moreFromThisProvider;

  /// No description provided for @noDescription.
  ///
  /// In en, this message translates to:
  /// **'No description provided.'**
  String get noDescription;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @myShopQr.
  ///
  /// In en, this message translates to:
  /// **'My Shop QR'**
  String get myShopQr;

  /// No description provided for @myOrdersBuying.
  ///
  /// In en, this message translates to:
  /// **'My Orders (Buying)'**
  String get myOrdersBuying;

  /// No description provided for @yourOrdersSelling.
  ///
  /// In en, this message translates to:
  /// **'Your Orders (Selling)'**
  String get yourOrdersSelling;

  /// No description provided for @noOrdersReceived.
  ///
  /// In en, this message translates to:
  /// **'No orders received yet.'**
  String get noOrdersReceived;

  /// No description provided for @noOrdersYet.
  ///
  /// In en, this message translates to:
  /// **'You have no orders yet.'**
  String get noOrdersYet;

  /// No description provided for @seller.
  ///
  /// In en, this message translates to:
  /// **'Seller'**
  String get seller;

  /// No description provided for @customer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get customer;

  /// No description provided for @orderRequested.
  ///
  /// In en, this message translates to:
  /// **'REQUESTED'**
  String get orderRequested;

  /// No description provided for @orderAccepted.
  ///
  /// In en, this message translates to:
  /// **'ACCEPTED'**
  String get orderAccepted;

  /// No description provided for @orderPreparing.
  ///
  /// In en, this message translates to:
  /// **'PREPARING'**
  String get orderPreparing;

  /// No description provided for @orderReady.
  ///
  /// In en, this message translates to:
  /// **'READY'**
  String get orderReady;

  /// No description provided for @orderDelivered.
  ///
  /// In en, this message translates to:
  /// **'DELIVERED'**
  String get orderDelivered;

  /// No description provided for @orderCancelled.
  ///
  /// In en, this message translates to:
  /// **'CANCELLED'**
  String get orderCancelled;

  /// No description provided for @orderRejected.
  ///
  /// In en, this message translates to:
  /// **'REJECTED'**
  String get orderRejected;

  /// No description provided for @qrCodeSaved.
  ///
  /// In en, this message translates to:
  /// **'QR Code saved to {path}'**
  String qrCodeSaved(String path);

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @createListManually.
  ///
  /// In en, this message translates to:
  /// **'Create List Manually'**
  String get createListManually;

  /// No description provided for @productNameExample.
  ///
  /// In en, this message translates to:
  /// **'e.g. Milk'**
  String get productNameExample;

  /// No description provided for @unitExample.
  ///
  /// In en, this message translates to:
  /// **'e.g. kg, pcs, pkt'**
  String get unitExample;

  /// No description provided for @unitKg.
  ///
  /// In en, this message translates to:
  /// **'kg'**
  String get unitKg;

  /// No description provided for @unitGm.
  ///
  /// In en, this message translates to:
  /// **'g'**
  String get unitGm;

  /// No description provided for @unitMl.
  ///
  /// In en, this message translates to:
  /// **'ml'**
  String get unitMl;

  /// No description provided for @unitLtr.
  ///
  /// In en, this message translates to:
  /// **'L'**
  String get unitLtr;

  /// No description provided for @unitPcs.
  ///
  /// In en, this message translates to:
  /// **'pcs'**
  String get unitPcs;

  /// No description provided for @unitPkt.
  ///
  /// In en, this message translates to:
  /// **'pkt'**
  String get unitPkt;

  /// No description provided for @noItemsAddedYet.
  ///
  /// In en, this message translates to:
  /// **'No items added yet'**
  String get noItemsAddedYet;

  /// No description provided for @confirmList.
  ///
  /// In en, this message translates to:
  /// **'Confirm List'**
  String get confirmList;

  /// No description provided for @reviewList.
  ///
  /// In en, this message translates to:
  /// **'Review List'**
  String get reviewList;

  /// No description provided for @reviews.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get reviews;

  /// No description provided for @noReviewsYet.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet. Be the first to share your thoughts!'**
  String get noReviewsYet;

  /// No description provided for @writeReview.
  ///
  /// In en, this message translates to:
  /// **'Write a Review'**
  String get writeReview;

  /// No description provided for @shareExperience.
  ///
  /// In en, this message translates to:
  /// **'Share your experience...'**
  String get shareExperience;

  /// No description provided for @submitReview.
  ///
  /// In en, this message translates to:
  /// **'Submit Review'**
  String get submitReview;

  /// No description provided for @submitReport.
  ///
  /// In en, this message translates to:
  /// **'Submit Report'**
  String get submitReport;

  /// No description provided for @testKey.
  ///
  /// In en, this message translates to:
  /// **'Test'**
  String get testKey;

  /// No description provided for @reviewSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Review submitted!'**
  String get reviewSubmitted;

  /// No description provided for @anonymous.
  ///
  /// In en, this message translates to:
  /// **'Anonymous'**
  String get anonymous;

  /// No description provided for @matchingProducts.
  ///
  /// In en, this message translates to:
  /// **'Matching Products'**
  String get matchingProducts;

  /// No description provided for @noItemsInList.
  ///
  /// In en, this message translates to:
  /// **'No items in your list'**
  String get noItemsInList;

  /// No description provided for @noMatchesFoundNearby.
  ///
  /// In en, this message translates to:
  /// **'No matches found nearby'**
  String get noMatchesFoundNearby;

  /// No description provided for @shareProductText.
  ///
  /// In en, this message translates to:
  /// **'Check out this {title} for ₹{price} on Dhondoo To!'**
  String shareProductText(String title, String price);

  /// No description provided for @pleaseLoginToComment.
  ///
  /// In en, this message translates to:
  /// **'Please login to comment'**
  String get pleaseLoginToComment;

  /// No description provided for @addComment.
  ///
  /// In en, this message translates to:
  /// **'Add a comment...'**
  String get addComment;

  /// No description provided for @noCommentsYetBeFirst.
  ///
  /// In en, this message translates to:
  /// **'No comments yet. Be the first to comment!'**
  String get noCommentsYetBeFirst;

  /// No description provided for @review.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get review;

  /// No description provided for @report.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get report;

  /// No description provided for @addToCart.
  ///
  /// In en, this message translates to:
  /// **'Add to Cart'**
  String get addToCart;

  /// No description provided for @bookingDisabledStoreClosed.
  ///
  /// In en, this message translates to:
  /// **'Ordering is disabled. Store is currently {status}'**
  String bookingDisabledStoreClosed(String status);

  /// No description provided for @stockStatus.
  ///
  /// In en, this message translates to:
  /// **'Stock Status'**
  String get stockStatus;

  /// No description provided for @visibility.
  ///
  /// In en, this message translates to:
  /// **'Visibility'**
  String get visibility;

  /// No description provided for @orderType.
  ///
  /// In en, this message translates to:
  /// **'Order Type'**
  String get orderType;

  /// No description provided for @quality.
  ///
  /// In en, this message translates to:
  /// **'Quality'**
  String get quality;

  /// No description provided for @available.
  ///
  /// In en, this message translates to:
  /// **'AVAILABLE'**
  String get available;

  /// No description provided for @lowStock.
  ///
  /// In en, this message translates to:
  /// **'LOW_STOCK'**
  String get lowStock;

  /// No description provided for @outOfStock.
  ///
  /// In en, this message translates to:
  /// **'OUT_OF_STOCK'**
  String get outOfStock;

  /// No description provided for @public.
  ///
  /// In en, this message translates to:
  /// **'PUBLIC'**
  String get public;

  /// No description provided for @private.
  ///
  /// In en, this message translates to:
  /// **'PRIVATE'**
  String get private;

  /// No description provided for @hidden.
  ///
  /// In en, this message translates to:
  /// **'HIDDEN'**
  String get hidden;

  /// No description provided for @preOrder.
  ///
  /// In en, this message translates to:
  /// **'PRE-ORDER'**
  String get preOrder;

  /// No description provided for @standard.
  ///
  /// In en, this message translates to:
  /// **'STANDARD'**
  String get standard;

  /// No description provided for @premium.
  ///
  /// In en, this message translates to:
  /// **'PREMIUM'**
  String get premium;

  /// No description provided for @luxury.
  ///
  /// In en, this message translates to:
  /// **'LUXURY'**
  String get luxury;

  /// No description provided for @recommended.
  ///
  /// In en, this message translates to:
  /// **'RECOMMENDED'**
  String get recommended;

  /// No description provided for @new_badge.
  ///
  /// In en, this message translates to:
  /// **'NEW'**
  String get new_badge;

  /// No description provided for @low_stock.
  ///
  /// In en, this message translates to:
  /// **'LOW STOCK'**
  String get low_stock;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'This Week'**
  String get thisWeek;

  /// No description provided for @older.
  ///
  /// In en, this message translates to:
  /// **'Older'**
  String get older;

  /// No description provided for @messageDeleted.
  ///
  /// In en, this message translates to:
  /// **'Message deleted'**
  String get messageDeleted;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @hindi.
  ///
  /// In en, this message translates to:
  /// **'Hindi'**
  String get hindi;

  /// No description provided for @bengali.
  ///
  /// In en, this message translates to:
  /// **'Bengali'**
  String get bengali;

  /// No description provided for @marathi.
  ///
  /// In en, this message translates to:
  /// **'Marathi'**
  String get marathi;

  /// No description provided for @tamil.
  ///
  /// In en, this message translates to:
  /// **'Tamil'**
  String get tamil;

  /// No description provided for @telugu.
  ///
  /// In en, this message translates to:
  /// **'Telugu'**
  String get telugu;

  /// No description provided for @kannada.
  ///
  /// In en, this message translates to:
  /// **'Kannada'**
  String get kannada;

  /// No description provided for @malayalam.
  ///
  /// In en, this message translates to:
  /// **'Malayalam'**
  String get malayalam;

  /// No description provided for @gujarati.
  ///
  /// In en, this message translates to:
  /// **'Gujarati'**
  String get gujarati;

  /// No description provided for @punjabi.
  ///
  /// In en, this message translates to:
  /// **'Punjabi'**
  String get punjabi;

  /// No description provided for @odia.
  ///
  /// In en, this message translates to:
  /// **'Odia'**
  String get odia;

  /// No description provided for @assamese.
  ///
  /// In en, this message translates to:
  /// **'Assamese'**
  String get assamese;

  /// No description provided for @suspended.
  ///
  /// In en, this message translates to:
  /// **'SUSPENDED'**
  String get suspended;

  /// No description provided for @underReview.
  ///
  /// In en, this message translates to:
  /// **'UNDER REVIEW'**
  String get underReview;

  /// No description provided for @toggleTheme.
  ///
  /// In en, this message translates to:
  /// **'Toggle Theme'**
  String get toggleTheme;

  /// No description provided for @deleteConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this {type}?'**
  String deleteConfirmation(String type);

  /// No description provided for @village.
  ///
  /// In en, this message translates to:
  /// **'Village'**
  String get village;

  /// No description provided for @block.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get block;

  /// No description provided for @district.
  ///
  /// In en, this message translates to:
  /// **'District'**
  String get district;

  /// No description provided for @state.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get state;

  /// No description provided for @country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// No description provided for @pincode.
  ///
  /// In en, this message translates to:
  /// **'Pincode'**
  String get pincode;

  /// No description provided for @mobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile Number'**
  String get mobileNumber;

  /// No description provided for @businessEmail.
  ///
  /// In en, this message translates to:
  /// **'Business Email'**
  String get businessEmail;

  /// No description provided for @manualOverrideStatus.
  ///
  /// In en, this message translates to:
  /// **'Manual Override Status'**
  String get manualOverrideStatus;

  /// No description provided for @updateShop.
  ///
  /// In en, this message translates to:
  /// **'Update Shop'**
  String get updateShop;

  /// No description provided for @shopUpdated.
  ///
  /// In en, this message translates to:
  /// **'Shop updated successfully!'**
  String get shopUpdated;

  /// No description provided for @shopCreated.
  ///
  /// In en, this message translates to:
  /// **'Shop created successfully!'**
  String get shopCreated;

  /// No description provided for @locationNotDetected.
  ///
  /// In en, this message translates to:
  /// **'Location not detected'**
  String get locationNotDetected;

  /// No description provided for @coordinates.
  ///
  /// In en, this message translates to:
  /// **'Coordinates: {lat}, {lng}'**
  String coordinates(Object lat, Object lng);

  /// No description provided for @you.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get you;

  /// No description provided for @newUser.
  ///
  /// In en, this message translates to:
  /// **'NEW USER?'**
  String get newUser;

  /// No description provided for @newToLocato.
  ///
  /// In en, this message translates to:
  /// **'New to Dhondoo To?'**
  String get newToLocato;

  /// No description provided for @like.
  ///
  /// In en, this message translates to:
  /// **'Like'**
  String get like;

  /// No description provided for @product.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get product;

  /// No description provided for @service.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get service;

  /// No description provided for @reasonSpam.
  ///
  /// In en, this message translates to:
  /// **'Spam'**
  String get reasonSpam;

  /// No description provided for @reasonFakeInfo.
  ///
  /// In en, this message translates to:
  /// **'Fake Information'**
  String get reasonFakeInfo;

  /// No description provided for @reasonHarassment.
  ///
  /// In en, this message translates to:
  /// **'Harassment'**
  String get reasonHarassment;

  /// No description provided for @reasonAbuse.
  ///
  /// In en, this message translates to:
  /// **'Abuse'**
  String get reasonAbuse;

  /// No description provided for @reasonCopyright.
  ///
  /// In en, this message translates to:
  /// **'Copyright'**
  String get reasonCopyright;

  /// No description provided for @reasonAdultContent.
  ///
  /// In en, this message translates to:
  /// **'Adult Content'**
  String get reasonAdultContent;

  /// No description provided for @reasonViolence.
  ///
  /// In en, this message translates to:
  /// **'Violence'**
  String get reasonViolence;

  /// No description provided for @reasonOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get reasonOther;

  /// No description provided for @ocrLanguage.
  ///
  /// In en, this message translates to:
  /// **'OCR Language'**
  String get ocrLanguage;

  /// No description provided for @fromCamera.
  ///
  /// In en, this message translates to:
  /// **'From Camera'**
  String get fromCamera;

  /// No description provided for @fromGallery.
  ///
  /// In en, this message translates to:
  /// **'From Gallery'**
  String get fromGallery;

  /// No description provided for @testCameraCapture.
  ///
  /// In en, this message translates to:
  /// **'Test CamerAwesome photo capture'**
  String get testCameraCapture;

  /// No description provided for @testVideoRecording.
  ///
  /// In en, this message translates to:
  /// **'Test CamerAwesome video recording'**
  String get testVideoRecording;

  /// No description provided for @testImagePicking.
  ///
  /// In en, this message translates to:
  /// **'Test image picking from gallery'**
  String get testImagePicking;

  /// No description provided for @testVideoPicking.
  ///
  /// In en, this message translates to:
  /// **'Test video picking from gallery'**
  String get testVideoPicking;

  /// No description provided for @testCloudinaryUpload.
  ///
  /// In en, this message translates to:
  /// **'Test media upload to Cloudinary'**
  String get testCloudinaryUpload;

  /// No description provided for @checkPermissionsInfo.
  ///
  /// In en, this message translates to:
  /// **'Check permissions and device info'**
  String get checkPermissionsInfo;

  /// No description provided for @books.
  ///
  /// In en, this message translates to:
  /// **'Books'**
  String get books;

  /// No description provided for @toys.
  ///
  /// In en, this message translates to:
  /// **'Toys'**
  String get toys;

  /// No description provided for @stationery.
  ///
  /// In en, this message translates to:
  /// **'Stationery'**
  String get stationery;

  /// No description provided for @hardware.
  ///
  /// In en, this message translates to:
  /// **'Hardware'**
  String get hardware;

  /// No description provided for @electricals.
  ///
  /// In en, this message translates to:
  /// **'Electricals'**
  String get electricals;

  /// No description provided for @petSupplies.
  ///
  /// In en, this message translates to:
  /// **'Pet Supplies'**
  String get petSupplies;

  /// No description provided for @sports.
  ///
  /// In en, this message translates to:
  /// **'Sports'**
  String get sports;

  /// No description provided for @beauty.
  ///
  /// In en, this message translates to:
  /// **'Beauty'**
  String get beauty;

  /// No description provided for @health.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get health;

  /// No description provided for @jewelry.
  ///
  /// In en, this message translates to:
  /// **'Jewelry'**
  String get jewelry;

  /// No description provided for @automotive.
  ///
  /// In en, this message translates to:
  /// **'Automotive'**
  String get automotive;

  /// No description provided for @furniture.
  ///
  /// In en, this message translates to:
  /// **'Furniture'**
  String get furniture;

  /// No description provided for @mobilePhones.
  ///
  /// In en, this message translates to:
  /// **'Mobile Phones'**
  String get mobilePhones;

  /// No description provided for @laptops.
  ///
  /// In en, this message translates to:
  /// **'Laptops'**
  String get laptops;

  /// No description provided for @fileName.
  ///
  /// In en, this message translates to:
  /// **'File Name'**
  String get fileName;

  /// No description provided for @filePath.
  ///
  /// In en, this message translates to:
  /// **'File Path'**
  String get filePath;

  /// No description provided for @fileSize.
  ///
  /// In en, this message translates to:
  /// **'File Size'**
  String get fileSize;

  /// No description provided for @captureTime.
  ///
  /// In en, this message translates to:
  /// **'Capture Time'**
  String get captureTime;

  /// No description provided for @resolution.
  ///
  /// In en, this message translates to:
  /// **'Resolution'**
  String get resolution;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @pickVideo.
  ///
  /// In en, this message translates to:
  /// **'Pick Video'**
  String get pickVideo;

  /// No description provided for @pickImage.
  ///
  /// In en, this message translates to:
  /// **'Pick Image'**
  String get pickImage;

  /// No description provided for @sentImage.
  ///
  /// In en, this message translates to:
  /// **'Sent an image'**
  String get sentImage;

  /// No description provided for @sentVideo.
  ///
  /// In en, this message translates to:
  /// **'Sent a video'**
  String get sentVideo;

  /// No description provided for @photo.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get photo;

  /// No description provided for @video.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get video;

  /// No description provided for @pleaseLoginToUpdateLocation.
  ///
  /// In en, this message translates to:
  /// **'Please login to update location'**
  String get pleaseLoginToUpdateLocation;

  /// No description provided for @couldNotGetLocation.
  ///
  /// In en, this message translates to:
  /// **'Could not get current location'**
  String get couldNotGetLocation;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @inactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get inactive;

  /// No description provided for @approved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get approved;

  /// No description provided for @rejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get rejected;

  /// No description provided for @sessionExpiredMessage.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Please log in again to continue.'**
  String get sessionExpiredMessage;

  /// No description provided for @appRecoveredFromCrash.
  ///
  /// In en, this message translates to:
  /// **'The app has recovered from an unexpected error.'**
  String get appRecoveredFromCrash;

  /// No description provided for @call.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get call;

  /// No description provided for @shareLocationText.
  ///
  /// In en, this message translates to:
  /// **'Check out this location: {url}'**
  String shareLocationText(String url);

  /// No description provided for @shareProfileText.
  ///
  /// In en, this message translates to:
  /// **'Chat with {name} on Dhondoo To! ID: {id}'**
  String shareProfileText(String name, String id);

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @success.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get success;

  /// No description provided for @failed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get failed;

  /// No description provided for @seconds.
  ///
  /// In en, this message translates to:
  /// **'seconds'**
  String get seconds;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @preferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get preferences;

  /// No description provided for @support.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get support;

  /// No description provided for @helpSupport.
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get helpSupport;

  /// No description provided for @dangerZone.
  ///
  /// In en, this message translates to:
  /// **'Danger Zone'**
  String get dangerZone;

  /// No description provided for @admin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get admin;

  /// No description provided for @general.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get general;

  /// No description provided for @beFirstInArea.
  ///
  /// In en, this message translates to:
  /// **'Be the first in your area to take your shop online!'**
  String get beFirstInArea;

  /// No description provided for @promoteWithReels.
  ///
  /// In en, this message translates to:
  /// **'Create a reel and promote your shop to attract customers!'**
  String get promoteWithReels;

  /// No description provided for @addFirstProductHook.
  ///
  /// In en, this message translates to:
  /// **'Add your first product to start selling!'**
  String get addFirstProductHook;

  /// No description provided for @addFirstServiceHook.
  ///
  /// In en, this message translates to:
  /// **'Add your first service to offer your expertise!'**
  String get addFirstServiceHook;

  /// No description provided for @watchGuide.
  ///
  /// In en, this message translates to:
  /// **'Watch Guide'**
  String get watchGuide;

  /// No description provided for @createShopNow.
  ///
  /// In en, this message translates to:
  /// **'Create Shop Now'**
  String get createShopNow;

  /// No description provided for @analytics.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get analytics;

  /// No description provided for @totalRevenue.
  ///
  /// In en, this message translates to:
  /// **'Total Revenue'**
  String get totalRevenue;

  /// No description provided for @totalOrders.
  ///
  /// In en, this message translates to:
  /// **'Total Orders'**
  String get totalOrders;

  /// No description provided for @productsSold.
  ///
  /// In en, this message translates to:
  /// **'Products Sold'**
  String get productsSold;

  /// No description provided for @servicesBooked.
  ///
  /// In en, this message translates to:
  /// **'Services Booked'**
  String get servicesBooked;

  /// No description provided for @last7Days.
  ///
  /// In en, this message translates to:
  /// **'Last 7 Days'**
  String get last7Days;

  /// No description provided for @last30Days.
  ///
  /// In en, this message translates to:
  /// **'Last 30 Days'**
  String get last30Days;

  /// No description provided for @thisMonth.
  ///
  /// In en, this message translates to:
  /// **'This Month'**
  String get thisMonth;

  /// No description provided for @lastMonth.
  ///
  /// In en, this message translates to:
  /// **'Last Month'**
  String get lastMonth;

  /// No description provided for @noSalesFound.
  ///
  /// In en, this message translates to:
  /// **'No sales found'**
  String get noSalesFound;

  /// No description provided for @noSalesFoundDescription.
  ///
  /// In en, this message translates to:
  /// **'Sales will appear here once customers place orders.'**
  String get noSalesFoundDescription;

  /// No description provided for @createShopToAccessAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Create a shop to access analytics.'**
  String get createShopToAccessAnalytics;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @calculator.
  ///
  /// In en, this message translates to:
  /// **'Calculator'**
  String get calculator;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @managePaymentMethods.
  ///
  /// In en, this message translates to:
  /// **'Manage Payment Methods & QR'**
  String get managePaymentMethods;

  /// No description provided for @shopUpiId.
  ///
  /// In en, this message translates to:
  /// **'Shop UPI ID / VPA'**
  String get shopUpiId;

  /// No description provided for @payViaUpiApp.
  ///
  /// In en, this message translates to:
  /// **'PAY VIA GPay / PhonePe / Paytm ⚡'**
  String get payViaUpiApp;

  /// No description provided for @copyUpiId.
  ///
  /// In en, this message translates to:
  /// **'COPY'**
  String get copyUpiId;

  /// No description provided for @upiIdCopied.
  ///
  /// In en, this message translates to:
  /// **'UPI ID copied: {upi}! 📋'**
  String upiIdCopied(String upi);

  /// No description provided for @scanShopQrCode.
  ///
  /// In en, this message translates to:
  /// **'Or Scan Shop QR Code 📷'**
  String get scanShopQrCode;

  /// No description provided for @paymentNotesInstructions.
  ///
  /// In en, this message translates to:
  /// **'Payment Notes & Instructions for Customers'**
  String get paymentNotesInstructions;

  /// No description provided for @savePaymentDetails.
  ///
  /// In en, this message translates to:
  /// **'SAVE PAYMENT DETAILS'**
  String get savePaymentDetails;

  /// No description provided for @bookCourierDispatch.
  ///
  /// In en, this message translates to:
  /// **'Book Parcel / Dispatch Order 🛵'**
  String get bookCourierDispatch;

  /// No description provided for @openInGoogleMaps.
  ///
  /// In en, this message translates to:
  /// **'Open in Google Maps / Uber 🗺️'**
  String get openInGoogleMaps;

  /// No description provided for @customerDeliveryLocation.
  ///
  /// In en, this message translates to:
  /// **'Customer Delivery Location'**
  String get customerDeliveryLocation;

  /// No description provided for @confirmDispatchNotifyCustomer.
  ///
  /// In en, this message translates to:
  /// **'CONFIRM DISPATCH & NOTIFY CUSTOMER 🛵'**
  String get confirmDispatchNotifyCustomer;

  /// No description provided for @payShopViaQrUpi.
  ///
  /// In en, this message translates to:
  /// **'Pay Shop via QR / UPI App ⚡'**
  String get payShopViaQrUpi;

  /// No description provided for @urdu.
  ///
  /// In en, this message translates to:
  /// **'Urdu'**
  String get urdu;

  /// No description provided for @autoDetectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Auto-Detect Language from Location 🌐'**
  String get autoDetectLanguage;

  /// No description provided for @autoDetectLanguageSub.
  ///
  /// In en, this message translates to:
  /// **'Detect regional language automatically using your GPS location'**
  String get autoDetectLanguageSub;

  /// No description provided for @manageBusiness.
  ///
  /// In en, this message translates to:
  /// **'Manage Business'**
  String get manageBusiness;

  /// No description provided for @createBusiness.
  ///
  /// In en, this message translates to:
  /// **'Create Business'**
  String get createBusiness;

  /// No description provided for @authRequired.
  ///
  /// In en, this message translates to:
  /// **'Authentication Required'**
  String get authRequired;

  /// No description provided for @loginToViewOrders.
  ///
  /// In en, this message translates to:
  /// **'Please log in to view your orders and track purchase history.'**
  String get loginToViewOrders;

  /// No description provided for @loginToViewCart.
  ///
  /// In en, this message translates to:
  /// **'Please log in to view your shopping cart, add items, and place orders.'**
  String get loginToViewCart;

  /// No description provided for @loginRegisterBtn.
  ///
  /// In en, this message translates to:
  /// **'LOG IN / REGISTER'**
  String get loginRegisterBtn;

  /// No description provided for @termsOfService.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get termsOfService;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @readPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Read Privacy Policy'**
  String get readPrivacyPolicy;

  /// No description provided for @viewTermsOfService.
  ///
  /// In en, this message translates to:
  /// **'View Terms of Service'**
  String get viewTermsOfService;

  /// No description provided for @acknowledgeAndClose.
  ///
  /// In en, this message translates to:
  /// **'Acknowledge & Close'**
  String get acknowledgeAndClose;

  /// No description provided for @iAgreeToThe.
  ///
  /// In en, this message translates to:
  /// **'I agree to the '**
  String get iAgreeToThe;

  /// No description provided for @andWord.
  ///
  /// In en, this message translates to:
  /// **' and '**
  String get andWord;

  /// No description provided for @acceptTermsPrivacyError.
  ///
  /// In en, this message translates to:
  /// **'Please accept the Terms of Service and Privacy Policy to continue.'**
  String get acceptTermsPrivacyError;

  /// No description provided for @governedUnderIndianLaw.
  ///
  /// In en, this message translates to:
  /// **'Governed under the Laws of India'**
  String get governedUnderIndianLaw;

  /// No description provided for @dpdpaCompliantBadge.
  ///
  /// In en, this message translates to:
  /// **'DPDPA 2023 & IT Rules 2021 Compliant'**
  String get dpdpaCompliantBadge;

  /// No description provided for @effectiveDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Effective Date: November 2026'**
  String get effectiveDateLabel;

  /// No description provided for @lastUpdatedLabel.
  ///
  /// In en, this message translates to:
  /// **'Last Updated: November 30, 2026'**
  String get lastUpdatedLabel;

  /// No description provided for @jurisdictionLabel.
  ///
  /// In en, this message translates to:
  /// **'Jurisdiction: Republic of India'**
  String get jurisdictionLabel;

  /// No description provided for @allRightsReservedFooter.
  ///
  /// In en, this message translates to:
  /// **'© 2026 Dhondoo To. All Rights Reserved.'**
  String get allRightsReservedFooter;

  /// No description provided for @channelChatName.
  ///
  /// In en, this message translates to:
  /// **'Chat Messages'**
  String get channelChatName;

  /// No description provided for @channelChatDesc.
  ///
  /// In en, this message translates to:
  /// **'Real-time direct chat messages'**
  String get channelChatDesc;

  /// No description provided for @channelOrdersName.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get channelOrdersName;

  /// No description provided for @channelOrdersDesc.
  ///
  /// In en, this message translates to:
  /// **'Order status and updates'**
  String get channelOrdersDesc;

  /// No description provided for @channelShopUpdatesName.
  ///
  /// In en, this message translates to:
  /// **'Shop Updates'**
  String get channelShopUpdatesName;

  /// No description provided for @channelShopUpdatesDesc.
  ///
  /// In en, this message translates to:
  /// **'Shop status and announcements'**
  String get channelShopUpdatesDesc;

  /// No description provided for @channelProductUpdatesName.
  ///
  /// In en, this message translates to:
  /// **'Product Updates'**
  String get channelProductUpdatesName;

  /// No description provided for @channelProductUpdatesDesc.
  ///
  /// In en, this message translates to:
  /// **'New products, stock updates, and offers'**
  String get channelProductUpdatesDesc;

  /// No description provided for @channelServiceUpdatesName.
  ///
  /// In en, this message translates to:
  /// **'Service Updates'**
  String get channelServiceUpdatesName;

  /// No description provided for @channelServiceUpdatesDesc.
  ///
  /// In en, this message translates to:
  /// **'New services and availability updates'**
  String get channelServiceUpdatesDesc;

  /// No description provided for @channelReelUpdatesName.
  ///
  /// In en, this message translates to:
  /// **'Reel Updates'**
  String get channelReelUpdatesName;

  /// No description provided for @channelReelUpdatesDesc.
  ///
  /// In en, this message translates to:
  /// **'New reels and featured video updates'**
  String get channelReelUpdatesDesc;

  /// No description provided for @channelFollowUpdatesName.
  ///
  /// In en, this message translates to:
  /// **'Follow Updates'**
  String get channelFollowUpdatesName;

  /// No description provided for @channelFollowUpdatesDesc.
  ///
  /// In en, this message translates to:
  /// **'New followers and social activity'**
  String get channelFollowUpdatesDesc;

  /// No description provided for @channelGeneralUpdatesName.
  ///
  /// In en, this message translates to:
  /// **'General Updates'**
  String get channelGeneralUpdatesName;

  /// No description provided for @channelGeneralUpdatesDesc.
  ///
  /// In en, this message translates to:
  /// **'App notifications and announcements'**
  String get channelGeneralUpdatesDesc;

  /// No description provided for @brandBulletTime.
  ///
  /// In en, this message translates to:
  /// **'Dhondoo To • {time}'**
  String brandBulletTime(String time);

  /// No description provided for @userNotLoggedIn.
  ///
  /// In en, this message translates to:
  /// **'User not logged in'**
  String get userNotLoggedIn;

  /// No description provided for @shopIdRequiredUpdateOrder.
  ///
  /// In en, this message translates to:
  /// **'Shop ID is required to update order status'**
  String get shopIdRequiredUpdateOrder;

  /// No description provided for @invalidResponseFormat.
  ///
  /// In en, this message translates to:
  /// **'Invalid response format'**
  String get invalidResponseFormat;

  /// No description provided for @otpVerificationFailed.
  ///
  /// In en, this message translates to:
  /// **'OTP verification failed'**
  String get otpVerificationFailed;

  /// No description provided for @failedToSendOtp.
  ///
  /// In en, this message translates to:
  /// **'Failed to send OTP'**
  String get failedToSendOtp;

  /// No description provided for @passwordResetFailed.
  ///
  /// In en, this message translates to:
  /// **'Password reset failed'**
  String get passwordResetFailed;

  /// No description provided for @googleUserDetailsFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to get user details from Google'**
  String get googleUserDetailsFailed;

  /// No description provided for @firebaseIdTokenFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to obtain Firebase ID token'**
  String get firebaseIdTokenFailed;

  /// No description provided for @googleAuthFailed.
  ///
  /// In en, this message translates to:
  /// **'Google authentication failed'**
  String get googleAuthFailed;

  /// No description provided for @failedToChangeEmail.
  ///
  /// In en, this message translates to:
  /// **'Failed to change email'**
  String get failedToChangeEmail;

  /// No description provided for @failedToDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete account'**
  String get failedToDeleteAccount;

  /// No description provided for @startupCheckingInternet.
  ///
  /// In en, this message translates to:
  /// **'Checking Internet...'**
  String get startupCheckingInternet;

  /// No description provided for @startupNoInternet.
  ///
  /// In en, this message translates to:
  /// **'No Internet Connection'**
  String get startupNoInternet;

  /// No description provided for @startupAuthenticating.
  ///
  /// In en, this message translates to:
  /// **'Authenticating...'**
  String get startupAuthenticating;

  /// No description provided for @startupCheckingPermissions.
  ///
  /// In en, this message translates to:
  /// **'Checking Permissions...'**
  String get startupCheckingPermissions;

  /// No description provided for @startupLoadingSystem.
  ///
  /// In en, this message translates to:
  /// **'Loading System Data...'**
  String get startupLoadingSystem;

  /// No description provided for @startupPreparingMarketplace.
  ///
  /// In en, this message translates to:
  /// **'Preparing Marketplace...'**
  String get startupPreparingMarketplace;

  /// No description provided for @startupLoadingProfile.
  ///
  /// In en, this message translates to:
  /// **'Loading Profile...'**
  String get startupLoadingProfile;

  /// No description provided for @startupAlmostReady.
  ///
  /// In en, this message translates to:
  /// **'Almost Ready...'**
  String get startupAlmostReady;

  /// No description provided for @installPwaTitle.
  ///
  /// In en, this message translates to:
  /// **'Install Dhondoo To Web App'**
  String get installPwaTitle;

  /// No description provided for @installPwaSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add to Home Screen for fast, fullscreen access'**
  String get installPwaSubtitle;

  /// No description provided for @installBtn.
  ///
  /// In en, this message translates to:
  /// **'INSTALL'**
  String get installBtn;

  /// No description provided for @serverUnreachableRetrying.
  ///
  /// In en, this message translates to:
  /// **'Server is currently unreachable. Retrying...'**
  String get serverUnreachableRetrying;

  /// No description provided for @newWebsiteDeploymentTitle.
  ///
  /// In en, this message translates to:
  /// **'New Website Deployment Available!'**
  String get newWebsiteDeploymentTitle;

  /// No description provided for @deploymentCommitsCompare.
  ///
  /// In en, this message translates to:
  /// **'Current: {current} → Latest: {latest}'**
  String deploymentCommitsCompare(String current, String latest);

  /// No description provided for @moveToLatestDeployment.
  ///
  /// In en, this message translates to:
  /// **'MOVE TO LATEST DEPLOYMENT'**
  String get moveToLatestDeployment;

  /// No description provided for @selectLocation.
  ///
  /// In en, this message translates to:
  /// **'Select Location'**
  String get selectLocation;

  /// No description provided for @confirmLocation.
  ///
  /// In en, this message translates to:
  /// **'Confirm Location'**
  String get confirmLocation;

  /// No description provided for @pincodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Pincode {pincode}'**
  String pincodeLabel(String pincode);

  /// No description provided for @currentGpsLocation.
  ///
  /// In en, this message translates to:
  /// **'Current GPS Location'**
  String get currentGpsLocation;

  /// No description provided for @changeBtn.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get changeBtn;

  /// No description provided for @pinpointExactLocation.
  ///
  /// In en, this message translates to:
  /// **'Pinpoint Exact Location'**
  String get pinpointExactLocation;

  /// No description provided for @confirmExactPin.
  ///
  /// In en, this message translates to:
  /// **'Confirm Exact Pin'**
  String get confirmExactPin;

  /// No description provided for @gpsSignalUnavailable.
  ///
  /// In en, this message translates to:
  /// **'GPS Signal Unavailable'**
  String get gpsSignalUnavailable;

  /// No description provided for @gpsHardwareDisabledMsg.
  ///
  /// In en, this message translates to:
  /// **'Device GPS hardware is off or blocked. Please enable Location Services in settings, or type your Pincode / City in the search bar above.'**
  String get gpsHardwareDisabledMsg;

  /// No description provided for @searchAreaExample.
  ///
  /// In en, this message translates to:
  /// **'e.g. 110001 or Jaipur'**
  String get searchAreaExample;

  /// No description provided for @searchArea.
  ///
  /// In en, this message translates to:
  /// **'Search area'**
  String get searchArea;

  /// No description provided for @closeLocationMap.
  ///
  /// In en, this message translates to:
  /// **'Close location map'**
  String get closeLocationMap;

  /// No description provided for @satelliteOn.
  ///
  /// In en, this message translates to:
  /// **'Satellite On'**
  String get satelliteOn;

  /// No description provided for @satellite.
  ///
  /// In en, this message translates to:
  /// **'Satellite'**
  String get satellite;

  /// No description provided for @moveMapToPlacePin.
  ///
  /// In en, this message translates to:
  /// **'Move map to place pin'**
  String get moveMapToPlacePin;

  /// No description provided for @exactShopAreaPin.
  ///
  /// In en, this message translates to:
  /// **'Exact shop / area pin'**
  String get exactShopAreaPin;

  /// No description provided for @searchLocationHint.
  ///
  /// In en, this message translates to:
  /// **'Type 6-digit pincode, city or landmark...'**
  String get searchLocationHint;

  /// No description provided for @liveGpsChip.
  ///
  /// In en, this message translates to:
  /// **'📍 Live GPS'**
  String get liveGpsChip;

  /// No description provided for @enterPincodeChip.
  ///
  /// In en, this message translates to:
  /// **'📮 Enter Pincode'**
  String get enterPincodeChip;

  /// No description provided for @cityDelhiNcr.
  ///
  /// In en, this message translates to:
  /// **'Delhi NCR'**
  String get cityDelhiNcr;

  /// No description provided for @cityMumbai.
  ///
  /// In en, this message translates to:
  /// **'Mumbai'**
  String get cityMumbai;

  /// No description provided for @cityBengaluru.
  ///
  /// In en, this message translates to:
  /// **'Bengaluru'**
  String get cityBengaluru;

  /// No description provided for @cityKolkata.
  ///
  /// In en, this message translates to:
  /// **'Kolkata'**
  String get cityKolkata;

  /// No description provided for @cityChennai.
  ///
  /// In en, this message translates to:
  /// **'Chennai'**
  String get cityChennai;

  /// No description provided for @cityHyderabad.
  ///
  /// In en, this message translates to:
  /// **'Hyderabad'**
  String get cityHyderabad;

  /// No description provided for @cityPune.
  ///
  /// In en, this message translates to:
  /// **'Pune'**
  String get cityPune;

  /// No description provided for @cityJaipur.
  ///
  /// In en, this message translates to:
  /// **'Jaipur'**
  String get cityJaipur;

  /// No description provided for @mapDragGuidance.
  ///
  /// In en, this message translates to:
  /// **'Drag the map to place the red pin directly on your area or shop. Use Satellite view to spot buildings.'**
  String get mapDragGuidance;

  /// No description provided for @mapTileSlowWarning.
  ///
  /// In en, this message translates to:
  /// **'Network is slow — satellite map loading. You can still move the pin freely!'**
  String get mapTileSlowWarning;

  /// No description provided for @zoomIn.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get zoomIn;

  /// No description provided for @zoomOut.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get zoomOut;

  /// No description provided for @recenterToLiveGps.
  ///
  /// In en, this message translates to:
  /// **'Recenter to live GPS'**
  String get recenterToLiveGps;

  /// No description provided for @useAutoGps.
  ///
  /// In en, this message translates to:
  /// **'Use Auto GPS'**
  String get useAutoGps;

  /// No description provided for @detectingExactAddress.
  ///
  /// In en, this message translates to:
  /// **'Detecting exact address...'**
  String get detectingExactAddress;

  /// No description provided for @pinnedMapLocation.
  ///
  /// In en, this message translates to:
  /// **'Pinned Map Location'**
  String get pinnedMapLocation;

  /// No description provided for @dragMapOrSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search your area above or drag the map'**
  String get dragMapOrSearchHint;

  /// No description provided for @adjustImage.
  ///
  /// In en, this message translates to:
  /// **'Adjust Image'**
  String get adjustImage;

  /// No description provided for @adjustImageSub.
  ///
  /// In en, this message translates to:
  /// **'Position the image within the frame. What you see inside is cropped clearly.'**
  String get adjustImageSub;

  /// No description provided for @adjustLogoCircle.
  ///
  /// In en, this message translates to:
  /// **'Adjust Logo in Circle'**
  String get adjustLogoCircle;

  /// No description provided for @adjustLogoCircleSub.
  ///
  /// In en, this message translates to:
  /// **'Position your logo inside the circle. The circular area will be cleanly cropped for your shop profile.'**
  String get adjustLogoCircleSub;

  /// No description provided for @adjustShopBanner.
  ///
  /// In en, this message translates to:
  /// **'Adjust Shop Banner (16:9)'**
  String get adjustShopBanner;

  /// No description provided for @adjustShopBannerSub.
  ///
  /// In en, this message translates to:
  /// **'Position your banner within the 16:9 frame so it displays clearly across all screens.'**
  String get adjustShopBannerSub;

  /// No description provided for @adjustReelCover.
  ///
  /// In en, this message translates to:
  /// **'Adjust Reel Cover (9:16)'**
  String get adjustReelCover;

  /// No description provided for @adjustReelCoverSub.
  ///
  /// In en, this message translates to:
  /// **'Position your vertical cover inside the 9:16 frame for reel previews.'**
  String get adjustReelCoverSub;

  /// No description provided for @adjustSquare.
  ///
  /// In en, this message translates to:
  /// **'Adjust in Square (1:1)'**
  String get adjustSquare;

  /// No description provided for @adjustSquareSub.
  ///
  /// In en, this message translates to:
  /// **'Position the image in the square box. What you see is exactly what gets cropped & uploaded.'**
  String get adjustSquareSub;

  /// No description provided for @croppingProgress.
  ///
  /// In en, this message translates to:
  /// **'Cropping...'**
  String get croppingProgress;

  /// No description provided for @cropAndConfirm.
  ///
  /// In en, this message translates to:
  /// **'Crop & Confirm'**
  String get cropAndConfirm;

  /// No description provided for @selectDiscoveryLocation.
  ///
  /// In en, this message translates to:
  /// **'Select Discovery Location'**
  String get selectDiscoveryLocation;

  /// No description provided for @searchAroundThisPin.
  ///
  /// In en, this message translates to:
  /// **'Search Around This Pin'**
  String get searchAroundThisPin;

  /// No description provided for @pinAreaPincodeOnMap.
  ///
  /// In en, this message translates to:
  /// **'Pin Area / Pincode on Map'**
  String get pinAreaPincodeOnMap;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @pleaseLoginToContinue.
  ///
  /// In en, this message translates to:
  /// **'Please login to continue'**
  String get pleaseLoginToContinue;

  /// No description provided for @cameraNotAccessible.
  ///
  /// In en, this message translates to:
  /// **'Camera device not accessible'**
  String get cameraNotAccessible;

  /// No description provided for @cameraPermissionDeniedBrowser.
  ///
  /// In en, this message translates to:
  /// **'Camera permission was denied. Please allow camera access in browser settings.'**
  String get cameraPermissionDeniedBrowser;

  /// No description provided for @couldNotConnectCamera.
  ///
  /// In en, this message translates to:
  /// **'Could not connect to camera: {error}'**
  String couldNotConnectCamera(String error);

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryAgain;

  /// No description provided for @orDivider.
  ///
  /// In en, this message translates to:
  /// **'OR'**
  String get orDivider;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @accountVerifiedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Account verified successfully! Please login.'**
  String get accountVerifiedSuccess;

  /// No description provided for @deploymentSystemVersion.
  ///
  /// In en, this message translates to:
  /// **'Deployment & System Version'**
  String get deploymentSystemVersion;

  /// No description provided for @checkForUpdates.
  ///
  /// In en, this message translates to:
  /// **'Check for Updates'**
  String get checkForUpdates;

  /// No description provided for @developerOptions.
  ///
  /// In en, this message translates to:
  /// **'Developer Options'**
  String get developerOptions;

  /// No description provided for @updateAvailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Update Available 🚀'**
  String get updateAvailableTitle;

  /// No description provided for @updateAvailableBody.
  ///
  /// In en, this message translates to:
  /// **'A new deployment version is ready. Update now for the latest features and fixes.'**
  String get updateAvailableBody;

  /// No description provided for @later.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get later;

  /// No description provided for @updateNow.
  ///
  /// In en, this message translates to:
  /// **'Update Now'**
  String get updateNow;

  /// No description provided for @runningLatestVersion.
  ///
  /// In en, this message translates to:
  /// **'You are running the latest version!'**
  String get runningLatestVersion;

  /// No description provided for @newDeploymentAvailable.
  ///
  /// In en, this message translates to:
  /// **'New Deployment Available'**
  String get newDeploymentAvailable;

  /// No description provided for @latestDeploymentActive.
  ///
  /// In en, this message translates to:
  /// **'Latest Deployment Active'**
  String get latestDeploymentActive;

  /// No description provided for @runningCommitLabel.
  ///
  /// In en, this message translates to:
  /// **'Running Commit: {commit}'**
  String runningCommitLabel(String commit);

  /// No description provided for @checkDeploymentUpdatesTooltip.
  ///
  /// In en, this message translates to:
  /// **'Check for deployment updates'**
  String get checkDeploymentUpdatesTooltip;

  /// No description provided for @olderCommitBuildNotice.
  ///
  /// In en, this message translates to:
  /// **'You are running an older commit build.'**
  String get olderCommitBuildNotice;

  /// No description provided for @commitComparisonLines.
  ///
  /// In en, this message translates to:
  /// **'Current Commit: {current}\nLatest Commit: {latest}'**
  String commitComparisonLines(String current, String latest);

  /// No description provided for @latestCommitActiveDesc.
  ///
  /// In en, this message translates to:
  /// **'Your app/website is running the latest deployed commit build.'**
  String get latestCommitActiveDesc;

  /// No description provided for @versionBuildLabel.
  ///
  /// In en, this message translates to:
  /// **'Version {version} ({build})'**
  String versionBuildLabel(String version, String build);

  /// No description provided for @commitHashLabel.
  ///
  /// In en, this message translates to:
  /// **'Commit: {commit}'**
  String commitHashLabel(String commit);

  /// No description provided for @latestServerCommitLabel.
  ///
  /// In en, this message translates to:
  /// **'Latest Server Commit: {commit}'**
  String latestServerCommitLabel(String commit);

  /// No description provided for @buildDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Build Date: {date}'**
  String buildDateLabel(String date);

  /// No description provided for @environmentLabel.
  ///
  /// In en, this message translates to:
  /// **'Environment: {env}'**
  String environmentLabel(String env);

  /// No description provided for @detectingGpsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Detecting GPS location & updating regional language... 🌐'**
  String get detectingGpsLanguage;

  /// No description provided for @exactDeliveryGpsCaptured.
  ///
  /// In en, this message translates to:
  /// **'Exact delivery GPS captured (±{accuracy}m) 📍'**
  String exactDeliveryGpsCaptured(int accuracy);

  /// No description provided for @gpsWeakTapPin.
  ///
  /// In en, this message translates to:
  /// **'GPS is weak/off. Tap the map pin icon to choose your exact delivery location.'**
  String get gpsWeakTapPin;

  /// No description provided for @backToExplore.
  ///
  /// In en, this message translates to:
  /// **'Back to Explore'**
  String get backToExplore;

  /// No description provided for @shopSubtotal.
  ///
  /// In en, this message translates to:
  /// **'Shop Subtotal:'**
  String get shopSubtotal;

  /// No description provided for @homeDeliveryChip.
  ///
  /// In en, this message translates to:
  /// **'Home Delivery 🚗💨'**
  String get homeDeliveryChip;

  /// No description provided for @selfPickupChip.
  ///
  /// In en, this message translates to:
  /// **'Self-Pickup 🏪'**
  String get selfPickupChip;

  /// No description provided for @itemsSubtotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Items Subtotal:'**
  String get itemsSubtotalLabel;

  /// No description provided for @deliveryChargeLabel.
  ///
  /// In en, this message translates to:
  /// **'Delivery Charge'**
  String get deliveryChargeLabel;

  /// No description provided for @addedByShopkeeper.
  ///
  /// In en, this message translates to:
  /// **'Added by shopkeeper'**
  String get addedByShopkeeper;

  /// No description provided for @deliveryChargeConfirmNotice.
  ///
  /// In en, this message translates to:
  /// **'Delivery charge will be added by shopkeeper. Please confirm before paying.'**
  String get deliveryChargeConfirmNotice;

  /// No description provided for @itemsTotal.
  ///
  /// In en, this message translates to:
  /// **'Items Total'**
  String get itemsTotal;

  /// No description provided for @pinDeliveryLocationOnMap.
  ///
  /// In en, this message translates to:
  /// **'Pin Delivery Location on Map'**
  String get pinDeliveryLocationOnMap;

  /// No description provided for @useCurrentGpsLocation.
  ///
  /// In en, this message translates to:
  /// **'Use Current GPS Location'**
  String get useCurrentGpsLocation;

  /// No description provided for @selfPickupSelectedNotice.
  ///
  /// In en, this message translates to:
  /// **'Self-Pickup selected: Visit the shop directly to collect your order. No delivery fee! 🏪'**
  String get selfPickupSelectedNotice;

  /// No description provided for @confirmAndPlaceOrderBtn.
  ///
  /// In en, this message translates to:
  /// **'Confirm & Place Order 🚗💨'**
  String get confirmAndPlaceOrderBtn;

  /// No description provided for @placePickupOrderBtn.
  ///
  /// In en, this message translates to:
  /// **'Place Pickup Order 🏪'**
  String get placePickupOrderBtn;

  /// No description provided for @gpsPrefixCoords.
  ///
  /// In en, this message translates to:
  /// **'GPS: {lat}, {lng}'**
  String gpsPrefixCoords(String lat, String lng);

  /// No description provided for @removeAttachment.
  ///
  /// In en, this message translates to:
  /// **'Remove Attachment'**
  String get removeAttachment;

  /// No description provided for @unblockedUser.
  ///
  /// In en, this message translates to:
  /// **'Unblocked {name}'**
  String unblockedUser(String name);

  /// No description provided for @blockedUser.
  ///
  /// In en, this message translates to:
  /// **'Blocked {name}'**
  String blockedUser(String name);

  /// No description provided for @blockUserQuestion.
  ///
  /// In en, this message translates to:
  /// **'Block {name}?'**
  String blockUserQuestion(String name);

  /// No description provided for @blockedContactsNotice.
  ///
  /// In en, this message translates to:
  /// **'Blocked contacts will no longer be able to call you or send you messages.'**
  String get blockedContactsNotice;

  /// No description provided for @clearChatConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to clear all messages in this conversation?'**
  String get clearChatConfirm;

  /// No description provided for @unblockUser.
  ///
  /// In en, this message translates to:
  /// **'Unblock {name}'**
  String unblockUser(String name);

  /// No description provided for @copiedPhoneClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied {phone} to clipboard'**
  String copiedPhoneClipboard(String phone);

  /// No description provided for @copyPhone.
  ///
  /// In en, this message translates to:
  /// **'Copy Phone'**
  String get copyPhone;

  /// No description provided for @muteNotificationsOn.
  ///
  /// In en, this message translates to:
  /// **'Mute Notifications (On)'**
  String muteNotificationsOn(String label);

  /// No description provided for @muteNotificationsEnabled.
  ///
  /// In en, this message translates to:
  /// **'Mute notifications enabled'**
  String muteNotificationsEnabled(String label);

  /// No description provided for @muteNotificationsDisabled.
  ///
  /// In en, this message translates to:
  /// **'Mute notifications disabled'**
  String muteNotificationsDisabled(String label);

  /// No description provided for @deleteChatConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this conversation? Messages will be removed from your chat list.'**
  String get deleteChatConfirm;

  /// No description provided for @analyticsBetaNotice.
  ///
  /// In en, this message translates to:
  /// **'Analytics is currently in Beta version 🚀'**
  String get analyticsBetaNotice;

  /// No description provided for @createReceipt.
  ///
  /// In en, this message translates to:
  /// **'Create Receipt'**
  String get createReceipt;

  /// No description provided for @feedSubtitleTagline.
  ///
  /// In en, this message translates to:
  /// **'Local Shopping & Reels Discovery'**
  String get feedSubtitleTagline;

  /// No description provided for @updateGpsLocationTooltip.
  ///
  /// In en, this message translates to:
  /// **'Update GPS Location'**
  String get updateGpsLocationTooltip;

  /// No description provided for @yourLocation.
  ///
  /// In en, this message translates to:
  /// **'Your Location'**
  String get yourLocation;

  /// No description provided for @nearbyWithArea.
  ///
  /// In en, this message translates to:
  /// **'Nearby ({area})'**
  String nearbyWithArea(String area);

  /// No description provided for @noShopsNearbyRadius.
  ///
  /// In en, this message translates to:
  /// **'No shops found within {radius}km of your location'**
  String noShopsNearbyRadius(int radius);

  /// No description provided for @expandSearchRadiusHint.
  ///
  /// In en, this message translates to:
  /// **'Try increasing the distance filter above to expand your search.'**
  String get expandSearchRadiusHint;

  /// No description provided for @checkBackLaterHint.
  ///
  /// In en, this message translates to:
  /// **'Check back later or explore another area.'**
  String get checkBackLaterHint;

  /// No description provided for @noItemsFound.
  ///
  /// In en, this message translates to:
  /// **'No items found'**
  String get noItemsFound;

  /// No description provided for @tryAdjustingSearchOrCategory.
  ///
  /// In en, this message translates to:
  /// **'Try adjusting your search or category'**
  String get tryAdjustingSearchOrCategory;

  /// No description provided for @verifyYourBusiness.
  ///
  /// In en, this message translates to:
  /// **'Verify Your Business'**
  String get verifyYourBusiness;

  /// No description provided for @loadingApplicationStatus.
  ///
  /// In en, this message translates to:
  /// **'Loading application status...'**
  String get loadingApplicationStatus;

  /// No description provided for @getVerifiedBadgeDesc.
  ///
  /// In en, this message translates to:
  /// **'Get verified badge, video proof & trust on Dhondoo To'**
  String get getVerifiedBadgeDesc;

  /// No description provided for @applicationSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Application Submitted'**
  String get applicationSubmitted;

  /// No description provided for @applicationSubmittedDesc.
  ///
  /// In en, this message translates to:
  /// **'Upload business registration or identity documents to proceed'**
  String get applicationSubmittedDesc;

  /// No description provided for @documentsUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Documents Under Review'**
  String get documentsUnderReview;

  /// No description provided for @documentsUnderReviewDesc.
  ///
  /// In en, this message translates to:
  /// **'Our team is reviewing your documents (1–2 hrs)'**
  String get documentsUnderReviewDesc;

  /// No description provided for @recordPremisesVideo.
  ///
  /// In en, this message translates to:
  /// **'Record Premises Video'**
  String get recordPremisesVideo;

  /// No description provided for @recordPremisesVideoDesc.
  ///
  /// In en, this message translates to:
  /// **'Documents approved! Record a 30s shop/workplace video for final approval'**
  String get recordPremisesVideoDesc;

  /// No description provided for @videoUnderFinalReview.
  ///
  /// In en, this message translates to:
  /// **'Video Under Final Review'**
  String get videoUnderFinalReview;

  /// No description provided for @videoUnderFinalReviewDesc.
  ///
  /// In en, this message translates to:
  /// **'Our team is checking your premises video'**
  String get videoUnderFinalReviewDesc;

  /// No description provided for @verifiedBusinessStatus.
  ///
  /// In en, this message translates to:
  /// **'Verified Business Status'**
  String get verifiedBusinessStatus;

  /// No description provided for @verifiedBusinessStatusDesc.
  ///
  /// In en, this message translates to:
  /// **'Official Dhondoo To verification badge & video proof active!'**
  String get verifiedBusinessStatusDesc;

  /// No description provided for @reuploadRequired.
  ///
  /// In en, this message translates to:
  /// **'Re-upload Required'**
  String get reuploadRequired;

  /// No description provided for @reuploadRequiredDesc.
  ///
  /// In en, this message translates to:
  /// **'Action required: Please re-upload the requested documents or video'**
  String get reuploadRequiredDesc;

  /// No description provided for @verificationRejected.
  ///
  /// In en, this message translates to:
  /// **'Verification Rejected'**
  String get verificationRejected;

  /// No description provided for @verificationRejectedDesc.
  ///
  /// In en, this message translates to:
  /// **'Review feedback & reapply for business verification'**
  String get verificationRejectedDesc;

  /// No description provided for @subscriptionExpired.
  ///
  /// In en, this message translates to:
  /// **'Subscription Expired'**
  String get subscriptionExpired;

  /// No description provided for @subscriptionExpiredDesc.
  ///
  /// In en, this message translates to:
  /// **'Renew your plan to reactivate your verification badge'**
  String get subscriptionExpiredDesc;

  /// No description provided for @resumePrefix.
  ///
  /// In en, this message translates to:
  /// **'Resume: '**
  String get resumePrefix;

  /// No description provided for @verificationLabel.
  ///
  /// In en, this message translates to:
  /// **'Verification'**
  String get verificationLabel;

  /// No description provided for @reuploadBadge.
  ///
  /// In en, this message translates to:
  /// **'Re-upload'**
  String get reuploadBadge;

  /// No description provided for @uploadDocsBadge.
  ///
  /// In en, this message translates to:
  /// **'Upload Docs'**
  String get uploadDocsBadge;

  /// No description provided for @recordVideoBadge.
  ///
  /// In en, this message translates to:
  /// **'Record Video'**
  String get recordVideoBadge;

  /// No description provided for @inReviewBadge.
  ///
  /// In en, this message translates to:
  /// **'In Review'**
  String get inReviewBadge;

  /// No description provided for @viewStatusBadge.
  ///
  /// In en, this message translates to:
  /// **'View Status'**
  String get viewStatusBadge;

  /// No description provided for @verifyNowBadge.
  ///
  /// In en, this message translates to:
  /// **'Verify Now'**
  String get verifyNowBadge;

  /// No description provided for @businessStatusUpdated.
  ///
  /// In en, this message translates to:
  /// **'Business status updated to {status}'**
  String businessStatusUpdated(String status);

  /// No description provided for @failedToUpdateStatus.
  ///
  /// In en, this message translates to:
  /// **'Failed to update status: {error}'**
  String failedToUpdateStatus(String error);

  /// No description provided for @errorWithColon.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String errorWithColon(String error);

  /// No description provided for @editBusinessInfo.
  ///
  /// In en, this message translates to:
  /// **'Edit Business Info'**
  String get editBusinessInfo;

  /// No description provided for @switchOrAddBusiness.
  ///
  /// In en, this message translates to:
  /// **'Switch or Add Business'**
  String get switchOrAddBusiness;

  /// No description provided for @noBusinessRegistered.
  ///
  /// In en, this message translates to:
  /// **'No Business Registered'**
  String get noBusinessRegistered;

  /// No description provided for @createShopPrompt.
  ///
  /// In en, this message translates to:
  /// **'Create a shop or service profile to start selling on Dhondoo To'**
  String get createShopPrompt;

  /// No description provided for @createBusinessNow.
  ///
  /// In en, this message translates to:
  /// **'Create Business Now'**
  String get createBusinessNow;

  /// No description provided for @shopOperatingStatus.
  ///
  /// In en, this message translates to:
  /// **'Shop Operating Status'**
  String get shopOperatingStatus;

  /// No description provided for @autoBasedOnTimings.
  ///
  /// In en, this message translates to:
  /// **'Auto (Based on timings)'**
  String get autoBasedOnTimings;

  /// No description provided for @openManuallyOpened.
  ///
  /// In en, this message translates to:
  /// **'Open (Manually opened)'**
  String get openManuallyOpened;

  /// No description provided for @closedManuallyClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed (Manually closed)'**
  String get closedManuallyClosed;

  /// No description provided for @manualOverrideLabel.
  ///
  /// In en, this message translates to:
  /// **'Manual Override'**
  String get manualOverrideLabel;

  /// No description provided for @openLabel.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get openLabel;

  /// No description provided for @closedLabel.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get closedLabel;

  /// No description provided for @autoScheduleLabel.
  ///
  /// In en, this message translates to:
  /// **'Auto Schedule'**
  String get autoScheduleLabel;

  /// No description provided for @acceptingOrdersStatus.
  ///
  /// In en, this message translates to:
  /// **'Accepting Orders ({status})'**
  String acceptingOrdersStatus(String status);

  /// No description provided for @autoTimingsValue.
  ///
  /// In en, this message translates to:
  /// **'Auto ({open} - {close})'**
  String autoTimingsValue(String open, String close);

  /// No description provided for @noPaymentQrNoteAdded.
  ///
  /// In en, this message translates to:
  /// **'No payment QR or note added'**
  String get noPaymentQrNoteAdded;

  /// No description provided for @socialMediaLinks.
  ///
  /// In en, this message translates to:
  /// **'Social Media Links'**
  String get socialMediaLinks;

  /// No description provided for @socialLinksCount.
  ///
  /// In en, this message translates to:
  /// **'{count} links added'**
  String socialLinksCount(int count);

  /// No description provided for @noSocialLinksAdded.
  ///
  /// In en, this message translates to:
  /// **'No social links added'**
  String get noSocialLinksAdded;

  /// No description provided for @createBillingReceipt.
  ///
  /// In en, this message translates to:
  /// **'Create Billing & Receipt'**
  String get createBillingReceipt;

  /// No description provided for @createReceiptSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Generate official bills, calculate totals & track orders'**
  String get createReceiptSubtitle;

  /// No description provided for @viewDashboardAndOrders.
  ///
  /// In en, this message translates to:
  /// **'View Dashboard & Orders'**
  String get viewDashboardAndOrders;

  /// No description provided for @manageProductsAndServices.
  ///
  /// In en, this message translates to:
  /// **'Manage products, services & orders'**
  String get manageProductsAndServices;

  /// No description provided for @businessInfoSaved.
  ///
  /// In en, this message translates to:
  /// **'Business Info'**
  String get businessInfoSaved;

  /// No description provided for @businessNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Business Name'**
  String get businessNameLabel;

  /// No description provided for @typeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get typeLabel;

  /// No description provided for @slugLabel.
  ///
  /// In en, this message translates to:
  /// **'Slug'**
  String get slugLabel;

  /// No description provided for @statusLabel.
  ///
  /// In en, this message translates to:
  /// **'Status:'**
  String get statusLabel;

  /// No description provided for @changeProfileLogo.
  ///
  /// In en, this message translates to:
  /// **'Change Profile Logo'**
  String get changeProfileLogo;

  /// No description provided for @changeShopBanner.
  ///
  /// In en, this message translates to:
  /// **'Change Shop Banner (16:9)'**
  String get changeShopBanner;

  /// No description provided for @deleteBusiness.
  ///
  /// In en, this message translates to:
  /// **'Delete Business'**
  String get deleteBusiness;

  /// No description provided for @areYouSure.
  ///
  /// In en, this message translates to:
  /// **'Are you sure?'**
  String get areYouSure;

  /// No description provided for @deleteBusinessWarning.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete \"{name}\" and all associated products, services, and reels. This cannot be undone.'**
  String deleteBusinessWarning(String name);

  /// No description provided for @businessDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Business deleted successfully'**
  String get businessDeletedSuccess;

  /// No description provided for @failedToDelete.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete: {error}'**
  String failedToDelete(String error);

  /// No description provided for @primaryUpiRequiredForLink.
  ///
  /// In en, this message translates to:
  /// **'Please enter your Primary UPI ID first to generate a link QR code.'**
  String get primaryUpiRequiredForLink;

  /// No description provided for @qrGeneratedFromUpi.
  ///
  /// In en, this message translates to:
  /// **'QR Code generated from your UPI ID! Tap Save to upload.'**
  String get qrGeneratedFromUpi;

  /// No description provided for @failedToGenerateQr.
  ///
  /// In en, this message translates to:
  /// **'Failed to generate QR: {error}'**
  String failedToGenerateQr(String error);

  /// No description provided for @qr1Uploaded.
  ///
  /// In en, this message translates to:
  /// **'QR 1 uploaded successfully!'**
  String get qr1Uploaded;

  /// No description provided for @qr2Uploaded.
  ///
  /// In en, this message translates to:
  /// **'QR 2 uploaded successfully!'**
  String get qr2Uploaded;

  /// No description provided for @failedToUploadQr.
  ///
  /// In en, this message translates to:
  /// **'Failed to upload QR: {error}'**
  String failedToUploadQr(String error);

  /// No description provided for @paymentDetailsSaved.
  ///
  /// In en, this message translates to:
  /// **'Payment details saved successfully! 💰'**
  String get paymentDetailsSaved;

  /// No description provided for @failedToSavePayment.
  ///
  /// In en, this message translates to:
  /// **'Failed to save payment details: {error}'**
  String failedToSavePayment(String error);

  /// No description provided for @primaryQrLabel.
  ///
  /// In en, this message translates to:
  /// **'Primary QR Code'**
  String get primaryQrLabel;

  /// No description provided for @primaryQrTitle.
  ///
  /// In en, this message translates to:
  /// **'Adjust Primary Payment QR'**
  String get primaryQrTitle;

  /// No description provided for @secondaryQrTitle.
  ///
  /// In en, this message translates to:
  /// **'Adjust Secondary Payment QR'**
  String get secondaryQrTitle;

  /// No description provided for @upiIdInvalidAt.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid UPI ID containing \"@\" (e.g. name@okaxis)'**
  String get upiIdInvalidAt;

  /// No description provided for @paymentSetupHeaderDesc.
  ///
  /// In en, this message translates to:
  /// **'Customers will see your uploaded QR codes & UPI IDs when paying for orders.'**
  String get paymentSetupHeaderDesc;

  /// No description provided for @primaryUpiRequiredHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. myshop@okicici or 9876543210@ybl'**
  String get primaryUpiRequiredHint;

  /// No description provided for @secondaryUpiOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Secondary UPI ID (Optional)'**
  String get secondaryUpiOptionalLabel;

  /// No description provided for @secondaryUpiHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. backup@paytm'**
  String get secondaryUpiHint;

  /// No description provided for @qrCodesSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment QR Codes (Up to 2)'**
  String get qrCodesSectionTitle;

  /// No description provided for @qr1Label.
  ///
  /// In en, this message translates to:
  /// **'QR Code 1 (Primary)'**
  String get qr1Label;

  /// No description provided for @qr2Label.
  ///
  /// In en, this message translates to:
  /// **'QR Code 2 (Backup / Optional)'**
  String get qr2Label;

  /// No description provided for @generateFromUpiBtn.
  ///
  /// In en, this message translates to:
  /// **'Generate from UPI'**
  String get generateFromUpiBtn;

  /// No description provided for @uploadQrBtn.
  ///
  /// In en, this message translates to:
  /// **'Upload QR'**
  String get uploadQrBtn;

  /// No description provided for @paymentInstructionsHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Send screenshot on chat after payment, or call for cash on delivery.'**
  String get paymentInstructionsHint;

  /// No description provided for @socialLinksUpdated.
  ///
  /// In en, this message translates to:
  /// **'Social links updated!'**
  String get socialLinksUpdated;

  /// No description provided for @failedToSaveSocialLinks.
  ///
  /// In en, this message translates to:
  /// **'Failed to save social links: {error}'**
  String failedToSaveSocialLinks(String error);

  /// No description provided for @manageSocialLinks.
  ///
  /// In en, this message translates to:
  /// **'Manage Social Links'**
  String get manageSocialLinks;

  /// No description provided for @socialLinksHeaderDesc.
  ///
  /// In en, this message translates to:
  /// **'Add your social profiles to display direct links at the bottom of your shop page.'**
  String get socialLinksHeaderDesc;

  /// No description provided for @instagramProfileUrl.
  ///
  /// In en, this message translates to:
  /// **'Instagram Profile URL'**
  String get instagramProfileUrl;

  /// No description provided for @facebookPageUrl.
  ///
  /// In en, this message translates to:
  /// **'Facebook Page URL'**
  String get facebookPageUrl;

  /// No description provided for @youtubeChannelUrl.
  ///
  /// In en, this message translates to:
  /// **'YouTube Channel URL'**
  String get youtubeChannelUrl;

  /// No description provided for @whatsappNumberOrLink.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp Number / Link'**
  String get whatsappNumberOrLink;

  /// No description provided for @whatsappHint.
  ///
  /// In en, this message translates to:
  /// **'10-digit number or https://wa.me/...'**
  String get whatsappHint;

  /// No description provided for @snapchatProfileUrl.
  ///
  /// In en, this message translates to:
  /// **'Snapchat Profile URL'**
  String get snapchatProfileUrl;

  /// No description provided for @linkedinProfileUrl.
  ///
  /// In en, this message translates to:
  /// **'LinkedIn Profile URL'**
  String get linkedinProfileUrl;

  /// No description provided for @emailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailAddress;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'contact@yourshop.com'**
  String get emailHint;

  /// No description provided for @saveSocialLinksBtn.
  ///
  /// In en, this message translates to:
  /// **'Save Social Links'**
  String get saveSocialLinksBtn;

  /// No description provided for @savingDots.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get savingDots;

  /// No description provided for @qrCodeDownloaded.
  ///
  /// In en, this message translates to:
  /// **'QR Code downloaded!'**
  String get qrCodeDownloaded;

  /// No description provided for @failedToSaveQr.
  ///
  /// In en, this message translates to:
  /// **'Failed to save QR: {error}'**
  String failedToSaveQr(String error);

  /// No description provided for @shareShopQrText.
  ///
  /// In en, this message translates to:
  /// **'Scan to check out {name} on Dhondoo To!\n{url}'**
  String shareShopQrText(String name, String url);

  /// No description provided for @copiedProfileUrl.
  ///
  /// In en, this message translates to:
  /// **'Copied {url}'**
  String copiedProfileUrl(String url);

  /// No description provided for @verifiedMerchant.
  ///
  /// In en, this message translates to:
  /// **'Verified Merchant'**
  String get verifiedMerchant;

  /// No description provided for @scanQrToOpenShop.
  ///
  /// In en, this message translates to:
  /// **'Scan QR to open shop directly'**
  String get scanQrToOpenShop;

  /// No description provided for @shareLink.
  ///
  /// In en, this message translates to:
  /// **'Share Link'**
  String get shareLink;

  /// No description provided for @saveQr.
  ///
  /// In en, this message translates to:
  /// **'Save QR'**
  String get saveQr;

  /// No description provided for @openShopUrl.
  ///
  /// In en, this message translates to:
  /// **'Open Shop URL'**
  String get openShopUrl;

  /// No description provided for @selectYourRole.
  ///
  /// In en, this message translates to:
  /// **'Select Your Role'**
  String get selectYourRole;

  /// No description provided for @roleCustomerTitle.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get roleCustomerTitle;

  /// No description provided for @roleCustomerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Explore nearby shops and buy products'**
  String get roleCustomerSubtitle;

  /// No description provided for @roleShopkeeperTitle.
  ///
  /// In en, this message translates to:
  /// **'Shopkeeper / Business'**
  String get roleShopkeeperTitle;

  /// No description provided for @roleShopkeeperSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create and manage your digital shop'**
  String get roleShopkeeperSubtitle;

  /// No description provided for @businessTypeRetail.
  ///
  /// In en, this message translates to:
  /// **'Retail Store'**
  String get businessTypeRetail;

  /// No description provided for @businessTypeGrocery.
  ///
  /// In en, this message translates to:
  /// **'Grocery / Kirana'**
  String get businessTypeGrocery;

  /// No description provided for @businessTypeRestaurant.
  ///
  /// In en, this message translates to:
  /// **'Restaurant / Cafe'**
  String get businessTypeRestaurant;

  /// No description provided for @businessTypePharmacy.
  ///
  /// In en, this message translates to:
  /// **'Pharmacy / Medical'**
  String get businessTypePharmacy;

  /// No description provided for @businessTypeService.
  ///
  /// In en, this message translates to:
  /// **'Service Provider'**
  String get businessTypeService;

  /// No description provided for @businessTypeB2b.
  ///
  /// In en, this message translates to:
  /// **'B2B Supplier / Wholesale'**
  String get businessTypeB2b;

  /// No description provided for @businessTypeOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get businessTypeOther;

  /// No description provided for @failedToPickBanner.
  ///
  /// In en, this message translates to:
  /// **'Failed to pick banner: {error}'**
  String failedToPickBanner(String error);

  /// No description provided for @gpsAcquiredHighAccuracy.
  ///
  /// In en, this message translates to:
  /// **'Live GPS acquired (accuracy: ±{accuracy}m)'**
  String gpsAcquiredHighAccuracy(int accuracy);

  /// No description provided for @gpsWeakIndoorNotice.
  ///
  /// In en, this message translates to:
  /// **'GPS is weak/indoor. Tap \"Pinpoint Shop on Map\" to select the exact spot on the satellite map.'**
  String get gpsWeakIndoorNotice;

  /// No description provided for @failedToGetGps.
  ///
  /// In en, this message translates to:
  /// **'Failed to get GPS location: {error}'**
  String failedToGetGps(String error);

  /// No description provided for @failedToUploadBanner.
  ///
  /// In en, this message translates to:
  /// **'Failed to upload banner: {error}'**
  String failedToUploadBanner(String error);

  /// No description provided for @uploadShopBannerRequired.
  ///
  /// In en, this message translates to:
  /// **'Please upload a Shop Banner (16:9 landscape)'**
  String get uploadShopBannerRequired;

  /// No description provided for @selectLocationRequired.
  ///
  /// In en, this message translates to:
  /// **'Please pinpoint your shop location on the map or use Live GPS'**
  String get selectLocationRequired;

  /// No description provided for @shopUpdateRequestSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Shop update request submitted for admin review!'**
  String get shopUpdateRequestSubmitted;

  /// No description provided for @failedToSaveShop.
  ///
  /// In en, this message translates to:
  /// **'Failed to save shop: {error}'**
  String failedToSaveShop(String error);

  /// No description provided for @locationAddressMismatch.
  ///
  /// In en, this message translates to:
  /// **'Location & Address Mismatch'**
  String get locationAddressMismatch;

  /// No description provided for @locationMismatchDesc.
  ///
  /// In en, this message translates to:
  /// **'The address you typed does not match your chosen map pin / GPS coordinates.'**
  String get locationMismatchDesc;

  /// No description provided for @editAddress.
  ///
  /// In en, this message translates to:
  /// **'Edit Address'**
  String get editAddress;

  /// No description provided for @movePinToAddress.
  ///
  /// In en, this message translates to:
  /// **'Move Pin to Address'**
  String get movePinToAddress;

  /// No description provided for @autoFillFromGps.
  ///
  /// In en, this message translates to:
  /// **'Auto-Fill from GPS'**
  String get autoFillFromGps;

  /// No description provided for @noticeTitle.
  ///
  /// In en, this message translates to:
  /// **'Notice'**
  String get noticeTitle;

  /// No description provided for @reviewBtn.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get reviewBtn;

  /// No description provided for @proceedBtn.
  ///
  /// In en, this message translates to:
  /// **'Proceed'**
  String get proceedBtn;

  /// No description provided for @mismatchState.
  ///
  /// In en, this message translates to:
  /// **'State mismatch: Map pin is in {expected}, not {entered}.'**
  String mismatchState(String expected, String entered);

  /// No description provided for @mismatchPincode.
  ///
  /// In en, this message translates to:
  /// **'Pincode mismatch: Pin location is PIN {expected}, not {entered}.'**
  String mismatchPincode(String expected, String entered);

  /// No description provided for @mismatchManualPinDrift.
  ///
  /// In en, this message translates to:
  /// **'Pin location ({expected}) doesn\'t match your typed address ({entered}). Tap \"Move Pin to Address\" or adjust the pin on the map.'**
  String mismatchManualPinDrift(String expected, String entered);

  /// No description provided for @mismatchDistanceCritical.
  ///
  /// In en, this message translates to:
  /// **'Address is {distance} km away from your current GPS location.'**
  String mismatchDistanceCritical(String distance);

  /// No description provided for @mismatchDistanceMinor.
  ///
  /// In en, this message translates to:
  /// **'Typed address is ~{distance} km from GPS pin. Proceeding with manual pin.'**
  String mismatchDistanceMinor(String distance);

  /// No description provided for @mismatchDistrict.
  ///
  /// In en, this message translates to:
  /// **'District mismatch: Pin is in {expected} district, not {entered}.'**
  String mismatchDistrict(String expected, String entered);

  /// No description provided for @uploadStorefrontBanner.
  ///
  /// In en, this message translates to:
  /// **'Upload Storefront Banner *'**
  String get uploadStorefrontBanner;

  /// No description provided for @required16by9.
  ///
  /// In en, this message translates to:
  /// **'Required (16:9 landscape)'**
  String get required16by9;

  /// No description provided for @shopBanner16by9.
  ///
  /// In en, this message translates to:
  /// **'Shop Banner (16:9) *'**
  String get shopBanner16by9;

  /// No description provided for @shopNameMin3.
  ///
  /// In en, this message translates to:
  /// **'Shop name must be at least 3 characters'**
  String get shopNameMin3;

  /// No description provided for @valid10DigitMobile.
  ///
  /// In en, this message translates to:
  /// **'Enter valid 10-digit mobile number'**
  String get valid10DigitMobile;

  /// No description provided for @businessTypeRequired.
  ///
  /// In en, this message translates to:
  /// **'Business Type *'**
  String get businessTypeRequired;

  /// No description provided for @shopLocationAndAddress.
  ///
  /// In en, this message translates to:
  /// **'Shop Location & Address'**
  String get shopLocationAndAddress;

  /// No description provided for @autoDetectingAddress.
  ///
  /// In en, this message translates to:
  /// **'Auto-detecting address...'**
  String get autoDetectingAddress;

  /// No description provided for @pincode6DigitsRequired.
  ///
  /// In en, this message translates to:
  /// **'6-digit pincode is required'**
  String get pincode6DigitsRequired;

  /// No description provided for @hideProductsWhenClosed.
  ///
  /// In en, this message translates to:
  /// **'Hide Products When Closed'**
  String get hideProductsWhenClosed;

  /// No description provided for @hideProductsWhenClosedSub.
  ///
  /// In en, this message translates to:
  /// **'Hide catalog from public discovery when store status is CLOSED'**
  String get hideProductsWhenClosedSub;

  /// No description provided for @exactMapPin.
  ///
  /// In en, this message translates to:
  /// **'Exact Map Pin'**
  String get exactMapPin;

  /// No description provided for @gpsReady.
  ///
  /// In en, this message translates to:
  /// **'GPS Ready'**
  String get gpsReady;

  /// No description provided for @refreshLiveGps.
  ///
  /// In en, this message translates to:
  /// **'Refresh Live GPS'**
  String get refreshLiveGps;

  /// No description provided for @indoorGpsWarning.
  ///
  /// In en, this message translates to:
  /// **'Indoor GPS may drift slightly. Verify the exact mark on your shop on the satellite map below.'**
  String get indoorGpsWarning;

  /// No description provided for @pinpointShopOnMap.
  ///
  /// In en, this message translates to:
  /// **'Pinpoint Shop on Map (Satellite)'**
  String get pinpointShopOnMap;

  /// No description provided for @adjustExactPinOnMap.
  ///
  /// In en, this message translates to:
  /// **'Adjust Exact Pin on Map (Satellite)'**
  String get adjustExactPinOnMap;

  /// No description provided for @verifyingLocation.
  ///
  /// In en, this message translates to:
  /// **'Verifying Location...'**
  String get verifyingLocation;

  /// No description provided for @savingShop.
  ///
  /// In en, this message translates to:
  /// **'Saving Shop...'**
  String get savingShop;

  /// No description provided for @editModeReviewNotice.
  ///
  /// In en, this message translates to:
  /// **'Updating details sends a review request to admin.'**
  String get editModeReviewNotice;

  /// No description provided for @uploadAtLeastOneProductImage.
  ///
  /// In en, this message translates to:
  /// **'Please upload at least one product image'**
  String get uploadAtLeastOneProductImage;

  /// No description provided for @businessIdMissingCreateFirst.
  ///
  /// In en, this message translates to:
  /// **'Business ID missing. Please create a business first.'**
  String get businessIdMissingCreateFirst;

  /// No description provided for @productUpdatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Product updated successfully'**
  String get productUpdatedSuccess;

  /// No description provided for @productAddedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Product added successfully'**
  String get productAddedSuccess;

  /// No description provided for @photos1To4Required.
  ///
  /// In en, this message translates to:
  /// **'Photos (1–4) *'**
  String get photos1To4Required;

  /// No description provided for @addPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add Photo'**
  String get addPhoto;

  /// No description provided for @productNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Product Name *'**
  String get productNameRequired;

  /// No description provided for @productNameMin2.
  ///
  /// In en, this message translates to:
  /// **'Product name must be at least 2 characters'**
  String get productNameMin2;

  /// No description provided for @priceRupeesRequired.
  ///
  /// In en, this message translates to:
  /// **'Price (₹) *'**
  String get priceRupeesRequired;

  /// No description provided for @validPriceRequired.
  ///
  /// In en, this message translates to:
  /// **'Valid price is required'**
  String get validPriceRequired;

  /// No description provided for @validQuantityRequired.
  ///
  /// In en, this message translates to:
  /// **'Valid quantity is required'**
  String get validQuantityRequired;

  /// No description provided for @categoryRequiredStar.
  ///
  /// In en, this message translates to:
  /// **'Category *'**
  String get categoryRequiredStar;

  /// No description provided for @categoryRequired.
  ///
  /// In en, this message translates to:
  /// **'Category is required'**
  String get categoryRequired;

  /// No description provided for @visibilityRequired.
  ///
  /// In en, this message translates to:
  /// **'Visibility *'**
  String get visibilityRequired;

  /// No description provided for @qualityRequired.
  ///
  /// In en, this message translates to:
  /// **'Quality *'**
  String get qualityRequired;

  /// No description provided for @orderTypeRequired.
  ///
  /// In en, this message translates to:
  /// **'Order Type *'**
  String get orderTypeRequired;

  /// No description provided for @badgeRequired.
  ///
  /// In en, this message translates to:
  /// **'Badge *'**
  String get badgeRequired;

  /// No description provided for @descriptionRequiredStar.
  ///
  /// In en, this message translates to:
  /// **'Description *'**
  String get descriptionRequiredStar;

  /// No description provided for @descriptionRequired.
  ///
  /// In en, this message translates to:
  /// **'Description is required'**
  String get descriptionRequired;

  /// No description provided for @updateProductBtn.
  ///
  /// In en, this message translates to:
  /// **'Update Product'**
  String get updateProductBtn;

  /// No description provided for @uploadServiceThumbnailRequired.
  ///
  /// In en, this message translates to:
  /// **'Please upload a service thumbnail photo'**
  String get uploadServiceThumbnailRequired;

  /// No description provided for @serviceUpdatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Service updated successfully'**
  String get serviceUpdatedSuccess;

  /// No description provided for @serviceAddedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Service added successfully'**
  String get serviceAddedSuccess;

  /// No description provided for @serviceThumbnailPhotoRequired.
  ///
  /// In en, this message translates to:
  /// **'Service Thumbnail (Photo) *'**
  String get serviceThumbnailPhotoRequired;

  /// No description provided for @uploadServicePhoto.
  ///
  /// In en, this message translates to:
  /// **'Upload Service Photo'**
  String get uploadServicePhoto;

  /// No description provided for @servicePromoVideoOptional.
  ///
  /// In en, this message translates to:
  /// **'Service Promo Video (Optional)'**
  String get servicePromoVideoOptional;

  /// No description provided for @videoUploaded.
  ///
  /// In en, this message translates to:
  /// **'Video uploaded'**
  String get videoUploaded;

  /// No description provided for @addShortVideo.
  ///
  /// In en, this message translates to:
  /// **'Add Short Video'**
  String get addShortVideo;

  /// No description provided for @serviceNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Service Name *'**
  String get serviceNameRequired;

  /// No description provided for @serviceNameMin2.
  ///
  /// In en, this message translates to:
  /// **'Service name must be at least 2 characters'**
  String get serviceNameMin2;

  /// No description provided for @startingPriceRupeesRequired.
  ///
  /// In en, this message translates to:
  /// **'Starting Price (₹) *'**
  String get startingPriceRupeesRequired;

  /// No description provided for @durationExampleRequired.
  ///
  /// In en, this message translates to:
  /// **'Duration * (e.g. 1 hour)'**
  String get durationExampleRequired;

  /// No description provided for @durationRequired.
  ///
  /// In en, this message translates to:
  /// **'Duration is required'**
  String get durationRequired;

  /// No description provided for @suggestionRequired.
  ///
  /// In en, this message translates to:
  /// **'Suggestion *'**
  String get suggestionRequired;

  /// No description provided for @serviceDescriptionRequired.
  ///
  /// In en, this message translates to:
  /// **'Service Description *'**
  String get serviceDescriptionRequired;

  /// No description provided for @updateServiceBtn.
  ///
  /// In en, this message translates to:
  /// **'Update Service'**
  String get updateServiceBtn;

  /// No description provided for @uploadReelVideoRequired.
  ///
  /// In en, this message translates to:
  /// **'Please upload a video for the reel'**
  String get uploadReelVideoRequired;

  /// No description provided for @uploadReelCoverRequired.
  ///
  /// In en, this message translates to:
  /// **'Please upload a cover thumbnail (9:16) for the reel'**
  String get uploadReelCoverRequired;

  /// No description provided for @businessIdMissing.
  ///
  /// In en, this message translates to:
  /// **'Business ID is missing. Please create or select a shop first.'**
  String get businessIdMissing;

  /// No description provided for @gpsWeakIndoors.
  ///
  /// In en, this message translates to:
  /// **'Could not lock sharp GPS indoors. Tap \"Pin on Map\" & switch to Satellite view to pinpoint.'**
  String get gpsWeakIndoors;

  /// No description provided for @addressAutoDetectedGps.
  ///
  /// In en, this message translates to:
  /// **'Address auto-detected from physical GPS location.'**
  String get addressAutoDetectedGps;

  /// No description provided for @tapGpsButtonToDetect.
  ///
  /// In en, this message translates to:
  /// **'Please tap the GPS button to detect your physical shop coordinates.'**
  String get tapGpsButtonToDetect;

  /// No description provided for @businessVerificationBetaNotice.
  ///
  /// In en, this message translates to:
  /// **'Business Verification is currently in Beta version 🔒🚀'**
  String get businessVerificationBetaNotice;

  /// No description provided for @subscriptionPlansBetaNotice.
  ///
  /// In en, this message translates to:
  /// **'Subscription plans are currently in Beta version 🔒🚀'**
  String get subscriptionPlansBetaNotice;

  /// No description provided for @storeOpenClosed.
  ///
  /// In en, this message translates to:
  /// **'Store Open / Closed'**
  String get storeOpenClosed;

  /// No description provided for @autoModeDesc.
  ///
  /// In en, this message translates to:
  /// **'Automate opening and closing based on store schedule'**
  String get autoModeDesc;

  /// No description provided for @openingTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Opening: {time}'**
  String openingTimeLabel(String time);

  /// No description provided for @closingTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Closing: {time}'**
  String closingTimeLabel(String time);

  /// No description provided for @requestChange.
  ///
  /// In en, this message translates to:
  /// **'Request Change'**
  String get requestChange;

  /// No description provided for @regionState.
  ///
  /// In en, this message translates to:
  /// **'Region / State'**
  String get regionState;

  /// No description provided for @retryConnection.
  ///
  /// In en, this message translates to:
  /// **'Retry Connection'**
  String get retryConnection;

  /// No description provided for @verifiedOnPlatform.
  ///
  /// In en, this message translates to:
  /// **'Verified on Dhondoo To Platform'**
  String get verifiedOnPlatform;

  /// No description provided for @idLabelPrefix.
  ///
  /// In en, this message translates to:
  /// **'ID: {id}'**
  String idLabelPrefix(String id);

  /// No description provided for @croppedQrUploadedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Cropped QR code uploaded successfully! ✅'**
  String get croppedQrUploadedSuccess;

  /// No description provided for @paymentDetailsUpdatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Payment details updated successfully! ✅'**
  String get paymentDetailsUpdatedSuccess;

  /// No description provided for @maxSocialLinksAllowed.
  ///
  /// In en, this message translates to:
  /// **'Maximum 5 social media links allowed.'**
  String get maxSocialLinksAllowed;

  /// No description provided for @socialLinksSavedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Social media links saved successfully! ✅'**
  String get socialLinksSavedSuccess;

  /// No description provided for @errorSharingQr.
  ///
  /// In en, this message translates to:
  /// **'Error sharing QR code: {error}'**
  String errorSharingQr(String error);

  /// No description provided for @errorSavingQr.
  ///
  /// In en, this message translates to:
  /// **'Error saving QR code: {error}'**
  String errorSavingQr(String error);

  /// No description provided for @courierBookingInProgress.
  ///
  /// In en, this message translates to:
  /// **'Courier booking in progress. Tracking link will appear shortly 🚗💨'**
  String get courierBookingInProgress;

  /// No description provided for @pleaseEnterCustomerName.
  ///
  /// In en, this message translates to:
  /// **'Please enter Customer Name'**
  String get pleaseEnterCustomerName;

  /// No description provided for @pleaseEnterCustomerPhone.
  ///
  /// In en, this message translates to:
  /// **'Please enter Customer Phone Number'**
  String get pleaseEnterCustomerPhone;

  /// No description provided for @pleaseAddAtLeastOneItem.
  ///
  /// In en, this message translates to:
  /// **'Please add at least one item'**
  String get pleaseAddAtLeastOneItem;

  /// No description provided for @noDeliveryAddressOrGps.
  ///
  /// In en, this message translates to:
  /// **'No delivery address or GPS coordinates available for this order.'**
  String get noDeliveryAddressOrGps;

  /// No description provided for @deliveryLocationCopied.
  ///
  /// In en, this message translates to:
  /// **'Customer delivery location copied to clipboard! 📋'**
  String get deliveryLocationCopied;

  /// No description provided for @orderMarkedDispatched.
  ///
  /// In en, this message translates to:
  /// **'Order marked Dispatched & tracking details updated! 🛵'**
  String get orderMarkedDispatched;

  /// No description provided for @failedToUpdateDispatchStatus.
  ///
  /// In en, this message translates to:
  /// **'Failed to update dispatch status: {error}'**
  String failedToUpdateDispatchStatus(String error);

  /// No description provided for @callAgentBtn.
  ///
  /// In en, this message translates to:
  /// **'Call Agent'**
  String get callAgentBtn;

  /// No description provided for @openExternalTrackingBtn.
  ///
  /// In en, this message translates to:
  /// **'Open External Delivery Partner Tracking Website 🌐'**
  String get openExternalTrackingBtn;

  /// No description provided for @couldNotOpenPaymentAppError.
  ///
  /// In en, this message translates to:
  /// **'Could not open payment app: {error}. You can copy the UPI ID below.'**
  String couldNotOpenPaymentAppError(String error);

  /// No description provided for @labelCopiedUpiHint.
  ///
  /// In en, this message translates to:
  /// **'{label} copied! You can paste in your UPI app.'**
  String labelCopiedUpiHint(String label);

  /// No description provided for @paymentQrDownloadedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Payment QR code downloaded successfully! 📥'**
  String get paymentQrDownloadedSuccess;

  /// No description provided for @paymentQrSavedPath.
  ///
  /// In en, this message translates to:
  /// **'Payment QR code saved to {path} 📥'**
  String paymentQrSavedPath(String path);

  /// No description provided for @pleaseFillNameAndPhone.
  ///
  /// In en, this message translates to:
  /// **'Please fill in Name and Phone Number.'**
  String get pleaseFillNameAndPhone;

  /// No description provided for @appointmentRequested.
  ///
  /// In en, this message translates to:
  /// **'Appointment Requested!'**
  String get appointmentRequested;

  /// No description provided for @submissionFailed.
  ///
  /// In en, this message translates to:
  /// **'Submission failed: {error}'**
  String submissionFailed(String error);

  /// No description provided for @selectFileAndUpload.
  ///
  /// In en, this message translates to:
  /// **'Select File & Upload'**
  String get selectFileAndUpload;

  /// No description provided for @uploadDocumentBtn.
  ///
  /// In en, this message translates to:
  /// **'Upload Document'**
  String get uploadDocumentBtn;

  /// No description provided for @reelUpdatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Reel updated successfully'**
  String get reelUpdatedSuccess;

  /// No description provided for @reelPublishedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Reel published successfully'**
  String get reelPublishedSuccess;

  /// No description provided for @failedToSaveReel.
  ///
  /// In en, this message translates to:
  /// **'Failed to save reel: {error}'**
  String failedToSaveReel(String error);

  /// No description provided for @reelVideoRequired.
  ///
  /// In en, this message translates to:
  /// **'Reel Video *'**
  String get reelVideoRequired;

  /// No description provided for @videoReady.
  ///
  /// In en, this message translates to:
  /// **'Video ready'**
  String get videoReady;

  /// No description provided for @uploadVideoRequired.
  ///
  /// In en, this message translates to:
  /// **'Upload Video *'**
  String get uploadVideoRequired;

  /// No description provided for @cover9by16Required.
  ///
  /// In en, this message translates to:
  /// **'Cover (9:16) *'**
  String get cover9by16Required;

  /// No description provided for @uploadCoverRequired.
  ///
  /// In en, this message translates to:
  /// **'Upload Cover *'**
  String get uploadCoverRequired;

  /// No description provided for @reelTitleRequired.
  ///
  /// In en, this message translates to:
  /// **'Reel Title *'**
  String get reelTitleRequired;

  /// No description provided for @reelTitleMin2.
  ///
  /// In en, this message translates to:
  /// **'Reel title must be at least 2 characters'**
  String get reelTitleMin2;

  /// No description provided for @descriptionCaptionRequired.
  ///
  /// In en, this message translates to:
  /// **'Description / Caption *'**
  String get descriptionCaptionRequired;

  /// No description provided for @updateReelBtn.
  ///
  /// In en, this message translates to:
  /// **'Update Reel'**
  String get updateReelBtn;

  /// No description provided for @publishReelBtn.
  ///
  /// In en, this message translates to:
  /// **'Publish Reel'**
  String get publishReelBtn;

  /// No description provided for @enumRefurbished.
  ///
  /// In en, this message translates to:
  /// **'Refurbished'**
  String get enumRefurbished;

  /// No description provided for @enumUsed.
  ///
  /// In en, this message translates to:
  /// **'Used (Second-hand)'**
  String get enumUsed;

  /// No description provided for @enumEconomy.
  ///
  /// In en, this message translates to:
  /// **'Economy'**
  String get enumEconomy;

  /// No description provided for @enumCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get enumCustom;

  /// No description provided for @enumBulk.
  ///
  /// In en, this message translates to:
  /// **'Bulk'**
  String get enumBulk;

  /// No description provided for @enumRegular.
  ///
  /// In en, this message translates to:
  /// **'Regular'**
  String get enumRegular;

  /// No description provided for @enumFeatured.
  ///
  /// In en, this message translates to:
  /// **'Featured'**
  String get enumFeatured;

  /// No description provided for @enumBestseller.
  ///
  /// In en, this message translates to:
  /// **'Bestseller'**
  String get enumBestseller;

  /// No description provided for @enumNewArrival.
  ///
  /// In en, this message translates to:
  /// **'New Arrival'**
  String get enumNewArrival;

  /// No description provided for @enumDiscount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get enumDiscount;

  /// No description provided for @enumBooking.
  ///
  /// In en, this message translates to:
  /// **'Booking'**
  String get enumBooking;

  /// No description provided for @enumOnSite.
  ///
  /// In en, this message translates to:
  /// **'On-Site'**
  String get enumOnSite;

  /// No description provided for @enumRemote.
  ///
  /// In en, this message translates to:
  /// **'Remote'**
  String get enumRemote;

  /// No description provided for @enumDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get enumDefault;

  /// No description provided for @enumPopular.
  ///
  /// In en, this message translates to:
  /// **'Popular'**
  String get enumPopular;

  /// No description provided for @enumBestValue.
  ///
  /// In en, this message translates to:
  /// **'Best Value'**
  String get enumBestValue;

  /// No description provided for @enumTopRated.
  ///
  /// In en, this message translates to:
  /// **'Top Rated'**
  String get enumTopRated;

  /// No description provided for @scanQrShort.
  ///
  /// In en, this message translates to:
  /// **'Scan QR'**
  String get scanQrShort;

  /// No description provided for @yourBusiness.
  ///
  /// In en, this message translates to:
  /// **'Your Business'**
  String get yourBusiness;

  /// No description provided for @businessAlreadyVerified.
  ///
  /// In en, this message translates to:
  /// **'This business is already verified!'**
  String get businessAlreadyVerified;

  /// No description provided for @switchBusinessAccount.
  ///
  /// In en, this message translates to:
  /// **'Switch Business Account'**
  String get switchBusinessAccount;

  /// No description provided for @addBusiness.
  ///
  /// In en, this message translates to:
  /// **'Add Business'**
  String get addBusiness;

  /// No description provided for @switchedActiveBusiness.
  ///
  /// In en, this message translates to:
  /// **'Switched active business to {name}'**
  String switchedActiveBusiness(String name);

  /// No description provided for @errorLoadingBusinesses.
  ///
  /// In en, this message translates to:
  /// **'Error loading businesses: {error}'**
  String errorLoadingBusinesses(String error);

  /// No description provided for @addAnotherBusiness.
  ///
  /// In en, this message translates to:
  /// **'Add Another Business'**
  String get addAnotherBusiness;

  /// No description provided for @businessDocuments.
  ///
  /// In en, this message translates to:
  /// **'Business Documents'**
  String get businessDocuments;

  /// No description provided for @businessDocsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Business Registration & Address Proof'**
  String get businessDocsSubtitle;

  /// No description provided for @manageYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Manage Your Account'**
  String get manageYourAccount;

  /// No description provided for @updateInfo.
  ///
  /// In en, this message translates to:
  /// **'Update Info'**
  String get updateInfo;

  /// No description provided for @deleteAcc.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAcc;

  /// No description provided for @verifyYourBusinessBeta.
  ///
  /// In en, this message translates to:
  /// **'Verify Your Business (Beta)'**
  String get verifyYourBusinessBeta;

  /// No description provided for @viewSubscriptionBeta.
  ///
  /// In en, this message translates to:
  /// **'View Subscription (Beta)'**
  String get viewSubscriptionBeta;

  /// No description provided for @viewYourDocument.
  ///
  /// In en, this message translates to:
  /// **'View Your Document'**
  String get viewYourDocument;

  /// No description provided for @radiusLabel.
  ///
  /// In en, this message translates to:
  /// **'Radius:'**
  String get radiusLabel;

  /// No description provided for @radiusMax.
  ///
  /// In en, this message translates to:
  /// **'100km (Max)'**
  String get radiusMax;

  /// No description provided for @previewLabel.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get previewLabel;

  /// No description provided for @closeShop.
  ///
  /// In en, this message translates to:
  /// **'Close Shop'**
  String get closeShop;

  /// No description provided for @openShop.
  ///
  /// In en, this message translates to:
  /// **'Open Shop'**
  String get openShop;

  /// No description provided for @couldNotOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Could not open link: {error}'**
  String couldNotOpenLink(String error, Object url);

  /// No description provided for @connectWithName.
  ///
  /// In en, this message translates to:
  /// **'Connect with {name}'**
  String connectWithName(String name);

  /// No description provided for @connectWithUs.
  ///
  /// In en, this message translates to:
  /// **'Connect with us'**
  String get connectWithUs;

  /// No description provided for @officialVerifiedMerchant.
  ///
  /// In en, this message translates to:
  /// **'Official Verified Merchant ✓'**
  String get officialVerifiedMerchant;

  /// No description provided for @unavailableLabel.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get unavailableLabel;

  /// No description provided for @businessVerificationPending.
  ///
  /// In en, this message translates to:
  /// **'Business Verification Pending'**
  String get businessVerificationPending;

  /// No description provided for @officialPremisesVerificationVideo.
  ///
  /// In en, this message translates to:
  /// **'Official Premises Verification Video'**
  String get officialPremisesVerificationVideo;

  /// No description provided for @failedToPlayVerificationVideo.
  ///
  /// In en, this message translates to:
  /// **'Failed to play verification video'**
  String get failedToPlayVerificationVideo;

  /// No description provided for @verifiedPremisesIdentity.
  ///
  /// In en, this message translates to:
  /// **'Verified physical premises & merchant identity'**
  String get verifiedPremisesIdentity;

  /// No description provided for @createNewReceiptOrder.
  ///
  /// In en, this message translates to:
  /// **'Create New Receipt & Order'**
  String get createNewReceiptOrder;

  /// No description provided for @itemsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} items'**
  String itemsCount(int count);

  /// No description provided for @deliverToCustomer.
  ///
  /// In en, this message translates to:
  /// **'Deliver To Customer:'**
  String get deliverToCustomer;

  /// No description provided for @deliveryAddressColon.
  ///
  /// In en, this message translates to:
  /// **'Delivery Address:'**
  String get deliveryAddressColon;

  /// No description provided for @mapsShort.
  ///
  /// In en, this message translates to:
  /// **'Maps'**
  String get mapsShort;

  /// No description provided for @acceptOrderAction.
  ///
  /// In en, this message translates to:
  /// **'Accept Order 🟢'**
  String get acceptOrderAction;

  /// No description provided for @rejectOrderAction.
  ///
  /// In en, this message translates to:
  /// **'Reject Order 🔴'**
  String get rejectOrderAction;

  /// No description provided for @confirmPaymentAction.
  ///
  /// In en, this message translates to:
  /// **'Confirm Payment 🟢'**
  String get confirmPaymentAction;

  /// No description provided for @cancelOrderAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel Order 🔴'**
  String get cancelOrderAction;

  /// No description provided for @markReadyAction.
  ///
  /// In en, this message translates to:
  /// **'Mark Ready 🟢'**
  String get markReadyAction;

  /// No description provided for @handedOverAction.
  ///
  /// In en, this message translates to:
  /// **'Handed Over 🟢'**
  String get handedOverAction;

  /// No description provided for @dispatchCourierAction.
  ///
  /// In en, this message translates to:
  /// **'Dispatch / Book Courier 🟢'**
  String get dispatchCourierAction;

  /// No description provided for @trackOrderAction.
  ///
  /// In en, this message translates to:
  /// **'Track Order 🛵'**
  String get trackOrderAction;

  /// No description provided for @cancelCourierAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel Courier 🔴'**
  String get cancelCourierAction;

  /// No description provided for @bookingCourierProgress.
  ///
  /// In en, this message translates to:
  /// **'Booking courier / Updating status... ⏳'**
  String get bookingCourierProgress;

  /// No description provided for @bookingCourierLabel.
  ///
  /// In en, this message translates to:
  /// **'Booking courier... ⏳'**
  String get bookingCourierLabel;

  /// No description provided for @markDeliveredAction.
  ///
  /// In en, this message translates to:
  /// **'Mark Delivered 🟢'**
  String get markDeliveredAction;

  /// No description provided for @createEditReceiptAction.
  ///
  /// In en, this message translates to:
  /// **'Create / Edit Receipt 📄'**
  String get createEditReceiptAction;

  /// No description provided for @payShopViaUpiAction.
  ///
  /// In en, this message translates to:
  /// **'Pay Shop via UPI (GPay/PhonePe/Paytm) ⚡'**
  String get payShopViaUpiAction;

  /// No description provided for @viewDownloadReceiptAction.
  ///
  /// In en, this message translates to:
  /// **'View / Download Receipt 📄'**
  String get viewDownloadReceiptAction;

  /// No description provided for @liveTrackDeliveryAction.
  ///
  /// In en, this message translates to:
  /// **'Live Track Delivery 🛵'**
  String get liveTrackDeliveryAction;

  /// No description provided for @confirmParcelReceivedAction.
  ///
  /// In en, this message translates to:
  /// **'Confirm Parcel Received / Mark Delivered ✅'**
  String get confirmParcelReceivedAction;

  /// No description provided for @cancelCourierTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel Courier?'**
  String get cancelCourierTitle;

  /// No description provided for @cancelCourierConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to cancel this courier booking? This will notify the customer and revert the order to Ready status.'**
  String get cancelCourierConfirmBody;

  /// No description provided for @noKeepBooking.
  ///
  /// In en, this message translates to:
  /// **'No, Keep Booking'**
  String get noKeepBooking;

  /// No description provided for @courierBookingCancelled.
  ///
  /// In en, this message translates to:
  /// **'Courier booking cancelled ❌'**
  String get courierBookingCancelled;

  /// No description provided for @failedToCancelCourier.
  ///
  /// In en, this message translates to:
  /// **'Failed to cancel courier: {error}'**
  String failedToCancelCourier(String error);

  /// No description provided for @yesCancelCourier.
  ///
  /// In en, this message translates to:
  /// **'Yes, Cancel Courier'**
  String get yesCancelCourier;

  /// No description provided for @couldNotOpenTrackingUrl.
  ///
  /// In en, this message translates to:
  /// **'Could not open tracking URL: {url}'**
  String couldNotOpenTrackingUrl(String url);

  /// No description provided for @liveTrackingUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Live tracking link is not available yet. Contact seller or wait for courier pickup.'**
  String get liveTrackingUnavailable;

  /// No description provided for @statusPaymentConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Payment Confirmed'**
  String get statusPaymentConfirmed;

  /// No description provided for @statusDispatched.
  ///
  /// In en, this message translates to:
  /// **'Dispatched'**
  String get statusDispatched;

  /// No description provided for @statusOutForDelivery.
  ///
  /// In en, this message translates to:
  /// **'Out for Delivery'**
  String get statusOutForDelivery;

  /// No description provided for @statusOrderCancelled.
  ///
  /// In en, this message translates to:
  /// **'Order Cancelled'**
  String get statusOrderCancelled;

  /// No description provided for @statusOrderRejectedByShop.
  ///
  /// In en, this message translates to:
  /// **'Order Rejected by Shop'**
  String get statusOrderRejectedByShop;

  /// No description provided for @stepPlaced.
  ///
  /// In en, this message translates to:
  /// **'Placed'**
  String get stepPlaced;

  /// No description provided for @stepAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get stepAccepted;

  /// No description provided for @stepPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing'**
  String get stepPreparing;

  /// No description provided for @stepOnWay.
  ///
  /// In en, this message translates to:
  /// **'On the Way'**
  String get stepOnWay;

  /// No description provided for @stepDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get stepDelivered;

  /// No description provided for @catalogEmptyNotice.
  ///
  /// In en, this message translates to:
  /// **'No products in your shop catalog yet.'**
  String get catalogEmptyNotice;

  /// No description provided for @pickProductFromShop.
  ///
  /// In en, this message translates to:
  /// **'Pick Product from Your Shop'**
  String get pickProductFromShop;

  /// No description provided for @couldNotLoadShopProducts.
  ///
  /// In en, this message translates to:
  /// **'Could not load shop products: {error}'**
  String couldNotLoadShopProducts(String error);

  /// No description provided for @enterItemNameIndex.
  ///
  /// In en, this message translates to:
  /// **'Please enter item #{index} name'**
  String enterItemNameIndex(int index);

  /// No description provided for @enterItemPricePositive.
  ///
  /// In en, this message translates to:
  /// **'Please enter price (> 0) for \"{name}\"'**
  String enterItemPricePositive(String name);

  /// No description provided for @failedToCreateReceiptOrder.
  ///
  /// In en, this message translates to:
  /// **'Failed to create receipt & order: {error}'**
  String failedToCreateReceiptOrder(String error);

  /// No description provided for @noShopToCreateReceipt.
  ///
  /// In en, this message translates to:
  /// **'You need to create a shop first to generate a receipt.'**
  String get noShopToCreateReceipt;

  /// No description provided for @createReceiptAndOrder.
  ///
  /// In en, this message translates to:
  /// **'Create Receipt & Order'**
  String get createReceiptAndOrder;

  /// No description provided for @customerDetails.
  ///
  /// In en, this message translates to:
  /// **'Customer Details'**
  String get customerDetails;

  /// No description provided for @customerNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Customer Name *'**
  String get customerNameRequired;

  /// No description provided for @enterCustomerName.
  ///
  /// In en, this message translates to:
  /// **'Enter customer name'**
  String get enterCustomerName;

  /// No description provided for @customerPhoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Customer Phone Number *'**
  String get customerPhoneRequired;

  /// No description provided for @enterValidPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number'**
  String get enterValidPhone;

  /// No description provided for @counterPickup.
  ///
  /// In en, this message translates to:
  /// **'Counter / Pickup'**
  String get counterPickup;

  /// No description provided for @homeDelivery.
  ///
  /// In en, this message translates to:
  /// **'Home Delivery 🚗💨'**
  String get homeDelivery;

  /// No description provided for @deliveryAddressRequired.
  ///
  /// In en, this message translates to:
  /// **'Delivery Address *'**
  String get deliveryAddressRequired;

  /// No description provided for @deliveryChargeOptional.
  ///
  /// In en, this message translates to:
  /// **'Delivery Charge (₹) (Optional)'**
  String get deliveryChargeOptional;

  /// No description provided for @orderPaymentStatus.
  ///
  /// In en, this message translates to:
  /// **'Order / Payment Status'**
  String get orderPaymentStatus;

  /// No description provided for @deliveredPaid.
  ///
  /// In en, this message translates to:
  /// **'Delivered / Paid'**
  String get deliveredPaid;

  /// No description provided for @acceptedPending.
  ///
  /// In en, this message translates to:
  /// **'Accepted / Pending'**
  String get acceptedPending;

  /// No description provided for @noteOptional.
  ///
  /// In en, this message translates to:
  /// **'Note (Optional)'**
  String get noteOptional;

  /// No description provided for @itemsParticulars.
  ///
  /// In en, this message translates to:
  /// **'Items / Particulars'**
  String get itemsParticulars;

  /// No description provided for @catalogBtn.
  ///
  /// In en, this message translates to:
  /// **'Catalog'**
  String get catalogBtn;

  /// No description provided for @itemIndexNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Item #{index} Name *'**
  String itemIndexNameRequired(int index);

  /// No description provided for @unitPriceRequired.
  ///
  /// In en, this message translates to:
  /// **'Unit Price (₹) *'**
  String get unitPriceRequired;

  /// No description provided for @subtotalItemsCount.
  ///
  /// In en, this message translates to:
  /// **'Subtotal ({count} items)'**
  String subtotalItemsCount(int count);

  /// No description provided for @noProductsInCatalogYet.
  ///
  /// In en, this message translates to:
  /// **'No products found in your shop catalog yet. Type item details manually.'**
  String get noProductsInCatalogYet;

  /// No description provided for @pleaseEnterItemNamePrefix.
  ///
  /// In en, this message translates to:
  /// **'Please enter name for item #{index}'**
  String pleaseEnterItemNamePrefix(int index);

  /// No description provided for @catalogLabel.
  ///
  /// In en, this message translates to:
  /// **'Catalog'**
  String get catalogLabel;

  /// No description provided for @grandTotal.
  ///
  /// In en, this message translates to:
  /// **'Grand Total'**
  String get grandTotal;

  /// No description provided for @creatingOrderAndReceipt.
  ///
  /// In en, this message translates to:
  /// **'Creating Order & Receipt...'**
  String get creatingOrderAndReceipt;

  /// No description provided for @createOrderAndGenerateReceipt.
  ///
  /// In en, this message translates to:
  /// **'Create Order & Generate Receipt'**
  String get createOrderAndGenerateReceipt;

  /// No description provided for @orderReceiptUpdated.
  ///
  /// In en, this message translates to:
  /// **'Order & receipt updated successfully!'**
  String get orderReceiptUpdated;

  /// No description provided for @failedToUpdateReceipt.
  ///
  /// In en, this message translates to:
  /// **'Failed to update receipt: {error}'**
  String failedToUpdateReceipt(String error);

  /// No description provided for @shareOrderReceiptFromShop.
  ///
  /// In en, this message translates to:
  /// **'Order Receipt #{id} from {shop}'**
  String shareOrderReceiptFromShop(String id, String shop);

  /// No description provided for @shareOrderReceiptId.
  ///
  /// In en, this message translates to:
  /// **'Order Receipt #{id}'**
  String shareOrderReceiptId(String id);

  /// No description provided for @couldNotShareReceipt.
  ///
  /// In en, this message translates to:
  /// **'Could not share receipt: {error}'**
  String couldNotShareReceipt(String error);

  /// No description provided for @editOrderAndReceipt.
  ///
  /// In en, this message translates to:
  /// **'Edit Order & Receipt'**
  String get editOrderAndReceipt;

  /// No description provided for @orderReceiptPreview.
  ///
  /// In en, this message translates to:
  /// **'Order Receipt Preview'**
  String get orderReceiptPreview;

  /// No description provided for @orderReceipt.
  ///
  /// In en, this message translates to:
  /// **'Order Receipt'**
  String get orderReceipt;

  /// No description provided for @editItemsDetailsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit Items / Details'**
  String get editItemsDetailsTooltip;

  /// No description provided for @shareDownloadReceiptTooltip.
  ///
  /// In en, this message translates to:
  /// **'Share / Download Receipt'**
  String get shareDownloadReceiptTooltip;

  /// No description provided for @shareDownloadReceiptBtn.
  ///
  /// In en, this message translates to:
  /// **'Share / Download Receipt'**
  String get shareDownloadReceiptBtn;

  /// No description provided for @editOrderReceiptDetails.
  ///
  /// In en, this message translates to:
  /// **'Edit Order & Receipt Details'**
  String get editOrderReceiptDetails;

  /// No description provided for @deliveryAddressOptional.
  ///
  /// In en, this message translates to:
  /// **'Delivery Address (Optional)'**
  String get deliveryAddressOptional;

  /// No description provided for @saveAndUpdateReceipt.
  ///
  /// In en, this message translates to:
  /// **'Save & Update Receipt'**
  String get saveAndUpdateReceipt;

  /// No description provided for @officialOrderReceipt.
  ///
  /// In en, this message translates to:
  /// **'OFFICIAL ORDER RECEIPT'**
  String get officialOrderReceipt;

  /// No description provided for @phonePrefix.
  ///
  /// In en, this message translates to:
  /// **'Phone: '**
  String get phonePrefix;

  /// No description provided for @shopQr.
  ///
  /// In en, this message translates to:
  /// **'Shop QR'**
  String get shopQr;

  /// No description provided for @orderIdPrefix.
  ///
  /// In en, this message translates to:
  /// **'ORDER ID: '**
  String get orderIdPrefix;

  /// No description provided for @counterPickupUpper.
  ///
  /// In en, this message translates to:
  /// **'COUNTER / PICKUP'**
  String get counterPickupUpper;

  /// No description provided for @homeDeliveryUpper.
  ///
  /// In en, this message translates to:
  /// **'HOME DELIVERY'**
  String get homeDeliveryUpper;

  /// No description provided for @customerNameUpper.
  ///
  /// In en, this message translates to:
  /// **'CUSTOMER NAME'**
  String get customerNameUpper;

  /// No description provided for @customerPhoneUpper.
  ///
  /// In en, this message translates to:
  /// **'CUSTOMER PHONE'**
  String get customerPhoneUpper;

  /// No description provided for @addressUpper.
  ///
  /// In en, this message translates to:
  /// **'ADDRESS'**
  String get addressUpper;

  /// No description provided for @particularsUpper.
  ///
  /// In en, this message translates to:
  /// **'PARTICULARS'**
  String get particularsUpper;

  /// No description provided for @qtyUpper.
  ///
  /// In en, this message translates to:
  /// **'QTY'**
  String get qtyUpper;

  /// No description provided for @rateUpper.
  ///
  /// In en, this message translates to:
  /// **'RATE'**
  String get rateUpper;

  /// No description provided for @amountUpper.
  ///
  /// In en, this message translates to:
  /// **'AMOUNT'**
  String get amountUpper;

  /// No description provided for @totalUpper.
  ///
  /// In en, this message translates to:
  /// **'TOTAL'**
  String get totalUpper;

  /// No description provided for @rupeesInWordsPrefix.
  ///
  /// In en, this message translates to:
  /// **'Rupees in words: '**
  String get rupeesInWordsPrefix;

  /// No description provided for @notePrefix.
  ///
  /// In en, this message translates to:
  /// **'Note: '**
  String get notePrefix;

  /// No description provided for @forShopUpper.
  ///
  /// In en, this message translates to:
  /// **'For {shop}'**
  String forShopUpper(String shop);

  /// No description provided for @authorizedSignature.
  ///
  /// In en, this message translates to:
  /// **'Authorized Signature'**
  String get authorizedSignature;

  /// No description provided for @orderPaymentTitle.
  ///
  /// In en, this message translates to:
  /// **'Order Payment'**
  String get orderPaymentTitle;

  /// No description provided for @orderShopSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Order #{id} • {shop}'**
  String orderShopSubtitle(String id, String shop);

  /// No description provided for @shareQr.
  ///
  /// In en, this message translates to:
  /// **'Share QR'**
  String get shareQr;

  /// No description provided for @downloadQr.
  ///
  /// In en, this message translates to:
  /// **'Download QR'**
  String get downloadQr;

  /// No description provided for @totalPayableUpper.
  ///
  /// In en, this message translates to:
  /// **'TOTAL PAYABLE'**
  String get totalPayableUpper;

  /// No description provided for @noQrUploadedNotice.
  ///
  /// In en, this message translates to:
  /// **'No QR code uploaded by this shopkeeper yet.\nYou can pay using their UPI ID below.'**
  String get noQrUploadedNotice;

  /// No description provided for @scanAndPayAnyUpi.
  ///
  /// In en, this message translates to:
  /// **'Scan & Pay using any UPI app (GPay, PhonePe, Paytm, BHIM)'**
  String get scanAndPayAnyUpi;

  /// No description provided for @payViaUpiAppTitle.
  ///
  /// In en, this message translates to:
  /// **'Pay via UPI App (GPay / PhonePe / Paytm)'**
  String get payViaUpiAppTitle;

  /// No description provided for @payViaSecondaryUpiWithId.
  ///
  /// In en, this message translates to:
  /// **'Pay via Secondary UPI ({upi})'**
  String payViaSecondaryUpiWithId(String upi);

  /// No description provided for @payViaSecondaryUpi.
  ///
  /// In en, this message translates to:
  /// **'Pay via Secondary UPI'**
  String get payViaSecondaryUpi;

  /// No description provided for @primaryUpiId.
  ///
  /// In en, this message translates to:
  /// **'Primary UPI ID'**
  String get primaryUpiId;

  /// No description provided for @secondaryUpiId.
  ///
  /// In en, this message translates to:
  /// **'Secondary UPI ID'**
  String get secondaryUpiId;

  /// No description provided for @shopPaymentNote.
  ///
  /// In en, this message translates to:
  /// **'Shop Payment Note'**
  String get shopPaymentNote;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copied;

  /// No description provided for @copiedPasteUpi.
  ///
  /// In en, this message translates to:
  /// **'{label} copied! You can paste it in your UPI app.'**
  String copiedPasteUpi(String label);

  /// No description provided for @couldNotOpenPaymentApp.
  ///
  /// In en, this message translates to:
  /// **'Could not open payment app automatically. Please use the QR code or copy the UPI ID.'**
  String get couldNotOpenPaymentApp;

  /// No description provided for @mainScannerQr.
  ///
  /// In en, this message translates to:
  /// **'Main Scanner QR'**
  String get mainScannerQr;

  /// No description provided for @scannerQr1TapFlip.
  ///
  /// In en, this message translates to:
  /// **'Scanner QR 1 (Tap to flip 🔄)'**
  String get scannerQr1TapFlip;

  /// No description provided for @scannerQr2TapFlip.
  ///
  /// In en, this message translates to:
  /// **'Scanner QR 2 (Tap to flip 🔄)'**
  String get scannerQr2TapFlip;

  /// No description provided for @noAddressStringProvided.
  ///
  /// In en, this message translates to:
  /// **'No address provided'**
  String get noAddressStringProvided;

  /// No description provided for @gpsCoordinatesValue.
  ///
  /// In en, this message translates to:
  /// **'GPS Coordinates: {coords}'**
  String gpsCoordinatesValue(String coords);

  /// No description provided for @customTrackingLinkOptional.
  ///
  /// In en, this message translates to:
  /// **'Custom Tracking Link / URL (Optional)'**
  String get customTrackingLinkOptional;

  /// No description provided for @customTrackingHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Uber/Porter/Dunzo tracking link...'**
  String get customTrackingHint;

  /// No description provided for @driverPartnerName.
  ///
  /// In en, this message translates to:
  /// **'Driver / Partner Name'**
  String get driverPartnerName;

  /// No description provided for @driverNameExample.
  ///
  /// In en, this message translates to:
  /// **'e.g. Ramesh'**
  String get driverNameExample;

  /// No description provided for @driverPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Driver Phone Number'**
  String get driverPhoneNumber;

  /// No description provided for @statusMessageDeliveryNote.
  ///
  /// In en, this message translates to:
  /// **'Status Message / Delivery Note'**
  String get statusMessageDeliveryNote;

  /// No description provided for @statusMessageExample.
  ///
  /// In en, this message translates to:
  /// **'e.g. On the way! Estimated delivery 20 mins.'**
  String get statusMessageExample;

  /// No description provided for @updatingStatusDots.
  ///
  /// In en, this message translates to:
  /// **'Updating status...'**
  String get updatingStatusDots;

  /// No description provided for @liveDeliveryTrackingTitle.
  ///
  /// In en, this message translates to:
  /// **'Live Delivery Tracking 🛵'**
  String get liveDeliveryTrackingTitle;

  /// No description provided for @orderPartnerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Order: #{id} • Partner: {partner}'**
  String orderPartnerSubtitle(String id, String partner);

  /// No description provided for @statusWithColon.
  ///
  /// In en, this message translates to:
  /// **'Status: {status}'**
  String statusWithColon(String status);

  /// No description provided for @trackingIdEtaSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tracking ID: {id} • ETA: {eta}'**
  String trackingIdEtaSubtitle(String id, String eta);

  /// No description provided for @storePickupLocation.
  ///
  /// In en, this message translates to:
  /// **'Store Pickup Location'**
  String get storePickupLocation;

  /// No description provided for @customerDropoffDestination.
  ///
  /// In en, this message translates to:
  /// **'Customer Dropoff Destination'**
  String get customerDropoffDestination;

  /// No description provided for @callAgent.
  ///
  /// In en, this message translates to:
  /// **'Call Agent'**
  String get callAgent;

  /// No description provided for @liveGpsMapSimulationActive.
  ///
  /// In en, this message translates to:
  /// **'Live GPS Map Simulation Active 📍'**
  String get liveGpsMapSimulationActive;

  /// No description provided for @riderPositionBroadcast.
  ///
  /// In en, this message translates to:
  /// **'Rider Position: Live GPS Broadcast Active'**
  String get riderPositionBroadcast;

  /// No description provided for @openExternalTrackingWebsite.
  ///
  /// In en, this message translates to:
  /// **'Open External Delivery Partner Tracking Website 🌐'**
  String get openExternalTrackingWebsite;

  /// No description provided for @defaultPartnerSelf.
  ///
  /// In en, this message translates to:
  /// **'Shop / Self-Delivery'**
  String get defaultPartnerSelf;

  /// No description provided for @defaultRiderAgent.
  ///
  /// In en, this message translates to:
  /// **'Delivery Agent'**
  String get defaultRiderAgent;

  /// No description provided for @defaultDeliveryNote.
  ///
  /// In en, this message translates to:
  /// **'Order dispatched and out for delivery! 🛵'**
  String get defaultDeliveryNote;

  /// No description provided for @guidelinesRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Please accept the verification guidelines before proceeding'**
  String get guidelinesRequiredError;

  /// No description provided for @paymentFailedCancelledError.
  ///
  /// In en, this message translates to:
  /// **'Payment failed or was cancelled'**
  String get paymentFailedCancelledError;

  /// No description provided for @paymentInitFailedError.
  ///
  /// In en, this message translates to:
  /// **'Payment initialization failed'**
  String get paymentInitFailedError;

  /// No description provided for @documentUploadFailedError.
  ///
  /// In en, this message translates to:
  /// **'Document upload failed'**
  String get documentUploadFailedError;

  /// No description provided for @videoSubmissionFailedError.
  ///
  /// In en, this message translates to:
  /// **'Video submission failed'**
  String get videoSubmissionFailedError;

  /// No description provided for @tomorrowAt2Pm.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow at 2:00 PM'**
  String get tomorrowAt2Pm;

  /// No description provided for @requestEnterpriseAppointment.
  ///
  /// In en, this message translates to:
  /// **'Request Enterprise Appointment'**
  String get requestEnterpriseAppointment;

  /// No description provided for @contactPersonNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Contact Person Name *'**
  String get contactPersonNameRequired;

  /// No description provided for @mobilePhoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Mobile / Phone Number *'**
  String get mobilePhoneRequired;

  /// No description provided for @preferredMeetingDateTime.
  ///
  /// In en, this message translates to:
  /// **'Preferred Meeting Date & Time'**
  String get preferredMeetingDateTime;

  /// No description provided for @businessSizeSpecialReq.
  ///
  /// In en, this message translates to:
  /// **'Business Size & Special Requirements'**
  String get businessSizeSpecialReq;

  /// No description provided for @enterpriseRequirementsHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 5 store chain integration, ERP setup'**
  String get enterpriseRequirementsHint;

  /// No description provided for @fillNameAndPhoneError.
  ///
  /// In en, this message translates to:
  /// **'Please fill in your name and phone number.'**
  String get fillNameAndPhoneError;

  /// No description provided for @appointmentRequestedTitle.
  ///
  /// In en, this message translates to:
  /// **'Appointment Requested!'**
  String get appointmentRequestedTitle;

  /// No description provided for @appointmentRequestedBody.
  ///
  /// In en, this message translates to:
  /// **'Your Enterprise appointment request has been submitted successfully. Our Enterprise team will contact you shortly.'**
  String get appointmentRequestedBody;

  /// No description provided for @submittingRequest.
  ///
  /// In en, this message translates to:
  /// **'Submitting Request...'**
  String get submittingRequest;

  /// No description provided for @submitAppointmentRequest.
  ///
  /// In en, this message translates to:
  /// **'Submit Appointment Request'**
  String get submitAppointmentRequest;

  /// No description provided for @subscriptionPlans.
  ///
  /// In en, this message translates to:
  /// **'Subscription Plans'**
  String get subscriptionPlans;

  /// No description provided for @businessVerificationRequired.
  ///
  /// In en, this message translates to:
  /// **'Business Verification Required 🛡️'**
  String get businessVerificationRequired;

  /// No description provided for @verificationRequiredForSubDesc.
  ///
  /// In en, this message translates to:
  /// **'Your business identity must be officially verified before you can purchase or activate a subscription plan.'**
  String get verificationRequiredForSubDesc;

  /// No description provided for @goToBusinessVerification.
  ///
  /// In en, this message translates to:
  /// **'Go to Business Verification'**
  String get goToBusinessVerification;

  /// No description provided for @mostPopular.
  ///
  /// In en, this message translates to:
  /// **'MOST POPULAR'**
  String get mostPopular;

  /// No description provided for @premiumPlan.
  ///
  /// In en, this message translates to:
  /// **'Premium Plan'**
  String get premiumPlan;

  /// No description provided for @perMonthSuffix.
  ///
  /// In en, this message translates to:
  /// **'/ month'**
  String get perMonthSuffix;

  /// No description provided for @planFeatureUnlimitedListings.
  ///
  /// In en, this message translates to:
  /// **'Unlimited product, service & reel listings'**
  String get planFeatureUnlimitedListings;

  /// No description provided for @planFeaturePriorityGps.
  ///
  /// In en, this message translates to:
  /// **'Priority GPS search & verified merchant badge'**
  String get planFeaturePriorityGps;

  /// No description provided for @planFeatureAnalyticsOrders.
  ///
  /// In en, this message translates to:
  /// **'Advanced analytics & direct customer orders'**
  String get planFeatureAnalyticsOrders;

  /// No description provided for @planFeaturePrioritySupport.
  ///
  /// In en, this message translates to:
  /// **'24/7 priority support'**
  String get planFeaturePrioritySupport;

  /// No description provided for @subscribePremiumBtn.
  ///
  /// In en, this message translates to:
  /// **'Subscribe for ₹299.00 / month'**
  String get subscribePremiumBtn;

  /// No description provided for @enterpriseUpper.
  ///
  /// In en, this message translates to:
  /// **'ENTERPRISE'**
  String get enterpriseUpper;

  /// No description provided for @enterprisePlan.
  ///
  /// In en, this message translates to:
  /// **'Enterprise Plan'**
  String get enterprisePlan;

  /// No description provided for @customMultiStorePricing.
  ///
  /// In en, this message translates to:
  /// **'Custom Multi-Store Pricing'**
  String get customMultiStorePricing;

  /// No description provided for @enterpriseFeatureMultiStore.
  ///
  /// In en, this message translates to:
  /// **'Multi-store & chain business management'**
  String get enterpriseFeatureMultiStore;

  /// No description provided for @enterpriseFeatureAccountManager.
  ///
  /// In en, this message translates to:
  /// **'Dedicated account manager & custom onboarding'**
  String get enterpriseFeatureAccountManager;

  /// No description provided for @enterpriseFeatureApiErp.
  ///
  /// In en, this message translates to:
  /// **'Custom API, ERP & billing system integrations'**
  String get enterpriseFeatureApiErp;

  /// No description provided for @enterpriseFeatureMarketing.
  ///
  /// In en, this message translates to:
  /// **'Tailored marketing & local campaigns'**
  String get enterpriseFeatureMarketing;

  /// No description provided for @businessVerificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Business Verification'**
  String get businessVerificationTitle;

  /// No description provided for @businessIdPrefix.
  ///
  /// In en, this message translates to:
  /// **'Business ID: {id}'**
  String businessIdPrefix(String id);

  /// No description provided for @unverifiedLabel.
  ///
  /// In en, this message translates to:
  /// **'Unverified'**
  String get unverifiedLabel;

  /// No description provided for @selectVerificationPlan.
  ///
  /// In en, this message translates to:
  /// **'Select Verification Plan'**
  String get selectVerificationPlan;

  /// No description provided for @recommendedSave49.
  ///
  /// In en, this message translates to:
  /// **'RECOMMENDED • SAVE ₹49'**
  String get recommendedSave49;

  /// No description provided for @verificationComboTitle.
  ///
  /// In en, this message translates to:
  /// **'Verification + 1-Month Subscription Combo'**
  String get verificationComboTitle;

  /// No description provided for @verificationComboBullets.
  ///
  /// In en, this message translates to:
  /// **'• Official verification badge review\n• 1 month full access: unlimited products, reels & delivery\n• Refund Policy: ₹250.00 refunded on cancellation (₹149 verification fee retained)'**
  String get verificationComboBullets;

  /// No description provided for @verificationOnly.
  ///
  /// In en, this message translates to:
  /// **'Verification Only'**
  String get verificationOnly;

  /// No description provided for @verificationOnlyBullets.
  ///
  /// In en, this message translates to:
  /// **'• One-time verification processing fee\n• Admin review for verified badge\n• Strictly non-refundable'**
  String get verificationOnlyBullets;

  /// No description provided for @benefitsOfVerification.
  ///
  /// In en, this message translates to:
  /// **'Benefits of Verification'**
  String get benefitsOfVerification;

  /// No description provided for @benefitVerifiedStatusDesc.
  ///
  /// In en, this message translates to:
  /// **'Gain Official Verified Merchant status after successful admin approval.'**
  String get benefitVerifiedStatusDesc;

  /// No description provided for @benefitIdentityValidationTitle.
  ///
  /// In en, this message translates to:
  /// **'Identity & Proof Validation'**
  String get benefitIdentityValidationTitle;

  /// No description provided for @benefitIdentityValidationDesc.
  ///
  /// In en, this message translates to:
  /// **'Validates your business registration, address proof, and shop premises video.'**
  String get benefitIdentityValidationDesc;

  /// No description provided for @benefitSubscriptionGrowthTitle.
  ///
  /// In en, this message translates to:
  /// **'Subscription & Growth'**
  String get benefitSubscriptionGrowthTitle;

  /// No description provided for @benefitSubscriptionGrowthDesc.
  ///
  /// In en, this message translates to:
  /// **'Unlock unlimited products, reels, and delivery features.'**
  String get benefitSubscriptionGrowthDesc;

  /// No description provided for @comboRefundPolicyTitle.
  ///
  /// In en, this message translates to:
  /// **'Combo Offer Refund Policy'**
  String get comboRefundPolicyTitle;

  /// No description provided for @nonRefundablePolicyTitle.
  ///
  /// In en, this message translates to:
  /// **'Non-Refundable Policy'**
  String get nonRefundablePolicyTitle;

  /// No description provided for @comboRefundPolicyDesc.
  ///
  /// In en, this message translates to:
  /// **'If you cancel the subscription plan, ₹250.00 will be refunded to your original payment method. The ₹149 verification processing fee is non-refundable and will be retained.'**
  String get comboRefundPolicyDesc;

  /// No description provided for @nonRefundablePolicyDesc.
  ///
  /// In en, this message translates to:
  /// **'The ₹149 verification fee is non-refundable, even if your verification application is rejected. If admin requests corrected proof, you can resubmit without paying again.'**
  String get nonRefundablePolicyDesc;

  /// No description provided for @verificationProcess.
  ///
  /// In en, this message translates to:
  /// **'Verification Process'**
  String get verificationProcess;

  /// No description provided for @verifStep1.
  ///
  /// In en, this message translates to:
  /// **'Read guidelines & choose your plan.'**
  String get verifStep1;

  /// No description provided for @verifStep2Combo.
  ///
  /// In en, this message translates to:
  /// **'Pay ₹399.00 (Verification + 1 Month Subscription) via Razorpay.'**
  String get verifStep2Combo;

  /// No description provided for @verifStep2Standard.
  ///
  /// In en, this message translates to:
  /// **'Pay ₹149.00 verification fee via Razorpay.'**
  String get verifStep2Standard;

  /// No description provided for @verifStep3.
  ///
  /// In en, this message translates to:
  /// **'Submit business documents (GST/Registration/Identity proof).'**
  String get verifStep3;

  /// No description provided for @verifStep4.
  ///
  /// In en, this message translates to:
  /// **'Once documents are approved, upload a 15-30s shop premises video.'**
  String get verifStep4;

  /// No description provided for @verifStep5.
  ///
  /// In en, this message translates to:
  /// **'Admin review & official Business Verification Badge!'**
  String get verifStep5;

  /// No description provided for @guidelinesCheckboxCombo.
  ///
  /// In en, this message translates to:
  /// **'I have read and agree to the guidelines. I understand that ₹250 of ₹399 is refundable if the subscription is cancelled, while the ₹149 verification fee is non-refundable.'**
  String get guidelinesCheckboxCombo;

  /// No description provided for @guidelinesCheckboxStandard.
  ///
  /// In en, this message translates to:
  /// **'I have read and understood the verification guidelines. I understand that the ₹149 verification fee is non-refundable even if my application is not approved.'**
  String get guidelinesCheckboxStandard;

  /// No description provided for @processingBillingTransaction.
  ///
  /// In en, this message translates to:
  /// **'Processing Billing Transaction...'**
  String get processingBillingTransaction;

  /// No description provided for @pay399Continue.
  ///
  /// In en, this message translates to:
  /// **'Pay ₹399.00 & Continue'**
  String get pay399Continue;

  /// No description provided for @pay149Continue.
  ///
  /// In en, this message translates to:
  /// **'Pay ₹149.00 & Continue'**
  String get pay149Continue;

  /// No description provided for @paymentInitiationVerified.
  ///
  /// In en, this message translates to:
  /// **'Payment Initiation Verified'**
  String get paymentInitiationVerified;

  /// No description provided for @transactionIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Transaction ID: {id}'**
  String transactionIdLabel(String id);

  /// No description provided for @createdStatus.
  ///
  /// In en, this message translates to:
  /// **'CREATED'**
  String get createdStatus;

  /// No description provided for @gatewayOrderIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Gateway Order ID: {id}'**
  String gatewayOrderIdLabel(String id);

  /// No description provided for @paymentInitiatedNextPhaseDesc.
  ///
  /// In en, this message translates to:
  /// **'₹{amount} payment initiated. In the next verification phase, you will submit your business documents and premises video proof for admin review.'**
  String paymentInitiatedNextPhaseDesc(String amount);

  /// No description provided for @continueToVerificationDashboard.
  ///
  /// In en, this message translates to:
  /// **'Continue to Verification Dashboard'**
  String get continueToVerificationDashboard;

  /// No description provided for @backToBusinessManagement.
  ///
  /// In en, this message translates to:
  /// **'Back to Business Management'**
  String get backToBusinessManagement;

  /// No description provided for @docTypeBusinessReg.
  ///
  /// In en, this message translates to:
  /// **'Business Registration / License'**
  String get docTypeBusinessReg;

  /// No description provided for @docTypeTaxCert.
  ///
  /// In en, this message translates to:
  /// **'Tax / GST Certificate'**
  String get docTypeTaxCert;

  /// No description provided for @docTypeIdentityProof.
  ///
  /// In en, this message translates to:
  /// **'Government Identity Proof'**
  String get docTypeIdentityProof;

  /// No description provided for @docTypeAddressProof.
  ///
  /// In en, this message translates to:
  /// **'Business Address Proof'**
  String get docTypeAddressProof;

  /// No description provided for @docTypeTradeLicense.
  ///
  /// In en, this message translates to:
  /// **'Trade / FSSAI License'**
  String get docTypeTradeLicense;

  /// No description provided for @docTypeOther.
  ///
  /// In en, this message translates to:
  /// **'Other Supporting Document'**
  String get docTypeOther;

  /// No description provided for @addBusinessDocument.
  ///
  /// In en, this message translates to:
  /// **'Add Business Document'**
  String get addBusinessDocument;

  /// No description provided for @selectDocumentType.
  ///
  /// In en, this message translates to:
  /// **'Select Document Type:'**
  String get selectDocumentType;

  /// No description provided for @documentNameOptional.
  ///
  /// In en, this message translates to:
  /// **'Document Name (Optional)'**
  String get documentNameOptional;

  /// No description provided for @documentNumberOptional.
  ///
  /// In en, this message translates to:
  /// **'Document Number / ID (Optional)'**
  String get documentNumberOptional;

  /// No description provided for @verificationDashboard.
  ///
  /// In en, this message translates to:
  /// **'Verification Dashboard'**
  String get verificationDashboard;

  /// No description provided for @refreshStatusTooltip.
  ///
  /// In en, this message translates to:
  /// **'Refresh status'**
  String get refreshStatusTooltip;

  /// No description provided for @appIdPrefix.
  ///
  /// In en, this message translates to:
  /// **'Application ID: {id}'**
  String appIdPrefix(String id);

  /// No description provided for @step1VerificationFee.
  ///
  /// In en, this message translates to:
  /// **'Step 1: Verification Fee'**
  String get step1VerificationFee;

  /// No description provided for @oneTimeFee149.
  ///
  /// In en, this message translates to:
  /// **'₹149.00 One-time Fee'**
  String get oneTimeFee149;

  /// No description provided for @pay149UnlockDesc.
  ///
  /// In en, this message translates to:
  /// **'Pay ₹149 processing fee to unlock business document uploads and premises video verification.'**
  String get pay149UnlockDesc;

  /// No description provided for @pay149ViaRazorpay.
  ///
  /// In en, this message translates to:
  /// **'Pay ₹149.00 via Razorpay'**
  String get pay149ViaRazorpay;

  /// No description provided for @reviewerFeedback.
  ///
  /// In en, this message translates to:
  /// **'Reviewer Feedback'**
  String get reviewerFeedback;

  /// No description provided for @uploadingVerificationVideo.
  ///
  /// In en, this message translates to:
  /// **'Uploading verification video...'**
  String get uploadingVerificationVideo;

  /// No description provided for @uploadingDocumentFile.
  ///
  /// In en, this message translates to:
  /// **'Uploading document file...'**
  String get uploadingDocumentFile;

  /// No description provided for @step2BusinessDocuments.
  ///
  /// In en, this message translates to:
  /// **'Step 2: Business Documents'**
  String get step2BusinessDocuments;

  /// No description provided for @addDocumentTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add document'**
  String get addDocumentTooltip;

  /// No description provided for @step2LockedDesc.
  ///
  /// In en, this message translates to:
  /// **'Step 2 Locked: Pay the ₹149 verification fee in Step 1 to unlock document uploads.'**
  String get step2LockedDesc;

  /// No description provided for @noDocumentsUploadedYet.
  ///
  /// In en, this message translates to:
  /// **'No documents uploaded yet.'**
  String get noDocumentsUploadedYet;

  /// No description provided for @step3VerificationVideo.
  ///
  /// In en, this message translates to:
  /// **'Step 3: Premises Video'**
  String get step3VerificationVideo;

  /// No description provided for @verificationVideoUploaded.
  ///
  /// In en, this message translates to:
  /// **'Premises Video Uploaded'**
  String get verificationVideoUploaded;

  /// No description provided for @recordSelectShopVideo.
  ///
  /// In en, this message translates to:
  /// **'Record/Select a 15-30s Shop Video'**
  String get recordSelectShopVideo;

  /// No description provided for @shopVideoInstructions.
  ///
  /// In en, this message translates to:
  /// **'Show your physical storefront, shop name board, and owner/premises clearly in the video.'**
  String get shopVideoInstructions;

  /// No description provided for @step3LockedFeeDesc.
  ///
  /// In en, this message translates to:
  /// **'Step 3 Locked: Pay the ₹149 verification fee in Step 1 first.'**
  String get step3LockedFeeDesc;

  /// No description provided for @step3LockedDocsDesc.
  ///
  /// In en, this message translates to:
  /// **'Step 3 Locked: Upload required business documents in Step 2 above and wait for admin approval to unlock video verification.'**
  String get step3LockedDocsDesc;

  /// No description provided for @verificationCompleteApprovedDesc.
  ///
  /// In en, this message translates to:
  /// **'Verification Complete & Approved 🛡️ No additional video or document uploads are required.'**
  String get verificationCompleteApprovedDesc;

  /// No description provided for @videoSubmittedUnderReviewDesc.
  ///
  /// In en, this message translates to:
  /// **'Video submitted and under admin review. You will be notified once verified.'**
  String get videoSubmittedUnderReviewDesc;

  /// No description provided for @rerecordLiveShopVideo.
  ///
  /// In en, this message translates to:
  /// **'Re-record & Submit Live Shop Video'**
  String get rerecordLiveShopVideo;

  /// No description provided for @record15to30sShopVideo.
  ///
  /// In en, this message translates to:
  /// **'🎥 Record 15-30s Live Shop Video'**
  String get record15to30sShopVideo;

  /// No description provided for @verifStatusApprovedDesc.
  ///
  /// In en, this message translates to:
  /// **'Congratulations! Your business identity is officially verified.'**
  String get verifStatusApprovedDesc;

  /// No description provided for @verifStatusRejectedDesc.
  ///
  /// In en, this message translates to:
  /// **'Your verification request was rejected. Please review the feedback below.'**
  String get verifStatusRejectedDesc;

  /// No description provided for @videoReuploadRequired.
  ///
  /// In en, this message translates to:
  /// **'Video Re-upload Required'**
  String get videoReuploadRequired;

  /// No description provided for @videoReuploadRequiredDesc.
  ///
  /// In en, this message translates to:
  /// **'Reviewer has requested a new premises verification video.'**
  String get videoReuploadRequiredDesc;

  /// No description provided for @videoUnderAdminReview.
  ///
  /// In en, this message translates to:
  /// **'Video Under Admin Review'**
  String get videoUnderAdminReview;

  /// No description provided for @videoUnderAdminReviewDesc.
  ///
  /// In en, this message translates to:
  /// **'Your submitted video is currently being verified by an admin.'**
  String get videoUnderAdminReviewDesc;

  /// No description provided for @videoSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Video Submitted'**
  String get videoSubmitted;

  /// No description provided for @videoSubmittedDesc.
  ///
  /// In en, this message translates to:
  /// **'Premises video submitted successfully. Waiting for admin review.'**
  String get videoSubmittedDesc;

  /// No description provided for @uploadVerificationVideoTitle.
  ///
  /// In en, this message translates to:
  /// **'Upload Verification Video'**
  String get uploadVerificationVideoTitle;

  /// No description provided for @uploadVerificationVideoDesc.
  ///
  /// In en, this message translates to:
  /// **'Please record and submit a 15-30s shop premises video below.'**
  String get uploadVerificationVideoDesc;

  /// No description provided for @verificationExpiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Verification Expired'**
  String get verificationExpiredTitle;

  /// No description provided for @verificationExpiredDesc.
  ///
  /// In en, this message translates to:
  /// **'Your verification session expired. Please refresh to restart.'**
  String get verificationExpiredDesc;

  /// No description provided for @verificationStarted.
  ///
  /// In en, this message translates to:
  /// **'Verification Started'**
  String get verificationStarted;

  /// No description provided for @verificationStartedDesc.
  ///
  /// In en, this message translates to:
  /// **'Verification started. Record and submit your shop video below.'**
  String get verificationStartedDesc;

  /// No description provided for @typePrefix.
  ///
  /// In en, this message translates to:
  /// **'Type: {type}'**
  String typePrefix(String type);

  /// No description provided for @rejectionReasonPrefix.
  ///
  /// In en, this message translates to:
  /// **'Rejection Reason: {reason}'**
  String rejectionReasonPrefix(String reason);

  /// No description provided for @paymentInitiated.
  ///
  /// In en, this message translates to:
  /// **'Payment Initiated'**
  String get paymentInitiated;

  /// No description provided for @paymentCompleted.
  ///
  /// In en, this message translates to:
  /// **'Payment Completed'**
  String get paymentCompleted;

  /// No description provided for @documentUploadRequired.
  ///
  /// In en, this message translates to:
  /// **'Document Upload Required'**
  String get documentUploadRequired;

  /// No description provided for @documentUploaded.
  ///
  /// In en, this message translates to:
  /// **'Document Uploaded'**
  String get documentUploaded;

  /// No description provided for @adminUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Admin Under Review'**
  String get adminUnderReview;

  /// No description provided for @documentApproved.
  ///
  /// In en, this message translates to:
  /// **'Document Approved'**
  String get documentApproved;

  /// No description provided for @trackerStep1Title.
  ///
  /// In en, this message translates to:
  /// **'1. Verification Started'**
  String get trackerStep1Title;

  /// No description provided for @trackerStep1Sub.
  ///
  /// In en, this message translates to:
  /// **'Business identity process initiated.'**
  String get trackerStep1Sub;

  /// No description provided for @trackerStep2Title.
  ///
  /// In en, this message translates to:
  /// **'2. Fee Paid - Upload Docs'**
  String get trackerStep2Title;

  /// No description provided for @trackerStep2Sub.
  ///
  /// In en, this message translates to:
  /// **'₹149.00 payment complete. Step 2 (Documents) unlocked.'**
  String get trackerStep2Sub;

  /// No description provided for @trackerStep3Title.
  ///
  /// In en, this message translates to:
  /// **'3. Documents Submitted'**
  String get trackerStep3Title;

  /// No description provided for @trackerStep3Sub.
  ///
  /// In en, this message translates to:
  /// **'Documents uploaded, awaiting admin review and approval.'**
  String get trackerStep3Sub;

  /// No description provided for @trackerStep4Title.
  ///
  /// In en, this message translates to:
  /// **'4. Documents Approved'**
  String get trackerStep4Title;

  /// No description provided for @trackerStep4Sub.
  ///
  /// In en, this message translates to:
  /// **'Documents approved! Step 3 (Video) unlocked.'**
  String get trackerStep4Sub;

  /// No description provided for @trackerStep5Title.
  ///
  /// In en, this message translates to:
  /// **'5. Video Submitted'**
  String get trackerStep5Title;

  /// No description provided for @trackerStep5Sub.
  ///
  /// In en, this message translates to:
  /// **'Shop premises video submitted, in final admin review.'**
  String get trackerStep5Sub;

  /// No description provided for @trackerStep6Title.
  ///
  /// In en, this message translates to:
  /// **'6. Business Verified'**
  String get trackerStep6Title;

  /// No description provided for @trackerStep6Sub.
  ///
  /// In en, this message translates to:
  /// **'Official Verified Merchant badge active.'**
  String get trackerStep6Sub;

  /// No description provided for @verificationProgress.
  ///
  /// In en, this message translates to:
  /// **'Verification Progress'**
  String get verificationProgress;

  /// No description provided for @rejectedFallbackDesc.
  ///
  /// In en, this message translates to:
  /// **'Verification rejected by admin review. Please contact support.'**
  String get rejectedFallbackDesc;

  /// No description provided for @reuploadFallbackDesc.
  ///
  /// In en, this message translates to:
  /// **'Re-upload required: Please record and submit a new premises video.'**
  String get reuploadFallbackDesc;

  /// No description provided for @expiredFallbackDesc.
  ///
  /// In en, this message translates to:
  /// **'Verification session expired. Please refresh to restart verification.'**
  String get expiredFallbackDesc;

  /// No description provided for @youAreHere.
  ///
  /// In en, this message translates to:
  /// **'You are here'**
  String get youAreHere;

  /// No description provided for @stateMismatchError.
  ///
  /// In en, this message translates to:
  /// **'State mismatch: Selected pin is in \"{detectedState}\", but you entered state \"{enteredState}\".'**
  String stateMismatchError(String detectedState, String enteredState);

  /// No description provided for @pincodeMismatchError.
  ///
  /// In en, this message translates to:
  /// **'Pincode mismatch: Pincode \"{enteredPin}\" belongs to a different postal region than the pinned location ({detectedPin}).'**
  String pincodeMismatchError(String enteredPin, String detectedPin);

  /// No description provided for @manualPinDriftWarning.
  ///
  /// In en, this message translates to:
  /// **'You placed the shop pin {distance} km away from your current GPS location. Please confirm this pin is your exact physical shop.'**
  String manualPinDriftWarning(String distance);

  /// No description provided for @locationMismatchError.
  ///
  /// In en, this message translates to:
  /// **'Location mismatch: Entered address is ~{distance} km from detected GPS. Please use \"Pin on Map\" to verify your exact shop location.'**
  String locationMismatchError(String distance);

  /// No description provided for @locationDistanceNotice.
  ///
  /// In en, this message translates to:
  /// **'Notice: Entered address is {distance} km from your GPS pin. Use Satellite Map Pin to fine-tune if needed.'**
  String locationDistanceNotice(String distance);

  /// No description provided for @districtMismatchNotice.
  ///
  /// In en, this message translates to:
  /// **'Notice: Detected district is \"{detectedDistrict}\", but you entered \"{enteredDistrict}\". Please verify on map.'**
  String districtMismatchNotice(
      String detectedDistrict, String enteredDistrict);

  /// No description provided for @manageSocialMediaLinks.
  ///
  /// In en, this message translates to:
  /// **'Manage Social Media Links'**
  String get manageSocialMediaLinks;

  /// No description provided for @refreshLiveLinks.
  ///
  /// In en, this message translates to:
  /// **'Refresh Live Links'**
  String get refreshLiveLinks;

  /// No description provided for @pleaseAddAtLeastOneSocialLink.
  ///
  /// In en, this message translates to:
  /// **'Please add at least one social media link before saving.'**
  String get pleaseAddAtLeastOneSocialLink;

  /// No description provided for @pleaseEnterValidLinkForPlatform.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid link for {platform}. Field cannot be blank.'**
  String pleaseEnterValidLinkForPlatform(String platform);

  /// No description provided for @loginSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Your login session has expired. Please log in again to save changes.'**
  String get loginSessionExpired;

  /// No description provided for @addSocialLinksBannerText.
  ///
  /// In en, this message translates to:
  /// **'Add up to 5 social media or website links. Official brand logos will be rendered at the footer of your public shop page!'**
  String get addSocialLinksBannerText;

  /// No description provided for @socialMediaLinksMax5.
  ///
  /// In en, this message translates to:
  /// **'Social Media Links (Max 5)'**
  String get socialMediaLinksMax5;

  /// No description provided for @socialLinksAddedCount.
  ///
  /// In en, this message translates to:
  /// **'{count}/5 Added'**
  String socialLinksAddedCount(Object count);

  /// No description provided for @noSocialLinksAddedYet.
  ///
  /// In en, this message translates to:
  /// **'No social media links added yet.\nTap \"+ Add Social Link\" below to get started!'**
  String get noSocialLinksAddedYet;

  /// No description provided for @addSocialLinkBtn.
  ///
  /// In en, this message translates to:
  /// **'+ Add Social Link'**
  String get addSocialLinkBtn;

  /// No description provided for @savingChanges.
  ///
  /// In en, this message translates to:
  /// **'Saving Changes...'**
  String get savingChanges;

  /// No description provided for @saveSocialLinks.
  ///
  /// In en, this message translates to:
  /// **'SAVE SOCIAL LINKS'**
  String get saveSocialLinks;

  /// No description provided for @noBusinessRegisteredYet.
  ///
  /// In en, this message translates to:
  /// **'No business registered yet'**
  String get noBusinessRegisteredYet;

  /// No description provided for @storeStatus.
  ///
  /// In en, this message translates to:
  /// **'Store Status'**
  String get storeStatus;

  /// No description provided for @currentlyOpenAcceptingOrders.
  ///
  /// In en, this message translates to:
  /// **'Currently Open & Accepting Orders'**
  String get currentlyOpenAcceptingOrders;

  /// No description provided for @currentlyClosed.
  ///
  /// In en, this message translates to:
  /// **'Currently Closed'**
  String get currentlyClosed;

  /// No description provided for @shopQrCode.
  ///
  /// In en, this message translates to:
  /// **'Shop QR Code'**
  String get shopQrCode;

  /// No description provided for @manageSubscriptionPlans.
  ///
  /// In en, this message translates to:
  /// **'Manage Subscription Plans'**
  String get manageSubscriptionPlans;

  /// No description provided for @paymentMethodsAndQr.
  ///
  /// In en, this message translates to:
  /// **'Payment Methods & QR'**
  String get paymentMethodsAndQr;

  /// No description provided for @socialLinksSettings.
  ///
  /// In en, this message translates to:
  /// **'Social Links Settings'**
  String get socialLinksSettings;

  /// No description provided for @businessQrCode.
  ///
  /// In en, this message translates to:
  /// **'Business QR Code'**
  String get businessQrCode;

  /// No description provided for @failedToShareQr.
  ///
  /// In en, this message translates to:
  /// **'Failed to share QR: {error}'**
  String failedToShareQr(String error);

  /// No description provided for @scanToViewBusinessProfile.
  ///
  /// In en, this message translates to:
  /// **'Scan to view business profile & catalog'**
  String get scanToViewBusinessProfile;

  /// No description provided for @poweredByDhondooTo.
  ///
  /// In en, this message translates to:
  /// **'Powered by Dhondoo To'**
  String get poweredByDhondooTo;

  /// No description provided for @shareQrCode.
  ///
  /// In en, this message translates to:
  /// **'Share QR Code'**
  String get shareQrCode;

  /// No description provided for @editProfileName.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile Name'**
  String get editProfileName;

  /// No description provided for @deploymentAndSystemVersion.
  ///
  /// In en, this message translates to:
  /// **'Deployment & System Version'**
  String get deploymentAndSystemVersion;

  /// No description provided for @updateAvailable.
  ///
  /// In en, this message translates to:
  /// **'Update Available 🚀'**
  String get updateAvailable;

  /// No description provided for @newDeploymentVersionReady.
  ///
  /// In en, this message translates to:
  /// **'A new deployment version is ready. Update now to access the latest features and fixes.'**
  String get newDeploymentVersionReady;

  /// No description provided for @checkForDeploymentUpdates.
  ///
  /// In en, this message translates to:
  /// **'Check for deployment updates'**
  String get checkForDeploymentUpdates;

  /// No description provided for @runningOlderCommitBuild.
  ///
  /// In en, this message translates to:
  /// **'You are running an older commit build.'**
  String get runningOlderCommitBuild;

  /// No description provided for @appRunningLatestDeployedBuild.
  ///
  /// In en, this message translates to:
  /// **'Your app/website is running the latest deployed commit build.'**
  String get appRunningLatestDeployedBuild;

  /// No description provided for @helpSupportHub.
  ///
  /// In en, this message translates to:
  /// **'Help & Support Hub'**
  String get helpSupportHub;

  /// No description provided for @howCanWeHelpYou.
  ///
  /// In en, this message translates to:
  /// **'How can we help you?'**
  String get howCanWeHelpYou;

  /// No description provided for @helpHubSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Connect with our support team or explore video guides & social channels.'**
  String get helpHubSubtitle;

  /// No description provided for @directSupportChannels.
  ///
  /// In en, this message translates to:
  /// **'Direct Support Channels'**
  String get directSupportChannels;

  /// No description provided for @officialVideoGuidesAndSocials.
  ///
  /// In en, this message translates to:
  /// **'Official Video Guides & Socials'**
  String get officialVideoGuidesAndSocials;

  /// No description provided for @whatsAppSupport.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp Support'**
  String get whatsAppSupport;

  /// No description provided for @whatsAppSupportSub.
  ///
  /// In en, this message translates to:
  /// **'Chat directly with our support team on WhatsApp'**
  String get whatsAppSupportSub;

  /// No description provided for @emailSupport.
  ///
  /// In en, this message translates to:
  /// **'Email Support'**
  String get emailSupport;

  /// No description provided for @emailSupportSub.
  ///
  /// In en, this message translates to:
  /// **'Send us a detailed message at dhondooto@gmail.com'**
  String get emailSupportSub;

  /// No description provided for @youTubeChannelAndGuides.
  ///
  /// In en, this message translates to:
  /// **'YouTube Channel & Guides'**
  String get youTubeChannelAndGuides;

  /// No description provided for @youTubeChannelSub.
  ///
  /// In en, this message translates to:
  /// **'Watch step-by-step video tutorials and app walkthroughs'**
  String get youTubeChannelSub;

  /// No description provided for @instagramHandle.
  ///
  /// In en, this message translates to:
  /// **'Instagram Handle'**
  String get instagramHandle;

  /// No description provided for @instagramHandleSub.
  ///
  /// In en, this message translates to:
  /// **'Follow us on Instagram for offers and updates (@whoami_amarjeet)'**
  String get instagramHandleSub;

  /// No description provided for @facebookPage.
  ///
  /// In en, this message translates to:
  /// **'Facebook Page'**
  String get facebookPage;

  /// No description provided for @facebookPageSub.
  ///
  /// In en, this message translates to:
  /// **'Connect with our Facebook community & announcements'**
  String get facebookPageSub;

  /// No description provided for @merchantSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'Merchant Subscriptions'**
  String get merchantSubscriptions;

  /// No description provided for @merchantFeatureOnly.
  ///
  /// In en, this message translates to:
  /// **'Merchant Feature Only'**
  String get merchantFeatureOnly;

  /// No description provided for @merchantFeatureOnlySub.
  ///
  /// In en, this message translates to:
  /// **'Subscription plans are designed for Shopkeepers & Business Owners to post unlimited products, reels, and services.'**
  String get merchantFeatureOnlySub;

  /// No description provided for @createBusinessRegisterShop.
  ///
  /// In en, this message translates to:
  /// **'Create Business / Register Shop'**
  String get createBusinessRegisterShop;

  /// No description provided for @subscriptionActivatedTitle.
  ///
  /// In en, this message translates to:
  /// **'Subscription Activated!'**
  String get subscriptionActivatedTitle;

  /// No description provided for @subscriptionActivatedContent.
  ///
  /// In en, this message translates to:
  /// **'Your payment succeeded and your subscription is now ACTIVE.'**
  String get subscriptionActivatedContent;

  /// No description provided for @paymentNotProcessed.
  ///
  /// In en, this message translates to:
  /// **'Payment Not Processed'**
  String get paymentNotProcessed;

  /// No description provided for @unlimitedSubscriptionPlans.
  ///
  /// In en, this message translates to:
  /// **'Unlimited Subscription Plans'**
  String get unlimitedSubscriptionPlans;

  /// No description provided for @unableToFetchPlanPrices.
  ///
  /// In en, this message translates to:
  /// **'We are unable to fetch plan prices from server. Please try again later.'**
  String get unableToFetchPlanPrices;

  /// No description provided for @officialVerifiedAccountSubInfo.
  ///
  /// In en, this message translates to:
  /// **'Official Verified Account: Subscription unlocks unlimited creation.'**
  String get officialVerifiedAccountSubInfo;

  /// No description provided for @unverifiedAccountSubInfo.
  ///
  /// In en, this message translates to:
  /// **'Unverified Account: Activate a subscription below to post beyond free limits!'**
  String get unverifiedAccountSubInfo;

  /// No description provided for @dailyPass24Hours.
  ///
  /// In en, this message translates to:
  /// **'DAILY PASS • 24 HOURS UNLIMITED'**
  String get dailyPass24Hours;

  /// No description provided for @dailyAccessPass.
  ///
  /// In en, this message translates to:
  /// **'Daily Access Pass'**
  String get dailyAccessPass;

  /// No description provided for @perDay.
  ///
  /// In en, this message translates to:
  /// **'/ day'**
  String get perDay;

  /// No description provided for @dailyPassFeature1.
  ///
  /// In en, this message translates to:
  /// **'24 Hours Unlimited Product, Service & Reel Posting'**
  String get dailyPassFeature1;

  /// No description provided for @dailyPassFeature2.
  ///
  /// In en, this message translates to:
  /// **'Post beyond free tier limits immediately'**
  String get dailyPassFeature2;

  /// No description provided for @dailyPassFeature3.
  ///
  /// In en, this message translates to:
  /// **'No long-term commitment required'**
  String get dailyPassFeature3;

  /// No description provided for @subscriptionActiveUntil.
  ///
  /// In en, this message translates to:
  /// **'SUBSCRIPTION ACTIVE (UNTIL {date})'**
  String subscriptionActiveUntil(String date);

  /// No description provided for @payAndActivateDailyPass.
  ///
  /// In en, this message translates to:
  /// **'PAY & ACTIVATE DAILY PASS (₹{price} / DAY)'**
  String payAndActivateDailyPass(String price);

  /// No description provided for @mostPopularBestValue.
  ///
  /// In en, this message translates to:
  /// **'MOST POPULAR • BEST VALUE'**
  String get mostPopularBestValue;

  /// No description provided for @monthlySubscription.
  ///
  /// In en, this message translates to:
  /// **'Monthly Subscription'**
  String get monthlySubscription;

  /// No description provided for @perMonth.
  ///
  /// In en, this message translates to:
  /// **'/ month'**
  String get perMonth;

  /// No description provided for @monthlyPassFeature1.
  ///
  /// In en, this message translates to:
  /// **'30 Days Unlimited Product, Service & Reel Posting'**
  String get monthlyPassFeature1;

  /// No description provided for @monthlyPassFeature2.
  ///
  /// In en, this message translates to:
  /// **'Create beyond free limits for 30 full days'**
  String get monthlyPassFeature2;

  /// No description provided for @monthlyPassFeature3.
  ///
  /// In en, this message translates to:
  /// **'Priority GPS Search & Feed placement'**
  String get monthlyPassFeature3;

  /// No description provided for @monthlyPassFeature4.
  ///
  /// In en, this message translates to:
  /// **'Direct Customer Order Management'**
  String get monthlyPassFeature4;

  /// No description provided for @payAndSubscribeMonthly.
  ///
  /// In en, this message translates to:
  /// **'PAY & SUBSCRIBE FOR ₹{price} / MONTH'**
  String payAndSubscribeMonthly(String price);

  /// No description provided for @unlimitedPlanBenefits.
  ///
  /// In en, this message translates to:
  /// **'UNLIMITED PLAN BENEFITS'**
  String get unlimitedPlanBenefits;

  /// No description provided for @unlimitedProductCreation.
  ///
  /// In en, this message translates to:
  /// **'Unlimited Product Creation'**
  String get unlimitedProductCreation;

  /// No description provided for @unlimitedProductCreationSub.
  ///
  /// In en, this message translates to:
  /// **'Add & showcase unlimited products on your storefront without limits.'**
  String get unlimitedProductCreationSub;

  /// No description provided for @unlimitedServiceCreation.
  ///
  /// In en, this message translates to:
  /// **'Unlimited Service Creation'**
  String get unlimitedServiceCreation;

  /// No description provided for @unlimitedServiceCreationSub.
  ///
  /// In en, this message translates to:
  /// **'Create and offer unlimited business services to local customers.'**
  String get unlimitedServiceCreationSub;

  /// No description provided for @unlimitedReelPosting.
  ///
  /// In en, this message translates to:
  /// **'Unlimited Reel Posting'**
  String get unlimitedReelPosting;

  /// No description provided for @unlimitedReelPostingSub.
  ///
  /// In en, this message translates to:
  /// **'Post unlimited promotional video reels to engage customers.'**
  String get unlimitedReelPostingSub;

  /// No description provided for @unlimitedOrderCreation.
  ///
  /// In en, this message translates to:
  /// **'Unlimited Order Creation'**
  String get unlimitedOrderCreation;

  /// No description provided for @unlimitedOrderCreationSub.
  ///
  /// In en, this message translates to:
  /// **'Accept and manage unlimited customer orders seamlessly.'**
  String get unlimitedOrderCreationSub;

  /// No description provided for @unlimitedReceiptCreation.
  ///
  /// In en, this message translates to:
  /// **'Unlimited Receipt Creation'**
  String get unlimitedReceiptCreation;

  /// No description provided for @unlimitedReceiptCreationSub.
  ///
  /// In en, this message translates to:
  /// **'Generate & share unlimited GST / digital sales receipts.'**
  String get unlimitedReceiptCreationSub;

  /// No description provided for @officialVerificationBadge.
  ///
  /// In en, this message translates to:
  /// **'OFFICIAL VERIFICATION'**
  String get officialVerificationBadge;

  /// No description provided for @businessVerificationPlan.
  ///
  /// In en, this message translates to:
  /// **'Business Verification Plan'**
  String get businessVerificationPlan;

  /// No description provided for @officialVerificationFeatures.
  ///
  /// In en, this message translates to:
  /// **'• Official Verified Checkmark Badge review\n• Full identity, GST/Document & Video validation\n• One-time verification processing fee'**
  String get officialVerificationFeatures;

  /// No description provided for @verifiedBusinessStatusSub.
  ///
  /// In en, this message translates to:
  /// **'Gain official verified merchant status after successful admin approval.'**
  String get verifiedBusinessStatusSub;

  /// No description provided for @identityEvidenceValidation.
  ///
  /// In en, this message translates to:
  /// **'Identity & Evidence Validation'**
  String get identityEvidenceValidation;

  /// No description provided for @identityEvidenceValidationSub.
  ///
  /// In en, this message translates to:
  /// **'Authenticates your business registration, address proof, and shop video.'**
  String get identityEvidenceValidationSub;

  /// No description provided for @trustCustomerConversion.
  ///
  /// In en, this message translates to:
  /// **'Trust & Customer Conversion'**
  String get trustCustomerConversion;

  /// No description provided for @trustCustomerConversionSub.
  ///
  /// In en, this message translates to:
  /// **'Build strong trust with nearby customers on GPS search and shop profile.'**
  String get trustCustomerConversionSub;

  /// No description provided for @verificationProcessingPolicy.
  ///
  /// In en, this message translates to:
  /// **'Verification Processing Policy'**
  String get verificationProcessingPolicy;

  /// No description provided for @verificationPolicySub.
  ///
  /// In en, this message translates to:
  /// **'The ₹{price} verification fee covers administrative review and validation. If the admin requests corrected evidence, you may resubmit documents without extra charge.'**
  String verificationPolicySub(String price);

  /// No description provided for @verificationProcessTitle.
  ///
  /// In en, this message translates to:
  /// **'Verification Process'**
  String get verificationProcessTitle;

  /// No description provided for @verificationStep1.
  ///
  /// In en, this message translates to:
  /// **'Review guidelines and terms.'**
  String get verificationStep1;

  /// No description provided for @verificationStep2.
  ///
  /// In en, this message translates to:
  /// **'Pay ₹{price} verification processing fee via Razorpay.'**
  String verificationStep2(String price);

  /// No description provided for @verificationStep3.
  ///
  /// In en, this message translates to:
  /// **'Submit business documents (GST/Registration/ID proof).'**
  String get verificationStep3;

  /// No description provided for @verificationStep4.
  ///
  /// In en, this message translates to:
  /// **'Once documents approved, upload 15-30s shop video.'**
  String get verificationStep4;

  /// No description provided for @verificationStep5.
  ///
  /// In en, this message translates to:
  /// **'Admin review & official business verification badge!'**
  String get verificationStep5;

  /// No description provided for @verificationGuidelinesAgreement.
  ///
  /// In en, this message translates to:
  /// **'I have read and understood the verification guidelines. I agree to submit required business documents and shop video for admin review.'**
  String get verificationGuidelinesAgreement;

  /// No description provided for @payAndContinueVerification.
  ///
  /// In en, this message translates to:
  /// **'Pay ₹{price} & Continue'**
  String payAndContinueVerification(String price);

  /// No description provided for @unverifiedBadge.
  ///
  /// In en, this message translates to:
  /// **'Unverified'**
  String get unverifiedBadge;

  /// No description provided for @upgradePlan.
  ///
  /// In en, this message translates to:
  /// **'UPGRADE PLAN ⚡'**
  String get upgradePlan;

  /// No description provided for @checkoutOrder.
  ///
  /// In en, this message translates to:
  /// **'Checkout Order'**
  String get checkoutOrder;

  /// No description provided for @selfPickup.
  ///
  /// In en, this message translates to:
  /// **'Self-Pickup 🏪'**
  String get selfPickup;

  /// No description provided for @selfPickupSelectedSub.
  ///
  /// In en, this message translates to:
  /// **'Self-Pickup Selected: Visit store directly to collect your order. No delivery fee! 🏪'**
  String get selfPickupSelectedSub;

  /// No description provided for @confirmAndPlaceOrder.
  ///
  /// In en, this message translates to:
  /// **'CONFIRM & PLACE ORDER 🚗💨'**
  String get confirmAndPlaceOrder;

  /// No description provided for @placePickupOrder.
  ///
  /// In en, this message translates to:
  /// **'PLACE PICKUP ORDER 🏪'**
  String get placePickupOrder;

  /// No description provided for @createNewReceiptAndOrder.
  ///
  /// In en, this message translates to:
  /// **'Create New Receipt & Order'**
  String get createNewReceiptAndOrder;

  /// No description provided for @orderItems.
  ///
  /// In en, this message translates to:
  /// **'Order Items'**
  String get orderItems;

  /// No description provided for @deliveryAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Delivery Address:'**
  String get deliveryAddressLabel;

  /// No description provided for @maps.
  ///
  /// In en, this message translates to:
  /// **'MAPS'**
  String get maps;

  /// No description provided for @acceptOrder.
  ///
  /// In en, this message translates to:
  /// **'Accept Order 🟢'**
  String get acceptOrder;

  /// No description provided for @rejectOrder.
  ///
  /// In en, this message translates to:
  /// **'Reject Order 🔴'**
  String get rejectOrder;

  /// No description provided for @confirmPayment.
  ///
  /// In en, this message translates to:
  /// **'Confirm Payment 🟢'**
  String get confirmPayment;

  /// No description provided for @cancelOrder.
  ///
  /// In en, this message translates to:
  /// **'Cancel Order 🔴'**
  String get cancelOrder;

  /// No description provided for @markReady.
  ///
  /// In en, this message translates to:
  /// **'Mark Ready 🟢'**
  String get markReady;

  /// No description provided for @confirmParcelReceived.
  ///
  /// In en, this message translates to:
  /// **'Confirm Parcel Received / Mark Delivered ✅'**
  String get confirmParcelReceived;

  /// No description provided for @noQrCodeOrUpiUploaded.
  ///
  /// In en, this message translates to:
  /// **'No QR code or UPI ID uploaded by shop yet.\nPlease pay directly using UPI ID or in person.'**
  String get noQrCodeOrUpiUploaded;

  /// No description provided for @scanAndPayWithUpiApps.
  ///
  /// In en, this message translates to:
  /// **'Scan & Pay with any UPI app (GPay, PhonePe, Paytm, BHIM)'**
  String get scanAndPayWithUpiApps;

  /// No description provided for @amountQr.
  ///
  /// In en, this message translates to:
  /// **'Amount QR'**
  String get amountQr;

  /// No description provided for @pleaseUpdateUpiDetailsFirst.
  ///
  /// In en, this message translates to:
  /// **'Please update your UPI ID payment details first before generating custom amount QR codes.'**
  String get pleaseUpdateUpiDetailsFirst;

  /// No description provided for @updateUpi.
  ///
  /// In en, this message translates to:
  /// **'Update UPI'**
  String get updateUpi;

  /// No description provided for @generateAmountQr.
  ///
  /// In en, this message translates to:
  /// **'Generate Amount QR'**
  String get generateAmountQr;

  /// No description provided for @enterCustomPayableAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter custom payable amount (₹). Scanning this QR will auto-populate the exact amount in customer\'s UPI app.'**
  String get enterCustomPayableAmount;

  /// No description provided for @payableAmountRupees.
  ///
  /// In en, this message translates to:
  /// **'Payable Amount (₹)'**
  String get payableAmountRupees;

  /// No description provided for @generateQrCode.
  ///
  /// In en, this message translates to:
  /// **'Generate QR Code'**
  String get generateQrCode;

  /// No description provided for @deleteSelectedMessagesConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete {count} selected message(s)?'**
  String deleteSelectedMessagesConfirm(Object count);

  /// No description provided for @deletedMessagesSuccess.
  ///
  /// In en, this message translates to:
  /// **'Deleted {count} message(s) successfully!'**
  String deletedMessagesSuccess(Object count);

  /// No description provided for @selectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Selected'**
  String selectedCount(Object count);

  /// No description provided for @copySelectedMessages.
  ///
  /// In en, this message translates to:
  /// **'Copy Selected Messages'**
  String get copySelectedMessages;

  /// No description provided for @deleteSelectedMessages.
  ///
  /// In en, this message translates to:
  /// **'Delete Selected Messages'**
  String get deleteSelectedMessages;

  /// No description provided for @selectMessages.
  ///
  /// In en, this message translates to:
  /// **'Select Messages'**
  String get selectMessages;

  /// No description provided for @statusUpdate.
  ///
  /// In en, this message translates to:
  /// **'Status Update'**
  String get statusUpdate;

  /// No description provided for @customPaymentAmount.
  ///
  /// In en, this message translates to:
  /// **'Custom Payment • ₹{amount}'**
  String customPaymentAmount(String amount);

  /// No description provided for @deleteShop.
  ///
  /// In en, this message translates to:
  /// **'Delete Shop'**
  String get deleteShop;

  /// No description provided for @subtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get subtotal;

  /// No description provided for @deliveryFee.
  ///
  /// In en, this message translates to:
  /// **'Delivery Fee'**
  String get deliveryFee;

  /// No description provided for @billedTo.
  ///
  /// In en, this message translates to:
  /// **'Billed To'**
  String get billedTo;

  /// No description provided for @priceHeader.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get priceHeader;

  /// No description provided for @totalHeader.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get totalHeader;

  /// No description provided for @qtyHeader.
  ///
  /// In en, this message translates to:
  /// **'QTY'**
  String get qtyHeader;

  /// No description provided for @receiptNo.
  ///
  /// In en, this message translates to:
  /// **'Receipt No:'**
  String get receiptNo;

  /// No description provided for @fulfillmentLabel.
  ///
  /// In en, this message translates to:
  /// **'Fulfillment:'**
  String get fulfillmentLabel;

  /// No description provided for @notesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes:'**
  String get notesLabel;

  /// No description provided for @dynamicGeneratedQrPreview.
  ///
  /// In en, this message translates to:
  /// **'Dynamic Generated QR Preview'**
  String get dynamicGeneratedQrPreview;

  /// No description provided for @pleaseEnterValidUpiFirst.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid UPI ID first to test payment launch.'**
  String get pleaseEnterValidUpiFirst;

  /// No description provided for @refreshQrCode.
  ///
  /// In en, this message translates to:
  /// **'Refresh QR Code'**
  String get refreshQrCode;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'Got It'**
  String get gotIt;

  /// No description provided for @openingTime.
  ///
  /// In en, this message translates to:
  /// **'Opening Time'**
  String get openingTime;

  /// No description provided for @closingTime.
  ///
  /// In en, this message translates to:
  /// **'Closing Time'**
  String get closingTime;

  /// No description provided for @acceptingCustomerOrders.
  ///
  /// In en, this message translates to:
  /// **'Accepting Customer Orders'**
  String get acceptingCustomerOrders;

  /// No description provided for @turnOnAcceptOrdersSub.
  ///
  /// In en, this message translates to:
  /// **'Turn on to accept customer orders through app.'**
  String get turnOnAcceptOrdersSub;

  /// No description provided for @autoOperationalStatus.
  ///
  /// In en, this message translates to:
  /// **'Auto Operational Status'**
  String get autoOperationalStatus;

  /// No description provided for @openNow.
  ///
  /// In en, this message translates to:
  /// **'OPEN NOW'**
  String get openNow;

  /// No description provided for @visitStorefront.
  ///
  /// In en, this message translates to:
  /// **'Visit Storefront'**
  String get visitStorefront;

  /// No description provided for @removeLogo.
  ///
  /// In en, this message translates to:
  /// **'Remove Logo'**
  String get removeLogo;

  /// No description provided for @stockAvailabilityStatus.
  ///
  /// In en, this message translates to:
  /// **'Stock Availability Status'**
  String get stockAvailabilityStatus;

  /// No description provided for @qualityTier.
  ///
  /// In en, this message translates to:
  /// **'Quality Tier'**
  String get qualityTier;

  /// No description provided for @displayBadge.
  ///
  /// In en, this message translates to:
  /// **'Display Badge'**
  String get displayBadge;

  /// No description provided for @suggestionTag.
  ///
  /// In en, this message translates to:
  /// **'Suggestion Tag'**
  String get suggestionTag;

  /// No description provided for @customDurationClock.
  ///
  /// In en, this message translates to:
  /// **'Custom Duration Clock'**
  String get customDurationClock;

  /// No description provided for @setDuration.
  ///
  /// In en, this message translates to:
  /// **'Set Duration'**
  String get setDuration;

  /// No description provided for @setCustomTimeRequired.
  ///
  /// In en, this message translates to:
  /// **'Set custom time required for this service:'**
  String get setCustomTimeRequired;

  /// No description provided for @deleteStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Status?'**
  String get deleteStatusTitle;

  /// No description provided for @deleteStatusConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to remove your live status?'**
  String get deleteStatusConfirm;

  /// No description provided for @dailyStatusRemoved.
  ///
  /// In en, this message translates to:
  /// **'Daily status removed'**
  String get dailyStatusRemoved;

  /// No description provided for @applyTextToCanvas.
  ///
  /// In en, this message translates to:
  /// **'Apply Text to Canvas'**
  String get applyTextToCanvas;

  /// No description provided for @fontStyle.
  ///
  /// In en, this message translates to:
  /// **'Font Style:'**
  String get fontStyle;

  /// No description provided for @textColor.
  ///
  /// In en, this message translates to:
  /// **'Text Color:'**
  String get textColor;

  /// No description provided for @textBackgroundTag.
  ///
  /// In en, this message translates to:
  /// **'Text Background Tag:'**
  String get textBackgroundTag;

  /// No description provided for @pleaseEnterStatusOrPhoto.
  ///
  /// In en, this message translates to:
  /// **'Please enter status text or attach a photo'**
  String get pleaseEnterStatusOrPhoto;

  /// No description provided for @dailyStatusPublished.
  ///
  /// In en, this message translates to:
  /// **'Daily Status published! Animated ring activated.'**
  String get dailyStatusPublished;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'as',
        'bn',
        'en',
        'gu',
        'hi',
        'kn',
        'ml',
        'mr',
        'or',
        'pa',
        'ta',
        'te',
        'ur'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'as':
      return AppLocalizationsAs();
    case 'bn':
      return AppLocalizationsBn();
    case 'en':
      return AppLocalizationsEn();
    case 'gu':
      return AppLocalizationsGu();
    case 'hi':
      return AppLocalizationsHi();
    case 'kn':
      return AppLocalizationsKn();
    case 'ml':
      return AppLocalizationsMl();
    case 'mr':
      return AppLocalizationsMr();
    case 'or':
      return AppLocalizationsOr();
    case 'pa':
      return AppLocalizationsPa();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
