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
  String get customerDeliveryLocation => 'গ্ৰাহকৰ ডেলিভাৰী স্থান';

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

  @override
  String get channelChatName => 'চেট বাৰ্তা';

  @override
  String get channelChatDesc => 'ৰিয়েল-টাইম পোনপটীয়া চেট বাৰ্তা';

  @override
  String get channelOrdersName => 'অৰ্ডাৰসমূহ';

  @override
  String get channelOrdersDesc => 'অৰ্ডাৰৰ অৱস্থা আৰু আপডেট';

  @override
  String get channelShopUpdatesName => 'দোকান আপডেট';

  @override
  String get channelShopUpdatesDesc => 'দোকানৰ অৱস্থা আৰু ঘোষণা';

  @override
  String get channelProductUpdatesName => 'সামগ্ৰী আপডেট';

  @override
  String get channelProductUpdatesDesc => 'নতুন সামগ্ৰী, ষ্টক আপডেট আৰু অফাৰ';

  @override
  String get channelServiceUpdatesName => 'সেৱা আপডেট';

  @override
  String get channelServiceUpdatesDesc => 'নতুন সেৱা আৰু উপলব্ধতা আপডেট';

  @override
  String get channelReelUpdatesName => 'ৰীল আপডেট';

  @override
  String get channelReelUpdatesDesc =>
      'নতুন ৰীল আৰু বৈশিষ্ট্যপূৰ্ণ ভিডিঅ\' আপডেট';

  @override
  String get channelFollowUpdatesName => 'ফল\' আপডেট';

  @override
  String get channelFollowUpdatesDesc => 'নতুন ফল\'ৱাৰ আৰু ছ\'চিয়েল কাৰ্যকলাপ';

  @override
  String get channelGeneralUpdatesName => 'সাধাৰণ আপডেট';

  @override
  String get channelGeneralUpdatesDesc => 'এপৰ জাননী আৰু ঘোষণা';

  @override
  String brandBulletTime(String time) {
    return 'Dhondoo To • $time';
  }

  @override
  String get userNotLoggedIn => 'ব্যৱহাৰকাৰী লগ ইন কৰা নাই';

  @override
  String get shopIdRequiredUpdateOrder =>
      'অৰ্ডাৰৰ অৱস্থা আপডেট কৰিবলৈ দোকান ID প্ৰয়োজনীয়';

  @override
  String get invalidResponseFormat => 'অবৈধ সঁহাৰি ফৰ্মেট';

  @override
  String get otpVerificationFailed => 'OTP সত্যাপন বিফল';

  @override
  String get failedToSendOtp => 'OTP পঠিয়াবলৈ বিফল';

  @override
  String get passwordResetFailed => 'পাছৱৰ্ড ৰিছেট বিফল';

  @override
  String get googleUserDetailsFailed =>
      'Google ৰ পৰা ব্যৱহাৰকাৰীৰ বিৱৰণ লাভ কৰিবলৈ বিফল';

  @override
  String get firebaseIdTokenFailed => 'Firebase ID টোকেন লাভ কৰিবলৈ বিফল';

  @override
  String get googleAuthFailed => 'Google প্ৰমাণীকৰণ বিফল';

  @override
  String get failedToChangeEmail => 'ইমেইল সলনি কৰিবলৈ বিফল';

  @override
  String get failedToDeleteAccount => 'একাউণ্ট মচি পেলাবলৈ বিফল';

  @override
  String get startupCheckingInternet => 'ইণ্টাৰনেট পৰীক্ষা কৰি থকা হৈছে...';

  @override
  String get startupNoInternet => 'ইণ্টাৰনেট সংযোগ নাই';

  @override
  String get startupAuthenticating => 'প্ৰমাণীকৰণ চলি আছে...';

  @override
  String get startupCheckingPermissions => 'অনুমতিসমূহ পৰীক্ষা কৰি থকা হৈছে...';

  @override
  String get startupLoadingSystem => 'ছিষ্টেম ডাটা ল\'ড হৈ আছে...';

  @override
  String get startupPreparingMarketplace => 'বজাৰ প্ৰস্তুত কৰা হৈ আছে...';

  @override
  String get startupLoadingProfile => 'প্ৰ\'ফাইল ল\'ড হৈ আছে...';

  @override
  String get startupAlmostReady => 'প্ৰায় সাজু...';

  @override
  String get installPwaTitle => 'Dhondoo To ৱেব এপ ইনষ্টল কৰক';

  @override
  String get installPwaSubtitle =>
      'দ্ৰুত, ফুলস্ক্ৰীণ এক্সেছৰ বাবে হ\'ম স্ক্ৰীণত যোগ দিয়ক';

  @override
  String get installBtn => 'ইনষ্টল কৰক';

  @override
  String get serverUnreachableRetrying =>
      'ছাৰ্ভাৰ বৰ্তমান উপলব্ধ নহয়। পুনৰ চেষ্টা কৰি থকা হৈছে...';

  @override
  String get newWebsiteDeploymentTitle => 'নতুন ৱেবছাইট আপডেট উপলব্ধ!';

  @override
  String deploymentCommitsCompare(String current, String latest) {
    return 'বৰ্তমান: $current → শেহতীয়া: $latest';
  }

  @override
  String get moveToLatestDeployment => 'শেহতীয়া ডিপ্লয়মেণ্টলৈ যাওক';

  @override
  String get selectLocation => 'স্থান নিৰ্বাচন কৰক';

  @override
  String get confirmLocation => 'স্থান নিশ্চিত কৰক';

  @override
  String pincodeLabel(String pincode) {
    return 'পিনক\'ড $pincode';
  }

  @override
  String get currentGpsLocation => 'বৰ্তমান GPS স্থান';

  @override
  String get changeBtn => 'সলনি কৰক';

  @override
  String get pinpointExactLocation => 'সঠিক স্থান চিহ্নিত কৰক';

  @override
  String get confirmExactPin => 'সঠিক পিন নিশ্চিত কৰক';

  @override
  String get gpsSignalUnavailable => 'GPS সংকেত উপলব্ধ নহয়';

  @override
  String get gpsHardwareDisabledMsg =>
      'ডিভাইচৰ GPS বন্ধ বা অৱৰোধ কৰা আছে। অনুগ্ৰহ কৰি ছেটিংছত লোকেচন সেৱা অন কৰক, বা ওপৰৰ সন্ধান বাৰত আপোনাৰ পিনক\'ড / চহৰ টাইপ কৰক।';

  @override
  String get searchAreaExample => 'যেনে 781001 বা গুৱাহাটী';

  @override
  String get searchArea => 'অঞ্চল বিচাৰক';

  @override
  String get closeLocationMap => 'স্থান মেপ বন্ধ কৰক';

  @override
  String get satelliteOn => 'চেটেলাইট অন';

  @override
  String get satellite => 'চেটেলাইট';

  @override
  String get moveMapToPlacePin => 'পিন ৰাখিবলৈ মেপ লৰচৰ কৰক';

  @override
  String get exactShopAreaPin => 'দোকান / অঞ্চলৰ সঠিক পিন';

  @override
  String get searchLocationHint =>
      '৬-অংকৰ পিনক\'ড, চহৰ বা লেণ্ডমাৰ্ক টাইপ কৰক...';

  @override
  String get liveGpsChip => '📍 লাইভ GPS';

  @override
  String get enterPincodeChip => '📮 পিনক\'ড দিয়ক';

  @override
  String get cityDelhiNcr => 'দিল্লী NCR';

  @override
  String get cityMumbai => 'মুম্বাই';

  @override
  String get cityBengaluru => 'বেংগালুৰু';

  @override
  String get cityKolkata => 'কলকাতা';

  @override
  String get cityChennai => 'চেন্নাই';

  @override
  String get cityHyderabad => 'হায়দৰাবাদ';

  @override
  String get cityPune => 'পুনে';

  @override
  String get cityJaipur => 'জয়পুৰ';

  @override
  String get mapDragGuidance =>
      'আপোনাৰ অঞ্চল বা দোকানত ৰঙা পিন ৰাখিবলৈ মেপ টানি আনক। অট্টালিকাসমূহ চাবলৈ চেটেলাইট ভিউ ব্যৱহাৰ কৰক।';

  @override
  String get mapTileSlowWarning =>
      'নেটৱৰ্ক লেহেম — চেটেলাইট মেপ ল\'ড হৈ আছে। আপুনি পিনটো মুক্তভাৱে লৰচৰ কৰিব পাৰে!';

  @override
  String get zoomIn => 'জুম ইন';

  @override
  String get zoomOut => 'জুম আউট';

  @override
  String get recenterToLiveGps => 'লাইভ GPS ত কেন্দ্ৰীভূত কৰক';

  @override
  String get useAutoGps => 'অট\' GPS ব্যৱহাৰ কৰক';

  @override
  String get detectingExactAddress => 'সঠিক ঠিকনা চিনাক্ত কৰা হৈছে...';

  @override
  String get pinnedMapLocation => 'পিন কৰা মেপ স্থান';

  @override
  String get dragMapOrSearchHint => 'ওপৰত আপোনাৰ অঞ্চল বিচাৰক বা মেপ টানক';

  @override
  String get adjustImage => 'ছবি মিলাওক';

  @override
  String get adjustImageSub =>
      'ফ্ৰেমৰ ভিতৰত ছবিখন মিলাই লওক। ভিতৰত যি দেখা যায় সেয়াই স্পষ্টকৈ ক্ৰপ হ\'ব।';

  @override
  String get adjustLogoCircle => 'বৃত্তত ল\'গ\' মিলাওক';

  @override
  String get adjustLogoCircleSub =>
      'বৃত্তৰ ভিতৰত আপোনাৰ ল\'গ\' ৰাখক। আপোনাৰ দোকানৰ প্ৰ\'ফাইলৰ বাবে বৃত্তাকাৰ অংশটো পৰিষ্কাৰকৈ কটা হ\'ব।';

  @override
  String get adjustShopBanner => 'দোকানৰ বেনাৰ মিলাওক (16:9)';

  @override
  String get adjustShopBannerSub =>
      'সকলো স্ক্ৰীণত স্পষ্ট দেখিবলৈ আপোনাৰ বেনাৰ 16:9 ফ্ৰেমত ৰাখক।';

  @override
  String get adjustReelCover => 'ৰীল কভাৰ মিলাওক (9:16)';

  @override
  String get adjustReelCoverSub =>
      'ৰীল পূৰ্বদৰ্শনৰ বাবে উলম্ব কভাৰ 9:16 ফ্ৰেমত ৰাখক।';

  @override
  String get adjustSquare => 'বৰ্গত মিলাওক (1:1)';

  @override
  String get adjustSquareSub =>
      'বৰ্গাকাৰ বাকচত ছবি ৰাখক। আপুনি যি দেখে সেয়াই কটা হৈ আপল\'ড হ\'ব।';

  @override
  String get croppingProgress => 'ক্ৰপ হৈ আছে...';

  @override
  String get cropAndConfirm => 'ক্ৰপ আৰু নিশ্চিত কৰক';

  @override
  String get selectDiscoveryLocation => 'সন্ধান স্থান নিৰ্বাচন কৰক';

  @override
  String get searchAroundThisPin => 'এই পিনৰ চাৰিওফালে বিচাৰক';

  @override
  String get pinAreaPincodeOnMap => 'মেপত অঞ্চল / পিনক\'ড পিন কৰক';

  @override
  String get close => 'বন্ধ কৰক';

  @override
  String get pleaseLoginToContinue => 'আগবাঢ়িবলৈ অনুগ্ৰহ কৰি লগিন কৰক';

  @override
  String get cameraNotAccessible => 'কেমেৰা ডিভাইচ উপলব্ধ নহয়';

  @override
  String get cameraPermissionDeniedBrowser =>
      'কেমেৰা অনুমতি অস্বীকাৰ কৰা হৈছিল। অনুগ্ৰহ কৰি ব্ৰাউজাৰ ছেটিংছত কেমেৰা এক্সেছৰ অনুমতি দিয়ক।';

  @override
  String couldNotConnectCamera(String error) {
    return 'কেমেৰাৰ সৈতে সংযোগ কৰিব পৰা নগ\'ল: $error';
  }

  @override
  String get tryAgain => 'পুনৰ চেষ্টা কৰক';

  @override
  String get orDivider => 'বা';

  @override
  String get continueWithGoogle => 'Google ৰ সৈতে আগবাঢ়ক';

  @override
  String get accountVerifiedSuccess =>
      'একাউণ্ট সফলতাৰে সত্যাপন হ\'ল! অনুগ্ৰহ কৰি লগিন কৰক।';

  @override
  String get deploymentSystemVersion => 'ডিপ্লয়মেণ্ট আৰু ছিষ্টেম সংস্কৰণ';

  @override
  String get checkForUpdates => 'আপডেট পৰীক্ষা কৰক';

  @override
  String get developerOptions => 'ডেভেলপাৰ বিকল্পসমূহ';

  @override
  String get updateAvailableTitle => 'আপডেট উপলব্ধ 🚀';

  @override
  String get updateAvailableBody =>
      'নতুন সংস্কৰণ সাজু হৈছে। শেহতীয়া বৈশিষ্ট্য আৰু উন্নতিৰ বাবে এতিয়াই আপডেট কৰক।';

  @override
  String get later => 'পিছত';

  @override
  String get updateNow => 'এতিয়াই আপডেট কৰক';

  @override
  String get runningLatestVersion => 'আপুনি শেহতীয়া সংস্কৰণ ব্যৱহাৰ কৰি আছে!';

  @override
  String get newDeploymentAvailable => 'নতুন ডিপ্লয়মেণ্ট উপলব্ধ';

  @override
  String get latestDeploymentActive => 'শেহতীয়া ডিপ্লয়মেণ্ট সক্ৰিয়';

  @override
  String runningCommitLabel(String commit) {
    return 'বৰ্তমান কমিট: $commit';
  }

  @override
  String get checkDeploymentUpdatesTooltip => 'ডিপ্লয়মেণ্ট আপডেট পৰীক্ষা কৰক';

  @override
  String get olderCommitBuildNotice =>
      'আপুনি পুৰণি বিল্ড সংস্কৰণ ব্যৱহাৰ কৰি আছে।';

  @override
  String commitComparisonLines(String current, String latest) {
    return 'বৰ্তমান কমিট: $current\nশেহতীয়া কমিট: $latest';
  }

  @override
  String get latestCommitActiveDesc =>
      'আপোনাৰ এপ/ৱেবছাইট শেহতীয়া সংস্কৰণত চলি আছে।';

  @override
  String versionBuildLabel(String version, String build) {
    return 'সংস্কৰণ $version ($build)';
  }

  @override
  String commitHashLabel(String commit) {
    return 'কমিট: $commit';
  }

  @override
  String latestServerCommitLabel(String commit) {
    return 'শেহতীয়া ছাৰ্ভাৰ কমিট: $commit';
  }

  @override
  String buildDateLabel(String date) {
    return 'বিল্ড তাৰিখ: $date';
  }

  @override
  String environmentLabel(String env) {
    return 'পৰিৱেশ: $env';
  }

  @override
  String get detectingGpsLanguage =>
      'GPS স্থান চিনাক্ত কৰি আঞ্চলিক ভাষা আপডেট কৰা হৈছে... 🌐';

  @override
  String exactDeliveryGpsCaptured(int accuracy) {
    return 'সঠিক ডেলিভাৰী GPS কেপচাৰ হ\'ল (±${accuracy}m) 📍';
  }

  @override
  String get gpsWeakTapPin =>
      'GPS দুৰ্বল/বন্ধ। আপোনাৰ সঠিক ডেলিভাৰী স্থান বাছনি কৰিবলৈ মেপ পিন আইকনত টেপ কৰক।';

  @override
  String get backToExplore => 'এক্সপ্লোৰলৈ ঘূৰি যাওক';

  @override
  String get shopSubtotal => 'দোকান উপ-মুঠ:';

  @override
  String get homeDeliveryChip => 'হ\'ম ডেলিভাৰী 🚗💨';

  @override
  String get selfPickupChip => 'ছেল্ফ-পিকআপ 🏪';

  @override
  String get itemsSubtotalLabel => 'সামগ্ৰী উপ-মুঠ:';

  @override
  String get deliveryChargeLabel => 'ডেলিভাৰী মাচুল';

  @override
  String get addedByShopkeeper => 'দোকানীৰ দ্বাৰা যোগ কৰা';

  @override
  String get deliveryChargeConfirmNotice =>
      'ডেলিভাৰী মাচুল দোকানীয়ে যোগ কৰিব। পৰিশোধ কৰাৰ আগতে অনুগ্ৰহ কৰি নিশ্চিত কৰক।';

  @override
  String get itemsTotal => 'মুঠ সামগ্ৰী';

  @override
  String get pinDeliveryLocationOnMap => 'মানচিত্ৰত ডেলিভাৰী স্থান পিন কৰক';

  @override
  String get useCurrentGpsLocation => 'বৰ্তমানৰ GPS স্থান ব্যৱহাৰ কৰক';

  @override
  String get selfPickupSelectedNotice =>
      'ছেল্ফ-পিকআপ নিৰ্বাচিত: অৰ্ডাৰ ল\'বলৈ পোনপটীয়াকৈ দোকানলৈ যাওক। কোনো ডেলিভাৰী মাচুল নাই! 🏪';

  @override
  String get confirmAndPlaceOrderBtn => 'নিশ্চিত কৰক আৰু অৰ্ডাৰ দিয়ক 🚗💨';

  @override
  String get placePickupOrderBtn => 'পিকআপ অৰ্ডাৰ দিয়ক 🏪';

  @override
  String gpsPrefixCoords(String lat, String lng) {
    return 'GPS: $lat, $lng';
  }

  @override
  String get removeAttachment => 'সংযুক্তি আঁতৰাওক';

  @override
  String unblockedUser(String name) {
    return '$name ক আনব্লক কৰা হ\'ল';
  }

  @override
  String blockedUser(String name) {
    return '$name ক ব্লক কৰা হ\'ল';
  }

  @override
  String blockUserQuestion(String name) {
    return '$name ক ব্লক কৰিবনে?';
  }

  @override
  String get blockedContactsNotice =>
      'ব্লক কৰা যোগাযোগসমূহে আপোনাক আৰু কল বা বাৰ্তা পঠিয়াব নোৱাৰিব।';

  @override
  String get clearChatConfirm =>
      'আপুনি নিশ্চিতনে যে এই কথোপকথনৰ সকলো বাৰ্তা মচিব বিচাৰে?';

  @override
  String unblockUser(String name) {
    return '$name ক আনব্লক কৰক';
  }

  @override
  String copiedPhoneClipboard(String phone) {
    return '$phone ক্লিপব\'ৰ্ডত কপি হ\'ল';
  }

  @override
  String get copyPhone => 'ফ’ন নম্বৰ ক’পি কৰক';

  @override
  String muteNotificationsOn(String label) {
    return 'অধিসূচনা নিমাত কৰক (অন)';
  }

  @override
  String muteNotificationsEnabled(String label) {
    return 'অধিসূচনা নিমাত সক্ৰিয় হ’ল';
  }

  @override
  String muteNotificationsDisabled(String label) {
    return 'অধিসূচনা নিমাত নিষ্ক্ৰিয় হ’ল';
  }

  @override
  String get deleteChatConfirm =>
      'আপুনি নিশ্চিতনে যে এই কথোপকথন মচিব বিচাৰে? আপোনাৰ চেট তালিকাৰ পৰা বাৰ্তাসমূহ আঁতৰোৱা হ\'ব।';

  @override
  String get analyticsBetaNotice => 'এনালিটিক্স বৰ্তমান বিটা সংস্কৰণত আছে 🚀';

  @override
  String get createReceipt => 'ৰচিদ বনাওক';

  @override
  String get feedSubtitleTagline => 'স্থানীয় বজাৰ আৰু ৰীলছ আৱিষ্কাৰ';

  @override
  String get updateGpsLocationTooltip => 'GPS স্থান আপডেট কৰক';

  @override
  String get yourLocation => 'আপোনাৰ স্থান';

  @override
  String nearbyWithArea(String area) {
    return 'ওচৰ-পাঁজৰ ($area)';
  }

  @override
  String noShopsNearbyRadius(int radius) {
    return 'আপোনাৰ স্থানৰ ${radius}km ৰ ভিতৰত কোনো দোকান পোৱা নগ\'ল';
  }

  @override
  String get expandSearchRadiusHint =>
      'সন্ধান বঢ়াবলৈ ওপৰৰ দূৰত্ব ফিল্টাৰ বঢ়াই চাওক।';

  @override
  String get checkBackLaterHint => 'পিছত চাওক বা আন অঞ্চল বিচাৰক।';

  @override
  String get noItemsFound => 'কোনো সামগ্ৰী পোৱা নগ\'ল';

  @override
  String get tryAdjustingSearchOrCategory =>
      'আপোনাৰ সন্ধান বা শ্ৰেণী সলনি কৰি চাওক';

  @override
  String get verifyYourBusiness => 'আপোনাৰ ব্যৱসায় সত্যাপন কৰক';

  @override
  String get loadingApplicationStatus => 'আবেদনৰ অৱস্থা ল\'ড হৈ আছে...';

  @override
  String get getVerifiedBadgeDesc =>
      'Dhondoo To ত সত্যাপিত বেজ, ভিডিঅ\' প্ৰমাণ আৰু বিশ্বাস লাভ কৰক';

  @override
  String get applicationSubmitted => 'আবেদন দাখিল হ\'ল';

  @override
  String get applicationSubmittedDesc =>
      'আগবাঢ়িবলৈ ব্যৱসায় পঞ্জীয়ন বা পৰিচয় নথিপত্ৰ আপল\'ড কৰক';

  @override
  String get documentsUnderReview => 'নথিপত্ৰ পৰ্যালোচনাধীন হৈ আছে';

  @override
  String get documentsUnderReviewDesc =>
      'আমাৰ দলে আপোনাৰ নথিপত্ৰ পৰীক্ষা কৰি আছে (১–২ ঘণ্টা)';

  @override
  String get recordPremisesVideo => 'দোকান/কাৰ্যালয়ৰ ভিডিঅ\' ৰেকৰ্ড কৰক';

  @override
  String get recordPremisesVideoDesc =>
      'নথিপত্ৰ অনুমোদিত! চূড়ান্ত অনুমোদনৰ বাবে ৩০ ছেকেণ্ডৰ দোকান/কাৰ্যক্ষেত্ৰৰ ভিডিঅ\' ৰেকৰ্ড কৰক';

  @override
  String get videoUnderFinalReview => 'ভিডিঅ\' চূড়ান্ত পৰ্যালোচনাধীন';

  @override
  String get videoUnderFinalReviewDesc =>
      'আমাৰ দলে আপোনাৰ চৌহদৰ ভিডিঅ\' পৰীক্ষা কৰি আছে';

  @override
  String get verifiedBusinessStatus => 'সত্যাপিত ব্যৱসায়িক স্থিতি';

  @override
  String get verifiedBusinessStatusDesc =>
      'অফিচিয়েল Dhondoo To সত্যাপন বেজ আৰু ভিডিঅ\' প্ৰমাণ সক্ৰিয়!';

  @override
  String get reuploadRequired => 'পুনৰ আপল\'ড প্ৰয়োজনীয়';

  @override
  String get reuploadRequiredDesc =>
      'কাৰ্যব্যৱস্থা প্ৰয়োজনীয়: অনুগ্ৰহ কৰি অনুৰোধ কৰা নথিপত্ৰ বা ভিডিঅ\' পুনৰ আপল\'ড কৰক';

  @override
  String get verificationRejected => 'সত্যাপন নাকচ হ\'ল';

  @override
  String get verificationRejectedDesc =>
      'মতামত চাওক আৰু ব্যৱসায় সত্যাপনৰ বাবে পুনৰ আবেদন কৰক';

  @override
  String get subscriptionExpired => 'চাবস্ক্ৰিপচন ম্যাদ উকলিল';

  @override
  String get subscriptionExpiredDesc =>
      'আপোনাৰ সত্যাপন বেজ পুনৰ সক্ৰিয় কৰিবলৈ প্লেল নবীকৰণ কৰক';

  @override
  String get resumePrefix => 'আগবঢ়াওক: ';

  @override
  String get verificationLabel => 'সত্যাপন';

  @override
  String get reuploadBadge => 'পুনৰ আপল\'ড';

  @override
  String get uploadDocsBadge => 'নথি আপল\'ড';

  @override
  String get recordVideoBadge => 'ভিডিঅ\' ৰেকৰ্ড';

  @override
  String get inReviewBadge => 'পৰ্যালোচনাধীন';

  @override
  String get viewStatusBadge => 'অৱস্থা চাওক';

  @override
  String get verifyNowBadge => 'এতিয়াই সত্যাপন কৰক';

  @override
  String businessStatusUpdated(String status) {
    return 'ব্যৱসায়ৰ অৱস্থা $status লৈ আপডেট কৰা হ\'ল';
  }

  @override
  String failedToUpdateStatus(String error) {
    return 'অৱস্থা আপডেট কৰিবলৈ বিফল: $error';
  }

  @override
  String errorWithColon(String error) {
    return 'ত্ৰুটি: $error';
  }

  @override
  String get editBusinessInfo => 'ব্যৱসায়ৰ তথ্য সম্পাদনা কৰক';

  @override
  String get switchOrAddBusiness => 'ব্যৱসায় সলনি বা যোগ কৰক';

  @override
  String get noBusinessRegistered => 'কোনো ব্যৱসায় পঞ্জীয়ন কৰা হোৱা নাই';

  @override
  String get createShopPrompt =>
      'Dhondoo To ত বিক্ৰী আৰম্ভ কৰিবলৈ দোকান বা সেৱা প্ৰ\'ফাইল বনাওক';

  @override
  String get createBusinessNow => 'এতিয়াই ব্যৱসায় বনাওক';

  @override
  String get shopOperatingStatus => 'দোকান চলাচলৰ অৱস্থা';

  @override
  String get autoBasedOnTimings => 'অট\' (সময় অনুসৰি)';

  @override
  String get openManuallyOpened => 'খোলা (মেনুৱেলভাৱে খোলা)';

  @override
  String get closedManuallyClosed => 'বন্ধ (মেনুৱেলভাৱে বন্ধ)';

  @override
  String get manualOverrideLabel => 'মেনুৱেল অভাৰৰাইড';

  @override
  String get openLabel => 'খোলা';

  @override
  String get closedLabel => 'বন্ধ';

  @override
  String get autoScheduleLabel => 'অট\' সময়সূচী';

  @override
  String acceptingOrdersStatus(String status) {
    return 'অৰ্ডাৰ গ্ৰহণ কৰি আছে ($status)';
  }

  @override
  String autoTimingsValue(String open, String close) {
    return 'অট\' ($open - $close)';
  }

  @override
  String get noPaymentQrNoteAdded => 'কোনো পেমেণ্ট QR বা টোকা যোগ কৰা হোৱা নাই';

  @override
  String get socialMediaLinks => 'ছ\'চিয়েল মিডিয়া লিংকসমূহ';

  @override
  String socialLinksCount(int count) {
    return '$count টা লিংক যোগ কৰা হ\'ল';
  }

  @override
  String get noSocialLinksAdded => 'কোনো ছ\'চিয়েল লিংক যোগ কৰা হোৱা নাই';

  @override
  String get createBillingReceipt => 'বিলিং আৰু ৰচিদ বনাওক';

  @override
  String get createReceiptSubtitle =>
      'অফিচিয়েল বিল বনাওক, মুঠ গণনা কৰক আৰু অৰ্ডাৰ ট্ৰেক কৰক';

  @override
  String get viewDashboardAndOrders => 'ডেশ্বব\'ৰ্ড আৰু অৰ্ডাৰ চাওক';

  @override
  String get manageProductsAndServices =>
      'সামগ্ৰী, সেৱা আৰু অৰ্ডাৰ পৰিচালনা কৰক';

  @override
  String get businessInfoSaved => 'ব্যৱসায়ৰ তথ্য';

  @override
  String get businessNameLabel => 'ব্যৱসায়ৰ নাম';

  @override
  String get typeLabel => 'প্ৰকাৰ';

  @override
  String get slugLabel => 'শ্লাগ';

  @override
  String get statusLabel => 'স্থিতি:';

  @override
  String get changeProfileLogo => 'প্ৰ\'ফাইল ল\'গ\' সলনি কৰক';

  @override
  String get changeShopBanner => 'দোকানৰ বেনাৰ সলনি কৰক (16:9)';

  @override
  String get deleteBusiness => 'ব্যৱসায় মচি পেলাওক';

  @override
  String get areYouSure => 'আপুনি নিশ্চিতনে?';

  @override
  String deleteBusinessWarning(String name) {
    return 'ই \"$name\" আৰু ইয়াৰ সৈতে জড়িত সকলো সামগ্ৰী, সেৱা আৰু ৰীল স্থায়ীভাৱে মচি পেলাব। ইয়াক পূৰ্বৱৎ কৰিব নোৱাৰি।';
  }

  @override
  String get businessDeletedSuccess => 'ব্যৱসায় সফলতাৰে মচি পেলোৱা হ\'ল';

  @override
  String failedToDelete(String error) {
    return 'মচি পেলাবলৈ বিফল: $error';
  }

  @override
  String get primaryUpiRequiredForLink =>
      'লিংকৰ পৰা QR ক\'ড বনাবলৈ অনুগ্ৰহ কৰি প্ৰথমে আপোনাৰ প্ৰাথমিক UPI ID দিয়ক।';

  @override
  String get qrGeneratedFromUpi =>
      'আপোনাৰ UPI ID ৰ পৰা QR ক\'ড তৈয়াৰ হ\'ল! আপল\'ড কৰিবলৈ সাঁচকত টেপ কৰক।';

  @override
  String failedToGenerateQr(String error) {
    return 'QR বনাবলৈ বিফল: $error';
  }

  @override
  String get qr1Uploaded => 'QR 1 সফলতাৰে আপল\'ড হ\'ল!';

  @override
  String get qr2Uploaded => 'QR 2 সফলতাৰে আপল\'ড হ\'ল!';

  @override
  String failedToUploadQr(String error) {
    return 'QR আপল\'ড কৰিবলৈ বিফল: $error';
  }

  @override
  String get paymentDetailsSaved => 'পেমেণ্ট বিৱৰণ সফলতাৰে সাঁচি থোৱা হ\'ল! 💰';

  @override
  String failedToSavePayment(String error) {
    return 'পেমেণ্ট বিৱৰণ সাঁচিবলৈ বিফল: $error';
  }

  @override
  String get primaryQrLabel => 'প্ৰাথমিক QR ক\'ড';

  @override
  String get primaryQrTitle => 'প্ৰাথমিক পেমেণ্ট QR মিলাওক';

  @override
  String get secondaryQrTitle => 'দ্বিতীয় পেমেণ্ট QR মিলাওক';

  @override
  String get upiIdInvalidAt =>
      'অনুগ্ৰহ কৰি \"@\" থকা বৈধ UPI ID দিয়ক (যেনে name@okaxis)';

  @override
  String get paymentSetupHeaderDesc =>
      'অৰ্ডাৰৰ ধন পৰিশোধ কৰোঁতে গ্ৰাহকসকলে আপোনাৰ আপল\'ড কৰা QR ক\'ড আৰু UPI ID দেখিব।';

  @override
  String get primaryUpiRequiredHint => 'যেনে myshop@okicici বা 9876543210@ybl';

  @override
  String get secondaryUpiOptionalLabel => 'দ্বিতীয় UPI ID (বৈকল্পিক)';

  @override
  String get secondaryUpiHint => 'যেনে backup@paytm';

  @override
  String get qrCodesSectionTitle => 'পেমেণ্ট QR ক\'ড (সৰ্বাধিক ২)';

  @override
  String get qr1Label => 'QR ক\'ড 1 (প্ৰাথমিক)';

  @override
  String get qr2Label => 'QR ক\'ড 2 (বেকআপ / বৈকল্পিক)';

  @override
  String get generateFromUpiBtn => 'UPI ৰ পৰা বনাওক';

  @override
  String get uploadQrBtn => 'QR আপল\'ড কৰক';

  @override
  String get paymentInstructionsHint =>
      'যেনে পেমেণ্টৰ পিছত চেটত স্ক্ৰীণশ্বট পঠিয়াওক, বা কেছ অন ডেলিভাৰীৰ বাবে কল কৰক।';

  @override
  String get socialLinksUpdated => 'ছ\'চিয়েল লিংক আপডেট হ\'ল!';

  @override
  String failedToSaveSocialLinks(String error) {
    return 'ছ’চিয়েল মিডিয়া লিংক সংৰক্ষণ কৰাত ব্যৰ্থ হ’ল: $error';
  }

  @override
  String get manageSocialLinks => 'ছ\'চিয়েল লিংক পৰিচালনা কৰক';

  @override
  String get socialLinksHeaderDesc =>
      'আপোনাৰ দোকানৰ পৃষ্ঠাৰ তলত পোনপটীয়া লিংক দেখুৱাবলৈ আপোনাৰ ছ\'চিয়েল প্ৰ\'ফাইল যোগ দিয়ক।';

  @override
  String get instagramProfileUrl => 'Instagram প্ৰ\'ফাইল URL';

  @override
  String get facebookPageUrl => 'Facebook পেজ URL';

  @override
  String get youtubeChannelUrl => 'YouTube চেনেল URL';

  @override
  String get whatsappNumberOrLink => 'WhatsApp নম্বৰ / লিংক';

  @override
  String get whatsappHint => '১০-অংকৰ নম্বৰ বা https://wa.me/...';

  @override
  String get snapchatProfileUrl => 'Snapchat প্ৰ\'ফাইল URL';

  @override
  String get linkedinProfileUrl => 'LinkedIn প্ৰ\'ফাইল URL';

  @override
  String get emailAddress => 'ইমেইল ঠিকনা';

  @override
  String get emailHint => 'contact@yourshop.com';

  @override
  String get saveSocialLinksBtn => 'ছ\'চিয়েল লিংক সাঁচক';

  @override
  String get savingDots => 'সাঁচি আছে...';

  @override
  String get qrCodeDownloaded => 'QR ক\'ড ডাউনল\'ড হ\'ল!';

  @override
  String failedToSaveQr(String error) {
    return 'QR সাঁচিবলৈ বিফল: $error';
  }

  @override
  String shareShopQrText(String name, String url) {
    return 'Dhondoo To ত $name চাবলৈ স্কেন কৰক!\n$url';
  }

  @override
  String copiedProfileUrl(String url) {
    return '$url কপি হ\'ল';
  }

  @override
  String get verifiedMerchant => 'সত্যাপিত ব্যৱসায়ী';

  @override
  String get scanQrToOpenShop => 'দোকান পোনপটীয়াকৈ খুলিবলৈ QR স্কেন কৰক';

  @override
  String get shareLink => 'লিংক শ্বেয়াৰ কৰক';

  @override
  String get saveQr => 'QR সাঁচক';

  @override
  String get openShopUrl => 'দোকান URL খোলক';

  @override
  String get selectYourRole => 'আপোনাৰ ভূমিকা নিৰ্বাচন কৰক';

  @override
  String get roleCustomerTitle => 'গ্ৰাহক';

  @override
  String get roleCustomerSubtitle => 'ওচৰৰ দোকানসমূহ চাওক আৰু সামগ্ৰী কিনক';

  @override
  String get roleShopkeeperTitle => 'দোকানী / ব্যৱসায়';

  @override
  String get roleShopkeeperSubtitle =>
      'আপোনাৰ ডিজিটেল দোকান বনাওক আৰু পৰিচালনা কৰক';

  @override
  String get businessTypeRetail => 'খুচুৰা দোকান';

  @override
  String get businessTypeGrocery => 'গেলামাল / গ্ৰ\'চাৰী';

  @override
  String get businessTypeRestaurant => 'ৰেষ্টুৰেণ্ট / কেফে';

  @override
  String get businessTypePharmacy => 'ফাৰ্মাচী / মেডিকেল';

  @override
  String get businessTypeService => 'সেৱা প্ৰদানকাৰী';

  @override
  String get businessTypeB2b => 'B2B যোগানকাৰী / পাইকাৰী';

  @override
  String get businessTypeOther => 'অন্যান্য';

  @override
  String failedToPickBanner(String error) {
    return 'বেনাৰ বাছনি কৰিবলৈ বিফল: $error';
  }

  @override
  String gpsAcquiredHighAccuracy(int accuracy) {
    return 'লাইভ GPS পোৱা গ\'ল (সঠিকতা: ±${accuracy}m)';
  }

  @override
  String get gpsWeakIndoorNotice =>
      'GPS দুৰ্বল/ইনড\'ৰ। চেটেলাইট মেপত সঠিক স্থান বাছনি কৰিবলৈ \"মেপত দোকান পিন কৰক\" ত টেপ কৰক।';

  @override
  String failedToGetGps(String error) {
    return 'GPS স্থান লাভ কৰিবলৈ বিফল: $error';
  }

  @override
  String failedToUploadBanner(String error) {
    return 'বেনাৰ আপল\'ড কৰিবলৈ বিফল: $error';
  }

  @override
  String get uploadShopBannerRequired =>
      'অনুগ্ৰহ কৰি দোকানৰ বেনাৰ আপল\'ড কৰক (16:9 লেণ্ডস্কেপ)';

  @override
  String get selectLocationRequired =>
      'অনুগ্ৰহ কৰি মেপত আপোনাৰ দোকানৰ স্থান পিন কৰক বা লাইভ GPS ব্যৱহাৰ কৰক';

  @override
  String get shopUpdateRequestSubmitted =>
      'এডমিন পৰ্যালোচনাৰ বাবে দোকান আপডেট অনুৰোধ দাখিল হ\'ল!';

  @override
  String failedToSaveShop(String error) {
    return 'দোকান সাঁচিবলৈ বিফল: $error';
  }

  @override
  String get locationAddressMismatch => 'স্থান আৰু ঠিকনা অমিল';

  @override
  String get locationMismatchDesc =>
      'আপুনি টাইপ কৰা ঠিকনা আপোনাৰ নিৰ্বাচিত মেপ পিন/GPS স্থানাংকৰ সৈতে নিমিলে।';

  @override
  String get editAddress => 'ঠিকনা সম্পাদনা কৰক';

  @override
  String get movePinToAddress => 'পিন ঠিকনালৈ নিওক';

  @override
  String get autoFillFromGps => 'GPS ৰ পৰা অট\'-পূৰণ কৰক';

  @override
  String get noticeTitle => 'জাননী';

  @override
  String get reviewBtn => 'পৰ্যালোচনা কৰক';

  @override
  String get proceedBtn => 'আগবাঢ়ক';

  @override
  String mismatchState(String expected, String entered) {
    return 'ৰাজ্য অমিল: মেপ পিন $expected ত আছে, $entered ত নহয়।';
  }

  @override
  String mismatchPincode(String expected, String entered) {
    return 'পিনক\'ড অমিল: পিন স্থান PIN $expected, $entered নহয়।';
  }

  @override
  String mismatchManualPinDrift(String expected, String entered) {
    return 'পিন স্থান ($expected) আপোনাৰ টাইপ কৰা ঠিকনা ($entered) ৰ সৈতে নিমিলে। \"পিন ঠিকনালৈ নিওক\" ত টেপ কৰক বা মেপত পিন মিলাওক।';
  }

  @override
  String mismatchDistanceCritical(String distance) {
    return 'ঠিকনা আপোনাৰ বৰ্তমান GPS স্থানৰ পৰা $distance km দূৰত আছে।';
  }

  @override
  String mismatchDistanceMinor(String distance) {
    return 'টাইপ কৰা ঠিকনা GPS পিনৰ পৰা ~$distance km দূৰত। মেনুৱেল পিনৰ সৈতে আগবাঢ়িছে।';
  }

  @override
  String mismatchDistrict(String expected, String entered) {
    return 'জিলা অমিল: পিন $expected জিলাত আছে, $entered ত নহয়।';
  }

  @override
  String get uploadStorefrontBanner => 'দোকানৰ বেনাৰ আপল\'ড কৰক *';

  @override
  String get required16by9 => 'প্ৰয়োজনীয় (16:9 লেণ্ডস্কেপ)';

  @override
  String get shopBanner16by9 => 'দোকান বেনাৰ (16:9) *';

  @override
  String get shopNameMin3 => 'দোকানৰ নাম কমেও ৩ টা আখৰৰ হ\'ব লাগিব';

  @override
  String get valid10DigitMobile => 'বৈধ ১০-অংকৰ ম\'বাইল নম্বৰ দিয়ক';

  @override
  String get businessTypeRequired => 'ব্যৱসায়ৰ প্ৰকাৰ *';

  @override
  String get shopLocationAndAddress => 'দোকানৰ স্থান আৰু ঠিকনা';

  @override
  String get autoDetectingAddress =>
      'স্বয়ংক্ৰিয়ভাৱে ঠিকনা চিনাক্ত কৰি আছে...';

  @override
  String get pincode6DigitsRequired => '৬-অংকৰ পিনক\'ড প্ৰয়োজনীয়';

  @override
  String get hideProductsWhenClosed => 'বন্ধ থকাৰ সময়ত সামগ্ৰী লুকুৱাওক';

  @override
  String get hideProductsWhenClosedSub =>
      'ষ্টোৰ স্থিতি CLOSED হ\'লে ৰাজহুৱা অনুসন্ধানৰ পৰা লুকুৱাওক।';

  @override
  String get exactMapPin => 'সঠিক মেপ পিন';

  @override
  String get gpsReady => 'GPS সাজু';

  @override
  String get refreshLiveGps => 'লাইভ GPS ৰিফ্ৰেছ কৰক';

  @override
  String get indoorGpsWarning =>
      'ইনড\'ৰ GPS অলপ লৰচৰ হ\'ব পাৰে। তলৰ চেটেলাইট মেপত আপোনাৰ দোকানৰ সঠিক চিহ্ন পৰীক্ষা কৰক।';

  @override
  String get pinpointShopOnMap => 'মেপত দোকান পিন কৰক (চেটেলাইট)';

  @override
  String get adjustExactPinOnMap => 'মেপত সঠিক পিন মিলাওক (চেটেলাইট)';

  @override
  String get verifyingLocation => 'স্থান সত্যাপন হৈ আছে...';

  @override
  String get savingShop => 'দোকান সাঁচি আছে...';

  @override
  String get editModeReviewNotice =>
      'বিৱৰণ আপডেট কৰিলে এডমিনলৈ পৰ্যালোচনা অনুৰোধ পঠোৱা হয়।';

  @override
  String get uploadAtLeastOneProductImage =>
      'অনুগ্ৰহ কৰি কমেও এখন সামগ্ৰীৰ ছবি আপল\'ড কৰক';

  @override
  String get businessIdMissingCreateFirst =>
      'ব্যৱসায় ID নাইকিয়া হৈছে। অনুগ্ৰহ কৰি প্ৰথমে ব্যৱসায় বনাওক।';

  @override
  String get productUpdatedSuccess => 'সামগ্ৰী সফলতাৰে আপডেট হ\'ল';

  @override
  String get productAddedSuccess => 'সামগ্ৰী সফলতাৰে যোগ হ\'ল';

  @override
  String get photos1To4Required => 'ফটো (১–৪) *';

  @override
  String get addPhoto => 'ফটো যোগ কৰক';

  @override
  String get productNameRequired => 'সামগ্ৰীৰ নাম *';

  @override
  String get productNameMin2 => 'সামগ্ৰীৰ নাম কমেও ২ টা আখৰৰ হ\'ব লাগিব';

  @override
  String get priceRupeesRequired => 'মূল্য (₹) *';

  @override
  String get validPriceRequired => 'বৈধ মূল্য প্ৰয়োজনীয়';

  @override
  String get validQuantityRequired => 'বৈধ পৰিমাণ প্ৰয়োজনীয়';

  @override
  String get categoryRequiredStar => 'শ্ৰেণী *';

  @override
  String get categoryRequired => 'শ্ৰেণী প্ৰয়োজনীয়';

  @override
  String get visibilityRequired => 'দৃশ্যমানতা *';

  @override
  String get qualityRequired => 'গুণমান *';

  @override
  String get orderTypeRequired => 'অৰ্ডাৰ প্ৰকাৰ *';

  @override
  String get badgeRequired => 'বেজ *';

  @override
  String get descriptionRequiredStar => 'বিৱৰণ *';

  @override
  String get descriptionRequired => 'বিৱৰণ প্ৰয়োজনীয়';

  @override
  String get updateProductBtn => 'সামগ্ৰী আপডেট কৰক';

  @override
  String get uploadServiceThumbnailRequired =>
      'অনুগ্ৰহ কৰি সেৱাৰ থাম্বনেইল ফটো আপল\'ড কৰক';

  @override
  String get serviceUpdatedSuccess => 'সেৱা সফলতাৰে আপডেট হ\'ল';

  @override
  String get serviceAddedSuccess => 'সেৱা সফলতাৰে যোগ হ\'ল';

  @override
  String get serviceThumbnailPhotoRequired => 'সেৱা থাম্বনেইল (ফটো) *';

  @override
  String get uploadServicePhoto => 'সেৱা ফটো আপল\'ড কৰক';

  @override
  String get servicePromoVideoOptional => 'সেৱা প্ৰ\'ম\' ভিডিঅ\' (বৈকল্পিক)';

  @override
  String get videoUploaded => 'ভিডিঅ\' আপল\'ড হ\'ল';

  @override
  String get addShortVideo => 'চুটি ভিডিঅ\' যোগ কৰক';

  @override
  String get serviceNameRequired => 'সেৱাৰ নাম *';

  @override
  String get serviceNameMin2 => 'সেৱাৰ নাম কমেও ২ টা আখৰৰ হ\'ব লাগিব';

  @override
  String get startingPriceRupeesRequired => 'আৰম্ভণি মূল্য (₹) *';

  @override
  String get durationExampleRequired => 'সময়সীমা * (যেনে ১ ঘণ্টা)';

  @override
  String get durationRequired => 'সময়সীমা প্ৰয়োজনীয়';

  @override
  String get suggestionRequired => 'পৰামৰ্শ *';

  @override
  String get serviceDescriptionRequired => 'সেৱাৰ বিৱৰণ *';

  @override
  String get updateServiceBtn => 'সেৱা আপডেট কৰক';

  @override
  String get uploadReelVideoRequired =>
      'অনুগ্ৰহ কৰি ৰীলৰ বাবে ভিডিঅ\' আপল\'ড কৰক';

  @override
  String get uploadReelCoverRequired =>
      'অনুগ্ৰহ কৰি ৰীলৰ বাবে কভাৰ থাম্বনেইল (9:16) আপল\'ড কৰক';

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
  String get verifiedOnPlatform => 'Dhondoo To প্লেটফৰ্মত সত্যাপিত';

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
    return 'দাখিল বিফল: $error';
  }

  @override
  String get selectFileAndUpload => 'ফাইল বাছক আৰু আপল\'ড কৰক';

  @override
  String get uploadDocumentBtn => 'নথিপত্ৰ আপল\'ড কৰক';

  @override
  String get reelUpdatedSuccess => 'ৰীল সফলতাৰে আপডেট হ\'ল';

  @override
  String get reelPublishedSuccess => 'ৰীল সফলতাৰে প্ৰকাশ হ\'ল';

  @override
  String failedToSaveReel(String error) {
    return 'ৰীল সাঁচিবলৈ বিফল: $error';
  }

  @override
  String get reelVideoRequired => 'ৰীল ভিডিঅ\' *';

  @override
  String get videoReady => 'ভিডিঅ\' সাজু';

  @override
  String get uploadVideoRequired => 'ভিডিঅ\' আপল\'ড কৰক *';

  @override
  String get cover9by16Required => 'কভাৰ (9:16) *';

  @override
  String get uploadCoverRequired => 'কভাৰ আপল\'ড কৰক *';

  @override
  String get reelTitleRequired => 'ৰীল শিৰোনাম *';

  @override
  String get reelTitleMin2 => 'ৰীল শিৰোনাম কমেও ২ টা আখৰৰ হ\'ব লাগিব';

  @override
  String get descriptionCaptionRequired => 'বিৱৰণ / কেপচন *';

  @override
  String get updateReelBtn => 'ৰীল আপডেট কৰক';

  @override
  String get publishReelBtn => 'ৰীল প্ৰকাশ কৰক';

  @override
  String get enumRefurbished => 'ৰিফাৰ্বিছড';

  @override
  String get enumUsed => 'ব্যৱহৃত (ছেকেণ্ড-হেণ্ড)';

  @override
  String get enumEconomy => 'ইক\'নমি';

  @override
  String get enumCustom => 'কাষ্টম';

  @override
  String get enumBulk => 'পাইকাৰী';

  @override
  String get enumRegular => 'নিয়মীয়া';

  @override
  String get enumFeatured => 'বৈশিষ্ট্যপূৰ্ণ';

  @override
  String get enumBestseller => 'বেষ্টচেলাৰ';

  @override
  String get enumNewArrival => 'নতুন আগমন';

  @override
  String get enumDiscount => 'ৰেহাই';

  @override
  String get enumBooking => 'বুকিং';

  @override
  String get enumOnSite => 'অন-ছাইট';

  @override
  String get enumRemote => 'ৰিম\'ট';

  @override
  String get enumDefault => 'ডিফল্ট';

  @override
  String get enumPopular => 'জনপ্ৰিয়';

  @override
  String get enumBestValue => 'শ্ৰেষ্ঠ মূল্য';

  @override
  String get enumTopRated => 'শীৰ্ষ ৰেটেড';

  @override
  String get scanQrShort => 'QR স্কেন';

  @override
  String get yourBusiness => 'আপোনাৰ ব্যৱসায়';

  @override
  String get businessAlreadyVerified => 'এই ব্যৱসায়টো ইতিমধ্যে সত্যাপিত!';

  @override
  String get switchBusinessAccount => 'ব্যৱসায় একাউণ্ট সলনি কৰক';

  @override
  String get addBusiness => 'ব্যৱসায় যোগ কৰক';

  @override
  String switchedActiveBusiness(String name) {
    return 'সক্ৰিয় ব্যৱসায় $name লৈ সলনি কৰা হ\'ল';
  }

  @override
  String errorLoadingBusinesses(String error) {
    return 'ব্যৱসায় ল\'ড কৰোঁতে ত্ৰুটি: $error';
  }

  @override
  String get addAnotherBusiness => 'আন এটা ব্যৱসায় যোগ কৰক';

  @override
  String get businessDocuments => 'ব্যৱসায়ৰ নথিপত্ৰ';

  @override
  String get businessDocsSubtitle => 'ব্যৱসায় পঞ্জীয়ন আৰু ঠিকনাৰ প্ৰমাণ';

  @override
  String get manageYourAccount => 'আপোনাৰ একাউণ্ট পৰিচালনা কৰক';

  @override
  String get updateInfo => 'তথ্য আপডেট কৰক';

  @override
  String get deleteAcc => 'একাউণ্ট মচক';

  @override
  String get verifyYourBusinessBeta => 'আপোনাৰ ব্যৱসায় সত্যাপন কৰক (বিটা)';

  @override
  String get viewSubscriptionBeta => 'চাবস্ক্ৰিপচন চাওক (বিটা)';

  @override
  String get viewYourDocument => 'আপোনাৰ নথিপত্ৰ চাওক';

  @override
  String get radiusLabel => 'ব্যাসাৰ্ধ:';

  @override
  String get radiusMax => '100km (সৰ্বাধিক)';

  @override
  String get previewLabel => 'পূৰ্বদৰ্শন';

  @override
  String get closeShop => 'দোকান বন্ধ কৰক';

  @override
  String get openShop => 'দোকান খোলক';

  @override
  String couldNotOpenLink(String error, Object url) {
    return 'লিংক খুলিব পৰা নগ’ল: $error';
  }

  @override
  String connectWithName(String name) {
    return '$name ৰ সৈতে সংযুক্ত হওক';
  }

  @override
  String get connectWithUs => 'আমাৰ সৈতে সংযুক্ত হওক';

  @override
  String get officialVerifiedMerchant => 'অফিচিয়েল সত্যাপিত ব্যৱসায়ী ✓';

  @override
  String get unavailableLabel => 'অনুপলব্ধ';

  @override
  String get businessVerificationPending => 'ব্যৱসায় সত্যাপন বাকী আছে';

  @override
  String get officialPremisesVerificationVideo =>
      'অফিচিয়েল চৌহদ সত্যাপন ভিডিঅ\'';

  @override
  String get failedToPlayVerificationVideo => 'সত্যাপন ভিডিঅ\' চলাবলৈ বিফল';

  @override
  String get verifiedPremisesIdentity =>
      'সত্যাপিত ভৌতিক চৌহদ আৰু ব্যৱসায়ী পৰিচয়';

  @override
  String get createNewReceiptOrder => 'নতুন ৰচিদ আৰু অৰ্ডাৰ বনাওক';

  @override
  String itemsCount(int count) {
    return '$count টা সামগ্ৰী';
  }

  @override
  String get deliverToCustomer => 'গ্ৰাহকলৈ ডেলিভাৰী:';

  @override
  String get deliveryAddressColon => 'ডেলিভাৰী ঠিকনা:';

  @override
  String get mapsShort => 'মেপ';

  @override
  String get acceptOrderAction => 'অৰ্ডাৰ গ্ৰহণ কৰক 🟢';

  @override
  String get rejectOrderAction => 'অৰ্ডাৰ নাকচ কৰক 🔴';

  @override
  String get confirmPaymentAction => 'পেমেণ্ট নিশ্চিত কৰক 🟢';

  @override
  String get cancelOrderAction => 'অৰ্ডাৰ বাতিল কৰক 🔴';

  @override
  String get markReadyAction => 'সাজু চিহ্নিত কৰক 🟢';

  @override
  String get handedOverAction => 'হস্তান্তৰ কৰা হ\'ল 🟢';

  @override
  String get dispatchCourierAction => 'কুৰিয়াৰ / ডিস্পেচ কৰক 🟢';

  @override
  String get trackOrderAction => 'অৰ্ডাৰ ট্ৰেক কৰক 🛵';

  @override
  String get cancelCourierAction => 'কুৰিয়াৰ বাতিল কৰক 🔴';

  @override
  String get bookingCourierProgress =>
      'কুৰিয়াৰ বুক হৈ আছে / অৱস্থা আপডেট হৈ আছে... ⏳';

  @override
  String get bookingCourierLabel => 'কুৰিয়াৰ বুক হৈ আছে... ⏳';

  @override
  String get markDeliveredAction => 'ডেলিভাৰ চিহ্নিত কৰক 🟢';

  @override
  String get createEditReceiptAction => 'ৰচিদ বনাওক / সম্পাদনা কৰক 📄';

  @override
  String get payShopViaUpiAction =>
      'UPI (GPay/PhonePe/Paytm) ৰে দোকানক পৰিশোধ কৰক ⚡';

  @override
  String get viewDownloadReceiptAction => 'ৰচিদ চাওক / ডাউনল\'ড কৰক 📄';

  @override
  String get liveTrackDeliveryAction => 'ডেলিভাৰী লাইভ ট্ৰেক কৰক 🛵';

  @override
  String get confirmParcelReceivedAction =>
      'পাৰ্চেল পোৱাটো নিশ্চিত কৰক / ডেলিভাৰ চিহ্নিত কৰক ✅';

  @override
  String get cancelCourierTitle => 'কুৰিয়াৰ বাতিল কৰিবনে?';

  @override
  String get cancelCourierConfirmBody =>
      'আপুনি নিশ্চিতনে যে এই কুৰিয়াৰ বুকিং বাতিল কৰিব বিচাৰে? ই গ্ৰাহকক জনাব আৰু অৰ্ডাৰটো পুনৰ সাজু অৱস্থালৈ উভতাই নিব।';

  @override
  String get noKeepBooking => 'নহয়, বুকিং ৰাখক';

  @override
  String get courierBookingCancelled => 'কুৰিয়াৰ বুকিং বাতিল হ\'ল ❌';

  @override
  String failedToCancelCourier(String error) {
    return 'কুৰিয়াৰ বাতিল কৰিবলৈ বিফল: $error';
  }

  @override
  String get yesCancelCourier => 'হয়, কুৰিয়াৰ বাতিল কৰক';

  @override
  String couldNotOpenTrackingUrl(String url) {
    return 'ট্ৰেকিং URL খুলিব পৰা নগ\'ল: $url';
  }

  @override
  String get liveTrackingUnavailable =>
      'লাইভ ট্ৰেকিং লিংক এতিয়াও উপলব্ধ নহয়। বিক্ৰেতাৰ সৈতে যোগাযোগ কৰক বা কুৰিয়াৰ পিকআপৰ বাবে অপেক্ষা কৰক।';

  @override
  String get statusPaymentConfirmed => 'পেমেণ্ট নিশ্চিত হ\'ল';

  @override
  String get statusDispatched => 'ডিস্পেচ হ\'ল';

  @override
  String get statusOutForDelivery => 'ডেলিভাৰীৰ বাবে ওলাইছে';

  @override
  String get statusOrderCancelled => 'অৰ্ডাৰ বাতিল হ\'ল';

  @override
  String get statusOrderRejectedByShop => 'দোকানৰ দ্বাৰা অৰ্ডাৰ নাকচ';

  @override
  String get stepPlaced => 'দিয়া হ\'ল';

  @override
  String get stepAccepted => 'গৃহীত';

  @override
  String get stepPreparing => 'প্ৰস্তুত হৈছে';

  @override
  String get stepOnWay => 'বাটত';

  @override
  String get stepDelivered => 'ডেলিভাৰ';

  @override
  String get catalogEmptyNotice =>
      'আপোনাৰ দোকানৰ কেটালগত এতিয়াও কোনো সামগ্ৰী নাই।';

  @override
  String get pickProductFromShop => 'আপোনাৰ দোকানৰ পৰা সামগ্ৰী বাছক';

  @override
  String couldNotLoadShopProducts(String error) {
    return 'দোকানৰ সামগ্ৰী ল\'ড কৰিব পৰা নগ\'ল: $error';
  }

  @override
  String enterItemNameIndex(int index) {
    return 'অনুগ্ৰহ কৰি সামগ্ৰী #$index ৰ নাম দিয়ক';
  }

  @override
  String enterItemPricePositive(String name) {
    return 'অনুগ্ৰহ কৰি \"$name\" ৰ বাবে মূল্য (> 0) দিয়ক';
  }

  @override
  String failedToCreateReceiptOrder(String error) {
    return 'ৰচিদ আৰু অৰ্ডাৰ বনাবলৈ বিফল: $error';
  }

  @override
  String get noShopToCreateReceipt =>
      'ৰচিদ বনাবলৈ আপুনি প্ৰথমে এখন দোকান বনাব লাগিব।';

  @override
  String get createReceiptAndOrder => 'ৰচিদ আৰু অৰ্ডাৰ বনাওক';

  @override
  String get customerDetails => 'গ্ৰাহকৰ বিৱৰণ';

  @override
  String get customerNameRequired => 'গ্ৰাহকৰ নাম *';

  @override
  String get enterCustomerName => 'গ্ৰাহকৰ নাম লিখক';

  @override
  String get customerPhoneRequired => 'গ্ৰাহকৰ ফোন নম্বৰ *';

  @override
  String get enterValidPhone => 'বৈধ ফোন নম্বৰ লিখক';

  @override
  String get counterPickup => 'কাউণ্টাৰ / পিকআপ';

  @override
  String get homeDelivery => 'হ’ম ডেলিভাৰী 🚗💨';

  @override
  String get deliveryAddressRequired => 'ডেলিভাৰী ঠিকনা *';

  @override
  String get deliveryChargeOptional => 'ডেলিভাৰী মাচুল (₹) (বৈকল্পিক)';

  @override
  String get orderPaymentStatus => 'অৰ্ডাৰ / পেমেণ্ট অৱস্থা';

  @override
  String get deliveredPaid => 'ডেলিভাৰ / পৰিশোধিত';

  @override
  String get acceptedPending => 'গৃহীত / বাকী';

  @override
  String get noteOptional => 'টোকা (বৈকল্পিক)';

  @override
  String get itemsParticulars => 'সামগ্ৰী / বিৱৰণ';

  @override
  String get catalogBtn => 'কেটালগ';

  @override
  String itemIndexNameRequired(int index) {
    return 'সামগ্ৰী #$index নাম *';
  }

  @override
  String get unitPriceRequired => 'একক মূল্য (₹) *';

  @override
  String subtotalItemsCount(int count) {
    return 'উপ-মুঠ ($count টা সামগ্ৰী)';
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
  String get grandTotal => 'সৰ্বমুঠ';

  @override
  String get creatingOrderAndReceipt => 'অৰ্ডাৰ আৰু ৰচিদ বনোৱা হৈছে...';

  @override
  String get createOrderAndGenerateReceipt =>
      'অৰ্ডাৰ বনাওক আৰু ৰচিদ জেনেৰেট কৰক';

  @override
  String get orderReceiptUpdated => 'অৰ্ডাৰ আৰু ৰচিদ সফলতাৰে আপডেট হ\'ল!';

  @override
  String failedToUpdateReceipt(String error) {
    return 'ৰচিদ আপডেট কৰিবলৈ বিফল: $error';
  }

  @override
  String shareOrderReceiptFromShop(String id, String shop) {
    return '$shop ৰ পৰা অৰ্ডাৰ ৰচিদ #$id';
  }

  @override
  String shareOrderReceiptId(String id) {
    return 'অৰ্ডাৰ ৰচিদ #$id';
  }

  @override
  String couldNotShareReceipt(String error) {
    return 'ৰচিদ শ্বেয়াৰ কৰিব পৰা নগ\'ল: $error';
  }

  @override
  String get editOrderAndReceipt => 'অৰ্ডাৰ আৰু ৰচিদ সম্পাদনা কৰক';

  @override
  String get orderReceiptPreview => 'অৰ্ডাৰ ৰচিদ পূৰ্বদৰ্শন';

  @override
  String get orderReceipt => 'অৰ্ডাৰ ৰচিদ';

  @override
  String get editItemsDetailsTooltip => 'সামগ্ৰী / বিৱৰণ সম্পাদনা কৰক';

  @override
  String get shareDownloadReceiptTooltip => 'ৰচিদ শ্বেয়াৰ / ডাউনল\'ড কৰক';

  @override
  String get shareDownloadReceiptBtn => 'ৰচিদ শ্বেয়াৰ / ডাউনল\'ড কৰক';

  @override
  String get editOrderReceiptDetails => 'অৰ্ডাৰ আৰু ৰচিদ বিৱৰণ সম্পাদনা কৰক';

  @override
  String get deliveryAddressOptional => 'ডেলিভাৰী ঠিকনা (বৈকল্পিক)';

  @override
  String get saveAndUpdateReceipt => 'সাঁচক আৰু ৰচিদ আপডেট কৰক';

  @override
  String get officialOrderReceipt => 'অফিচিয়েল অৰ্ডাৰ ৰচিদ';

  @override
  String get phonePrefix => 'ফোন: ';

  @override
  String get shopQr => 'দোকান QR';

  @override
  String get orderIdPrefix => 'অৰ্ডাৰ ID: ';

  @override
  String get counterPickupUpper => 'কাউণ্টাৰ / পিকআপ';

  @override
  String get homeDeliveryUpper => 'হ\'ম ডেলিভাৰী';

  @override
  String get customerNameUpper => 'গ্ৰাহকৰ নাম';

  @override
  String get customerPhoneUpper => 'গ্ৰাহকৰ ফোন';

  @override
  String get addressUpper => 'ঠিকনা';

  @override
  String get particularsUpper => 'বিৱৰণ';

  @override
  String get qtyUpper => 'পৰিমাণ';

  @override
  String get rateUpper => 'দৰ';

  @override
  String get amountUpper => 'ৰাশি';

  @override
  String get totalUpper => 'মুঠ';

  @override
  String get rupeesInWordsPrefix => 'আখৰেৰে টকা: ';

  @override
  String get notePrefix => 'টোকা: ';

  @override
  String forShopUpper(String shop) {
    return 'বাবে $shop';
  }

  @override
  String get authorizedSignature => 'কৰ্তৃত্বপ্ৰাপ্ত স্বাক্ষৰ';

  @override
  String get orderPaymentTitle => 'অৰ্ডাৰ পেমেণ্ট';

  @override
  String orderShopSubtitle(String id, String shop) {
    return 'অৰ্ডাৰ #$id • $shop';
  }

  @override
  String get shareQr => 'QR শ্বেয়াৰ কৰক';

  @override
  String get downloadQr => 'QR ডাউনল\'ড কৰক';

  @override
  String get totalPayableUpper => 'মুঠ পৰিশোধযোগ্য';

  @override
  String get noQrUploadedNotice =>
      'এই দোকানীয়ে এতিয়াও কোনো QR ক\'ড আপল\'ড কৰা নাই।\nআপুনি তলত দিয়া তেওঁলোকৰ UPI ID ৰে পৰিশোধ কৰিব পাৰে।';

  @override
  String get scanAndPayAnyUpi =>
      'যিকোনো UPI এপ (GPay, PhonePe, Paytm, BHIM) ৰে স্কেন কৰি পৰিশোধ কৰক';

  @override
  String get payViaUpiAppTitle =>
      'UPI এপ (GPay / PhonePe / Paytm) ৰে পৰিশোধ কৰক';

  @override
  String payViaSecondaryUpiWithId(String upi) {
    return 'দ্বিতীয় UPI ($upi) ৰে পৰিশোধ কৰক';
  }

  @override
  String get payViaSecondaryUpi => 'দ্বিতীয় UPI ৰে পৰিশোধ কৰক';

  @override
  String get primaryUpiId => 'প্ৰাথমিক UPI ID';

  @override
  String get secondaryUpiId => 'দ্বিতীয় UPI ID';

  @override
  String get shopPaymentNote => 'দোকান পেমেণ্ট টোকা';

  @override
  String get copied => 'কপি হ\'ল';

  @override
  String copiedPasteUpi(String label) {
    return '$label কপি হ\'ল! আপুনি আপোনাৰ UPI এপত পেষ্ট কৰিব পাৰে।';
  }

  @override
  String get couldNotOpenPaymentApp =>
      'পেমেণ্ট এপ স্বয়ংক্ৰিয়ভাৱে খুলিব পৰা নগ\'ল। QR ক\'ড ব্যৱহাৰ কৰক বা UPI ID কপি কৰক।';

  @override
  String get mainScannerQr => 'মুখ্য স্কেনাৰ QR';

  @override
  String get scannerQr1TapFlip => 'স্কেনাৰ QR 1 (ওলোটা কৰিবলৈ টেপ কৰক 🔄)';

  @override
  String get scannerQr2TapFlip => 'স্কেনাৰ QR 2 (ওলোটা কৰিবলৈ টেপ কৰক 🔄)';

  @override
  String get noAddressStringProvided => 'কোনো ঠিকনা দিয়া হোৱা নাই';

  @override
  String gpsCoordinatesValue(String coords) {
    return 'GPS স্থানাংক: $coords';
  }

  @override
  String get customTrackingLinkOptional =>
      'কাষ্টম ট্ৰেকিং লিংক / URL (বৈকল্পিক)';

  @override
  String get customTrackingHint => 'যেনে Uber/Porter/Dunzo ট্ৰেকিং লিংক...';

  @override
  String get driverPartnerName => 'ড্ৰাইভাৰ / পাৰ্টনাৰৰ নাম';

  @override
  String get driverNameExample => 'যেনে ৰমেশ';

  @override
  String get driverPhoneNumber => 'ড্রাইভাৰৰ ఫోਨ নম্বৰ';

  @override
  String get statusMessageDeliveryNote => 'অৱস্থা বাৰ্তা / ডেলিভাৰী টোকা';

  @override
  String get statusMessageExample =>
      'যেনে বাটত আছে! আনুমানিক ডেলিভাৰী ২০ মিনিট।';

  @override
  String get updatingStatusDots => 'অৱস্থা আপডেট হৈ আছে...';

  @override
  String get liveDeliveryTrackingTitle => 'লাইভ ডেলিভাৰী ট্ৰেকিং 🛵';

  @override
  String orderPartnerSubtitle(String id, String partner) {
    return 'অৰ্ডাৰ: #$id • পাৰ্টনাৰ: $partner';
  }

  @override
  String statusWithColon(String status) {
    return 'অৱস্থা: $status';
  }

  @override
  String trackingIdEtaSubtitle(String id, String eta) {
    return 'ট্ৰেকিং ID: $id • আনুমানিক সময়: $eta';
  }

  @override
  String get storePickupLocation => 'ষ্টোৰ পিকআপ স্থান';

  @override
  String get customerDropoffDestination => 'গ্ৰাহকৰ ড্ৰপ-অফ গন্তব্য';

  @override
  String get callAgent => 'এজেণ্টক কল কৰক';

  @override
  String get liveGpsMapSimulationActive => 'লাইভ GPS মেপ চিমুলেচন সক্ৰিয় 📍';

  @override
  String get riderPositionBroadcast =>
      'ৰাইডাৰৰ অৱস্থান: লাইভ GPS সম্প্ৰচাৰ সক্ৰিয়';

  @override
  String get openExternalTrackingWebsite =>
      'বাহ্যিক ডেলিভাৰী পাৰ্টনাৰ ট্ৰেকিং ৱেবছাইট খোলক 🌐';

  @override
  String get defaultPartnerSelf => 'দোকান / স্ব-ডেলিভাৰী';

  @override
  String get defaultRiderAgent => 'ডেলিভাৰী এজেণ্ট';

  @override
  String get defaultDeliveryNote =>
      'অৰ্ডাৰ ডিস্পেচ কৰা হৈছে আৰু ডেলিভাৰীৰ বাবে ওলাইছে! 🛵';

  @override
  String get guidelinesRequiredError =>
      'আগবঢ়াৰ আগতে অনুগ্ৰহ কৰি সত্যাপন নিৰ্দেশনাৱলী গ্ৰহণ কৰক';

  @override
  String get paymentFailedCancelledError =>
      'পেমেণ্ট বিফল হ\'ল বা বাতিল কৰা হ\'ল';

  @override
  String get paymentInitFailedError => 'পেমেণ্ট আৰম্ভ কৰিবলৈ বিফল';

  @override
  String get documentUploadFailedError => 'নথিপত্ৰ আপল\'ড বিফল';

  @override
  String get videoSubmissionFailedError => 'ভিডিঅ\' দাখিল বিফল';

  @override
  String get tomorrowAt2Pm => 'কাইলৈ আবেলি ২:০০ বজাত';

  @override
  String get requestEnterpriseAppointment =>
      'এণ্টাৰপ্ৰাইজ এপইণ্টমেণ্ট অনুৰোধ কৰক';

  @override
  String get contactPersonNameRequired => 'যোগাযোগ ব্যক্তিৰ নাম *';

  @override
  String get mobilePhoneRequired => 'ম\'বাইল / ফোন নম্বৰ *';

  @override
  String get preferredMeetingDateTime => 'পছন্দৰ মিটিঙৰ তাৰিখ আৰু সময়';

  @override
  String get businessSizeSpecialReq => 'ব্যৱসায়ৰ আকাৰ আৰু বিশেষ প্ৰয়োজনীয়তা';

  @override
  String get enterpriseRequirementsHint => 'যেনে ৫ দোকান চেইন সংযোগ, ERP ছেটআপ';

  @override
  String get fillNameAndPhoneError => 'অনুগ্ৰহ কৰি নাম আৰু ফোন নম্বৰ লিখক।';

  @override
  String get appointmentRequestedTitle => 'এপইণ্টমেণ্ট অনুৰোধ কৰা হ\'ল!';

  @override
  String get appointmentRequestedBody =>
      'আপোনাৰ এণ্টাৰপ্ৰাইজ এপইণ্টমেণ্ট অনুৰোধ সফলতাৰে দাখিল হ\'ল। আমাৰ এণ্টাৰপ্ৰাইজ দলে শীঘ্ৰে আপোনাৰ সৈতে যোগাযোগ কৰিব।';

  @override
  String get submittingRequest => 'অনুৰোধ দাখিল হৈ আছে...';

  @override
  String get submitAppointmentRequest => 'এপইণ্টমেণ্ট অনুৰোধ দাখিল কৰক';

  @override
  String get subscriptionPlans => 'চাবস্ক্ৰিপচন প্লেলসমূহ';

  @override
  String get businessVerificationRequired => 'ব্যৱসায় সত্যাপন প্ৰয়োজনীয় 🛡️';

  @override
  String get verificationRequiredForSubDesc =>
      'চাবস্ক্ৰিপচন প্লেল কিনিবলৈ বা সক্ৰিয় কৰিবলৈ আগতে আপোনাৰ ব্যৱসায়ৰ পৰিচয় অফিচিয়েলভাৱে সত্যাপিত হ\'ব লাগিব।';

  @override
  String get goToBusinessVerification => 'ব্যৱসায় সত্যাপনলৈ যাওক';

  @override
  String get mostPopular => 'সৰ্বাধিক জনপ্ৰিয়';

  @override
  String get premiumPlan => 'প্ৰিমিয়াম প্লেল';

  @override
  String get perMonthSuffix => '/ মাহ';

  @override
  String get planFeatureUnlimitedListings =>
      'অসীমিত সামগ্ৰী, সেৱা আৰু ৰীল তালিকা';

  @override
  String get planFeaturePriorityGps =>
      'অগ্ৰাধিকাৰ GPS সন্ধান আৰু সত্যাপিত ব্যৱসায়ী বেজ';

  @override
  String get planFeatureAnalyticsOrders =>
      'উন্নত এনালিটিক্স আৰু পোনপটীয়া গ্ৰাহক অৰ্ডাৰ';

  @override
  String get planFeaturePrioritySupport => '২৪/৭ অগ্ৰাধিকাৰ সহায়';

  @override
  String get subscribePremiumBtn => '₹299.00 / মাহত চাবস্ক্ৰাইব কৰক';

  @override
  String get enterpriseUpper => 'এণ্টাৰপ্ৰাইজ';

  @override
  String get enterprisePlan => 'এণ্টাৰপ্ৰাইজ প্লেল';

  @override
  String get customMultiStorePricing => 'কাষ্টম মাল্টি-ষ্ট\'ৰ মূল্য';

  @override
  String get enterpriseFeatureMultiStore =>
      'মাল্টি-ষ্ট\'ৰ আৰু চেইন ব্যৱসায় পৰিচালনা';

  @override
  String get enterpriseFeatureAccountManager =>
      'নিয়োজিত একাউণ্ট মেনেজাৰ আৰু কাষ্টম অনব\'ৰ্ডিং';

  @override
  String get enterpriseFeatureApiErp =>
      'কাষ্টম API, ERP আৰু বিলিং ছিষ্টেম সংযোগ';

  @override
  String get enterpriseFeatureMarketing =>
      'অনুকূলিত মাৰ্কেটিং আৰু স্থানীয় অভিযান';

  @override
  String get businessVerificationTitle => 'ব্যৱসায় সত্যাপন';

  @override
  String businessIdPrefix(String id) {
    return 'ব্যৱসায় ID: $id';
  }

  @override
  String get unverifiedLabel => 'অসত্যাপিত';

  @override
  String get selectVerificationPlan => 'সত্যাপন প্লেল নিৰ্বাচন কৰক';

  @override
  String get recommendedSave49 => 'পৰামৰ্শিত • ₹49 ৰাহি কৰক';

  @override
  String get verificationComboTitle => 'সত্যাপন + ১-মহীয়া চাবস্ক্ৰিপচন কম্ব\'';

  @override
  String get verificationComboBullets =>
      '• অফিচিয়েল সত্যাপন বেজ পৰ্যালোচনা\n• ১ মাহ সম্পূৰ্ণ এক্সেছ: অসীমিত সামগ্ৰী, ৰীল আৰু ডেলিভাৰী\n• ৰিফাণ্ড নীতি: বাতিল কৰিলে ₹250.00 ঘূৰাই পাব (₹149 সত্যাপন মাচুল ৰখা হ\'ব)';

  @override
  String get verificationOnly => 'কেৱল সত্যাপন';

  @override
  String get verificationOnlyBullets =>
      '• এবাৰ দিয়া সত্যাপন প্ৰক্ৰিয়া মাচুল\n• সত্যাপিত বেজৰ বাবে এডমিন পৰ্যালোচনা\n• সম্পূৰ্ণৰূপে নন-ৰিফাণ্ডেবল';

  @override
  String get benefitsOfVerification => 'সত্যাপনৰ সুবিধাসমূহ';

  @override
  String get benefitVerifiedStatusDesc =>
      'সফল এডমিন অনুমোদনৰ পিছত অফিচিয়েল সত্যাপিত ব্যৱসায়ীৰ মৰ্যাদা লাভ কৰক।';

  @override
  String get benefitIdentityValidationTitle => 'পৰিচয় আৰু প্ৰমাণ সত্যাপন';

  @override
  String get benefitIdentityValidationDesc =>
      'আপোনাৰ ব্যৱসায় পঞ্জীয়ন, ঠিকনাৰ প্ৰমাণ আৰু দোকানৰ ভিডিঅ\' প্ৰমাণিত কৰে।';

  @override
  String get benefitSubscriptionGrowthTitle => 'চাবস্ক্ৰিপচন আৰু বৃদ্ধি';

  @override
  String get benefitSubscriptionGrowthDesc =>
      'অসীমিত সামগ্ৰী, ৰীল আৰু ডেলিভাৰী বৈশিষ্ট্য আনলক কৰক।';

  @override
  String get comboRefundPolicyTitle => 'কম্ব\' অফাৰ ৰিফাণ্ড নীতি';

  @override
  String get nonRefundablePolicyTitle => 'নন-ৰিফাণ্ডেবল নীতি';

  @override
  String get comboRefundPolicyDesc =>
      'যদি আপুনি চাবস্ক্ৰিপচন প্লেল বাতিল কৰে, তেন্তে আপোনাৰ পেমেণ্ট মাধ্যমত ₹250.00 ঘূৰাই দিয়া হ\'ব। ₹149 সত্যাপন প্ৰক্ৰিয়া মাচুল নন-ৰিফাণ্ডেবল আৰু ৰখা হ\'ব।';

  @override
  String get nonRefundablePolicyDesc =>
      'আপোনাৰ সত্যাপন আবেদন নাকচ হ\'লেও ₹149 সত্যাপন মাচুল নন-ৰিফাণ্ডেবল। যদি এডমিনে শুধৰণি কৰা প্ৰমাণ বিচাৰে, আপুনি অতিৰিক্ত মাচুল নোহোৱাকৈ পুনৰ দাখিল কৰিব পাৰে।';

  @override
  String get verificationProcess => 'সত্যাপন প্ৰক্ৰিয়া';

  @override
  String get verifStep1 => 'নিৰ্দেশনাৱলী পঢ়ক আৰু আপোনাৰ প্লেল বাছনি কৰক।';

  @override
  String get verifStep2Combo =>
      'Razorpay ৰ জৰিয়তে ₹399.00 (সত্যাপন + ১ মাহ চাবস্ক্ৰিপচন) পৰিশোধ কৰক।';

  @override
  String get verifStep2Standard =>
      'Razorpay ৰ জৰিয়তে ₹149.00 সত্যাপন মাচুল পৰিশোধ কৰক।';

  @override
  String get verifStep3 =>
      'ব্যৱসায়ৰ নথিপত্ৰ (GST/পঞ্জীয়ন/পৰিচয় প্ৰমাণ) দাখিল কৰক।';

  @override
  String get verifStep4 =>
      'নথিপত্ৰ অনুমোদিত হ\'লে, ১৫-৩০ ছেকেণ্ডৰ দোকানৰ ভিডিঅ\' আপল\'ড কৰক।';

  @override
  String get verifStep5 =>
      'এডমিন পৰ্যালোচনা আৰু অফিচিয়েল ব্যৱসায় সত্যাপন বেজ!';

  @override
  String get guidelinesCheckboxCombo =>
      'মই নিৰ্দেশনাৱলী পঢ়িছোঁ আৰু সন্মত হৈছোঁ। মই বুজি পাওঁ যে ₹399 ৰ ভিতৰত চাবস্ক্ৰিপচন বাতিল কৰিলে ₹250 ঘূৰাই পোৱা যায়, আনহাতে ₹149 সত্যাপন মাচুল নন-ৰিফাণ্ডেবল।';

  @override
  String get guidelinesCheckboxStandard =>
      'মই সত্যাপন নিৰ্দেশনাৱলী পঢ়িছোঁ আৰু বুজি পাইছোঁ। মই বুজি পাওঁ যে মোৰ আবেদন অনুমোদিত নহ\'লেও ₹149 সত্যাপন মাচুল নন-ৰিফাণ্ডেবল।';

  @override
  String get processingBillingTransaction =>
      'বিলিং লেনদেন প্ৰক্ৰিয়া হৈ আছে...';

  @override
  String get pay399Continue => '₹399.00 পৰিশোধ কৰক আৰু আগবাঢ়ক';

  @override
  String get pay149Continue => '₹149.00 পৰিশোধ কৰক আৰু আগবাঢ়ক';

  @override
  String get paymentInitiationVerified => 'পেমেণ্ট আৰম্ভণি সত্যাপিত';

  @override
  String transactionIdLabel(String id) {
    return 'লেনদেন ID: $id';
  }

  @override
  String get createdStatus => 'সৃষ্ট';

  @override
  String gatewayOrderIdLabel(String id) {
    return 'গেটৱে অৰ্ডাৰ ID: $id';
  }

  @override
  String paymentInitiatedNextPhaseDesc(String amount) {
    return '₹$amount পেমেণ্ট আৰম্ভ হ\'ল। পৰৱৰ্তী সত্যাপন পৰ্যায়ত, আপুনি এডমিন পৰ্যালোচনাৰ বাবে আপোনাৰ ব্যৱসায়ৰ নথিপত্ৰ আৰু ভিডিঅ\' প্ৰমাণ দাখিল কৰিব।';
  }

  @override
  String get continueToVerificationDashboard => 'সত্যাপন ডেশ্বব’ৰ্ডলৈ আগবাঢ়ক';

  @override
  String get backToBusinessManagement => 'ব্যৱসায় পৰিচালনালৈ ঘূৰি যাওক';

  @override
  String get docTypeBusinessReg => 'ব্যৱসায় পঞ্জীয়ন / অনুজ্ঞাপত্ৰ';

  @override
  String get docTypeTaxCert => 'কৰ / GST প্ৰমাণপত্ৰ';

  @override
  String get docTypeIdentityProof => 'চৰকাৰী পৰিচয় প্ৰমাণ';

  @override
  String get docTypeAddressProof => 'ব্যৱসায় ঠিকনাৰ প্ৰমাণ';

  @override
  String get docTypeTradeLicense => 'ট্ৰেড / FSSAI অনুজ্ঞাপত্ৰ';

  @override
  String get docTypeOther => 'অন্যান্য সহায়ক নথিপত্ৰ';

  @override
  String get addBusinessDocument => 'ব্যৱসায় নথিপত্ৰ যোগ কৰক';

  @override
  String get selectDocumentType => 'নথিপত্ৰৰ প্ৰকাৰ বাছক:';

  @override
  String get documentNameOptional => 'নথিপত্ৰৰ নাম (বৈকল্পিক)';

  @override
  String get documentNumberOptional => 'নথিপত্ৰ নম্বৰ / ID (বৈকল্পিক)';

  @override
  String get verificationDashboard => 'সত্যাপন ডেশ্বব\'ৰ্ড';

  @override
  String get refreshStatusTooltip => 'অৱস্থা ৰিফ্ৰেছ কৰক';

  @override
  String appIdPrefix(String id) {
    return 'আবেদন ID: $id';
  }

  @override
  String get step1VerificationFee => 'পৰ্যায় ১: সত্যাপন মাচুল';

  @override
  String get oneTimeFee149 => '₹149.00 এবাৰৰ মাচুল';

  @override
  String get pay149UnlockDesc =>
      'ব্যৱসায় নথিপত্ৰ আপল\'ড আৰু ভিডিঅ\' সত্যাপন আনলক কৰিবলৈ ₹149 প্ৰক্ৰিয়া মাচুল পৰিশোধ কৰক।';

  @override
  String get pay149ViaRazorpay => 'Razorpay ৰে ₹149.00 পৰিশোধ কৰক';

  @override
  String get reviewerFeedback => 'পৰ্যালোচকৰ মতামত';

  @override
  String get uploadingVerificationVideo => 'সত্যাপন ভিডিঅ\' আপল\'ড হৈ আছে...';

  @override
  String get uploadingDocumentFile => 'নথিপত্ৰ ফাইল আপল\'ড হৈ আছে...';

  @override
  String get step2BusinessDocuments => 'পৰ্যায় ২: ব্যৱসায়ৰ নথিপত্ৰ';

  @override
  String get addDocumentTooltip => 'নথিপত্ৰ যোগ কৰক';

  @override
  String get step2LockedDesc =>
      'পৰ্যায় ২ লক আছে: নথিপত্ৰ আপল\'ড আনলক কৰিবলৈ পৰ্যায় ১ ত ₹149 সত্যাপন মাচুল পৰিশোধ কৰক।';

  @override
  String get noDocumentsUploadedYet =>
      'এতিয়ালৈকে কোনো নথিপত্ৰ আপল\'ড কৰা হোৱা নাই।';

  @override
  String get step3VerificationVideo => 'পৰ্যায় ৩: সত্যাপন ভিডিঅ\'';

  @override
  String get verificationVideoUploaded => 'সত্যাপন ভিডিঅ\' আপল\'ড হ\'ল';

  @override
  String get recordSelectShopVideo =>
      '১৫-৩০ ছেকেণ্ডৰ দোকানৰ ভিডিঅ\' ৰেকৰ্ড/বাছক';

  @override
  String get shopVideoInstructions =>
      'ভিডিঅ\'ত আপোনাৰ প্ৰকৃত দোকানৰ সন্মুখভাগ, দোকানৰ নামৰ ব\'ৰ্ড আৰু মালিক/চৌহদ স্পষ্টকৈ দেখুৱাওক।';

  @override
  String get step3LockedFeeDesc =>
      'পৰ্যায় ৩ লক আছে: প্ৰথমে পৰ্যায় ১ ত ₹149 সত্যাপন মাচুল পৰিশোধ কৰক।';

  @override
  String get step3LockedDocsDesc =>
      'পৰ্যায় ৩ লক আছে: ওপৰৰ পৰ্যায় ২ ত প্ৰয়োজনীয় ব্যৱসায় নথিপত্ৰ আপল\'ড কৰক আৰু ভিডিঅ\' সত্যাপন আনলক কৰিবলৈ এডমিন অনুমোদনৰ বাবে অপেক্ষা কৰক।';

  @override
  String get verificationCompleteApprovedDesc =>
      'সত্যাপন সম্পূৰ্ণ আৰু অনুমোদিত 🛡️ এতিয়া কোনো অতিৰিক্ত ভিডিঅ\' বা নথিপত্ৰ আপল\'ডৰ প্ৰয়োজন নাই।';

  @override
  String get videoSubmittedUnderReviewDesc =>
      'ভিডিঅ\' দাখিল হ\'ল আৰু এডমিনৰ পৰ্যালোচনাধীন। সত্যাপিত হ\'লে আপোনাক জনোৱা হ\'ব।';

  @override
  String get rerecordLiveShopVideo =>
      'লাইভ দোকান ভিডিঅ\' পুনৰ ৰেকৰ্ড কৰি দাখিল কৰক';

  @override
  String get record15to30sShopVideo =>
      '🎥 ১৫-৩০ ছেকেণ্ডৰ লাইভ দোকান ভিডিঅ\' ৰেকৰ্ড কৰক';

  @override
  String get verifStatusApprovedDesc =>
      'অভিনন্দন! আপোনাৰ ব্যৱসায়ৰ পৰিচয় অফিচিয়েলভাৱে সত্যাপিত হ\'ল।';

  @override
  String get verifStatusRejectedDesc =>
      'আপোনাৰ সত্যাপন অনুৰোধ নাকচ কৰা হ\'ল। অনুগ্ৰহ কৰি তলত মতামত চাওক।';

  @override
  String get videoReuploadRequired => 'ভিডিঅ\' পুনৰ আপল\'ড প্ৰয়োজনীয়';

  @override
  String get videoReuploadRequiredDesc =>
      'পৰ্যালোচকে নতুন সত্যাপন ভিডিঅ\' বিচাৰিছে।';

  @override
  String get videoUnderAdminReview => 'ভিডিঅ\' এডমিন পৰ্যালোচনাধীন';

  @override
  String get videoUnderAdminReviewDesc =>
      'আপোনাৰ দাখিল কৰা ভিডিঅ\' বৰ্তমান এডমিনে পৰীক্ষা কৰি আছে।';

  @override
  String get videoSubmitted => 'ভিডিঅ\' দাখিল হ\'ল';

  @override
  String get videoSubmittedDesc =>
      'সত্যাপন ভিডিঅ\' সফলতাৰে দাখিল হ\'ল। এডমিন পৰ্যালোচনাৰ বাবে অপেক্ষাৰত।';

  @override
  String get uploadVerificationVideoTitle => 'সত্যাপন ভিডিঅ\' আপল\'ড কৰক';

  @override
  String get uploadVerificationVideoDesc =>
      'অনুগ্ৰহ কৰি তলত ১৫-৩০ ছেকেণ্ডৰ দোকান ভিডিঅ\' ৰেকৰ্ড কৰি দাখিল কৰক।';

  @override
  String get verificationExpiredTitle => 'সত্যাপন ম্যাদ উকলিল';

  @override
  String get verificationExpiredDesc =>
      'আপোনাৰ সত্যাপন ছেচন ম্যাদ উকলিল। পুনৰ আৰম্ভ কৰিবলৈ অনুগ্ৰহ কৰি ৰিফ্ৰেছ কৰক।';

  @override
  String get verificationStarted => 'সত্যাপন আৰম্ভ হ\'ল';

  @override
  String get verificationStartedDesc =>
      'সত্যাপন আৰম্ভ হ\'ল। তলত আপোনাৰ দোকান ভিডিঅ\' ৰেকৰ্ড কৰি দাখিল কৰক।';

  @override
  String typePrefix(String type) {
    return 'প্ৰকাৰ: $type';
  }

  @override
  String rejectionReasonPrefix(String reason) {
    return 'নাকচৰ কাৰণ: $reason';
  }

  @override
  String get paymentInitiated => 'পেমেণ্ট আৰম্ভ';

  @override
  String get paymentCompleted => 'পেমেণ্ট সম্পূৰ্ণ';

  @override
  String get documentUploadRequired => 'নথিপত্ৰ আপল\'ড প্ৰয়োজনীয়';

  @override
  String get documentUploaded => 'নথিপত্ৰ আপল\'ড হ\'ল';

  @override
  String get adminUnderReview => 'এডমিন পৰ্যালোচনাধীন';

  @override
  String get documentApproved => 'নথিপত্ৰ অনুমোদিত';

  @override
  String get trackerStep1Title => '১. সত্যাপন আৰম্ভ হ\'ল';

  @override
  String get trackerStep1Sub => 'ব্যৱসায় পৰিচয় প্ৰক্ৰিয়া আৰম্ভ হ\'ল।';

  @override
  String get trackerStep2Title => '২. মাচুল পৰিশোধ - নথি আপল\'ড কৰক';

  @override
  String get trackerStep2Sub =>
      '₹149.00 পেমেণ্ট সম্পূৰ্ণ। পৰ্যায় ২ (নথিপত্ৰ) আনলক।';

  @override
  String get trackerStep3Title => '৩. নথিপত্ৰ দাখিল কৰা হ\'ল';

  @override
  String get trackerStep3Sub =>
      'নথিপত্ৰ আপল\'ড হ\'ল, এডমিন পৰ্যালোচনা আৰু অনুমোদনৰ বাবে অপেক্ষাৰত।';

  @override
  String get trackerStep4Title => '৪. নথিপত্ৰ অনুমোদিত';

  @override
  String get trackerStep4Sub => 'নথিপত্ৰ অনুমোদিত! পৰ্যায় ৩ (ভিডিঅ\') আনলক।';

  @override
  String get trackerStep5Title => '৫. ভিডিঅ\' দাখিল হ\'ল';

  @override
  String get trackerStep5Sub =>
      'দোকান ভিডিঅ\' দাখিল হ\'ল, চূড়ান্ত এডমিন পৰ্যালোচনাত।';

  @override
  String get trackerStep6Title => '৬. ব্যৱসায় সত্যাপিত';

  @override
  String get trackerStep6Sub => 'অফিচিয়েল সত্যাপিত ব্যৱসায়ী বেজ সক্ৰিয়।';

  @override
  String get verificationProgress => 'সত্যাপন অগ্ৰগতি';

  @override
  String get rejectedFallbackDesc =>
      'এডমিন পৰ্যালোচনাৰ দ্বাৰা সত্যাপন নাকচ হ\'ল। অনুগ্ৰহ কৰি সহায়ৰ সৈতে যোগাযোগ কৰক।';

  @override
  String get reuploadFallbackDesc =>
      'পুনৰ আপল\'ড প্ৰয়োজনীয়: অনুগ্ৰহ কৰি নতুন সত্যাপন ভিডিঅ\' ৰেকৰ্ড কৰি দাখিল কৰক।';

  @override
  String get expiredFallbackDesc =>
      'সত্যাপন ছেচন ম্যাদ উকলিল। সত্যাপন পুনৰ আৰম্ভ কৰিবলৈ অনুগ্ৰহ কৰি ৰিফ্ৰেছ কৰক।';

  @override
  String get youAreHere => 'আপুনি ইয়াত আছে';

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
    return 'জাননী: ধৰা পৰা জিলাখন হ\'ল \"$detectedDistrict\", কিন্তু আপুনি \"$enteredDistrict\" প্ৰৱিষ্ট কৰিছে। অনুগ্ৰহ কৰি মানচিত্ৰত পৰীক্ষা কৰক।';
  }

  @override
  String get manageSocialMediaLinks => 'ছ’চিয়েল মিডিয়া লিংক পৰিচালনা কৰক';

  @override
  String get refreshLiveLinks => 'লাইভ লিংক সতেজ কৰক';

  @override
  String get pleaseAddAtLeastOneSocialLink =>
      'অনুগ্ৰহ কৰি সংৰক্ষণ কৰাৰ আগতে অতি কমেও এটা ছ’চিয়েল মিডিয়া লিংক যোগ কৰক।';

  @override
  String pleaseEnterValidLinkForPlatform(String platform) {
    return 'অনুগ্ৰহ কৰি $platform ৰ বাবে এটা বৈধ লিংক প্ৰৱিষ্ট কৰক। স্থান খালী ৰাখিব নোৱাৰি।';
  }

  @override
  String get loginSessionExpired =>
      'আপোনাৰ লগইন ছেচনৰ সময় উকলি গ’ল। অনুগ্ৰহ কৰি সলনিবোৰ সংৰক্ষণ কৰিবলৈ পুনৰ লগইন কৰক।';

  @override
  String get addSocialLinksBannerText =>
      'সৰ্বাধিক ৫ টা ছ’চিয়েল মিডিয়া বা ৱেবছাইট লিংক যোগ কৰক। আপোনাৰ ৰাজহুৱা দোকান পৃষ্ঠাত অফিচিয়েল ব্ৰেণ্ড ল’গ’ প্ৰদৰ্শিত হ’ব!';

  @override
  String get socialMediaLinksMax5 => 'ছ’চিয়েল মিডিয়া লিংক (সৰ্বাধিক ৫)';

  @override
  String socialLinksAddedCount(Object count) {
    return '$count/৫ যোগ কৰা হ’ল';
  }

  @override
  String get noSocialLinksAddedYet =>
      'এতিয়ালৈকে কোনো ছ’চিয়েল মিডিয়া লিংক যোগ কৰা হোৱা নাই।\nআৰম্ভ কৰিবলৈ তলত \"+ ছ’চিয়েল লিংক যোগ কৰক\" ত টেপ কৰক!';

  @override
  String get addSocialLinkBtn => '+ ছ’চিয়েল লিংক যোগ কৰক';

  @override
  String get savingChanges => 'সলনিসমূহ সংৰক্ষণ হৈ আছে...';

  @override
  String get saveSocialLinks => 'ছ’চিয়েল লিংক সংৰক্ষণ কৰক';

  @override
  String get noBusinessRegisteredYet =>
      'এতিয়ালৈকে কোনো ব্যৱসায় পঞ্জীয়ন কৰা হোৱা নাই';

  @override
  String get storeStatus => 'দোকানৰ স্থিতি';

  @override
  String get currentlyOpenAcceptingOrders =>
      'বৰ্তমান খোলা আছে আৰু অৰ্ডাৰ গ্ৰহণ কৰি আছে';

  @override
  String get currentlyClosed => 'বৰ্তমান বন্ধ';

  @override
  String get shopQrCode => 'দোকানৰ QR ক’ড';

  @override
  String get manageSubscriptionPlans =>
      'বাৰ্ষিকী বা ক্ৰয় পৰিকল্পনা পৰিচালনা কৰক';

  @override
  String get paymentMethodsAndQr => 'পেমেণ্ট পদ্ধতি আৰু QR';

  @override
  String get socialLinksSettings => 'ছ’চিয়েল লিংক ছেটিংছ';

  @override
  String get businessQrCode => 'ব্যৱসায়িক QR ক’ড';

  @override
  String failedToShareQr(String error) {
    return 'QR শ্বেয়াৰ কৰাত ব্যৰ্থ হ’ল: $error';
  }

  @override
  String get scanToViewBusinessProfile =>
      'ব্যৱসায়িক প্ৰফাইল আৰু কেটালগ চাবলৈ স্কেন কৰক';

  @override
  String get poweredByDhondooTo => 'Powered by Dhondoo To';

  @override
  String get shareQrCode => 'QR ক’ড শ্বেয়াৰ কৰক';

  @override
  String get editProfileName => 'প্ৰফাইলৰ নাম সম্পাদনা কৰক';

  @override
  String get deploymentAndSystemVersion => 'ডিপ্লয়মেণ্ট আৰু চিষ্টেম সংস্কৰণ';

  @override
  String get updateAvailable => 'আপডেট উপলব্ধ 🚀';

  @override
  String get newDeploymentVersionReady =>
      'নতুন ডিপ্লয়মেণ্ট সংস্কৰণ প্ৰস্তুত। শেহতীয়া বৈশিষ্ট্যসমূহ ব্যৱহাৰ কৰিবলৈ এতিয়াই আপডেট কৰক।';

  @override
  String get checkForDeploymentUpdates => 'আপডেটৰ বাবে পৰীক্ষা কৰক';

  @override
  String get runningOlderCommitBuild => 'আপুনি এটা পুৰণি কমিট বিল্ড চলাই আছে।';

  @override
  String get appRunningLatestDeployedBuild =>
      'আপোনাৰ অ্যাপ/ৱেবছাইটত শেহতীয়া ডিপ্লয় কৰা বিল্ড চলি আছে।';

  @override
  String get helpSupportHub => 'সহায় আৰু সমৰ্থন কেন্দ্ৰ';

  @override
  String get howCanWeHelpYou => 'আমি আপোনাক কেনেকৈ সহায় কৰিব পাৰোঁ?';

  @override
  String get helpHubSubtitle =>
      'আমাৰ সমৰ্থন দলৰ সৈতে যোগাযোগ কৰক বা ভিডিঅ’ গাইড আৰু ছ’চিয়েল চেনেলসমূহ চাওক।';

  @override
  String get directSupportChannels => 'প্ৰত্যক্ষ সমৰ্থন চেনেলসমূহ';

  @override
  String get officialVideoGuidesAndSocials =>
      'অফিচিয়েল ভিডিঅ’ গাইড আৰু ছ’চিয়েলসমূহ';

  @override
  String get whatsAppSupport => 'WhatsApp সমৰ্থন';

  @override
  String get whatsAppSupportSub =>
      'WhatsApp ত পোনপটীয়াকৈ আমাৰ সমৰ্থন দলৰ সৈতে চাট কৰক';

  @override
  String get emailSupport => 'ইমেইল সমৰ্থন';

  @override
  String get emailSupportSub =>
      'dhondooto@gmail.com ত আমালৈ বিস্তাৰিত বাৰ্তা প্ৰেৰণ কৰক';

  @override
  String get youTubeChannelAndGuides => 'YouTube চেনেল আৰু গাইডসমূহ';

  @override
  String get youTubeChannelSub => 'প্ৰতিটো পদক্ষেপৰ ভিডিঅ’ টিউটৰিয়েল চাওক';

  @override
  String get instagramHandle => 'Instagram হেণ্ডেল';

  @override
  String get instagramHandleSub =>
      'অফাৰ আৰু আপডেটৰ বাবে Instagram ত আমাক ফ’ল’ কৰক (@whoami_amarjeet)';

  @override
  String get facebookPage => 'Facebook পৃষ্ঠা';

  @override
  String get facebookPageSub =>
      'আমাৰ Facebook সম্প্ৰদায় আৰু ঘোষণাৰ সৈতে যুক্ত হওক';

  @override
  String get merchantSubscriptions => 'ব্যৱসায়িক ছাবস্ক্ৰিপশ্বন';

  @override
  String get merchantFeatureOnly => 'কেৱল ব্যৱসায়ীসকলৰ বাবে';

  @override
  String get merchantFeatureOnlySub =>
      'দোকানী আৰু ব্যৱসায়ীসকলৰ বাবে অপৰিসীম সামগ্ৰী, ৰীল আৰু সেৱা প্ৰকাশ কৰিবলৈ এই পৰিকল্পনাসমূহ তৈয়াৰ কৰা হৈছে।';

  @override
  String get createBusinessRegisterShop =>
      'ব্যৱসায় সৃষ্টি কৰক / দোকান পঞ্জীয়ন কৰক';

  @override
  String get subscriptionActivatedTitle => 'ছাবস্ক্ৰিপশ্বন সক্ৰিয় হ’ল!';

  @override
  String get subscriptionActivatedContent =>
      'আপোনাৰ পেমেণ্ট সফল হ’ল আৰু ছাবস্ক্ৰিপশ্বন বৰ্তমান সক্ৰিয়।';

  @override
  String get paymentNotProcessed => 'পেমেণ্ট প্ৰক্ৰিয়াকৰণ নহ’ল';

  @override
  String get unlimitedSubscriptionPlans =>
      'অপৰিসীম ছাবস্ক্ৰিপশ্বন পৰিকল্পনাসমূহ';

  @override
  String get unableToFetchPlanPrices =>
      'চাৰ্ভাৰৰ পৰা পৰিকল্পনাৰ মূল্য আনিবলৈ অপাৰগ। অনুগ্ৰহ কৰি পিছত পুনৰ চেষ্টা কৰক।';

  @override
  String get officialVerifiedAccountSubInfo =>
      'অফিচিয়েল সত্যাপিত একাউণ্ট: ছাবস্ক্ৰিপশ্বনে অপৰিসীম সৃষ্টিৰ সুবিধা দিয়ে।';

  @override
  String get unverifiedAccountSubInfo =>
      'অসত্যাপিত একাউণ্ট: বিনামূলীয়া সীমাৰ বাহিৰত প্ৰকাশ কৰিবলৈ তলত ছাবস্ক্ৰিপশ্বন সক্ৰিয় কৰক!';

  @override
  String get dailyPass24Hours => 'দৈনিক পাছ • ২৪ ঘণ্টা অপৰিসীম';

  @override
  String get dailyAccessPass => 'দৈনিক এক্সেছ পাছ';

  @override
  String get perDay => '/ দিন';

  @override
  String get dailyPassFeature1 =>
      '২৪ ঘণ্টা অপৰিসীম সামগ্ৰী, সেৱা আৰু ৰীল প্ৰকাশ';

  @override
  String get dailyPassFeature2 => 'বিনামূলীয়া সীমাৰ বাহিৰত লগে লগে প্ৰকাশ কৰক';

  @override
  String get dailyPassFeature3 => 'কোনো দীৰ্ঘম্যাদী প্ৰতিশ্ৰুতিৰ প্ৰয়োজন নাই';

  @override
  String subscriptionActiveUntil(String date) {
    return 'ছাবস্ক্ৰিপশ্বন সক্ৰিয় ($date লৈকে)';
  }

  @override
  String payAndActivateDailyPass(String price) {
    return 'পেমেণ্ট কৰক আৰু দৈনিক পাছ সক্ৰিয় কৰক (₹$price / দিন)';
  }

  @override
  String get mostPopularBestValue => 'সৰ্বাধিক জনপ্ৰিয় • সৰ্বোত্তম মূল্য';

  @override
  String get monthlySubscription => 'মাহেকীয়া ছাবস্ক্ৰিপশ্বন';

  @override
  String get perMonth => '/ মাহ';

  @override
  String get monthlyPassFeature1 =>
      '৩০ দিন অপৰিসীম সামগ্ৰী, সেৱা আৰু ৰীল প্ৰকাশ';

  @override
  String get monthlyPassFeature2 => 'সম্পূৰ্ণ ৩০ দিনৰ বাবে অপৰিসীম সৃষ্টি কৰক';

  @override
  String get monthlyPassFeature3 =>
      'অগ্রাধিকাৰ প্ৰাপ্ত GPS সন্ধান আৰু ফিড স্থান';

  @override
  String get monthlyPassFeature4 => 'প্ৰত্যক্ষ গ্ৰাহক অৰ্ডাৰ পৰিচালনা';

  @override
  String payAndSubscribeMonthly(String price) {
    return 'পেমেণ্ট কৰক আৰু ₹$price / মাহত গ্ৰহণ কৰক';
  }

  @override
  String get unlimitedPlanBenefits => 'অপৰিসীম পৰিকল্পনাৰ সুবিধাসমূহ';

  @override
  String get unlimitedProductCreation => 'অপৰিসীম সামগ্ৰী সৃষ্টি';

  @override
  String get unlimitedProductCreationSub =>
      'কোনো সীমা নোহোৱাকৈ আপোনাৰ দোকানত অপৰিসীম সামগ্ৰী যোগ কৰক।';

  @override
  String get unlimitedServiceCreation => 'অপৰিসীম সেৱা সৃষ্টি';

  @override
  String get unlimitedServiceCreationSub =>
      'স্থানীয় গ্ৰাহকসকললৈ অপৰিসীম ব্যৱসায়িক সেৱা সৃষ্টি কৰক।';

  @override
  String get unlimitedReelPosting => 'অপৰিসীম ৰীল প্ৰকাশ';

  @override
  String get unlimitedReelPostingSub =>
      'গ্ৰাহক আকৰ্ষণ কৰিবলৈ অপৰিসীম প্ৰচাৰমূলক ভিডিঅ’ ৰীল প’ষ্ট কৰক।';

  @override
  String get unlimitedOrderCreation => 'অপৰিসীম অৰ্ডাৰ সৃষ্টি';

  @override
  String get unlimitedOrderCreationSub =>
      'সহজে অপৰিসীম গ্ৰাহকৰ অৰ্ডাৰ গ্ৰহণ আৰু পৰিচালনা কৰক।';

  @override
  String get unlimitedReceiptCreation => 'অপৰিসীম ৰছিদ সৃষ্টি';

  @override
  String get unlimitedReceiptCreationSub =>
      'অপৰিসীম জিএছটি / ডিজিটেল বিক্ৰী ৰছিদ প্ৰস্তুত আৰু শ্বেয়াৰ কৰক।';

  @override
  String get officialVerificationBadge => 'অফিচিয়েল সত্যাপন';

  @override
  String get businessVerificationPlan => 'ব্যৱসায় সত্যাপন পৰিকল্পনা';

  @override
  String get officialVerificationFeatures =>
      '• অফিচিয়েল সত্যাপিত চিহ্ন ব্যাজ পৰ্যালোচনা\n• সম্পূৰ্ণ চিনাক্তকৰণ, জিএছটি/নথি আৰু ভিডিঅ’ সত্যাপন\n• এককালীন সত্যাপন প্ৰক্ৰিয়াকৰণ মাচুল';

  @override
  String get verifiedBusinessStatusSub =>
      'সফল এডমিন অনুমোদনৰ পিছত অফিচিয়েল সত্যাপিত ব্যৱসায়ীৰ স্থিতি লাভ কৰক।';

  @override
  String get identityEvidenceValidation => 'চিনাক্তকৰণ আৰু প্ৰমাণ সত্যাপন';

  @override
  String get identityEvidenceValidationSub =>
      'আপোনাৰ ব্যৱসায় পঞ্জীয়ন, ঠিকনাৰ প্ৰমাণ আৰু দোকানৰ ভিডিঅ’ প্ৰমাণীকৰণ কৰে।';

  @override
  String get trustCustomerConversion => 'বিশ্বাস আৰু গ্ৰাহক আকৰ্ষণ';

  @override
  String get trustCustomerConversionSub =>
      'GPS সন্ধান আৰু প্ৰফাইলত ওচৰৰ গ্ৰাহকসকলৰ সৈতে দৃঢ় বিশ্বাস গঢ়ি তুলক।';

  @override
  String get verificationProcessingPolicy => 'সত্যাপন প্ৰক্ৰিয়াকৰণ নীতি';

  @override
  String verificationPolicySub(String price) {
    return '₹$price সত্যাপন মাচুলে প্ৰশাসনিক পৰ্যালোচনা সামৰি লয়। যদি এডমিনে সংশোধনৰ অনুৰোধ কৰে, অতিৰিক্ত মাচুল অবিহনে নথি পুনৰ জমা দিব পাৰিব।';
  }

  @override
  String get verificationProcessTitle => 'সত্যাপন প্ৰক্ৰিয়া';

  @override
  String get verificationStep1 => 'নিৰ্দেশনা আৰু শৰ্তসমূহ পৰ্যালোচনা কৰক।';

  @override
  String verificationStep2(String price) {
    return 'Razorpay ৰ জৰিয়তে ₹$price সত্যাপন মাচুল প্ৰদান কৰক।';
  }

  @override
  String get verificationStep3 =>
      'ব্যৱসায়িক নথি (জিএছটি/পঞ্জীয়ন/আইডি প্ৰমাণ) জমা দিয়ক।';

  @override
  String get verificationStep4 =>
      'নথি অনুমোদন হ’লে, ১৫-৩০ ছেকেণ্ডৰ দোকানৰ ভিডিঅ’ আপলোড কৰক।';

  @override
  String get verificationStep5 =>
      'এডমিন পৰ্যালোচনা আৰু অফিচিয়েল ব্যৱসায় সত্যাপন ব্যাজ!';

  @override
  String get verificationGuidelinesAgreement =>
      'মই সত্যাপন নিৰ্দেশনা পঢ়িলোঁ আৰু বুজিলোঁ। মই এডমিন পৰ্যালোচনাৰ বাবে প্ৰয়োজনীয় নথি আৰু ভিডিঅ’ জমা দিবলৈ সন্মত।';

  @override
  String payAndContinueVerification(String price) {
    return '₹$price প্ৰদান কৰক আৰু আগবাঢ়ক';
  }

  @override
  String get unverifiedBadge => 'অসত্যাপিত';

  @override
  String get upgradePlan => 'পৰিকল্পনা উন্নীত কৰক ⚡';

  @override
  String get checkoutOrder => 'চেকআউট অৰ্ডাৰ';

  @override
  String get selfPickup => 'স্বয়ং পিক-আপ 🏪';

  @override
  String get selfPickupSelectedSub =>
      'স্বয়ং পিক-আপ নিৰ্বাচিত: অৰ্ডাৰ সংগ্ৰহ কৰিবলৈ পোনপটীয়াকৈ দোকানলৈ যাওক। কোনো ডেলিভাৰী মাচুল নাই! 🏪';

  @override
  String get confirmAndPlaceOrder => 'নিশ্চিত কৰক আৰু অৰ্ডাৰ দিয়ক 🚗💨';

  @override
  String get placePickupOrder => 'পিক-আপ অৰ্ডাৰ দিয়ক 🏪';

  @override
  String get createNewReceiptAndOrder => 'নতুন ৰছিদ আৰু অৰ্ডাৰ সৃষ্টি কৰক';

  @override
  String get orderItems => 'অৰ্ডাৰৰ সামগ্ৰীসমূহ';

  @override
  String get deliveryAddressLabel => 'ডেলিভাৰী ঠিকনা:';

  @override
  String get maps => 'মেপছ';

  @override
  String get acceptOrder => 'অৰ্ডাৰ গ্ৰহণ কৰক 🟢';

  @override
  String get rejectOrder => 'অৰ্ডাৰ নাকচ কৰক 🔴';

  @override
  String get confirmPayment => 'পেমেণ্ট নিশ্চিত কৰক 🟢';

  @override
  String get cancelOrder => 'অৰ্ডাৰ বাতিল কৰক 🔴';

  @override
  String get markReady => 'প্ৰস্তুত বুলি চিহ্নিত কৰক 🟢';

  @override
  String get confirmParcelReceived =>
      'পাৰ্চেল প্ৰাপ্তি নিশ্চিত কৰক / ডেলিভাৰী চিহ্নিত কৰক ✅';

  @override
  String get noQrCodeOrUpiUploaded =>
      'দোকানে এতিয়ালৈকে কোনো QR ক’ড বা UPI ID আপলোড কৰা নাই।\nঅনুগ্ৰহ কৰি পোনপটীয়াকৈ UPI ID বা ব্যক্তিগতভাৱে পেমেণ্ট কৰক।';

  @override
  String get scanAndPayWithUpiApps =>
      'যিকোনো UPI অ্যাপ (GPay, PhonePe, Paytm, BHIM) ৰে স্কেন কৰি পেমেণ্ট কৰক';

  @override
  String get amountQr => 'পৰিমাণ QR';

  @override
  String get pleaseUpdateUpiDetailsFirst =>
      'পৰিমাণৰ QR ক’ড প্ৰস্তুত কৰাৰ আগতে অনুগ্ৰহ কৰি আপোনাৰ UPI ID পেমেণ্ট সবিশেষ আপডেট কৰক।';

  @override
  String get updateUpi => 'UPI আপডেট কৰক';

  @override
  String get generateAmountQr => 'পৰিমাণ QR প্ৰস্তুত কৰক';

  @override
  String get enterCustomPayableAmount =>
      'প্ৰদেয় পৰিমাণ (₹) প্ৰৱিষ্ট কৰক। এই QR স্কেন কৰিলে গ্ৰাহকৰ UPI অ্যাপত সঠিক পৰিমাণ নিজেই পূৰণ হ’ব।';

  @override
  String get payableAmountRupees => 'প্ৰদেয় পৰিমাণ (₹)';

  @override
  String get generateQrCode => 'QR ক’ড প্ৰস্তুত কৰক';

  @override
  String deleteSelectedMessagesConfirm(Object count) {
    return 'আপুনি নিশ্চিতনে যে আপুনি $count টা বাৰ্তা মচিব বিচাৰে?';
  }

  @override
  String deletedMessagesSuccess(Object count) {
    return '$count টা বাৰ্তা সফলতাৰে মচি পেলোৱা হ’ল!';
  }

  @override
  String selectedCount(Object count) {
    return '$count টা নিৰ্বাচিত';
  }

  @override
  String get copySelectedMessages => 'নিৰ্বাচিত বাৰ্তাসমূহ 코পি কৰক';

  @override
  String get deleteSelectedMessages => 'নিৰ্বাচিত বাৰ্তাসমূহ মচি পেলাওক';

  @override
  String get selectMessages => 'বাৰ্তা নিৰ্বাচন কৰক';

  @override
  String get statusUpdate => 'ষ্টেটাছ আপডেট';

  @override
  String customPaymentAmount(String amount) {
    return 'কাষ্টম পৰিশোধ • ₹$amount';
  }

  @override
  String get deleteShop => 'দোকান বিলোপ কৰক';

  @override
  String get subtotal => 'উপ-মুঠ';

  @override
  String get deliveryFee => 'ডেলিভাৰী মাচুল';

  @override
  String get billedTo => 'বিল যোগান ধৰা';

  @override
  String get priceHeader => 'মূল্য';

  @override
  String get totalHeader => 'মুঠ';

  @override
  String get qtyHeader => 'পৰিমাণ';

  @override
  String get receiptNo => 'ৰচিদ નં:';

  @override
  String get fulfillmentLabel => 'পূৰণ:';

  @override
  String get notesLabel => 'টোকা:';

  @override
  String get dynamicGeneratedQrPreview =>
      'ডাইনামিকভাৱে সৃষ্টি কৰা QR পূৰ্বদৰ্শন';

  @override
  String get pleaseEnterValidUpiFirst =>
      'অনুগ্ৰহ কৰি প্ৰথমে বৈধ UPI ID প্ৰৱিষ্ট কৰক।';

  @override
  String get refreshQrCode => 'QR কোড সতেজ কৰক';

  @override
  String get gotIt => 'বুজি পালোঁ';

  @override
  String get openingTime => 'খোলাৰ সময়';

  @override
  String get closingTime => 'বন্ধ হোৱাৰ সময়';

  @override
  String get acceptingCustomerOrders => 'গ্ৰাহকৰ অর্ডাৰ গ্ৰহণ কৰা হৈছে';

  @override
  String get turnOnAcceptOrdersSub =>
      'యాప్ ద్వారా గ্ৰাহকৰ অর্ডাৰ গ্রহণ কৰিবলৈ অন কৰক।';

  @override
  String get autoOperationalStatus => 'স্বয়ংক্রিয় পৰিচালনা স্থিতি';

  @override
  String get openNow => 'এতিয়া খোলা';

  @override
  String get visitStorefront => 'ষ্টোৰফ্ৰণ্ট চাওক';

  @override
  String get removeLogo => 'লগ\' আঁতৰাওক';

  @override
  String get stockAvailabilityStatus => 'ষ্টক উপলব্ধতা স্থিতি';

  @override
  String get qualityTier => 'গুণগত শ্ৰেণী';

  @override
  String get displayBadge => 'ডিছপ্লে বেজ';

  @override
  String get suggestionTag => 'পৰামৰ্শ টেগ';

  @override
  String get customDurationClock => 'কাষ্টম সময়সীমা ঘড়ী';

  @override
  String get setDuration => 'সময়সীমা নিৰ্ধাৰণ কৰক';

  @override
  String get setCustomTimeRequired =>
      'এই সেৱাৰ বাবে প্রয়োজনীয় কাষ্টম সময় নিৰ্ধাৰণ কৰক:';

  @override
  String get deleteStatusTitle => 'ষ্টেটাছ মচি পেলাব বিচাৰেเน?';

  @override
  String get deleteStatusConfirm =>
      'আপুনি সঁচাকৈয়ে আপোনাৰ লাইভ ষ্টেটাছ আঁতৰাব বিচাৰে নেকি?';

  @override
  String get dailyStatusRemoved => 'দৈনিক ষ্টেটাছ আঁতৰোৱা হ\'ল';

  @override
  String get applyTextToCanvas => 'কেনভাছত পাঠ্য প্ৰয়োগ কৰক';

  @override
  String get fontStyle => 'ফন্ট শৈলী:';

  @override
  String get textColor => 'পাঠ্যৰ ৰং:';

  @override
  String get textBackgroundTag => 'পাঠ্যৰ পটভূমি টেগ:';

  @override
  String get pleaseEnterStatusOrPhoto =>
      'অনুগ্ৰহ কৰি ষ্টেটাছ পাঠ্য প্ৰৱিষ্ট কৰক বা ফটো সংলগ্ন কৰক';

  @override
  String get dailyStatusPublished =>
      'দৈনিক ষ্টেটাছ প্ৰকাশ হ\'ল! অ্যানিমেটেড ৰিং সক্ৰিয় হ\'ল।';
}
