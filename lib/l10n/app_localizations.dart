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
