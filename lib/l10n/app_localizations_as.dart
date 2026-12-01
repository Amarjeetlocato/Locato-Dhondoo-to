// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Assamese (`as`).
class AppLocalizationsAs extends AppLocalizations {
  AppLocalizationsAs([String locale = 'as']) : super(locale);

  @override
  String get otp => 'OTP';

  @override
  String get today => 'আজি';

  @override
  String get yesterday => 'কালি';

  @override
  String get buyProduct => 'সামগ্ৰী ক্ৰয় কৰক';

  @override
  String get bookService => 'সেৱা বুক কৰক';

  @override
  String get justNow => 'এইমাত্ৰ';

  @override
  String mAgo(int count) {
    return '$count মিনিট আগতে';
  }

  @override
  String hAgo(int count) {
    return '$count ঘণ্টা আগতে';
  }

  @override
  String get buyNow => 'এতিয়াই ক্ৰয় কৰক';

  @override
  String get watchNow => 'এতিয়াই চাওক';

  @override
  String get trackOrder => 'অৰ্ডাৰ ট্ৰেক কৰক';

  @override
  String get dismiss => 'অগ্ৰাহ্য কৰক';

  @override
  String get login => 'লগইন';

  @override
  String get logout => 'লগআউট';

  @override
  String get save => 'সংৰক্ষণ কৰক';

  @override
  String saveSomething(String name) {
    return '$name সংৰক্ষণ কৰক';
  }

  @override
  String get search => 'সন্ধান কৰক';

  @override
  String get home => 'গৃহ';

  @override
  String get settings => 'ছেটিংছ';

  @override
  String get notifications => 'অধিসূচনা';

  @override
  String get profile => 'প্ৰফাইল';

  @override
  String get followers => 'অনুসৰণকাৰী';

  @override
  String get following => 'অনুসৰণ কৰি আছে';

  @override
  String get follow => 'অনুসৰণ কৰক';

  @override
  String get viewShop => 'দোকানখন চাওক';

  @override
  String get addProduct => 'সামগ্ৰী যোগ কৰক';

  @override
  String get editProduct => 'সামগ্ৰী সম্পাদনা কৰক';

  @override
  String get addReel => 'ৰীল যোগ কৰক';

  @override
  String get editReel => 'ৰীল সম্পাদনা কৰক';

  @override
  String get addService => 'সেৱা যোগ কৰক';

  @override
  String get editService => 'সেৱা সম্পাদনা কৰক';

  @override
  String get chat => 'চেট';

  @override
  String get orders => 'অৰ্ডাৰ';

  @override
  String get dashboard => 'ডেশ্ববৰ্ড';

  @override
  String get reels => 'ৰীলচ';

  @override
  String get services => 'সেৱা';

  @override
  String get products => 'সামগ্ৰীসমূহ';

  @override
  String get shops => 'দোকানসমূহ';

  @override
  String get electronics => 'ইলেক্ট্ৰনিক্স';

  @override
  String get groceries => 'কিৰানা';

  @override
  String get vegetables => 'শাক-পাচলি';

  @override
  String get fruits => 'ফল-মূল';

  @override
  String get dairy => 'দুগ্ধজাত সামগ্ৰী';

  @override
  String get bakery => 'বেকাৰী';

  @override
  String get medicines => 'দৰব';

  @override
  String get fashion => 'ফেশ্বন';

  @override
  String get homeAppliances => 'ঘৰুৱা সঁজুলি';

  @override
  String get repairs => 'মেৰামতি';

  @override
  String get cancel => 'বাতিল কৰক';

  @override
  String get delete => 'মচি পেলাওক';

  @override
  String get copy => 'কপি কৰক';

  @override
  String get retry => 'পুনৰ চেষ্টা কৰক';

  @override
  String get loading => 'লোড হৈ আছে...';

  @override
  String get pleaseWait => 'অনুগ্ৰহ কৰি অপেক্ষা কৰক';

  @override
  String get fetchingData => 'তথ্য আহৰণ কৰি থকা হৈছে...';

  @override
  String get processing => 'প্ৰক্ৰিয়াকৰণ হৈ আছে...';

  @override
  String get uploading => 'আপলোড কৰি থকা হৈছে...';

  @override
  String get downloading => 'ডাউনলোড কৰি থকা হৈছে...';

  @override
  String get searching => 'সন্ধান কৰি থকা হৈছে...';

  @override
  String get creatingShop => 'দোকান সৃষ্টি কৰি থকা হৈছে...';

  @override
  String get creatingProduct => 'সামগ্ৰী সৃষ্টি কৰি থকা হৈছে...';

  @override
  String get saving => 'সংৰক্ষণ কৰি থকা হৈছে...';

  @override
  String get updating => 'আপডেইট কৰি থকা হৈছে...';

  @override
  String get deleting => 'মচি থকা হৈছে...';

  @override
  String get noDataFound => 'কোনো তথ্য পোৱা নগ’ল';

  @override
  String get somethingWentWrong => 'কিবা ভুল হৈছে';

  @override
  String get successfullyUpdated => 'সফলভাৱে আপডেইট কৰা হ’ল';

