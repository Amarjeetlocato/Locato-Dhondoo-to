// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get otp => 'OTP';

  @override
  String get today => 'আজ';

  @override
  String get yesterday => 'গতকাল';

  @override
  String get buyProduct => 'পণ্য কিনুন';

  @override
  String get bookService => 'পরিষেবা বুক করুন';

  @override
  String get justNow => 'এইমাত্র';

  @override
  String mAgo(int count) {
    return '$count মিনিট আগে';
  }

  @override
  String hAgo(int count) {
    return '$count ঘণ্টা আগে';
  }

  @override
  String get buyNow => 'এখনই কিনুন';

  @override
  String get watchNow => 'এখনই দেখুন';

  @override
  String get trackOrder => 'অর্ডার ট্র্যাক করুন';

  @override
  String get dismiss => 'খারিজ করুন';

  @override
  String get login => 'লগইন';

  @override
  String get logout => 'লগআউট';

  @override
  String get save => 'সংরক্ষণ করুন';

  @override
  String saveSomething(String name) {
    return 'সংরক্ষণ করুন $name';
  }

  @override
  String get search => 'অনুসন্ধান';

  @override
  String get home => 'হোম';

  @override
  String get settings => 'সেটিংস';

  @override
  String get notifications => 'বিজ্ঞপ্তি';

  @override
  String get profile => 'প্রোফাইল';

  @override
  String get followers => 'অনুসারী';

  @override
  String get following => 'অনুসরণ করছেন';

  @override
  String get follow => 'অনুসরণ করুন';

  @override
  String get viewShop => 'দোকান দেখুন';

  @override
  String get addProduct => 'পণ্য যোগ করুন';

  @override
  String get editProduct => 'পণ্য সম্পাদনা করুন';

  @override
  String get addReel => 'রিল যোগ করুন';

  @override
  String get editReel => 'রিল সম্পাদনা করুন';

  @override
  String get addService => 'পরিষেবা যোগ করুন';

  @override
  String get editService => 'পরিষেবা সম্পাদনা করুন';

  @override
  String get chat => 'চ্যাট';

  @override
  String get orders => 'অর্ডার';

  @override
  String get dashboard => 'ড্যাশবোর্ড';

  @override
  String get reels => 'রিলস';

  @override
  String get services => 'পরিষেবা';

  @override
  String get products => 'পণ্য';

  @override
  String get shops => 'দোকান';

  @override
  String get electronics => 'ইলেকট্রনিক্স';

  @override
  String get groceries => 'মুদি পণ্য';

  @override
  String get vegetables => 'শাকসবজি';

  @override
  String get fruits => 'ফলমূল';

  @override
  String get dairy => 'দুগ্ধজাত পণ্য';

  @override
  String get bakery => 'বেকারি';

  @override
  String get medicines => 'ওষুধ';

  @override
  String get fashion => 'ফ্যাশন';

  @override
  String get homeAppliances => 'গৃহস্থালি সরঞ্জাম';

  @override
  String get repairs => 'মেরামত';

  @override
  String get cancel => 'বাতিল করুন';

  @override
  String get delete => 'মুছে ফেলুন';

  @override
  String get copy => 'কপি করুন';

  @override
  String get retry => 'পুনরায় চেষ্টা করুন';

  @override
  String get loading => 'লোড হচ্ছে...';

  @override
  String get pleaseWait => 'অনুগ্রহ করে অপেক্ষা করুন';

  @override
  String get fetchingData => 'তথ্য সংগ্রহ করা হচ্ছে...';

  @override
  String get processing => 'প্রক্রিয়াকরণ করা হচ্ছে...';

  @override
  String get uploading => 'আপলোড হচ্ছে...';

  @override
  String get downloading => 'ডাউনলোড হচ্ছে...';

  @override
  String get searching => 'অনুসন্ধান করা হচ্ছে...';

  @override
  String get creatingShop => 'দোকান তৈরি করা হচ্ছে...';

  @override
  String get creatingProduct => 'পণ্য তৈরি করা হচ্ছে...';

  @override
  String get saving => 'সংরক্ষণ করা হচ্ছে...';

  @override
  String get updating => 'আপডেট করা হচ্ছে...';

  @override
  String get deleting => 'মুছে ফেলা হচ্ছে...';

  @override
  String get noDataFound => 'কোন তথ্য পাওয়া যায়নি';

  @override
  String get somethingWentWrong => 'কিছু ভুল হয়েছে';

  @override
  String get successfullyUpdated => 'সফলভাবে আপডেট করা হয়েছে';

  @override
  String hello(String name) {
    return 'হ্যালো $name';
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
      other: '$countString জন অনুসারী',
      one: '১ জন অনুসারী',
      zero: 'কোন অনুসারী নেই',
    );
    return '$_temp0';
  }

  @override
  String get productName => 'পণ্যের নাম';

  @override
  String get quantity => 'পরিমাণ';

  @override
  String get unit => 'ইউনিট';

  @override
  String get username => 'ব্যবহারকারীর নাম';

  @override
  String get email => 'ইমেল';

  @override
  String get password => 'পাসওয়ার্ড';

  @override
  String get confirmPassword => 'পাসওয়ার্ড নিশ্চিত করুন';

  @override
  String get createAccount => 'অ্যাকাউন্ট তৈরি করুন';

  @override
  String get alreadyHaveAccount => 'ইতিমধ্যেই অ্যাকাউন্ট আছে? সাইন ইন করুন';

  @override
  String get verification => 'যাচাইকরণ';

  @override
  String get registration => 'নিবন্ধন';

  @override
  String get otpSent => 'ওটিপি ইমেলে পাঠানো হয়েছে';

  @override
  String get verify => 'যাচাই করুন';

  @override
  String get editDetails => 'বিবরণ সম্পাদনা করুন';

  @override
  String get forgotPassword => 'পাসওয়ার্ড ভুলে গেছেন';

  @override
  String get sendResetCode => 'রিসেট কোড পাঠান';

  @override
  String get otpCode => 'ওটিপি কোড';

  @override
  String get selectLanguage => 'ভাষা নির্বাচন করুন';

  @override
  String get shoppingCart => 'শপিং কার্ট';

  @override
  String get startShopping => 'কেনাকাটা শুরু করুন';

  @override
  String get totalAmount => 'মোট টাকা';

  @override
  String get deliveryAddress => 'ডেলিভারি ঠিকানা';

  @override
  String get placeOrder => 'অর্ডার দিন';

  @override
  String get clearCart => 'কার্ট পরিষ্কার করুন';

  @override
  String get createShoppingList => 'শপিং তালিকা তৈরি করুন';

  @override
  String get manualEntry => 'ম্যানুয়াল এন্ট্রি';

  @override
  String get qty => 'পরিমাণ';

  @override
  String get addItem => 'আইটেম যোগ করুন';

  @override
  String get editItem => 'আইটেম সম্পাদনা করুন';

  @override
  String get update => 'আপডেট';

  @override
  String get viewProfile => 'প্রোফাইল দেখুন';

  @override
  String get blockUser => 'ব্যবহারকারীকে ব্লক করুন';

  @override
  String get clearChat => 'চ্যাট পরিষ্কার করুন';

  @override
  String get savedMessages => 'সংরক্ষিত বার্তা';

  @override
  String get galleryVideo => 'গ্যালারি ভিডিও';

  @override
  String get galleryImageTest => 'গ্যালারি ছবি টেস্ট';

  @override
  String get cloudinaryUploadTest => 'Cloudinary আপলোড টেস্ট';

  @override
  String get cropImage => 'ছবি ক্রপ করুন';

  @override
  String get sessionExpired => 'সেশন শেষ হয়ে গেছে';

  @override
  String get appRecovery => 'অ্যাপ রিকভারি';

  @override
  String get nearbyLocation => 'কাছাকাছি অবস্থান';

  @override
  String get refreshFeed => 'ফিড রিফ্রেশ করুন';

  @override
  String get retryNow => 'এখনই পুনরায় চেষ্টা করুন';

  @override
  String get notificationOrder => 'অর্ডার';

  @override
  String get notificationChat => 'চ্যাট';

  @override
  String get notificationShop => 'দোকান';

  @override
  String get notificationProduct => 'পণ্য';

  @override
  String get notificationReel => 'রিল';

  @override
  String get notificationService => 'পরিষেবা';

  @override
  String notificationFollow(String name) {
    return '$name আপনাকে অনুসরণ করা শুরু করেছে';
  }

  @override
  String get notificationAdmin => 'অ্যাডমিন';

  @override
  String get notificationSystem => 'সিস্টেম';

  @override
  String get notificationPromotion => 'প্রমোশন';

  @override
  String get notificationShopCreated => 'দোকান তৈরি করা হয়েছে';

  @override
  String get notificationShopOpened => 'দোকান খোলা হয়েছে';

  @override
  String get notificationShopClosed => 'দোকান বন্ধ করা হয়েছে';

  @override
  String get notificationProductHidden => 'পণ্য লুকানো হয়েছে';

  @override
  String get notificationProductOutOfStock => 'স্টক শেষ';

  @override
  String get notificationProductBackInStock => 'পুনরায় স্টকে এসেছে';

  @override
  String get notificationNewService => 'নতুন পরিষেবা';

  @override
  String get notificationServiceUnavailable => 'পরিষেবা অনুপলব্ধ';

  @override
  String get notificationServiceAvailable => 'পরিষেবা উপলব্ধ';

  @override
  String get notificationNewReel => 'নতুন রিল';

  @override
  String get notificationReelFeatured => 'রিল ফিচার করা হয়েছে';

  @override
  String get notificationReelUpdated => 'রিল আপডেট করা হয়েছে';

  @override
  String get notificationChatMessage => 'নতুন বার্তা';

  @override
  String get notificationChatSharedShop => 'দোকান শেয়ার করেছেন';

  @override
  String get notificationChatSharedProduct => 'পণ্য শেয়ার করেছেন';

  @override
  String get notificationChatSharedService => 'পরিষেবা শেয়ার করেছেন';

  @override
  String get notificationChatSharedReel => 'রিল শেয়ার করেছেন';

  @override
  String get notificationOrderCreated => 'অর্ডার দেওয়া হয়েছে';

  @override
  String get notificationOrderAccepted => 'অর্ডার গ্রহণ করা হয়েছে';

  @override
  String get notificationOrderCompleted => 'অর্ডার সম্পন্ন হয়েছে';

  @override
  String get notificationOrderCancelled => 'অর্ডার বাতিল করা হয়েছে';

  @override
  String notificationNewProductMessage(String productName, String price) {
    return '$productName @ ₹$price';
  }

  @override
  String get loginFailed => 'লগইন ব্যর্থ হয়েছে';

  @override
  String get registrationFailed => 'নিবন্ধন ব্যর্থ হয়েছে';

  @override
  String get required => 'প্রয়োজনীয়';

  @override
  String get invalid => 'অকার্যকর';

  @override
  String get min8Chars => 'কমপক্ষে ৮টি অক্ষর';

  @override
  String get cartEmpty => 'আপনার কার্ট খালি';

  @override
  String get shop => 'দোকান';

  @override
  String get addNote => 'একটি নোট যোগ করুন (ঐচ্ছিক)';

  @override
  String get orderPlacedSuccess => 'অর্ডার সফলভাবে দেওয়া হয়েছে!';

  @override
  String get orderFailed => 'অর্ডার দিতে ব্যর্থ হয়েছে';

  @override
  String get enterAddress => 'অনুগ্রহ করে ডেলিভারি ঠিকানা লিখুন';

  @override
  String get changeLogo => 'লোগো পরিবর্তন করুন';

  @override
  String get changeEmail => 'ইমেল পরিবর্তন করুন';

  @override
  String get changePassword => 'পাসওয়ার্ড পরিবর্তন করুন';

  @override
  String get viewAnalytics => 'অ্যানালিটিক্স দেখুন';

  @override
  String get manageShop => 'দোকান পরিচালনা করুন';

  @override
  String get createShop => 'দোকান তৈরি করুন';

  @override
  String get yourReels => 'আপনার রিলস';

  @override
  String get yourOrders => 'আপনার অর্ডার';

  @override
  String get yourProducts => 'আপনার পণ্য';

  @override
  String get yourServices => 'আপনার পরিষেবা';

  @override
  String get language => 'ভাষা';

  @override
  String get developerTools => 'ডেভেলপার টুলস';

  @override
  String get deleteAccount => 'অ্যাকাউন্ট মুছে ফেলুন';

  @override
  String get signOut => 'সাইন আউট';

  @override
  String get cameraNotSupported => 'ওয়েবে ক্যামেরা সমর্থিত নয়';

  @override
  String get failedToSaveProduct => 'পণ্য সংরক্ষণ করতে ব্যর্থ';

  @override
  String get priceWithCurrency => 'দাম (₹)';

  @override
  String priceDisplay(String price) {
    return '₹$price';
  }

  @override
  String get errorPickingImage => 'ছবি চয়ন করতে ত্রুটি';

  @override
  String get errorPickingVideo => 'ভিডিও চয়ন করতে ত্রুটি';

  @override
  String get pageNotFound => 'পৃষ্ঠা পাওয়া যায়নি';

  @override
  String get goHome => 'হোমে যান';

  @override
  String get noData => 'কোন তথ্য নেই';

  @override
  String get ok => 'ঠিক আছে';

  @override
  String get stayInApp => 'অ্যাপে থাকুন';

  @override
  String get openWebVersion => 'ওয়েব সংস্করণ খুলুন';

  @override
  String get locationUpdated => 'অবস্থান সফলভাবে আপডেট করা হয়েছে';

  @override
  String get refreshingFeed => 'ফিড রিফ্রেশ হচ্ছে...';

  @override
  String get feedUpdated => 'ফিড আপডেট করা হয়েছে!';

  @override
  String addedToCart(String name) {
    return '$name কার্টে যোগ করা হয়েছে';
  }

  @override
  String get passwordsDoNotMatch => 'পাসওয়ার্ড মেলেনি';

  @override
  String get otpSentEmail => 'ওটিপি আপনার ইমেলে পাঠানো হয়েছে';

  @override
  String get otpExact6Digits => 'ওটিপি অবশ্যই ৬ ডিজিটের হতে হবে';

  @override
  String get copiedToClipboard => 'ক্লিপবোর্ডে কপি করা হয়েছে';

  @override
  String get contactInfo => 'যোগাযোগের তথ্য';

  @override
  String get direction => 'দিকনির্দেশ';

  @override
  String distanceKm(String distance) {
    return '$distance কিমি';
  }

  @override
  String get about => 'সম্পর্কে';

  @override
  String get markAllAsRead => 'সবগুলো পড়া হয়েছে হিসেবে চিহ্নিত করুন';

  @override
  String get noNotifications => 'এখনও কোনো বিজ্ঞপ্তি নেই';

  @override
  String get activityLog => 'অ্যাক্টিভিটি লগ';

  @override
  String get noActivity => 'এখনও কোনো কার্যকলাপ নেই';

  @override
  String get accept => 'গ্রহণ করুন';

  @override
  String get reject => 'প্রত্যাখ্যান করুন';

  @override
  String get startPreparing => 'প্রস্তুতি শুরু করুন';

  @override
  String get readyForDelivery => 'ডেলিভারির জন্য প্রস্তুত';

  @override
  String get markDelivered => 'ডেলিভারি করা হয়েছে';

  @override
  String get newReel => 'নতুন রিল';

  @override
  String get shopTimings => 'দোকানের সময়';

  @override
  String get opening => 'খোলার সময়';

  @override
  String get closing => 'বন্ধের সময়';

  @override
  String get fetchingLocation => 'অবস্থান নেওয়া হচ্ছে...';

  @override
  String get nearbyShops => 'কাছাকাছি দোকান';

  @override
  String get noShopsNearby => 'কাছাকাছি কোনো দোকান পাওয়া যায়নি';

  @override
  String get exploreMore => 'আরও অন্বেষণ করুন';

  @override
  String get muteNotifications => 'বিজ্ঞপ্তি নিঃশব্দ করুন';

  @override
  String get mediaLinksDocs => 'মিডিয়া, লিঙ্ক এবং নথি';

  @override
  String get starredMessages => 'তারকা চিহ্নিত বার্তা';

  @override
  String get reportUser => 'ব্যবহারকারী রিপোর্ট করুন';

  @override
  String get reportContent => 'সামগ্রী রিপোর্ট করুন';

  @override
  String get whyReporting => 'আপনি কেন এটি রিপোর্ট করছেন?';

  @override
  String get additionalDetailsOptional => 'অতিরিক্ত বিবরণ (ঐচ্ছিক)';

  @override
  String get reportSubmittedSuccessfully => 'রিপোর্ট সফলভাবে জমা দেওয়া হয়েছে';

  @override
  String get deleteChat => 'চ্যাট মুছে ফেলুন';

  @override
  String get successful => 'সফল';

  @override
  String get replyingTo => 'উত্তর দিচ্ছেন';

  @override
  String get explore => 'অন্বেষণ';

  @override
  String get messages => 'বার্তা';

  @override
  String get unread => 'অপঠিত';

  @override
  String get favorites => 'প্রিয়';

  @override
  String get all => 'সব';

  @override
  String get business => 'ব্যবসা';

  @override
  String get noMessagesYet => 'এখনও কোনো বার্তা নেই';

  @override
  String get startConversation =>
      'কথা শুরু করতে কোনো দোকান বা ব্যবহারকারী খুঁজিন।';

  @override
  String get searchPeopleMessages => 'ব্যক্তি বা বার্তা খুঁজুন';

  @override
  String get typing => 'টাইপ করছেন...';

  @override
  String get online => 'অনলাইন';

  @override
  String get failedToSaveService => 'পরিষেবা সংরক্ষণ করতে ব্যর্থ';

  @override
  String get promoVideo => 'প্রোমো ভিডিও';

  @override
  String get serviceName => 'পরিষেবার নাম';

  @override
  String get duration => 'সময়কাল';

  @override
  String get suggestions => 'পরামর্শ';

  @override
  String get badges => 'ব্যাজ';

  @override
  String get offline => 'অফলাইন';

  @override
  String lastSeen(String time) {
    return 'শেষ দেখা $time';
  }

  @override
  String get seen => 'দেখা হয়েছে';

  @override
  String get delivered => 'পৌঁছানো হয়েছে';

  @override
  String get sending => 'পাঠানো হচ্ছে...';

  @override
  String get reply => 'উত্তর দিন';

  @override
  String get forward => 'ফরোয়ার্ড করুন';

  @override
  String get searchMessages => 'বার্তা খুঁজুন';

  @override
  String get media => 'মিডিয়া';

  @override
  String get documents => 'নথি';

  @override
  String get camera => 'ক্যামেরা';

  @override
  String get gallery => 'গ্যালারি';

  @override
  String get validationRequired => 'প্রয়োজনীয় ক্ষেত্র';

  @override
  String get validationInvalidEmail => 'অকার্যকর ইমেল';

  @override
  String get validationInvalidPhone => 'অকার্যকর ফোন';

  @override
  String get validationPasswordShort => 'পাসওয়ার্ড খুব ছোট';

  @override
  String get validationNameRequired => 'নাম প্রয়োজনীয়';

  @override
  String get validationSelectCategory => 'বিভাগ নির্বাচন করুন';

  @override
  String get validationSelectLocation => 'অবস্থান নির্বাচন করুন';

  @override
  String get validationEnterQuantity => 'পরিমাণ লিখুন';

  @override
  String get validationEnterPrice => 'দাম লিখুন';

  @override
  String get errorNetwork => 'নেটওয়ার্ক ত্রুটি';

  @override
  String get errorUnauthorized => 'অননুমোদিত';

  @override
  String get errorServerOffline =>
      'সার্ভার অফলাইন। আমরা পুনরায় সংযোগ করার চেষ্টা করছি...';

  @override
  String get errorTimeout => 'অনুরোধের সময় শেষ হয়ে গেছে';

  @override
  String get errorConnection =>
      'কোন ইন্টারনেট সংযোগ নেই বা সার্ভার অ্যাক্সেসযোগ্য নয়';

  @override
  String get errorUserNotFound => 'ব্যবহারকারী পাওয়া যায়নি';

  @override
  String get errorInvalidOtp => 'অকার্যকর ওটিপি';

  @override
  String get errorShopClosed => 'দোকান বর্তমানে বন্ধ';

  @override
  String get errorOutOfStock => 'পণ্য স্টকে নেই';

  @override
  String get errorInvalidCredentials => 'ভুল ইমেল বা পাসওয়ার্ড';

  @override
  String get errorEmailExists => 'ইমেলটি ইতিমধ্যে বিদ্যমান';

  @override
  String get errorWeakPassword => 'পাসওয়ার্ডটি খুব দুর্বল';

  @override
  String get errorPermissionDenied => 'অনুমতি অস্বীকার করা হয়েছে';

  @override
  String get errorNotFound => 'রিসোর্স পাওয়া যায়নি';

  @override
  String get errorInternal => 'অভ্যন্তরীণ সার্ভার ত্রুটি';

  @override
  String notificationNewMessage(String name) {
    return '$name থেকে নতুন বার্তা';
  }

  @override
  String notificationNewProduct(String shopName) {
    return '$shopName একটি নতুন পণ্য যোগ করেছে';
  }

  @override
  String get notificationOrderReceived => 'নতুন অর্ডার পাওয়া গেছে!';

  @override
  String get notificationOrderConfirmed => 'আপনার অর্ডার নিশ্চিত করা হয়েছে';

  @override
  String get notificationPaymentSuccess => 'পেমেন্ট সফল হয়েছে';

  @override
  String get cameraNotSupportedOnWeb =>
      'ওয়েবে ক্যামেরা সমর্থিত নয়। অনুগ্রহ করে একটি শারীরিক ডিভাইসে পরীক্ষা করুন।';

  @override
  String errorUsingCamera(String error) {
    return 'ক্যামেরা ব্যবহারে ত্রুটি: $error';
  }

  @override
  String get scanner => 'স্ক্যানার';

  @override
  String get updateGpsLocation => 'জিপিএস অবস্থান আপডেট করুন';

  @override
  String get nearby => 'কাছাকাছি';

  @override
  String updateFailed(String error) {
    return 'আপডেট ব্যর্থ হয়েছে: $error';
  }

  @override
  String errorWithDetails(String error) {
    return 'ত্রুটি: $error';
  }

  @override
  String get confirmClearCart =>
      'আপনি কি নিশ্চিত যে আপনি সব আইটেম মুছে ফেলতে চান?';

  @override
  String addedToCartSuccess(String name) {
    return '$name কার্টে যোগ করা হয়েছে!';
  }

  @override
  String failedToAddToCart(String error) {
    return 'কার্টে যোগ করতে ব্যর্থ: $error';
  }

  @override
  String failedToUpdateQuantity(String error) {
    return 'পরিমাণ আপডেট করতে ব্যর্থ: $error';
  }

  @override
  String get downloadStarted => 'ডাউনলোড শুরু হয়েছে...';

  @override
  String sharedTo(String name) {
    return '$name কে শেয়ার করা হয়েছে';
  }

  @override
  String get shareToChat => 'চ্যাটে শেয়ার করুন';

  @override
  String get send => 'পাঠান';

  @override
  String get viewReel => 'রিল দেখুন';

  @override
  String get reportReel => 'রিল রিপোর্ট করুন';

  @override
  String get saveReel => 'রিল সংরক্ষণ করুন';

  @override
  String get editReelPost => 'রিল সম্পাদনা করুন';

  @override
  String get whoCanComment => 'আপনার পোস্টে কে মন্তব্য করতে পারে?';

  @override
  String get editPrivacy => 'প্রাইভেসি সম্পাদনা করুন';

  @override
  String get moveToArchive => 'আর্কাইভে সরান';

  @override
  String get moveToTrash => 'ট্র্যাশে সরান';

  @override
  String get trashDeletionNotice =>
      'আপনার ট্র্যাশে থাকা আইটেমগুলো ৩০ দিন পর মুছে ফেলা হয়।';

  @override
  String get turnOffStars => 'এই পোস্টের জন্য স্টার বন্ধ করুন';

  @override
  String get turnOffNotifications => 'এই পোস্টের জন্য বিজ্ঞপ্তি বন্ধ করুন';

  @override
  String get copyLink => 'লিঙ্ক কপি করুন';

  @override
  String get sharePartnershipCode => 'পার্টনারশিপ বিজ্ঞাপন কোড শেয়ার করুন';

  @override
  String get locatoCreator => 'Dhondoo To ক্রিয়েটর';

  @override
  String get viewProduct => 'পণ্য দেখুন';

  @override
  String get cameraTest => 'ক্যামেরা টেস্ট';

  @override
  String get openCamera => 'ক্যামেরা খুলুন';

  @override
  String get imagePreviewNotAvailable => 'ওয়েবে ছবি প্রিভিউ পাওয়া যাচ্ছে না';

  @override
  String get metadata => 'মেটাডেটা';

  @override
  String get retakePhoto => 'আবার ছবি নিন';

  @override
  String get capturePhoto => 'ছবি তুলুন';

  @override
  String get recordVideo => 'ভিডিও রেকর্ড করুন';

  @override
  String get retake => 'আবার নিন';

  @override
  String get upload => 'আপলোড';

  @override
  String get uploadingToCloudinary => 'Cloudinary-তে আপলোড হচ্ছে...';

  @override
  String get uploadResult => 'আপলোড ফলাফল';

  @override
  String get startNewTest => 'নতুন টেস্ট শুরু করুন';

  @override
  String get mediaDiagnostics => 'মিডিয়া ডায়াগনস্টিকস';

  @override
  String get permissionsStatus => 'অনুমতির স্থিতি';

  @override
  String get deviceInformation => 'ডিভাইসের তথ্য';

  @override
  String get refreshDiagnostics => 'ডায়াগনস্টিকস রিফ্রেশ করুন';

  @override
  String get reset => 'রিসেট';

  @override
  String get videoRecordingTest => 'ভিডিও রেকর্ডিং টেস্ট';

  @override
  String get recordAgain => 'আবার রেকর্ড করুন';

  @override
  String get notificationSettings => 'বিজ্ঞপ্তি সেটিংস';

  @override
  String get alerts => 'সতর্কতা';

  @override
  String get orderNotifications => 'অর্ডার বিজ্ঞপ্তি';

  @override
  String get orderNotificationsSub => 'আপনার অর্ডার সম্পর্কে আপডেট';

  @override
  String get chatNotifications => 'চ্যাট বিজ্ঞপ্তি';

  @override
  String get chatNotificationsSub =>
      'দোকান এবং ব্যবহারকারীদের থেকে সরাসরি বার্তা';

  @override
  String get reelNotifications => 'রিল বিজ্ঞপ্তি';

  @override
  String get reelNotificationsSub => 'আপনার অনুসরণ করা চ্যানেল থেকে নতুন রিল';

  @override
  String get shopping => 'কেনাকাটা';

  @override
  String get productUpdates => 'পণ্য আপডেট';

  @override
  String get productUpdatesSub => 'দাম কমা এবং নতুন আগমনের খবর';

  @override
  String get shopUpdates => 'দোকান আপডেট';

  @override
  String get shopUpdatesSub => 'দোকান থেকে ঘোষণা';

  @override
  String get other => 'অন্যান্য';

  @override
  String get promotions => 'প্রমোশন';

  @override
  String get promotionsSub => 'বিশেষ অফার এবং ডিসকাউন্ট';

  @override
  String get followersNotification => 'অনুসারী বিজ্ঞপ্তি';

  @override
  String get followersNotificationSub => 'যখন কেউ আপনাকে অনুসরণ করবে';

  @override
  String get adminMessages => 'অ্যাডমিন বার্তা';

  @override
  String get adminMessagesSub => 'Dhondoo To থেকে গুরুত্বপূর্ণ আপডেট';

  @override
  String get markAsRead => 'পড়া হয়েছে হিসেবে চিহ্নিত করুন';

  @override
  String get total => 'মোট';

  @override
  String get comments => 'মন্তব্য';

  @override
  String get noCommentsYet => 'রিলের মন্তব্য এখানে প্রদর্শিত হবে';

  @override
  String get failedToPostReel => 'রিল পোস্ট করতে ব্যর্থ';

  @override
  String get selectVideo => 'ভিডিও নির্বাচন করুন';

  @override
  String get thumbnail => 'থাম্বনেইল';

  @override
  String get writeCaption => 'একটি ক্যাপশন লিখুন...';

  @override
  String get category => 'বিভাগ';

  @override
  String get share => 'শেয়ার';

  @override
  String get noShareOptions => 'শেয়ার করার অপশন এখানে প্রদর্শিত হবে';

  @override
  String get reelLinkCopied => 'রিল লিঙ্ক ক্লিপবোর্ডে কপি করা হয়েছে!';

  @override
  String get linkCopied => 'লিঙ্ক কপি করা হয়েছে!';

  @override
  String get logoUpdated => 'লোগো সফলভাবে আপডেট করা হয়েছে';

  @override
  String failedToUpdateLogo(String error) {
    return 'লোগো আপডেট করতে ব্যর্থ: $error';
  }

  @override
  String get bannerUpdated => 'ব্যানার সফলভাবে আপডেট করা হয়েছে';

  @override
  String failedToUpdateBanner(String error) {
    return 'ব্যানার আপডেট করতে ব্যর্থ: $error';
  }

  @override
  String get themeModeSystem => 'থিম মোড সিস্টেম সেটিংস অনুসরণ করে';

  @override
  String errorLoadingAccount(String error) {
    return 'অ্যাকাউন্ট লোড করতে ত্রুটি: $error';
  }

  @override
  String failedToUpdateEmail(String error) {
    return 'ইমেল আপডেট করতে ব্যর্থ: $error';
  }

  @override
  String get confirmDeleteAccount =>
      'আপনি কি নিশ্চিত যে আপনি আপনার অ্যাকাউন্টটি মুছে ফেলতে চান? এই কাজটি স্থায়ী এবং এটি পূর্বাবস্থায় ফেরানো যাবে না।';

  @override
  String get createShopFirst => 'প্রথমে আপনাকে আপনার দোকান তৈরি করতে হবে';

  @override
  String get fillRequiredFields => 'প্রয়োজনীয় ক্ষেত্র পূরণ করুন';

  @override
  String get productImages => 'পণ্যের ছবি';

  @override
  String get videoAndCaptionRequired => 'ভিডিও এবং ক্যাপশন প্রয়োজন';

  @override
  String get mediaAssets => 'মিডিয়া সম্পদ';

  @override
  String get locationPermissionRequired =>
      'দোকান তৈরি করতে অনুগ্রহ করে অবস্থান ব্যবহারের অনুমতি দিন';

  @override
  String get shopDetails => 'দোকানের বিবরণ';

  @override
  String get addressInformation => 'ঠিকানার তথ্য';

  @override
  String get operationalSettings => 'অপারেশনাল সেটিংস';

  @override
  String get open => 'খোলা';

  @override
  String get closed => 'বন্ধ';

  @override
  String get autoTimeBased => 'অটো (সময়ের ভিত্তিতে)';

  @override
  String get acceptingOrders => 'অর্ডার গ্রহণ করা হচ্ছে';

  @override
  String get allowPlaceOrders => 'গ্রাহকদের অর্ডার দেওয়ার অনুমতি দিন';

  @override
  String get autoMode => 'অটো মোড';

  @override
  String get autoModeDescription => 'সময়ের ভিত্তিতে খোলা/বন্ধ';

  @override
  String get location => 'অবস্থান';

  @override
  String get moreFromThisShop => 'এই দোকান থেকে আরও';

  @override
  String get noOtherItems => 'অন্য কোনো আইটেম নেই।';

  @override
  String get storeClosedOrderingDisabled =>
      'অর্ডার দেওয়া নিষ্ক্রিয়। দোকান বন্ধ।';

  @override
  String get moreFromThisProvider => 'এই প্রদানকারীর থেকে আরও';

  @override
  String get noDescription => 'কোনো বর্ণনা দেওয়া হয়নি।';

  @override
  String get description => 'বিবরণ';

  @override
  String get myShopQr => 'আমার দোকান কিউআর (QR)';

  @override
  String get myOrdersBuying => 'আমার অর্ডার (ক্রয়)';

  @override
  String get yourOrdersSelling => 'আপনার অর্ডার (বিক্রয়)';

  @override
  String get noOrdersReceived => 'এখনও কোনো অর্ডার পাওয়া যায়নি।';

  @override
  String get noOrdersYet => 'আপনার এখনও কোনো অর্ডার নেই।';

  @override
  String get seller => 'বিক্রেতা';

  @override
  String get customer => 'ক্রেতা';

  @override
  String get orderRequested => 'অনুরোধ করা হয়েছে';

  @override
  String get orderAccepted => 'গৃহীত';

  @override
  String get orderPreparing => 'প্রস্তুত করা হচ্ছে';

  @override
  String get orderReady => 'ডেলিভারির জন্য প্রস্তুত';

  @override
  String get orderDelivered => 'ডেলিভারি করা হয়েছে';

  @override
  String get orderCancelled => 'বাতিল';

  @override
  String get orderRejected => 'প্রত্যাখ্যাত';

  @override
  String qrCodeSaved(String path) {
    return 'কিউআর কোড $path এ সংরক্ষিত হয়েছে';
  }

  @override
  String get download => 'ডাউনলোড';

  @override
  String get createListManually => 'ম্যানুয়ালি তালিকা তৈরি করুন';

  @override
  String get productNameExample => 'যেমন: দুধ';

  @override
  String get unitExample => 'যেমন: কেজি, পিস, প্যাকেট';

  @override
  String get unitKg => 'কেজি';

  @override
  String get unitGm => 'গ্রাম';

  @override
  String get unitMl => 'মিলি';

  @override
  String get unitLtr => 'লিটার';

  @override
  String get unitPcs => 'পিস';

  @override
  String get unitPkt => 'প্যাকেট';

  @override
  String get noItemsAddedYet => 'এখনও কোনো আইটেম যোগ করা হয়নি';

  @override
  String get confirmList => 'তালিকা নিশ্চিত করুন';

  @override
  String get reviewList => 'তালিকা পর্যালোচনা করুন';

  @override
  String get reviews => 'পর্যালোচনা';

  @override
  String get noReviewsYet =>
      'এখনও কোনো পর্যালোচনা নেই। আপনার মতামত শেয়ার করার জন্য প্রথম হন!';

  @override
  String get writeReview => 'একটি পর্যালোচনা লিখুন';

  @override
  String get shareExperience => 'আপনার অভিজ্ঞতা শেয়ার করুন...';

  @override
  String get submitReview => 'পর্যালোচনা জমা দিন';

  @override
  String get submitReport => 'রিপোর্ট জমা দিন';

  @override
  String get testKey => 'টেস্ট';

  @override
  String get reviewSubmitted => 'পর্যালোচনা জমা দেওয়া হয়েছে!';

  @override
  String get anonymous => 'অজ্ঞাতনামা';

  @override
  String get matchingProducts => 'মিলিত পণ্য';

  @override
  String get noItemsInList => 'আপনার তালিকায় কোনো আইটেম নেই';

  @override
  String get noMatchesFoundNearby => 'কাছাকাছি কোনো মিল পাওয়া যায়নি';

  @override
  String shareProductText(String title, String price) {
    return 'Dhondoo To-তে ₹$price মূল্যে এই $title দেখুন!';
  }

  @override
  String get pleaseLoginToComment => 'মন্তব্য করতে অনুগ্রহ করে লগইন করুন';

  @override
  String get addComment => 'একটি মন্তব্য যোগ করুন...';

  @override
  String get noCommentsYetBeFirst =>
      'এখনও কোনো মন্তব্য নেই। প্রথম মন্তব্যকারী হন!';

  @override
  String get review => 'পর্যালোচনা';

  @override
  String get report => 'রিপোর্ট';

  @override
  String get addToCart => 'কার্টে যোগ করুন';

  @override
  String bookingDisabledStoreClosed(String status) {
    return 'অর্ডার দেওয়া নিষ্ক্রিয়। দোকান বর্তমানে $status';
  }

  @override
  String get stockStatus => 'স্টকের অবস্থা';

  @override
  String get visibility => 'দৃশ্যমানতা';

  @override
  String get orderType => 'অর্ডারের ধরণ';

  @override
  String get quality => 'মান';

  @override
  String get available => 'উপলব্ধ';

  @override
  String get lowStock => 'কম স্টক';

  @override
  String get outOfStock => 'স্টক শেষ';

  @override
  String get public => 'পাবলিক';

  @override
  String get private => 'প্রাইভেট';

  @override
  String get hidden => 'লুকানো';

  @override
  String get preOrder => 'প্রাক-অর্ডার';

  @override
  String get standard => 'স্ট্যান্ডার্ড';

  @override
  String get premium => 'প্রিমিয়াম';

  @override
  String get luxury => 'বিলাসিতা';

  @override
  String get recommended => 'প্রস্তাবিত';

  @override
  String get new_badge => 'নতুন';

  @override
  String get low_stock => 'কম স্টক';

  @override
  String get thisWeek => 'এই সপ্তাহ';

  @override
  String get older => 'পুরানো';

  @override
  String get messageDeleted => 'বার্তাটি মুছে ফেলা হয়েছে';

  @override
  String get english => 'ইংরেজি';

  @override
  String get hindi => 'হিন্দি';

  @override
  String get bengali => 'বাংলা';

  @override
  String get marathi => 'মারাঠি';

  @override
  String get tamil => 'তামিল';

  @override
  String get telugu => 'তেলেগু';

  @override
  String get kannada => 'কন্নড়';

  @override
  String get malayalam => 'মালয়ালম';

  @override
  String get gujarati => 'গুজরাটি';

  @override
  String get punjabi => 'পাঞ্জাবি';

  @override
  String get odia => 'ওড়িয়া';

  @override
  String get assamese => 'অসমীয়া';

  @override
  String get suspended => 'স্থগিত';

  @override
  String get underReview => 'পর্যালোচনার অধীনে';

  @override
  String get toggleTheme => 'থিম পরিবর্তন করুন';

  @override
  String deleteConfirmation(String type) {
    return 'আপনি কি নিশ্চিত যে আপনি এই $type টি মুছতে চান?';
  }

  @override
  String get village => 'গ্রাম';

  @override
  String get block => 'ব্লক';

  @override
  String get district => 'জেলা';

  @override
  String get state => 'রাজ্য';

  @override
  String get country => 'দেশ';

  @override
  String get pincode => 'পিনকোড';

  @override
  String get mobileNumber => 'মোবাইল নম্বর';

  @override
  String get businessEmail => 'ব্যবসা ইমেল';

  @override
  String get manualOverrideStatus => 'ম্যানুয়াল ওভাররাইড স্ট্যাটাস';

  @override
  String get updateShop => 'দোকান আপডেট করুন';

  @override
  String get shopUpdated => 'দোকান সফলভাবে আপডেট করা হয়েছে!';

  @override
  String get shopCreated => 'দোকান সফলভাবে তৈরি করা হয়েছে!';

  @override
  String get locationNotDetected => 'অবস্থান শনাক্ত করা যায়নি';

  @override
  String coordinates(Object lat, Object lng) {
    return 'স্থানাঙ্ক: $lat, $lng';
  }

  @override
  String get you => 'আপনি';

  @override
  String get newUser => 'নতুন ব্যবহারকারী?';

  @override
  String get newToLocato => 'Dhondoo To-তে নতুন?';

  @override
  String get like => 'লাইক';

  @override
  String get product => 'পণ্য';

  @override
  String get service => 'পরিষেবা';

  @override
  String get reasonSpam => 'স্প্যাম';

  @override
  String get reasonFakeInfo => 'ভুল তথ্য';

  @override
  String get reasonHarassment => 'হয়রানি';

  @override
  String get reasonAbuse => 'গালিগালাজ';

  @override
  String get reasonCopyright => 'কপিরাইট';

  @override
  String get reasonAdultContent => 'প্রাপ্তবয়স্কদের সামগ্রী';

  @override
  String get reasonViolence => 'সহিংসতা';

  @override
  String get reasonOther => 'অন্যান্য';

  @override
  String get ocrLanguage => 'ওসিআর (OCR) ভাষা';

  @override
  String get fromCamera => 'ক্যামেরা থেকে';

  @override
  String get fromGallery => 'গ্যালারি থেকে';

  @override
  String get testCameraCapture => 'CamerAwesome ছবি তোলা টেস্ট করুন';

  @override
  String get testVideoRecording => 'CamerAwesome ভিডিও রেকর্ডিং টেস্ট করুন';

  @override
  String get testImagePicking => 'গ্যালারি থেকে ছবি চয়ন টেস্ট করুন';

  @override
  String get testVideoPicking => 'গ্যালারি থেকে ভিডিও চয়ন টেস্ট করুন';

  @override
  String get testCloudinaryUpload => 'Cloudinary-তে মিডিয়া আপলোড টেস্ট করুন';

  @override
  String get checkPermissionsInfo => 'অনুমতি এবং ডিভাইসের তথ্য চেক করুন';

  @override
  String get books => 'বই';

  @override
  String get toys => 'খেলনা';

  @override
  String get stationery => 'স্টেশনারি';

  @override
  String get hardware => 'হার্ডওয়্যার';

  @override
  String get electricals => 'ইলেকট্রিক্যাল';

  @override
  String get petSupplies => 'পোষা প্রাণীর সরবরাহ';

  @override
  String get sports => 'খেলাধুলা';

  @override
  String get beauty => 'সৌন্দর্য';

  @override
  String get health => 'স্বাস্থ্য';

  @override
  String get jewelry => 'গহনা';

  @override
  String get automotive => 'অটোমোটিভ';

  @override
  String get furniture => 'আসবাবপত্র';

  @override
  String get mobilePhones => 'মোবাইল ফোন';

  @override
  String get laptops => 'ল্যাপটপ';

  @override
  String get fileName => 'ফাইলের নাম';

  @override
  String get filePath => 'ফাইল পাথ';

  @override
  String get fileSize => 'ফাইলের আকার';

  @override
  String get captureTime => 'ধারণের সময়';

  @override
  String get resolution => 'রেজোলিউশন';

  @override
  String get unknown => 'অজানা';

  @override
  String get pickVideo => 'ভিডিও চয়ন করুন';

  @override
  String get pickImage => 'ছবি চয়ন করুন';

  @override
  String get sentImage => 'একটি ছবি পাঠিয়েছেন';

  @override
  String get sentVideo => 'একটি ভিডিও পাঠিয়েছেন';

  @override
  String get photo => 'ছবি';

  @override
  String get video => 'ভিডিও';

  @override
  String get pleaseLoginToUpdateLocation =>
      'অবস্থান আপডেট করতে অনুগ্রহ করে লগইন করুন';

  @override
  String get couldNotGetLocation => 'বর্তমান অবস্থান পাওয়া যায়নি';

  @override
  String get pending => 'পেন্ডিং';

  @override
  String get active => 'সক্রিয়';

  @override
  String get inactive => 'নিষ্ক্রিয়';

  @override
  String get approved => 'অনুমোদিত';

  @override
  String get rejected => 'প্রত্যাখ্যাত';

  @override
  String get sessionExpiredMessage =>
      'আপনার সেশনের মেয়াদ শেষ হয়ে গেছে। চালিয়ে যেতে অনুগ্রহ করে আবার লগ ইন করুন।';

  @override
  String get appRecoveredFromCrash =>
      'অ্যাপটি একটি অপ্রত্যাশিত ত্রুটি থেকে পুনরুদ্ধার করা হয়েছে।';

  @override
  String get call => 'কল';

  @override
  String shareLocationText(String url) {
    return 'এই অবস্থানটি দেখুন: $url';
  }

  @override
  String shareProfileText(String name, String id) {
    return 'Dhondoo To-তে $name-এর সাথে চ্যাট করুন! আইডি: $id';
  }

  @override
  String get status => 'অবস্থা';

  @override
  String get success => 'সফল';

  @override
  String get failed => 'ব্যর্থ';

  @override
  String get seconds => 'সেকেন্ড';

  @override
  String get account => 'অ্যাকাউন্ট';

  @override
  String get preferences => 'পছন্দসমূহ';

  @override
  String get support => 'সহায়তা';

  @override
  String get helpSupport => 'সাহায্য ও সহায়তা';

  @override
  String get dangerZone => 'বিপদ অঞ্চল';

  @override
  String get admin => 'অ্যাডমিন';

  @override
  String get general => 'সাধারণ';

  @override
  String get beFirstInArea => 'আপনার এলাকায় প্রথম আপনার দোকান অনলাইন করুন!';

  @override
  String get promoteWithReels =>
      'গ্রাহক আকর্ষণ করতে রিল তৈরি করুন এবং আপনার দোকানের প্রচার করুন!';

  @override
  String get addFirstProductHook =>
      'বিক্রি শুরু করতে আপনার প্রথম পণ্য যোগ করুন!';

  @override
  String get addFirstServiceHook =>
      'আপনার সেবা প্রদান করতে আপনার প্রথম পরিষেবা যোগ করুন!';

  @override
  String get watchGuide => 'গাইড দেখুন';

  @override
  String get createShopNow => 'এখনই দোকান তৈরি করুন';

  @override
  String get analytics => 'অ্যানালিটিক্স';

  @override
  String get totalRevenue => 'মোট আয়';

  @override
  String get totalOrders => 'মোট অর্ডার';

  @override
  String get productsSold => 'বিক্রিত পণ্য';

  @override
  String get servicesBooked => 'বুক করা পরিষেবা';

  @override
  String get last7Days => 'গত ৭ দিন';

  @override
  String get last30Days => 'গত ৩০ দিন';

  @override
  String get thisMonth => 'এই মাস';

  @override
  String get lastMonth => 'গত মাস';

  @override
  String get noSalesFound => 'কোনো বিক্রি পাওয়া যায়নি';

  @override
  String get noSalesFoundDescription =>
      'গ্রাহকরা অর্ডার দিলে বিক্রি এখানে দেখা যাবে।';

  @override
  String get createShopToAccessAnalytics =>
      'অ্যানালিটিক্স দেখতে একটি দোকান তৈরি করুন।';

  @override
  String get filter => 'ফিল্টার';

  @override
  String get calculator => 'ক্যালকুলেটর';

  @override
  String get fullName => 'পুরো নাম';

  @override
  String get managePaymentMethods => 'পেমেন্ট পদ্ধতি এবং QR পরিচালনা করুন';

  @override
  String get shopUpiId => 'দোকানের UPI আইডি / VPA';

  @override
  String get payViaUpiApp => 'GPay / PhonePe / Paytm দিয়ে পেমেন্ট করুন ⚡';

  @override
  String get copyUpiId => 'কপি করুন';

  @override
  String upiIdCopied(String upi) {
    return 'UPI আইডি কপি হয়েছে: $upi! 📋';
  }

  @override
  String get scanShopQrCode => 'অথবা দোকানের QR কোড স্ক্যান করুন 📷';

  @override
  String get paymentNotesInstructions =>
      'গ্রাহকদের জন্য পেমেন্ট নোট এবং নির্দেশাবলী';

  @override
  String get savePaymentDetails => 'পেমেন্ট বিবরণ সংরক্ষণ করুন';

  @override
  String get bookCourierDispatch => 'পার্সেল বুক করুন / অর্ডার পাঠান 🛵';

  @override
  String get openInGoogleMaps => 'Google Maps / Uber-এ খুলুন 🗺️';

  @override
  String get customerDeliveryLocation => 'গ্রাহকের ডেলিভারি অবস্থান';

  @override
  String get confirmDispatchNotifyCustomer =>
      'ডিসপ্যাচ নিশ্চিত করুন ও গ্রাহককে জানান 🛵';

  @override
  String get payShopViaQrUpi =>
      'QR / UPI অ্যাপের মাধ্যমে দোকানকে পেমেন্ট করুন ⚡';

  @override
  String get urdu => 'উর্দু';

  @override
  String get autoDetectLanguage =>
      'অবস্থান থেকে স্বয়ংক্রিয়ভাবে ভাষা শনাক্ত করুন 🌐';

  @override
  String get autoDetectLanguageSub =>
      'আপনার GPS অবস্থান ব্যবহার করে আঞ্চলিক ভাষা স্বয়ংক্রিয়ভাবে নির্বাচন করুন';

  @override
  String get manageBusiness => 'ব্যবসা পরিচালনা করুন';

  @override
  String get createBusiness => 'ব্যবসা তৈরি করুন';

  @override
  String get authRequired => 'প্রমাণীকরণ প্রয়োজন';

  @override
  String get loginToViewOrders =>
      'আপনার অর্ডার দেখতে এবং ক্রয়ের ইতিহাস ট্র্যাক করতে অনুগ্রহ করে লগইন করুন।';

  @override
  String get loginToViewCart =>
      'আপনার শপিং কার্ট দেখতে, আইটেম যোগ করতে এবং অর্ডার দিতে অনুগ্রহ করে লগইন করুন।';

  @override
  String get loginRegisterBtn => 'লগইন / রেজিস্টার';

  @override
  String get termsOfService => 'পরিষেবার শর্তাবলী';

  @override
  String get privacyPolicy => 'গোপনীয়তা নীতি';

  @override
  String get readPrivacyPolicy => 'গোপনীয়তা নীতি পড়ুন';

  @override
  String get viewTermsOfService => 'পরিষেবার শর্তাবলী দেখুন';

  @override
  String get acknowledgeAndClose => 'স্বীকার করুন এবং বন্ধ করুন';

  @override
  String get iAgreeToThe => 'আমি সম্মত ';

  @override
  String get andWord => ' এবং ';

  @override
  String get acceptTermsPrivacyError =>
      'এগিয়ে যেতে অনুগ্রহ করে পরিষেবার শর্তাবলী এবং গোপনীয়তা নীতি গ্রহণ করুন।';

  @override
  String get governedUnderIndianLaw => 'ভারতের আইন দ্বারা পরিচালিত';

  @override
  String get dpdpaCompliantBadge => 'DPDPA 2023 ও IT বিধি 2021 সম্মত';

  @override
  String get effectiveDateLabel => 'কার্যকর তারিখ: নভেম্বর ২০২৬';

  @override
  String get lastUpdatedLabel => 'সর্বশেষ আপডেট: ৩০ নভেম্বর ২০২৬';

  @override
  String get jurisdictionLabel => 'বিচারব্যবস্থার ক্ষেত্র: ভারতীয় প্রজাতন্ত্র';

  @override
  String get allRightsReservedFooter =>
      '© ২০২৬ Dhondoo To। সর্বস্বত্ব সংরক্ষিত।';
}