  @override
  String hello(String name) {
    return 'নমস্কাৰ $name';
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
      other: '$countString জন অনুসৰণকাৰী',
      one: '১ জন অনুসৰণকাৰী',
      zero: 'কোনো অনুসৰণকাৰী নাই',
    );
    return '$_temp0';
  }

  @override
  String get productName => 'সামগ্ৰীৰ নাম';

  @override
  String get quantity => 'পৰিমাণ';

  @override
  String get unit => 'একক';

  @override
  String get username => 'ব্যৱহাৰকাৰীৰ নাম';

  @override
  String get email => 'ইমেইল';

  @override
  String get password => 'পাছৱৰ্ড';

  @override
  String get confirmPassword => 'পাছৱৰ্ড নিশ্চিত কৰক';

  @override
  String get createAccount => 'একাউণ্ট সৃষ্টি কৰক';

  @override
  String get alreadyHaveAccount => 'ইতিমধ্যে একাউণ্ট আছে নেকি? ছাইন ইন কৰক';

  @override
  String get verification => 'যাচাইকৰণ';

  @override
  String get registration => 'পঞ্জীয়ন';

  @override
  String get otpSent => 'ইমেইললৈ OTP পঠিওৱা হৈছে';

  @override
  String get verify => 'যাচাই কৰক';

  @override
  String get editDetails => 'বিৱৰণ সম্পাদনা কৰক';

  @override
  String get forgotPassword => 'পাছৱৰ্ড পাহৰিলে নেকি?';

  @override
  String get sendResetCode => 'ৰিছেট ক’ড পঠাওক';

  @override
  String get otpCode => 'OTP ক’ড';

  @override
  String get selectLanguage => 'ভাষা বাছনি কৰক';

  @override
  String get shoppingCart => 'শ্বপিং কাৰ্ট';

  @override
  String get startShopping => 'শ্বপিং আৰম্ভ কৰক';

  @override
  String get totalAmount => 'মুঠ ধন';

  @override
  String get deliveryAddress => 'ডেলিভাৰী ঠিকনা';

  @override
  String get placeOrder => 'অৰ্ডাৰ দিয়ক';

  @override
  String get clearCart => 'কাৰ্ট খালী কৰক';

  @override
  String get createShoppingList => 'শ্বপিং তালিকা সৃষ্টি কৰক';

  @override
  String get manualEntry => 'মেনুৱেল এণ্ট্ৰি';

  @override
  String get qty => 'পৰিমাণ';

  @override
  String get addItem => 'সামগ্ৰী যোগ কৰক';

  @override
  String get editItem => 'সামগ্ৰী সম্পাদনা কৰক';

  @override
  String get update => 'আপডেইট কৰক';

  @override
  String get viewProfile => 'প্ৰফাইল চাওক';

  @override
  String get blockUser => 'ব্লক কৰক';

  @override
  String get clearChat => 'চেট মচি পেলাওক';

  @override
  String get savedMessages => 'সংৰক্ষিত বাৰ্তা';

  @override
  String get galleryVideo => 'গেলেৰীৰ ভিডিঅ’';

  @override
  String get galleryImageTest => 'গেলেৰীৰ ছবি পৰীক্ষা';

  @override
  String get cloudinaryUploadTest => 'Cloudinary আপলোড পৰীক্ষা';

  @override
  String get cropImage => 'ছবি ক্ৰপ কৰক';

  @override
  String get sessionExpired => 'ছেচনৰ সময় শেষ হৈছে';

  @override
  String get appRecovery => 'এপ্‌ ৰিকভাৰী';

  @override
  String get nearbyLocation => 'ওচৰৰ অৱস্থান';

  @override
  String get refreshFeed => 'ফিড ৰিফ্ৰেছ কৰক';

  @override
  String get retryNow => 'এতিয়াই পুনৰ চেষ্টা কৰক';

  @override
  String get notificationOrder => 'অৰ্ডাৰ';

  @override
  String get notificationChat => 'চেট';

  @override
  String get notificationShop => 'দোকান';

  @override
  String get notificationProduct => 'সামগ্ৰী';

  @override
  String get notificationReel => 'ৰীল';

  @override
  String get notificationService => 'সেৱা';

  @override
  String notificationFollow(String name) {
    return '$name-এ আপোনাক অনুসৰণ কৰিবলৈ আৰম্ভ কৰিছে';
  }

  @override
  String get notificationAdmin => 'এডমিন';

  @override
  String get notificationSystem => 'ছিষ্টেম';

  @override
  String get notificationPromotion => 'প্ৰচাৰ';

  @override
  String get notificationShopCreated => 'দোকান সৃষ্টি কৰা হ’ল';

  @override
  String get notificationShopOpened => 'দোকান খোলা হ’ল';

  @override
  String get notificationShopClosed => 'দোকান বন্ধ কৰা হ’ল';

  @override
  String get notificationProductHidden => 'পণ্য লুকুৱাই থোৱা হৈছে';

  @override
  String get notificationProductOutOfStock => 'ষ্টক শেষ';

  @override
  String get notificationProductBackInStock => 'পুনৰ ষ্টকত উপলব্ধ';

  @override
  String get notificationNewService => 'নতুন সেৱা';

  @override
  String get notificationServiceUnavailable => 'সেৱা উপলব্ধ নহয়';

  @override
  String get notificationServiceAvailable => 'সেৱা উপলব্ধ';

  @override
  String get notificationNewReel => 'নতুন ৰীল';

  @override
  String get notificationReelFeatured => 'ৰীল ফিচাৰ্ড কৰা হৈছে';

  @override
  String get notificationReelUpdated => 'ৰীল আপডেইট কৰা হ’ল';

  @override
  String get notificationChatMessage => 'নতুন বাৰ্তা';

  @override
  String get notificationChatSharedShop => 'শ্বেয়াৰ কৰা দোকান';

  @override
  String get notificationChatSharedProduct => 'শ্বেয়াৰ কৰা সামগ্ৰী';

  @override
  String get notificationChatSharedService => 'শ্বেয়াৰ কৰা সেৱা';

  @override
  String get notificationChatSharedReel => 'শ্বেয়াৰ কৰা ৰীল';

  @override
  String get notificationOrderCreated => 'অৰ্ডাৰ দিয়া হ’ল';

  @override
  String get notificationOrderAccepted => 'অৰ্ডাৰ গ্ৰহণ কৰা হ’ল';

  @override
  String get notificationOrderCompleted => 'অৰ্ডাৰ সম্পূৰ্ণ হ’ল';

  @override
  String get notificationOrderCancelled => 'অৰ্ডাৰ বাতিল কৰা হৈছে';

  @override
  String notificationNewProductMessage(String productName, String price) {
    return '$productName @ ₹$price';
  }

  @override
  String get loginFailed => 'লগইন বিফল হৈছে';

  @override
  String get registrationFailed => 'পঞ্জীয়ন বিফল হৈছে';

  @override
  String get required => 'অপৰিহাৰ্য';

  @override
  String get invalid => 'অৱৈধ';

  @override
  String get min8Chars => 'নূন্যতম ৮টা আখৰ';

  @override
  String get cartEmpty => 'আপোনাৰ কাৰ্ট খালী';

  @override
  String get shop => 'দোকান';

  @override
  String get addNote => 'টোকা এটা যোগ কৰক (ঐচ্ছিক)';

  @override
  String get orderPlacedSuccess => 'অৰ্ডাৰ সফলতাৰে দিয়া হ’ল!';

  @override
  String get orderFailed => 'অৰ্ডাৰ দিয়াত বিফল';

  @override
  String get enterAddress => 'অনুগ্ৰহ কৰি ডেলিভাৰী ঠিকনা লিখক';

  @override
  String get changeLogo => 'লোগো সলনি কৰক';

  @override
  String get changeEmail => 'ইমেইল সলনি কৰক';

  @override
  String get changePassword => 'পাছৱৰ্ড সলনি কৰক';

  @override
  String get viewAnalytics => 'বিশ্লেষণ চাওক';

  @override
  String get manageShop => 'দোকান পৰিচালনা কৰক';

  @override
  String get createShop => 'দোকান সৃষ্টি কৰক';

  @override
  String get yourReels => 'আপোনাৰ ৰীলচ';

  @override
  String get yourOrders => 'আপোনাৰ অৰ্ডাৰ';

  @override
  String get yourProducts => 'আপোনাৰ সামগ্ৰী';

  @override
  String get yourServices => 'আপোনাৰ সেৱা';

  @override
  String get language => 'ভাষা';

  @override
  String get developerTools => 'ডেভেলপাৰ সঁজুলি';

  @override
  String get deleteAccount => 'একাউণ্ট মচি পেলাওক';

  @override
  String get signOut => 'ছাইন আউট';

  @override
  String get cameraNotSupported => 'ৱেবত কেমেৰা সমৰ্থিত নহয়';

  @override
  String get failedToSaveProduct => 'সামগ্ৰী সংৰক্ষণ কৰাত বিফল';

  @override
  String get priceWithCurrency => 'মূল্য (₹)';

  @override
  String priceDisplay(String price) {
    return '₹$price';
  }

  @override
  String get errorPickingImage => 'ছবি বাছনিত ত্ৰুটি';

  @override
  String get errorPickingVideo => 'ভিডিঅ’ বাছনিত ত্ৰুটি';

  @override
  String get pageNotFound => 'পৃষ্ঠা পোৱা নগ’ল';

  @override
  String get goHome => 'গৃহলৈ যাওক';

  @override
  String get noData => 'কোনো তথ্য নাই';

  @override
  String get ok => 'ঠিক আছে';

  @override
  String get stayInApp => 'এপ্‌তে থাকক';

  @override
  String get openWebVersion => 'ৱেব সংস্কৰণ খোলক';

  @override
  String get locationUpdated => 'অৱস্থান সফলভাৱে আপডেইট কৰা হ’ল';

  @override
  String get refreshingFeed => 'ফিড ৰিফ্ৰেছ হৈ আছে...';

  @override
  String get feedUpdated => 'ফিড আপডেইট কৰা হ’ল!';

  @override
  String addedToCart(String name) {
    return '$name কাৰ্টত যোগ কৰা হ’ল';
  }

  @override
  String get passwordsDoNotMatch => 'পাছৱৰ্ডৰ মিল নাই';

  @override
  String get otpSentEmail => 'আপোনাৰ ইমেইললৈ OTP পঠিওৱা হৈছে';

  @override
  String get otpExact6Digits => 'OTP ঠিক ৬টা সংখ্যাৰ হ’ব লাগিব';

  @override
  String get copiedToClipboard => 'ক্লিপবোৰ্ডত কপি কৰা হ’ল';

  @override
  String get contactInfo => 'যোগাযোগৰ বিৱৰণ';

  @override
  String get direction => 'দিশ';

  @override
  String distanceKm(String distance) {
    return '$distance কিমি';
  }

  @override
  String get about => 'বিষয়ে';

  @override
  String get markAllAsRead => 'সকলো পঢ়া বুলি চিহ্নিত কৰক';

  @override
  String get noNotifications => 'এতিয়ালৈকে কোনো অধিসূচনা নাই';

  @override
  String get activityLog => 'কাৰ্যকলাপৰ লগ';

  @override
  String get noActivity => 'এতিয়ালৈকে কোনো কাৰ্যকলাপ নাই';

  @override
  String get accept => 'গ্ৰহণ কৰক';

  @override
  String get reject => 'প্ৰত্যাখ্যান কৰক';

  @override
  String get startPreparing => 'প্ৰস্তুতি আৰম্ভ কৰক';

  @override
  String get readyForDelivery => 'ডেলিভাৰীৰ বাবে সাজু';

  @override
  String get markDelivered => 'ডেলিভাৰী কৰা হ’ল';

  @override
  String get newReel => 'নতুন ৰীল';

  @override
  String get shopTimings => 'দোকানৰ সময়সূচী';

  @override
  String get opening => 'খোলৰ সময়';

  @override
  String get closing => 'বন্ধৰ সময়';

  @override
  String get fetchingLocation => 'অৱস্থান লোৱা হৈ আছে...';

  @override
  String get nearbyShops => 'ওচৰৰ দোকান';

  @override
  String get noShopsNearby => 'ওচৰত কোনো দোকান পোৱা নগ’ল';

  @override
  String get exploreMore => 'অধিক অন্বেষণ কৰক';

  @override
  String get muteNotifications => 'অধিসূচনা নিঃশব্দ কৰক';

  @override
  String get mediaLinksDocs => 'মিডিয়া, লিংক আৰু নথিপত্ৰ';

  @override
  String get starredMessages => 'তাৰকা চিহ্নিত বাৰ্তা';

  @override
  String get reportUser => 'ৰিপৰ্ট কৰক';

  @override
  String get reportContent => 'সমল ৰিপৰ্ট কৰক';

  @override
  String get whyReporting => 'আপুনি কিয় এইটো ৰিপৰ্ট কৰিছে?';

  @override
  String get additionalDetailsOptional => 'অতিৰিক্ত বিৱৰণ (ঐচ্ছিক)';

  @override
  String get reportSubmittedSuccessfully => 'ৰিপৰ্ট সফলতাৰে জমা দিয়া হ’ল';

  @override
  String get deleteChat => 'চেট মচি পেলাওক';

  @override
  String get successful => 'সফল';

  @override
  String get replyingTo => 'উত্তৰ দি আছে';

  @override
  String get explore => 'অন্বেষণ';

  @override
  String get messages => 'বাৰ্তা';

  @override
  String get unread => 'নপঢ়া বাৰ্তা';

  @override
  String get favorites => 'প্ৰিয়';

  @override
  String get all => 'সকলো';

  @override
  String get business => 'ব্যৱসায়';

  @override
  String get noMessagesYet => 'এতিয়ালৈকে কোনো বাৰ্তা নাই';

  @override
  String get startConversation =>
      'কথা আৰম্ভ কৰিবলৈ দোকান বা ব্যৱহাৰকাৰী বিচাৰক।';

  @override
  String get searchPeopleMessages => 'ব্যক্তি বা বাৰ্তা বিচাৰক';

  @override
  String get typing => 'টাইপ কৰি আছে...';

  @override
  String get online => 'অনলাইন';

  @override
  String get failedToSaveService => 'সেৱা সংৰক্ষণ কৰাত বিফল';

  @override
  String get promoVideo => 'প্ৰ’ম’ ভিডিঅ’';

  @override
  String get serviceName => 'সেৱাৰ নাম';

  @override
  String get duration => 'সময়সীমা';

  @override
  String get suggestions => 'পৰামৰ্শ';

  @override
  String get badges => 'বেজ';

  @override
  String get offline => 'অফলাইন';

  @override
  String lastSeen(String time) {
    return 'শেষবাৰ দেখা গৈছিল $time';
  }

  @override
  String get seen => 'চোৱা হৈছে';

  @override
  String get delivered => 'ডেলিভাৰ কৰা হ’ল';

  @override
  String get sending => 'পঠাই থকা হৈছে...';

  @override
  String get reply => 'উত্তৰ দিয়ক';

  @override
  String get forward => 'আগবঢ়াই দিয়ক';

  @override
  String get searchMessages => 'বাৰ্তা বিচাৰক';

  @override
  String get media => 'মিডিয়া';

  @override
  String get documents => 'নথিপত্ৰ';

  @override
  String get camera => 'কেমেৰা';

  @override
  String get gallery => 'গেলেৰী';

  @override
  String get validationRequired => 'ক্ষেত্ৰটো প্ৰয়োজনীয়';

  @override
  String get validationInvalidEmail => 'অৱৈধ ইমেইল';

  @override
  String get validationInvalidPhone => 'অৱৈধ ফোন';

  @override
  String get validationPasswordShort => 'পাছৱৰ্ড অতি চুটি';

  @override
  String get validationNameRequired => 'নাম অপৰিহাৰ্য';

  @override
  String get validationSelectCategory => 'শ্ৰেণী বাছনি কৰক';

  @override
  String get validationSelectLocation => 'অৱস্থান বাছনি কৰক';

  @override
  String get validationEnterQuantity => 'পৰিমাণ লিখক';

  @override
  String get validationEnterPrice => 'দাম লিখক';

  @override
  String get errorNetwork => 'নেটৱৰ্ক ত্ৰুটি';

  @override
  String get errorUnauthorized => 'অননুমোদিত';

  @override
  String get errorServerOffline =>
      'ছাৰ্ভাৰ অফলাইন হৈ আছে। আমি সংযোগ কৰিবলৈ চেষ্টা কৰি আছো...';

  @override
  String get errorTimeout => 'অনুৰোধৰ সময় উকলি গ’ল';

  @override
  String get errorConnection => 'ইণ্টাৰনেট সংযোগ নাই বা ছাৰ্ভাৰ পোৱা নগ’ল';

  @override
  String get errorUserNotFound => 'ব্যৱহাৰকাৰী পোৱা নগ’ল';

  @override
  String get errorInvalidOtp => 'অৱৈধ OTP';

  @override
  String get errorShopClosed => 'দোকানখন বৰ্তমান বন্ধ';

  @override
  String get errorOutOfStock => 'ষ্টক শেষ হৈছে';

  @override
  String get errorInvalidCredentials => 'অৱৈধ ইমেইল বা পাছৱৰ্ড';

  @override
  String get errorEmailExists => 'এই ইমেইলটো ইতিমধ্যে আছে';

  @override
  String get errorWeakPassword => 'পাছৱৰ্ডটো অতি দুৰ্বল';

  @override
  String get errorPermissionDenied => 'অনুমতি নাই';

  @override
  String get errorNotFound => 'উৎস বিচাৰি পোৱা নগ’ল';

  @override
  String get errorInternal => 'আভ্যন্তৰীণ ছাৰ্ভাৰ ত্ৰুটি';

  @override
  String notificationNewMessage(String name) {
    return '$nameৰ পৰা নতুন বাৰ্তা';
  }

  @override
  String notificationNewProduct(String shopName) {
    return '$shopName-এ এটা নতুন সামগ্ৰী যোগ কৰিছে';
  }

  @override
  String get notificationOrderReceived => 'নতুন অৰ্ডাৰ পোৱা গ’ল!';

  @override
  String get notificationOrderConfirmed => 'আপোনাৰ অৰ্ডাৰ নিশ্চিত কৰা হৈছে';

  @override
  String get notificationPaymentSuccess => 'পৰিশোধ সফল হ’ল';

  @override
  String get cameraNotSupportedOnWeb =>
      'ৱেবত কেমেৰা সমৰ্থিত নহয়। অনুগ্ৰহ কৰি ফিজিকেল ডিভাইচত পৰীক্ষা কৰক।';

  @override
  String errorUsingCamera(String error) {
    return 'কেমেৰা ব্যৱহাৰ কৰাত ত্ৰুটি: $error';
  }

  @override
  String get scanner => 'স্কেনাৰ';

  @override
  String get updateGpsLocation => 'GPS অৱস্থান আপডেইট কৰক';

  @override
  String get nearby => 'ওচৰত';

  @override
  String updateFailed(String error) {
    return 'আপডেইট বিফল হৈছে: $error';
  }

  @override
  String errorWithDetails(String error) {
    return 'ত্ৰুটি: $error';
  }

  @override
  String get confirmClearCart =>
      'আপুনি সঁচাকৈয়ে সকলো সামগ্ৰী আঁতৰাব বিচাৰে নেকি?';

  @override
  String addedToCartSuccess(String name) {
    return '$name কাৰ্টত যোগ কৰা হ’ল!';
  }

  @override
  String failedToAddToCart(String error) {
    return 'কাৰ্টত যোগ কৰাত বিফল: $error';
  }

  @override
  String failedToUpdateQuantity(String error) {
    return 'পৰিমাণ আপডেইট কৰাত বিফল: $error';
  }

  @override
  String get downloadStarted => 'ডাউনলোড আৰম্ভ হৈছে...';

  @override
  String sharedTo(String name) {
    return '$nameলৈ শ্বেয়াৰ কৰা হ’ল';
  }

  @override
  String get shareToChat => 'চেটত শ্বেয়াৰ কৰক';

  @override
  String get send => 'পঠাওক';

  @override
  String get viewReel => 'ৰীল চাওক';

  @override
  String get reportReel => 'ৰীল ৰিপৰ্ট কৰক';

  @override
  String get saveReel => 'ৰীল সংৰক্ষণ কৰক';

  @override
  String get editReelPost => 'ৰীল সম্পাদনা কৰক';

  @override
  String get whoCanComment => 'আপোনাৰ পোষ্টত কোনে মন্তব্য কৰিব পাৰিব?';

  @override
  String get editPrivacy => 'গোপনীয়তা সম্পাদনা কৰক';

  @override
  String get moveToArchive => 'আৰ্কাইভলৈ নিওক';

  @override
  String get moveToTrash => 'ট্ৰেছলৈ নিওক';

  @override
  String get trashDeletionNotice =>
      'ট্ৰেছত থকা সামগ্ৰীসমূহ ৩০ দিনৰ পিছত মচি দিয়া হ’ব।';

  @override
  String get turnOffStars => 'এই পোষ্টৰ বাবে ষ্টাৰ অফ কৰক';

  @override
  String get turnOffNotifications => 'এই পোষ্টৰ বাবে অধিসূচনা অফ কৰক';

  @override
  String get copyLink => 'লিংক কপি কৰক';

  @override
  String get sharePartnershipCode => 'পাৰ্টনাৰশ্বিপ বিজ্ঞাপন ক’ড শ্বেয়াৰ কৰক';

  @override
  String get locatoCreator => 'Dhondoo To ক্ৰিয়েটৰ';

  @override
  String get viewProduct => 'সামগ্ৰী চাওক';

  @override
  String get cameraTest => 'কেমেৰা পৰীক্ষা';

  @override
  String get openCamera => 'কেমেৰা খোলক';

  @override
  String get imagePreviewNotAvailable => 'ৱেবত ছবি প্ৰিভিউ উপলব্ধ নহয়';

  @override
  String get metadata => 'মেটাডেটা';

  @override
  String get retakePhoto => 'পুনৰ ছবি তোলক';

  @override
  String get capturePhoto => 'ছবি তোলক';

  @override
  String get recordVideo => 'ভিডিঅ’ ৰেকৰ্ড কৰক';

  @override
  String get retake => 'পুনৰ লওক';

  @override
  String get upload => 'আপলোড কৰক';

  @override
  String get uploadingToCloudinary => 'Cloudinary-ত আপলোড হৈ আছে...';

  @override
  String get uploadResult => 'আপলোডৰ ফলাফল';

  @override
  String get startNewTest => 'নতুন পৰীক্ষা আৰম্ভ কৰক';

  @override
  String get mediaDiagnostics => 'মিডিয়া ডায়গ্ৰনষ্টিকচ';

  @override
  String get permissionsStatus => 'অনুমতিৰ স্থিতি';

  @override
  String get deviceInformation => 'সঁজুলিৰ তথ্য';

  @override
  String get refreshDiagnostics => 'ৰিফ্ৰেছ কৰক';

  @override
  String get reset => 'ৰিছেট';

  @override
  String get videoRecordingTest => 'ভিডিঅ’ ৰেকৰ্ডিং পৰীক্ষা';

  @override
  String get recordAgain => 'পুনৰ ৰেকৰ্ড কৰক';

  @override
  String get notificationSettings => 'অধিসূচনা ছেটিংছ';

  @override
  String get alerts => 'সতৰ্কবাণী';

  @override
  String get orderNotifications => 'অৰ্ডাৰ অধিসূচনা';

  @override
  String get orderNotificationsSub => 'আপোনাৰ অৰ্ডাৰ সম্পৰ্কীয় আপডেট';

  @override
  String get chatNotifications => 'চেট অধিসূচনা';

  @override
  String get chatNotificationsSub =>
      'দোকান আৰু ব্যৱহাৰকাৰীৰ পৰা পোনপটীয়া বাৰ্তা';

  @override
  String get reelNotifications => 'ৰীল অধিসূচনা';

  @override
  String get reelNotificationsSub => 'আপুনি অনুসৰণ কৰা চেনেলৰ পৰা নতুন ৰীল';

  @override
  String get shopping => 'শ্বপিং';

  @override
  String get productUpdates => 'সামগ্ৰীৰ আপডেট';

  @override
  String get productUpdatesSub => 'মূল্য হ্ৰাস আৰু নতুন সামগ্ৰী';

  @override
  String get shopUpdates => 'দোকানৰ আপডেট';

  @override
  String get shopUpdatesSub => 'দোকানৰ পৰা ঘোষণা';

  @override
  String get other => 'অন্যান্য';

  @override
  String get promotions => 'প্ৰচাৰসমূহ';

  @override
  String get promotionsSub => 'বিশেষ অফাৰ আৰু ৰেহাই';

  @override
  String get followersNotification => 'অনুসৰণকাৰীৰ অধিসূচনা';

  @override
  String get followersNotificationSub => 'যেতিয়া কোনোবাই আপোনাক অনুসৰণ কৰে';

  @override
  String get adminMessages => 'এডমিন বাৰ্তা';

  @override
  String get adminMessagesSub => 'Dhondoo To’ৰ পৰা গুৰুত্বপূৰ্ণ আপডেট';

  @override
  String get markAsRead => 'পঢ়া বুলি চিহ্নিত কৰক';

  @override
  String get total => 'মুঠ';

  @override
  String get comments => 'মন্তব্য';

  @override
  String get noCommentsYet => 'ৰীলৰ মন্তব্যসমূহ ইয়াত দেখা যাব';

  @override
  String get failedToPostReel => 'ৰীল পোষ্ট কৰাত বিফল';

  @override
  String get selectVideo => 'ভিডিঅ’ বাছনি কৰক';

  @override
  String get thumbnail => 'থাম্বনেইল';

  @override
  String get writeCaption => 'কেপচন লিখক...';

  @override
  String get category => 'শ্ৰেণী';

  @override
  String get share => 'শ্বেয়াৰ';

  @override
  String get noShareOptions => 'শ্বেয়াৰ কৰাৰ বিকল্পসমূহ ইয়াত দেখা যাব';

  @override
  String get reelLinkCopied => 'ৰীল লিংক ক্লিপবোৰ্ডত কপি কৰা হ’ল!';

  @override
  String get linkCopied => 'লিংক কপি কৰা হ’ল!';

  @override
  String get logoUpdated => 'লোগো সফলতাৰে আপডেইট কৰা হ’ল';

  @override
  String failedToUpdateLogo(String error) {
    return 'লোগো আপডেইট কৰাত বিফল: $error';
  }

  @override
  String get bannerUpdated => 'ব্যানাৰ সফলতাৰে আপডেইট কৰা হ’ল';

  @override
  String failedToUpdateBanner(String error) {
    return 'ব্যানাৰ আপডেইট কৰাত বিফল: $error';
  }

  @override
  String get themeModeSystem => 'থীম ম’ড ছিষ্টেম ছেটিংছ অনুসৰি হ’ব';

  @override
  String errorLoadingAccount(String error) {
    return 'একাউণ্ট লোড কৰাত ত্ৰুটি: $error';
  }

  @override
  String failedToUpdateEmail(String error) {
    return 'ইমেইল আপডেইট কৰাত বিফল: $error';
  }

  @override
  String get confirmDeleteAccount =>
      'আপুনি সঁচাকৈয়ে একাউণ্টটো মচিব বিচাৰে নেকি? এইটো স্থায়ী সিদ্ধান্ত।';

  @override
  String get createShopFirst => 'প্ৰথমে আপুনি দোকানখন সৃষ্টি কৰিব লাগিব';

  @override
  String get fillRequiredFields => 'প্ৰয়োজনীয় ক্ষেত্ৰসমূহ পূৰণ কৰক';

  @override
  String get productImages => 'সামগ্ৰীৰ ছবি';

  @override
  String get videoAndCaptionRequired => 'ভিডিঅ’ আৰু কেপচন প্ৰয়োজনীয়';

  @override
  String get mediaAssets => 'মিডিয়া সম্পদ';

  @override
  String get locationPermissionRequired =>
      'দোকান সৃষ্টি কৰিবলৈ অনুগ্ৰহ কৰি অৱস্থানৰ অনুমতি দিয়ক';

  @override
  String get shopDetails => 'দোকানৰ বিৱৰণ';

  @override
  String get addressInformation => 'ঠিকনাৰ তথ্য';

  @override
  String get operationalSettings => 'পৰিচালন সংক্ৰান্তীয় ছেটিংছ';

  @override
  String get open => 'খোলা';

  @override
  String get closed => 'বন্ধ';

  @override
  String get autoTimeBased => 'স্বয়ংক্ৰিয় (সময় ভিত্তিক)';

  @override
  String get acceptingOrders => 'অৰ্ডাৰ গ্ৰহণ কৰি থকা হৈছে';

  @override
  String get allowPlaceOrders => 'গ্ৰাহকক অৰ্ডাৰ দিয়াৰ অনুমতি দিয়ক';

  @override
  String get autoMode => 'স্বয়ংক্ৰিয় ম’ড';

  @override
  String get autoModeDescription => 'সময় অনুসৰি খোলা/বন্ধ';

  @override
  String get location => 'অৱস্থান';

  @override
  String get moreFromThisShop => 'এই দোকানখনৰ পৰা আৰু অধিক';

  @override
  String get noOtherItems => 'আন কোনো সামগ্ৰী নাই।';

  @override
  String get storeClosedOrderingDisabled =>
      'অৰ্ডাৰ দিয়া নিষ্ক্ৰিয় কৰা হৈছে। দোকান বন্ধ।';

  @override
  String get moreFromThisProvider => 'এই যোগানকাৰীজনৰ পৰা আৰু অধিক';

  @override
  String get noDescription => 'কোনো বিৱৰণ দিয়া নাই।';

  @override
  String get description => 'বিৱৰণ';

  @override
  String get myShopQr => 'মোৰ দোকানৰ QR';

  @override
  String get myOrdersBuying => 'মোৰ অৰ্ডাৰ (ক্ৰয়)';

  @override
  String get yourOrdersSelling => 'আপোনাৰ অৰ্ডাৰ (বিক্ৰী)';

  @override
  String get noOrdersReceived => 'এতিয়ালৈকে কোনো অৰ্ডাৰ পোৱা নাই।';

  @override
  String get noOrdersYet => 'আপোনাৰ কোনো অৰ্ডাৰ নাই।';

  @override
  String get seller => 'বিক্ৰেতা';

  @override
  String get customer => 'গ্ৰাহক';

  @override
  String get orderRequested => 'অনুৰোধ কৰা হৈছে';

  @override
  String get orderAccepted => 'গ্ৰহণ কৰা হৈছে';

  @override
  String get orderPreparing => 'প্ৰস্তুত কৰি থকা হৈছে';

  @override
  String get orderReady => 'সাজু হৈছে';

  @override
  String get orderDelivered => 'ডেলিভাৰ কৰা হ’ল';

  @override
  String get orderCancelled => 'বাতিল কৰা হ’ল';

  @override
  String get orderRejected => 'প্ৰত্যাখ্যান কৰা হ’ল';

  @override
  String qrCodeSaved(String path) {
    return 'QR ক’ড $path-ত সংৰক্ষণ কৰা হ’ল';
  }

  @override
  String get download => 'ডাউনলোড';

  @override
  String get createListManually => 'মেনুৱেলী তালিকা সৃষ্টি কৰক';

  @override
  String get productNameExample => 'যেনে গাখীৰ';

  @override
  String get unitExample => 'যেনে কেজি, পোটল, পেকেট';

  @override
  String get unitKg => 'কেজি';

  @override
  String get unitGm => 'গ্ৰাম';

  @override
  String get unitMl => 'মিলি';

  @override
  String get unitLtr => 'লিটাৰ';

  @override
  String get unitPcs => 'পোটল';

  @override
  String get unitPkt => 'পেকেট';

  @override
  String get noItemsAddedYet => 'এতিয়ালৈকে কোনো সামগ্ৰী যোগ কৰা হোৱা নাই';

  @override
  String get confirmList => 'তালিকা নিশ্চিত কৰক';

  @override
  String get reviewList => 'তালিকা পৰ্যালোচনা কৰক';

  @override
  String get reviews => 'পৰ্যালোচনা';

  @override
  String get noReviewsYet =>
      'এতিয়ালৈকে কোনো পৰ্যালোচনা নাই। আপুনি প্ৰথম হ’ব পাৰে!';

  @override
  String get writeReview => 'পৰ্যালোচনা লিখক';

  @override
  String get shareExperience => 'আপোনাৰ অভিজ্ঞতা শ্বেয়াৰ কৰক...';

  @override
  String get submitReview => 'পৰ্যালোচনা জমা দিয়ক';

  @override
  String get submitReport => 'ৰিপৰ্ট জমা দিয়ক';

  @override
  String get testKey => 'পৰীক্ষা';

  @override
  String get reviewSubmitted => 'পৰ্যালোচনা জমা দিয়া হ’ল!';

  @override
  String get anonymous => 'অজ্ঞাতনামা';

  @override
  String get matchingProducts => 'মেচিং সামগ্ৰী';

  @override
  String get noItemsInList => 'আপোনাৰ তালিকাত কোনো সামগ্ৰী নাই';

  @override
  String get noMatchesFoundNearby => 'ওচৰত কোনো মিল পোৱা নগ’ল';

  @override
  String shareProductText(String title, String price) {
    return 'Dhondoo To’ত ₹$price ত এই $title টো চাওক!';
  }

  @override
  String get pleaseLoginToComment => 'মন্তব্য কৰিবলৈ অনুগ্ৰহ কৰি লগইন কৰক';

  @override
  String get addComment => 'মন্তব্য এটা যোগ কৰক...';

  @override
  String get noCommentsYetBeFirst =>
      'কোনো মন্তব্য নাই। আপুনি প্ৰথম মন্তব্য কৰক!';

  @override
  String get review => 'পৰ্যালোচনা';

  @override
  String get report => 'ৰিপৰ্ট';

  @override
  String get addToCart => 'কাৰ্টত যোগ কৰক';

  @override
  String bookingDisabledStoreClosed(String status) {
    return 'অৰ্ডাৰ দিয়া নিষ্ক্ৰিয় কৰা হৈছে। দোকান বৰ্তমান $status';
  }

  @override
  String get stockStatus => 'ষ্টকৰ স্থিতি';

  @override
  String get visibility => 'দৃশ্যমানতা';

  @override
  String get orderType => 'অৰ্ডাৰৰ প্ৰকাৰ';

  @override
  String get quality => 'গুণগত মান';

  @override
  String get available => 'উপলব্ধ';

  @override
  String get lowStock => 'ষ্টক কম';

  @override
  String get outOfStock => 'ষ্টক নাই';

  @override
  String get public => 'ৰাজহুৱা';

  @override
  String get private => 'ব্যক্তিগত';

  @override
  String get hidden => 'লুকুৱাই থোৱা';

  @override
  String get preOrder => 'প্ৰি-অৰ্ডাৰ';

  @override
  String get standard => 'মানক';

  @override
  String get premium => 'প্ৰিমিয়াম';

  @override
  String get luxury => 'বিলাসী';

  @override
  String get recommended => 'পৰামৰ্শিত';

  @override
  String get new_badge => 'নতুন';

  @override
  String get low_stock => 'ষ্টক কম';

  @override
  String get thisWeek => 'এই সপ্তাহত';

  @override
  String get older => 'পুৰণি';

  @override
  String get messageDeleted => 'বাৰ্তা মচি দিয়া হৈছে';

  @override
  String get english => 'ইংৰাজী';

  @override
  String get hindi => 'হিন্দী';

  @override
  String get bengali => 'বঙালী';

  @override
  String get marathi => 'মাৰাঠী';

  @override
  String get tamil => 'তামিল';

  @override
  String get telugu => 'তেলেগু';

  @override
  String get kannada => 'কানাড়া';

  @override
  String get malayalam => 'মালয়ালম';

  @override
  String get gujarati => 'গুজৰাটী';

  @override
  String get punjabi => 'পাঞ্জাবী';

  @override
  String get odia => 'ওড়িয়া';

  @override
  String get assamese => 'অসমীয়া';

  @override
  String get suspended => 'নিলম্বিত';

  @override
  String get underReview => 'পৰ্যালোচনাৰ অধীনত';

  @override
  String get toggleTheme => 'থীম সলনি কৰক';

  @override
  String deleteConfirmation(String type) {
    return 'আপুনি সঁচাকৈয়ে এই $type টো মচিব বিচাৰে নেকি?';
  }

  @override
  String get village => 'গাঁও';

  @override
  String get block => 'ব্লক';

  @override
  String get district => 'জিলা';

  @override
  String get state => 'ৰাজ্য';

  @override
  String get country => 'দেশ';

  @override
  String get pincode => 'পিনক’ড';

  @override
  String get mobileNumber => 'ম’বাইল নম্বৰ';

  @override
  String get businessEmail => 'ব্যৱসায়িক ইমেইল';

  @override
  String get manualOverrideStatus => 'মেনুৱেল অভাৰৰাইড স্থিতি';

  @override
  String get updateShop => 'দোকান আপডেইট কৰক';

  @override
  String get shopUpdated => 'দোকান সফলতাৰে আপডেইট কৰা হ’ল!';

  @override
  String get shopCreated => 'দোকান সফলতাৰে সৃষ্টি কৰা হ’ল!';

  @override
  String get locationNotDetected => 'অৱস্থান ধৰা পৰা নাই';

  @override
  String coordinates(Object lat, Object lng) {
    return 'স্থানাংক: $lat, $lng';
  }

  @override
  String get you => 'আপুনি';

  @override
  String get newUser => 'নতুন ব্যৱহাৰকাৰী?';

  @override
  String get newToLocato => 'Dhondoo To’ত নতুন নেকি?';

  @override
  String get like => 'লাইক';

  @override
  String get product => 'সামগ্ৰী';

  @override
  String get service => 'সেৱা';

  @override
  String get reasonSpam => 'স্পাম';

  @override
  String get reasonFakeInfo => 'মিছা তথ্য';

  @override
  String get reasonHarassment => 'নিৰ্যাতন';

  @override
  String get reasonAbuse => 'গালি-গালাজ';

  @override
  String get reasonCopyright => 'কপিৰাইট';

  @override
  String get reasonAdultContent => 'প্ৰাপ্তবয়স্কৰ সমল';

  @override
  String get reasonViolence => 'হিংসা';

  @override
  String get reasonOther => 'অন্যান্য';

  @override
  String get ocrLanguage => 'OCR ভাষা';

  @override
  String get fromCamera => 'কেমেৰাৰ পৰা';

  @override
  String get fromGallery => 'গেলেৰীৰ পৰা';

  @override
  String get testCameraCapture => 'কেমেৰা ফটো কেপচাৰ পৰীক্ষা';

  @override
  String get testVideoRecording => 'কেমেৰা ভিডিঅ’ ৰেকৰ্ডিং পৰীক্ষা';

  @override
  String get testImagePicking => 'গেলেৰীৰ পৰা ছবি বাছনি পৰীক্ষা';

  @override
  String get testVideoPicking => 'গেলেৰীৰ পৰা ভিডিঅ’ বাছনি পৰীক্ষা';

  @override
  String get testCloudinaryUpload => 'Cloudinary-লৈ মিডিয়া আপলোড পৰীক্ষা';

  @override
  String get checkPermissionsInfo => 'অনুমতি আৰু ডিভাইচৰ তথ্য পৰীক্ষা কৰক';

  @override
  String get books => 'কিতাপ';

  @override
  String get toys => 'খেলনা';

  @override
  String get stationery => 'ষ্টেচনাৰী';

  @override
  String get hardware => 'হাৰ্ডৱেৰ';

  @override
  String get electricals => 'ইলেক্ট্ৰিকেলছ';

  @override
  String get petSupplies => 'পোহনীয়া জন্তুৰ সামগ্ৰী';

  @override
  String get sports => 'খেল-ধেমালি';

  @override
  String get beauty => 'সৌন্দৰ্য';

  @override
  String get health => 'স্বাস্থ্য';

  @override
  String get jewelry => 'অলংকাৰ';

  @override
  String get automotive => 'অটোম’টিভ';

  @override
  String get furniture => 'আচবাব';

  @override
  String get mobilePhones => 'ম’বাইল ফোন';

  @override
  String get laptops => 'লেপটপ';

  @override
  String get fileName => 'ফাইলৰ নাম';

  @override
  String get filePath => 'ফাইলৰ পথ';

  @override
  String get fileSize => 'ফাইলৰ আকাৰ';

  @override
  String get captureTime => 'তোলাৰ সময়';

  @override
  String get resolution => 'ৰিজ’লিউচন';

  @override
  String get unknown => 'অজ্ঞাত';

  @override
  String get pickVideo => 'ভিডিঅ’ বাছনি কৰক';

  @override
  String get pickImage => 'ছবি বাছনি কৰক';

  @override
  String get sentImage => 'এখন ছবি পঠাইছে';

  @override
  String get sentVideo => 'এটা ভিডিঅ’ পঠাইছে';

  @override
  String get photo => 'ফটো';

  @override
  String get video => 'ভিডিঅ’';

  @override
  String get pleaseLoginToUpdateLocation =>
      'অৱস্থান আপডেইট কৰিবলৈ অনুগ্ৰহ কৰি লগইন কৰক';

  @override
  String get couldNotGetLocation => 'বৰ্তমানৰ অৱস্থান ল’ব পৰা নগ’ল';

  @override
  String get pending => 'অপেক্ষমাণ';

  @override
  String get active => 'সক্ৰিয়';

  @override
  String get inactive => 'নিষ্ক্ৰিয়';

  @override
  String get approved => 'অনুমোদিত';

  @override
  String get rejected => 'প্ৰত্যাখ্যান কৰা হৈছে';

  @override
  String get sessionExpiredMessage =>
      'আপোনাৰ ছেচন শেষ হৈছে। আগবাঢ়িবলৈ অনুগ্ৰহ কৰি পুনৰ লগইন কৰক।';

  @override
  String get appRecoveredFromCrash =>
      'এপটো এটা অপ্ৰত্যাশিত ত্ৰুটিৰ পৰা উদ্ধাৰ হৈছে।';

  @override
  String get call => 'কল কৰক';

  @override
  String shareLocationText(String url) {
    return 'এই অৱস্থানটো চাওক: $url';
  }

  @override
  String shareProfileText(String name, String id) {
    return 'Dhondoo To’ত $nameৰ সৈতে কথা পাতক! আইডি: $id';
  }

  @override
  String get status => 'স্থিতি';

  @override
  String get success => 'সফল';

  @override
  String get failed => 'বিফল';

  @override
  String get seconds => 'ছেকেণ্ড';

  @override
  String get account => 'একাউণ্ট';

  @override
  String get preferences => 'পছন্দসমূহ';

  @override
  String get support => 'সহায়';

  @override
  String get helpSupport => 'সহায় আৰু সমৰ্থন';

  @override
  String get dangerZone => 'বিপদ অঞ্চল';

  @override
  String get admin => 'এডমিন';

  @override
  String get general => 'সাধাৰণ';

  @override
  String get beFirstInArea =>
      'আপোনাৰ এলেকাত আপোনাৰ দোকান অনলাইন কৰা প্ৰথম ব্যক্তি হওক!';

  @override
  String get promoteWithReels =>
      'গ্ৰাহক আকৰ্ষণ কৰিবলৈ ৰীলছ বনাওক আৰু আপোনাৰ দোকানৰ প্ৰচাৰ কৰক!';

  @override
  String get addFirstProductHook =>
      'বিক্ৰী আৰম্ভ কৰিবলৈ আপোনাৰ প্ৰথম পণ্য যোগ কৰক!';

  @override
  String get addFirstServiceHook =>
      'আপোনাৰ সেৱা আগবঢ়াবলৈ আপোনাৰ প্ৰথম সেৱা যোগ কৰক!';

  @override
  String get watchGuide => 'গাইড চাওক';

  @override
  String get createShopNow => 'এতিয়াই দোকান বনাওক';

  @override
  String get analytics => 'এনেলিটিক্স';

  @override
  String get totalRevenue => 'মুঠ আয়';

  @override
  String get totalOrders => 'মুঠ অৰ্ডাৰ';

  @override
  String get productsSold => 'বিক্ৰী হোৱা পণ্য';

  @override
  String get servicesBooked => 'বুক কৰা সেৱা';

  @override
  String get last7Days => 'যোৱা ৭ দিন';

  @override
  String get last30Days => 'যোৱা ৩০ দিন';

  @override
  String get thisMonth => 'এই মাহ';

  @override
  String get lastMonth => 'যোৱা মাহ';

  @override
  String get noSalesFound => 'কোনো বিক্ৰী পোৱা নগ’ল';

  @override
  String get noSalesFoundDescription =>
      'গ্ৰাহকে অৰ্ডাৰ দিয়াৰ পিছত বিক্ৰী ইয়াত দেখা যাব।';

  @override
  String get createShopToAccessAnalytics => 'এনেলিটিক্স চাবলৈ এখন দোকান বনাওক।';

  @override
  String get filter => 'ফিল্টাৰ';

  @override
  String get calculator => 'কেলকুলেটৰ';

  @override
  String get fullName => 'সম্পূৰ্ণ নাম';

  @override
  String get managePaymentMethods => 'পেমেণ্ট পদ্ধতি আৰু QR পৰিচালনা কৰক';

  @override
  String get shopUpiId => 'দোকানৰ UPI আইডি / VPA';

  @override
  String get payViaUpiApp => 'GPay / PhonePe / Paytm ৰে পেমেণ্ট কৰক ⚡';

  @override
  String get copyUpiId => 'কপি কৰক';

  @override
  String upiIdCopied(String upi) {
    return 'UPI আইডি কপি হ’ল: $upi! 📋';
  }

  @override
  String get scanShopQrCode => 'বা দোকানৰ QR ক’ড স্কেন কৰক 📷';

  @override
  String get paymentNotesInstructions =>
      'গ্ৰাহকৰ বাবে পেমেণ্ট টোকা আৰু নিৰ্দেশনা';

  @override
  String get savePaymentDetails => 'পেমেণ্টৰ বিৱৰণ সংৰক্ষণ কৰক';

  @override
  String get bookCourierDispatch => 'পাৰ্চেল বুক কৰক / অৰ্ডাৰ পঠাওক 🛵';

  @override
  String get openInGoogleMaps => 'Google Maps / Uber ত খোলক 🗺️';

  @override
  String get customerDeliveryLocation => 'গ্ৰাহকৰ ডেলিভাৰী ঠিকনা';

  @override
  String get confirmDispatchNotifyCustomer =>
      'ডিচপেচ নিশ্চিত কৰি গ্ৰাহকক জনাওক 🛵';

  @override
  String get payShopViaQrUpi => 'QR / UPI এপৰ জৰিয়তে দোকানলৈ পেমেণ্ট কৰক ⚡';

  @override
  String get urdu => 'উৰ্দু';

  @override
  String get autoDetectLanguage =>
      'অৱস্থানৰ পৰা স্বয়ংক্ৰিয়ভাৱে ভাষা চিনাক্ত কৰক 🌐';

  @override
  String get autoDetectLanguageSub =>
      'আপোনাৰ GPS অৱস্থান ব্যৱহাৰ কৰি আঞ্চলিক ভাষা স্বয়ংক্ৰিয়ভাৱে বাছনি কৰক';

  @override
  String get manageBusiness => 'ব্যৱসায় পৰিচালনা কৰক';

  @override
  String get createBusiness => 'ব্যৱসায় বনাওক';

  @override
  String get authRequired => 'লগইন আৱশ্যক';

  @override
  String get loginToViewOrders =>
      'আপোনাৰ অৰ্ডাৰ চাবলৈ আৰু ক্ৰয়ৰ ইতিহাস ট্ৰেক কৰিবলৈ অনুগ্ৰহ কৰি লগইন কৰক।';

  @override
  String get loginToViewCart =>
      'আপোনাৰ শ্বপিং কাৰ্ট চাবলৈ, সামগ্ৰী যোগ কৰিবলৈ আৰু অৰ্ডাৰ দিবলৈ অনুগ্ৰহ কৰি লগইন কৰক।';

  @override
  String get loginRegisterBtn => 'লগইন / ৰেজিষ্টাৰ';

  @override
  String get termsOfService => 'সেৱাৰ চৰ্তাৱলী';

  @override
  String get privacyPolicy => 'গোপনীয়তা নীতি';

  @override
  String get readPrivacyPolicy => 'গোপনীয়তা নীতি পঢ়ক';

  @override
  String get viewTermsOfService => 'সেৱাৰ চৰ্তাৱলী চাওক';

  @override
  String get acknowledgeAndClose => 'স্বীকাৰ কৰক আৰু বন্ধ কৰক';

  @override
  String get iAgreeToThe => 'মই সন্মত ';

  @override
  String get andWord => ' আৰু ';

  @override
  String get acceptTermsPrivacyError =>
      'আগবাঢ়িবলৈ অনুগ্ৰহ কৰি সেৱাৰ চৰ্তাৱলী আৰু গোপনীয়তা নীতি গ্ৰহণ কৰক।';

  @override
  String get governedUnderIndianLaw => 'ভাৰতৰ আইনৰ দ্বাৰা পৰিচালিত';

  @override
  String get dpdpaCompliantBadge => 'DPDPA 2023 আৰু IT বিধি 2021 সন্মত';

  @override
  String get effectiveDateLabel => 'কাৰ্যকৰী তাৰিখ: নৱেম্বৰ ২০২৬';

  @override
  String get lastUpdatedLabel => 'শেষ আপডেট: ৩০ নৱেম্বৰ ২০২৬';

  @override
  String get jurisdictionLabel => 'অধিকাৰ ক্ষেত্ৰ: ভাৰতীয় গণৰাজ্য';

  @override
  String get allRightsReservedFooter =>
      '© ২০২৬ Dhondoo To। সৰ্বস্বত্ব সংৰক্ষিত।';
}
