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

  @override
  String get channelChatName => 'চ্যাট বার্তা';

  @override
  String get channelChatDesc => 'রিয়েল-টাইম সরাসরি চ্যাট বার্তা';

  @override
  String get channelOrdersName => 'অর্ডার';

  @override
  String get channelOrdersDesc => 'অর্ডারের স্থিতি এবং আপডেট';

  @override
  String get channelShopUpdatesName => 'দোকান আপডেট';

  @override
  String get channelShopUpdatesDesc => 'দোকানের স্থিতি এবং ঘোষণা';

  @override
  String get channelProductUpdatesName => 'পণ্য আপডেট';

  @override
  String get channelProductUpdatesDesc => 'নতুন পণ্য, স্টক আপডেট এবং অফার';

  @override
  String get channelServiceUpdatesName => 'পরিষেবা আপডেট';

  @override
  String get channelServiceUpdatesDesc => 'নতুন পরিষেবা এবং প্রাপ্যতা আপডেট';

  @override
  String get channelReelUpdatesName => 'রিল আপডেট';

  @override
  String get channelReelUpdatesDesc => 'নতুন রিল এবং ফিচার্ড ভিডিও আপডেট';

  @override
  String get channelFollowUpdatesName => 'ফলো আপডেট';

  @override
  String get channelFollowUpdatesDesc => 'নতুন ফলোয়ার এবং সামাজিক কার্যকলাপ';

  @override
  String get channelGeneralUpdatesName => 'সাধারণ আপডেট';

  @override
  String get channelGeneralUpdatesDesc => 'অ্যাপ বিজ্ঞপ্তি এবং ঘোষণা';

  @override
  String brandBulletTime(String time) {
    return 'Dhondoo To • $time';
  }

  @override
  String get userNotLoggedIn => 'ব্যবহারকারী লগইন করা নেই';

  @override
  String get shopIdRequiredUpdateOrder =>
      'অর্ডারের স্থিতি আপডেট করতে দোকান ID প্রয়োজন';

  @override
  String get invalidResponseFormat => 'অবৈধ রেসপন্স ফরম্যাট';

  @override
  String get otpVerificationFailed => 'OTP যাচাইকরণ ব্যর্থ হয়েছে';

  @override
  String get failedToSendOtp => 'OTP পাঠাতে ব্যর্থ হয়েছে';

  @override
  String get passwordResetFailed => 'পাসওয়ার্ড রিসেট ব্যর্থ হয়েছে';

  @override
  String get googleUserDetailsFailed =>
      'Google থেকে ব্যবহারকারীর বিবরণ পেতে ব্যর্থ';

  @override
  String get firebaseIdTokenFailed => 'Firebase ID টোকেন পেতে ব্যর্থ';

  @override
  String get googleAuthFailed => 'Google প্রমাণীকরণ ব্যর্থ হয়েছে';

  @override
  String get failedToChangeEmail => 'ইমেল পরিবর্তন করতে ব্যর্থ';

  @override
  String get failedToDeleteAccount => 'অ্যাকাউন্ট মুছে ফেলতে ব্যর্থ';

  @override
  String get startupCheckingInternet => 'ইন্টারনেট পরীক্ষা করা হচ্ছে...';

  @override
  String get startupNoInternet => 'কোনো ইন্টারনেট সংযোগ নেই';

  @override
  String get startupAuthenticating => 'যাচাই করা হচ্ছে...';

  @override
  String get startupCheckingPermissions => 'অনুমতি পরীক্ষা করা হচ্ছে...';

  @override
  String get startupLoadingSystem => 'সিস্টেম ডেটা লোড হচ্ছে...';

  @override
  String get startupPreparingMarketplace => 'মার্কেটপ্লেস প্রস্তুত হচ্ছে...';

  @override
  String get startupLoadingProfile => 'প্রোফাইল লোড হচ্ছে...';

  @override
  String get startupAlmostReady => 'প্রায় প্রস্তুত...';

  @override
  String get installPwaTitle => 'Dhondoo To ওয়েব অ্যাপ ইনস্টল করুন';

  @override
  String get installPwaSubtitle =>
      'দ্রুত এবং পূর্ণ-স্ক্রিন ব্যবহারের জন্য হোম স্ক্রিনে যোগ করুন';

  @override
  String get installBtn => 'ইনস্টল';

  @override
  String get serverUnreachableRetrying =>
      'সার্ভার এই মুহূর্তে উপলব্ধ নয়। পুনরায় চেষ্টা করা হচ্ছে...';

  @override
  String get newWebsiteDeploymentTitle => 'নতুন ওয়েবসাইট আপডেট উপলব্ধ!';

  @override
  String deploymentCommitsCompare(String current, String latest) {
    return 'বর্তমান: $current → সর্বশেষ: $latest';
  }

  @override
  String get moveToLatestDeployment => 'সর্বশেষ ডিপ্লয়মেন্টে যান';

  @override
  String get selectLocation => 'অবস্থান নির্বাচন করুন';

  @override
  String get confirmLocation => 'অবস্থান নিশ্চিত করুন';

  @override
  String pincodeLabel(String pincode) {
    return 'পিনকোড $pincode';
  }

  @override
  String get currentGpsLocation => 'বর্তমান GPS অবস্থান';

  @override
  String get changeBtn => 'পরিবর্তন';

  @override
  String get pinpointExactLocation => 'সঠিক অবস্থান পিন করুন';

  @override
  String get confirmExactPin => 'সঠিক পিন নিশ্চিত করুন';

  @override
  String get gpsSignalUnavailable => 'GPS সিগন্যাল উপলব্ধ নয়';

  @override
  String get gpsHardwareDisabledMsg =>
      'ডিভাইসের GPS বন্ধ বা ব্লক করা আছে। অনুগ্রহ করে সেটিংসে লোকেশন চালু করুন, অথবা উপরের সার্চ বারে আপনার পিনকোড / শহর লিখুন।';

  @override
  String get searchAreaExample => 'যেমন: 110001 বা কলকাতা';

  @override
  String get searchArea => 'এলাকা খুঁজুন';

  @override
  String get closeLocationMap => 'অবস্থান মানচিত্র বন্ধ করুন';

  @override
  String get satelliteOn => 'স্যাটেলাইট চালু';

  @override
  String get satellite => 'স্যাটেলাইট';

  @override
  String get moveMapToPlacePin => 'পিন রাখতে মানচিত্র সরান';

  @override
  String get exactShopAreaPin => 'সঠিক দোকান / এলাকা পিন';

  @override
  String get searchLocationHint =>
      '৬-অঙ্কের পিনকোড, শহর বা ল্যান্ডমার্ক লিখুন...';

  @override
  String get liveGpsChip => '📍 লাইভ GPS';

  @override
  String get enterPincodeChip => '📮 পিনকোড লিখুন';

  @override
  String get cityDelhiNcr => 'দিল্লি NCR';

  @override
  String get cityMumbai => 'মুম্বাই';

  @override
  String get cityBengaluru => 'বেঙ্গালুরু';

  @override
  String get cityKolkata => 'কলকাতা';

  @override
  String get cityChennai => 'চেন্নাই';

  @override
  String get cityHyderabad => 'হায়দ্রাবাদ';

  @override
  String get cityPune => 'পুনে';

  @override
  String get cityJaipur => 'জয়পুর';

  @override
  String get mapDragGuidance =>
      'আপনার এলাকা বা দোকানের ঠিক উপরে লাল পিনটি রাখতে মানচিত্র টেনে আনুন। ভবন চিনতে স্যাটেলাইট ভিউ ব্যবহার করুন।';

  @override
  String get mapTileSlowWarning =>
      'নেটওয়ার্ক ধীর — স্যাটেলাইট মানচিত্র লোড হচ্ছে। আপনি এখনও পিন সরাতে পারেন!';

  @override
  String get zoomIn => 'জুম ইন';

  @override
  String get zoomOut => 'জুম আউট';

  @override
  String get recenterToLiveGps => 'লাইভ GPS-এ কেন্দ্র করুন';

  @override
  String get useAutoGps => 'অটো GPS ব্যবহার করুন';

  @override
  String get detectingExactAddress => 'সঠিক ঠিকানা খোঁজা হচ্ছে...';

  @override
  String get pinnedMapLocation => 'পিন করা মানচিত্রের অবস্থান';

  @override
  String get dragMapOrSearchHint => 'মানচিত্র টানুন বা উপরে আপনার এলাকা খুঁজুন';

  @override
  String get adjustImage => 'ছবি সামঞ্জস্য করুন';

  @override
  String get adjustImageSub =>
      'ফ্রেমের মধ্যে ছবিটি সাজান। যা দেখা যাচ্ছে তা-ই স্পষ্টভাবে ক্রপ হবে।';

  @override
  String get adjustLogoCircle => 'বৃত্তে লোগো সাজান';

  @override
  String get adjustLogoCircleSub =>
      'বৃত্তের ভিতরে লোগো রাখুন। আপনার দোকানের প্রোফাইলের জন্য গোল অংশটি সুন্দরভাবে কাটা হবে।';

  @override
  String get adjustShopBanner => 'দোকানের ব্যানার সাজান (16:9)';

  @override
  String get adjustShopBannerSub =>
      'সব স্ক্রিনে স্পষ্ট দেখাতে 16:9 ফ্রেমে আপনার ব্যানার বসান।';

  @override
  String get adjustReelCover => 'রিল কভার সাজান (9:16)';

  @override
  String get adjustReelCoverSub =>
      'রিল প্রিভিউয়ের জন্য 9:16 ফ্রেমে উল্লম্ব কভার বসান।';

  @override
  String get adjustSquare => 'বর্গাকারে সাজান (1:1)';

  @override
  String get adjustSquareSub =>
      'বর্গাকার বাক্সের ভিতরে ছবি রাখুন। আপনি যা দেখবেন ঠিক তা-ই কাটা এবং আপলোড হবে।';

  @override
  String get croppingProgress => 'ক্রপ হচ্ছে...';

  @override
  String get cropAndConfirm => 'ক্রপ ও নিশ্চিত করুন';

  @override
  String get selectDiscoveryLocation => 'অনুসন্ধানের অবস্থান নির্বাচন করুন';

  @override
  String get searchAroundThisPin => 'এই পিনের আশেপাশে খুঁজুন';

  @override
  String get pinAreaPincodeOnMap => 'মানচিত্রে এলাকা / পিনকোড পিন করুন';

  @override
  String get close => 'বন্ধ করুন';

  @override
  String get pleaseLoginToContinue => 'এগিয়ে যেতে অনুগ্রহ করে লগইন করুন';

  @override
  String get cameraNotAccessible => 'ক্যামেরা ডিভাইস অ্যাক্সেসযোগ্য নয়';

  @override
  String get cameraPermissionDeniedBrowser =>
      'ক্যামেরার অনুমতি প্রত্যাখ্যান করা হয়েছে। অনুগ্রহ করে ব্রাউজার সেটিংস থেকে ক্যামেরা অ্যাক্সেসের অনুমতি দিন।';

  @override
  String couldNotConnectCamera(String error) {
    return 'ক্যামেরার সাথে সংযোগ করা যায়নি: $error';
  }

  @override
  String get tryAgain => 'আবার চেষ্টা করুন';

  @override
  String get orDivider => 'অথবা';

  @override
  String get continueWithGoogle => 'Google দিয়ে এগিয়ে যান';

  @override
  String get accountVerifiedSuccess =>
      'অ্যাকাউন্ট সফলভাবে যাচাই হয়েছে! অনুগ্রহ করে লগইন করুন।';

  @override
  String get deploymentSystemVersion => 'ডিপ্লয়মেন্ট ও সিস্টেম সংস্করণ';

  @override
  String get checkForUpdates => 'আপডেট পরীক্ষা করুন';

  @override
  String get developerOptions => 'ডেভেলপার অপশন';

  @override
  String get updateAvailableTitle => 'আপডেট উপলব্ধ 🚀';

  @override
  String get updateAvailableBody =>
      'একটি নতুন সংস্করণ প্রস্তুত। সর্বশেষ বৈশিষ্ট্য এবং সমাধান পেতে এখনই আপডেট করুন।';

  @override
  String get later => 'পরে';

  @override
  String get updateNow => 'এখনই আপডেট করুন';

  @override
  String get runningLatestVersion => 'আপনি সর্বশেষ সংস্করণ ব্যবহার করছেন!';

  @override
  String get newDeploymentAvailable => 'নতুন ডিপ্লয়মেন্ট সংস্করণ উপলব্ধ';

  @override
  String get latestDeploymentActive => 'সর্বশেষ ডিপ্লয়মেন্ট সংস্করণ সক্রিয়';

  @override
  String runningCommitLabel(String commit) {
    return 'চলমান কমিট: $commit';
  }

  @override
  String get checkDeploymentUpdatesTooltip => 'ডিপ্লয়মেন্ট আপডেট পরীক্ষা করুন';

  @override
  String get olderCommitBuildNotice => 'আপনি একটি পুরানো কমিট বিল্ড চালাচ্ছেন।';

  @override
  String commitComparisonLines(String current, String latest) {
    return 'বর্তমান কমিট: $current\nসর্বশেষ ডিপ্লয়েড কমিট: $latest';
  }

  @override
  String get latestCommitActiveDesc =>
      'আপনার অ্যাপ/ওয়েবসাইট সর্বশেষ ডিপ্লয় করা সংস্করণে চলছে।';

  @override
  String versionBuildLabel(String version, String build) {
    return 'সংস্করণ $version ($build)';
  }

  @override
  String commitHashLabel(String commit) {
    return 'কমিট: $commit';
  }

  @override
  String latestServerCommitLabel(String commit) {
    return 'সর্বশেষ সার্ভার কমিট: $commit';
  }

  @override
  String buildDateLabel(String date) {
    return 'বিল্ড তারিখ: $date';
  }

  @override
  String environmentLabel(String env) {
    return 'পরিবেশ: $env';
  }

  @override
  String get detectingGpsLanguage =>
      'GPS অবস্থান শনাক্ত করে আঞ্চলিক ভাষা আপডেট করা হচ্ছে... 🌐';

  @override
  String exactDeliveryGpsCaptured(int accuracy) {
    return 'সঠিক ডেলিভারি GPS ক্যাপচার হয়েছে (±${accuracy}m) 📍';
  }

  @override
  String get gpsWeakTapPin =>
      'GPS দুর্বল/বন্ধ। আপনার সঠিক ডেলিভারি অবস্থান চিহ্নিত করতে ম্যাপ পিন আইকনে ট্যাপ করুন।';

  @override
  String get backToExplore => 'এক্সপ্লোরে ফিরে যান';

  @override
  String get shopSubtotal => 'দোকানের উপ-মোট:';

  @override
  String get homeDeliveryChip => 'হোম ডেলিভারি 🚗💨';

  @override
  String get selfPickupChip => 'সেলফ-পিকআপ 🏪';

  @override
  String get itemsSubtotalLabel => 'আইটেম উপ-মোট:';

  @override
  String get deliveryChargeLabel => 'ডেলিভারি চার্জ';

  @override
  String get addedByShopkeeper => 'দোকানদার দ্বারা যোগ করা হয়েছে';

  @override
  String get deliveryChargeConfirmNotice =>
      'ডেলিভারি চার্জ দোকানদার দ্বারা যোগ করা হবে। পেমেন্টের আগে অনুগ্রহ করে নিশ্চিত করুন।';

  @override
  String get itemsTotal => 'মোট আইটেম';

  @override
  String get pinDeliveryLocationOnMap => 'ম্যাপে ডেলিভারির অবস্থান পিন করুন';

  @override
  String get useCurrentGpsLocation => 'বর্তমান GPS অবস্থান ব্যবহার করুন';

  @override
  String get selfPickupSelectedNotice =>
      'সেলফ-পিকআপ নির্বাচিত: আপনার অর্ডার সংগ্রহ করতে সরাসরি দোকানে যান। কোনো ডেলিভারি ফি নেই! 🏪';

  @override
  String get confirmAndPlaceOrderBtn => 'নিশ্চিত করুন ও অর্ডার দিন 🚗💨';

  @override
  String get placePickupOrderBtn => 'পিকআপ অর্ডার দিন 🏪';

  @override
  String gpsPrefixCoords(String lat, String lng) {
    return 'GPS: $lat, $lng';
  }

  @override
  String get removeAttachment => 'সংযুক্তি সরান';

  @override
  String unblockedUser(String name) {
    return '$name-কে আনব্লক করা হয়েছে';
  }

  @override
  String blockedUser(String name) {
    return '$name-কে ব্লক করা হয়েছে';
  }

  @override
  String blockUserQuestion(String name) {
    return '$name-কে ব্লক করবেন?';
  }

  @override
  String get blockedContactsNotice =>
      'ব্লক করা পরিচিতিরা আর আপনাকে কল বা বার্তা পাঠাতে পারবে না।';

  @override
  String get clearChatConfirm =>
      'আপনি কি নিশ্চিত যে এই কথোপকথনের সব বার্তা মুছে ফেলতে চান?';

  @override
  String unblockUser(String name) {
    return '$name-কে আনব্লক করুন';
  }

  @override
  String copiedPhoneClipboard(String phone) {
    return '$phone ক্লিপবোর্ডে কপি হয়েছে';
  }

  @override
  String get copyPhone => 'ফোন নম্বর অনুলিপি করুন';

  @override
  String muteNotificationsOn(String label) {
    return 'বিজ্ঞপ্তি নিঃশব্দ করুন (চালু)';
  }

  @override
  String muteNotificationsEnabled(String label) {
    return 'বিজ্ঞপ্তি নিঃশব্দ করা সক্ষম হয়েছে';
  }

  @override
  String muteNotificationsDisabled(String label) {
    return 'বিজ্ঞপ্তি নিঃশব্দ করা নিষ্ক্রিয় হয়েছে';
  }

  @override
  String get deleteChatConfirm =>
      'আপনি কি নিশ্চিত যে এই কথোপকথনটি মুছে ফেলতে চান? আপনার চ্যাট তালিকা থেকে বার্তা মুছে যাবে।';

  @override
  String get analyticsBetaNotice =>
      'অ্যানালিটিক্স বর্তমানে বিটা সংস্করণে রয়েছে 🚀';

  @override
  String get createReceipt => 'রসিদ তৈরি করুন';

  @override
  String get feedSubtitleTagline => 'স্থানীয় কেনাকাটা ও রিলস অনুসন্ধান';

  @override
  String get updateGpsLocationTooltip => 'GPS অবস্থান আপডেট করুন';

  @override
  String get yourLocation => 'আপনার অবস্থান';

  @override
  String nearbyWithArea(String area) {
    return 'কাছাকাছি ($area)';
  }

  @override
  String noShopsNearbyRadius(int radius) {
    return 'আপনার অবস্থানের ${radius}km-এর মধ্যে কোনো দোকান পাওয়া যায়নি';
  }

  @override
  String get expandSearchRadiusHint =>
      'অনুসন্ধান বাড়াতে উপরের দূরত্ব ফিল্টার বাড়ানোর চেষ্টা করুন।';

  @override
  String get checkBackLaterHint => 'পরে দেখুন বা অন্য কোনো এলাকা অন্বেষণ করুন।';

  @override
  String get noItemsFound => 'কোনো আইটেম পাওয়া যায়নি';

  @override
  String get tryAdjustingSearchOrCategory =>
      'আপনার অনুসন্ধান বা বিভাগ পরিবর্তন করে দেখুন';

  @override
  String get verifyYourBusiness => 'আপনার ব্যবসা যাচাই করুন';

  @override
  String get loadingApplicationStatus => 'আবেদনের স্থিতি লোড হচ্ছে...';

  @override
  String get getVerifiedBadgeDesc =>
      'Dhondoo To-তে যাচাইকৃত ব্যাজ, ভিডিও প্রমাণ এবং বিশ্বাস অর্জন করুন';

  @override
  String get applicationSubmitted => 'আবেদন জমা হয়েছে';

  @override
  String get applicationSubmittedDesc =>
      'এগিয়ে যেতে ব্যবসায়িক নিবন্ধন বা পরিচয় নথি আপলোড করুন';

  @override
  String get documentsUnderReview => 'নথি পর্যালোচনাধীন';

  @override
  String get documentsUnderReviewDesc =>
      'আমাদের টিম আপনার নথি পর্যালোচনা করছে (১–২ ঘণ্টা)';

  @override
  String get recordPremisesVideo => 'প্রাঙ্গণের ভিডিও রেকর্ড করুন';

  @override
  String get recordPremisesVideoDesc =>
      'নথি অনুমোদিত! চূড়ান্ত অনুমোদনের জন্য ৩০ সেকেন্ডের দোকান/কর্মস্থলের ভিডিও রেকর্ড করুন';

  @override
  String get videoUnderFinalReview => 'ভিডিও চূড়ান্ত পর্যালোচনাধীন';

  @override
  String get videoUnderFinalReviewDesc =>
      'আমাদের টিম আপনার প্রাঙ্গণের ভিডিও যাচাই করছে';

  @override
  String get verifiedBusinessStatus => 'ভেরিফাইড ব্যবসায়িক স্ট্যাটাস';

  @override
  String get verifiedBusinessStatusDesc =>
      'অফিশিয়াল Dhondoo To যাচাইকরণ ব্যাজ এবং ভিডিও প্রমাণ সক্রিয়!';

  @override
  String get reuploadRequired => 'পুনরায় আপলোড প্রয়োজন';

  @override
  String get reuploadRequiredDesc =>
      'পদক্ষেপ প্রয়োজন: অনুগ্রহ করে অনুরোধকৃত নথি বা ভিডিও পুনরায় আপলোড করুন';

  @override
  String get verificationRejected => 'যাচাইকরণ প্রত্যাখ্যাত';

  @override
  String get verificationRejectedDesc =>
      'মন্তব্য পর্যালোচনা করুন এবং ব্যবসায়িক যাচাইকরণের জন্য পুনরায় আবেদন করুন';

  @override
  String get subscriptionExpired => 'সাবস্ক্রিপশনের মেয়াদ শেষ';

  @override
  String get subscriptionExpiredDesc =>
      'আপনার যাচাইকরণ ব্যাজ পুনরায় সক্রিয় করতে প্ল্যান নবায়ন করুন';

  @override
  String get resumePrefix => 'পুনরায় শুরু: ';

  @override
  String get verificationLabel => 'যাচাইকরণ';

  @override
  String get reuploadBadge => 'পুনরায় আপলোড';

  @override
  String get uploadDocsBadge => 'নথি আপলোড';

  @override
  String get recordVideoBadge => 'ভিডিও রেকর্ড';

  @override
  String get inReviewBadge => 'পর্যালোচনাধীন';

  @override
  String get viewStatusBadge => 'স্থিতি দেখুন';

  @override
  String get verifyNowBadge => 'এখনই যাচাই করুন';

  @override
  String businessStatusUpdated(String status) {
    return 'ব্যবসার স্থিতি $status-এ আপডেট হয়েছে';
  }

  @override
  String failedToUpdateStatus(String error) {
    return 'স্থিতি আপডেট করতে ব্যর্থ: $error';
  }

  @override
  String errorWithColon(String error) {
    return 'ত্রুটি: $error';
  }

  @override
  String get editBusinessInfo => 'ব্যবসার তথ্য সম্পাদনা করুন';

  @override
  String get switchOrAddBusiness => 'ব্যবসা পরিবর্তন বা যোগ করুন';

  @override
  String get noBusinessRegistered => 'কোনো ব্যবসা নিবন্ধিত নেই';

  @override
  String get createShopPrompt =>
      'Dhondoo To-তে বিক্রি শুরু করতে একটি দোকান বা পরিষেবা প্রোফাইল তৈরি করুন';

  @override
  String get createBusinessNow => 'এখনই ব্যবসা তৈরি করুন';

  @override
  String get shopOperatingStatus => 'দোকান পরিচালনার স্থিতি';

  @override
  String get autoBasedOnTimings => 'অটো (সময়ের ভিত্তিতে)';

  @override
  String get openManuallyOpened => 'খোলা (ম্যানুয়ালি খোলা হয়েছে)';

  @override
  String get closedManuallyClosed => 'বন্ধ (ম্যানুয়ালি বন্ধ করা হয়েছে)';

  @override
  String get manualOverrideLabel => 'ম্যানুয়াল ওভাররাইড';

  @override
  String get openLabel => 'খোলা';

  @override
  String get closedLabel => 'বন্ধ';

  @override
  String get autoScheduleLabel => 'অটো সময়সূচী';

  @override
  String acceptingOrdersStatus(String status) {
    return 'অর্ডার গ্রহণ করা হচ্ছে ($status)';
  }

  @override
  String autoTimingsValue(String open, String close) {
    return 'অটো ($open - $close)';
  }

  @override
  String get noPaymentQrNoteAdded => 'কোনো পেমেন্ট QR বা নোট যোগ করা হয়নি';

  @override
  String get socialMediaLinks => 'সোশ্যাল মিডিয়া লিঙ্ক';

  @override
  String socialLinksCount(int count) {
    return '$countটি লিঙ্ক যোগ করা হয়েছে';
  }

  @override
  String get noSocialLinksAdded => 'কোনো সোশ্যাল লিঙ্ক যোগ করা হয়নি';

  @override
  String get createBillingReceipt => 'বিলিং ও রসিদ তৈরি করুন';

  @override
  String get createReceiptSubtitle =>
      'অফিশিয়াল বিল তৈরি করুন, মোট হিসাব করুন ও অর্ডার ট্র্যাক করুন';

  @override
  String get viewDashboardAndOrders => 'ড্যাশবোর্ড ও অর্ডার দেখুন';

  @override
  String get manageProductsAndServices =>
      'পণ্য, পরিষেবা ও অর্ডার পরিচালনা করুন';

  @override
  String get businessInfoSaved => 'ব্যবসার তথ্য';

  @override
  String get businessNameLabel => 'ব্যবসার নাম';

  @override
  String get typeLabel => 'ধরন';

  @override
  String get slugLabel => 'স্লাগ';

  @override
  String get statusLabel => 'স্ট্যাটাস:';

  @override
  String get changeProfileLogo => 'প্রোফাইল লোগো পরিবর্তন করুন';

  @override
  String get changeShopBanner => 'দোকানের ব্যানার পরিবর্তন করুন (16:9)';

  @override
  String get deleteBusiness => 'ব্যবসা মুছে ফেলুন';

  @override
  String get areYouSure => 'আপনি কি নিশ্চিত?';

  @override
  String deleteBusinessWarning(String name) {
    return 'এটি স্থায়ীভাবে \"$name\" এবং এর সাথে যুক্ত সমস্ত পণ্য, পরিষেবা এবং রিল মুছে ফেলবে। এটি পূর্বাবস্থায় ফেরানো যাবে না।';
  }

  @override
  String get businessDeletedSuccess => 'ব্যবসা সফলভাবে মুছে ফেলা হয়েছে';

  @override
  String failedToDelete(String error) {
    return 'মুছতে ব্যর্থ: $error';
  }

  @override
  String get primaryUpiRequiredForLink =>
      'লিঙ্ক থেকে QR কোড তৈরি করতে প্রথমে আপনার প্রাথমিক UPI ID দিন।';

  @override
  String get qrGeneratedFromUpi =>
      'আপনার UPI ID থেকে QR কোড তৈরি হয়েছে! আপলোড করতে সংরক্ষণে ট্যাপ করুন।';

  @override
  String failedToGenerateQr(String error) {
    return 'QR তৈরি করতে ব্যর্থ: $error';
  }

  @override
  String get qr1Uploaded => 'QR 1 সফলভাবে আপলোড হয়েছে!';

  @override
  String get qr2Uploaded => 'QR 2 সফলভাবে আপলোড হয়েছে!';

  @override
  String failedToUploadQr(String error) {
    return 'QR আপলোড করতে ব্যর্থ: $error';
  }

  @override
  String get paymentDetailsSaved => 'পেমেন্ট বিবরণ সফলভাবে সংরক্ষিত হয়েছে! 💰';

  @override
  String failedToSavePayment(String error) {
    return 'পেমেন্ট বিবরণ সংরক্ষণে ব্যর্থ: $error';
  }

  @override
  String get primaryQrLabel => 'প্রাথমিক QR কোড';

  @override
  String get primaryQrTitle => 'প্রাথমিক পেমেন্ট QR সাজান';

  @override
  String get secondaryQrTitle => 'দ্বিতীয় পেমেন্ট QR সাজান';

  @override
  String get upiIdInvalidAt =>
      'অনুগ্রহ করে \"@\" সহ বৈধ UPI ID দিন (যেমন name@okaxis)';

  @override
  String get paymentSetupHeaderDesc =>
      'অর্ডারের পেমেন্ট করার সময় গ্রাহকরা আপনার আপলোড করা QR কোড ও UPI ID দেখতে পাবেন।';

  @override
  String get primaryUpiRequiredHint => 'যেমন myshop@okicici বা 9876543210@ybl';

  @override
  String get secondaryUpiOptionalLabel => 'দ্বিতীয় UPI ID (ঐচ্ছিক)';

  @override
  String get secondaryUpiHint => 'যেমন backup@paytm';

  @override
  String get qrCodesSectionTitle => 'পেমেন্ট QR কোড (সর্বোচ্চ ২টি)';

  @override
  String get qr1Label => 'QR কোড 1 (প্রাথমিক)';

  @override
  String get qr2Label => 'QR কোড 2 (ব্যাকআপ / বিকল্প)';

  @override
  String get generateFromUpiBtn => 'UPI থেকে তৈরি করুন';

  @override
  String get uploadQrBtn => 'QR আপলোড করুন';

  @override
  String get paymentInstructionsHint =>
      'যেমন পেমেন্টের পর চ্যাটে স্ক্রিনশট দিন, অথবা ক্যাশ অন ডেলিভারির জন্য কল করুন।';

  @override
  String get socialLinksUpdated => 'সোশ্যাল লিঙ্ক আপডেট হয়েছে!';

  @override
  String failedToSaveSocialLinks(String error) {
    return 'সোশ্যাল মিডিয়া লিঙ্কগুলি সংরক্ষণ করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get manageSocialLinks => 'সোশ্যাল লিঙ্ক পরিচালনা করুন';

  @override
  String get socialLinksHeaderDesc =>
      'আপনার দোকানের পেজের নিচে সরাসরি লিঙ্ক দেখাতে আপনার সোশ্যাল প্রোফাইল সংযুক্ত করুন।';

  @override
  String get instagramProfileUrl => 'Instagram প্রোফাইল URL';

  @override
  String get facebookPageUrl => 'Facebook পেজ URL';

  @override
  String get youtubeChannelUrl => 'YouTube চ্যানেল URL';

  @override
  String get whatsappNumberOrLink => 'WhatsApp নম্বর / লিঙ্ক';

  @override
  String get whatsappHint => '১০-অঙ্কের নম্বর বা https://wa.me/...';

  @override
  String get snapchatProfileUrl => 'Snapchat প্রোফাইল URL';

  @override
  String get linkedinProfileUrl => 'LinkedIn প্রোফাইল URL';

  @override
  String get emailAddress => 'ইমেল ঠিকানা';

  @override
  String get emailHint => 'contact@yourshop.com';

  @override
  String get saveSocialLinksBtn => 'সোশ্যাল লিঙ্ক সংরক্ষণ করুন';

  @override
  String get savingDots => 'সংরক্ষণ হচ্ছে...';

  @override
  String get qrCodeDownloaded => 'QR কোড ডাউনলোড হয়েছে!';

  @override
  String failedToSaveQr(String error) {
    return 'QR সংরক্ষণে ব্যর্থ: $error';
  }

  @override
  String shareShopQrText(String name, String url) {
    return 'Dhondoo To-তে $name দেখতে স্ক্যান করুন!\n$url';
  }

  @override
  String copiedProfileUrl(String url) {
    return '$url কপি হয়েছে';
  }

  @override
  String get verifiedMerchant => 'যাচাইকৃত বিক্রেতা';

  @override
  String get scanQrToOpenShop => 'দোকান সরাসরি খুলতে QR স্ক্যান করুন';

  @override
  String get shareLink => 'লিঙ্ক শেয়ার করুন';

  @override
  String get saveQr => 'QR সংরক্ষণ করুন';

  @override
  String get openShopUrl => 'দোকানের URL খুলুন';

  @override
  String get selectYourRole => 'আপনার ভূমিকা নির্বাচন করুন';

  @override
  String get roleCustomerTitle => 'গ্রাহক';

  @override
  String get roleCustomerSubtitle => 'কাছের দোকান অন্বেষণ করুন এবং জিনিস কিনুন';

  @override
  String get roleShopkeeperTitle => 'দোকানদার / ব্যবসা';

  @override
  String get roleShopkeeperSubtitle =>
      'আপনার ডিজিটাল দোকান তৈরি ও পরিচালনা করুন';

  @override
  String get businessTypeRetail => 'খুচরা দোকান (Retail)';

  @override
  String get businessTypeGrocery => 'মুদি / কিরানা';

  @override
  String get businessTypeRestaurant => 'রেস্তোরাঁ / ক্যাফে';

  @override
  String get businessTypePharmacy => 'ফার্মেসি / মেডিকেল';

  @override
  String get businessTypeService => 'পরিষেবা প্রদানকারী';

  @override
  String get businessTypeB2b => 'B2B সরবরাহকারী / পাইকারি';

  @override
  String get businessTypeOther => 'অন্যান্য';

  @override
  String failedToPickBanner(String error) {
    return 'ব্যানার বাছাই করতে ব্যর্থ: $error';
  }

  @override
  String gpsAcquiredHighAccuracy(int accuracy) {
    return 'লাইভ GPS পাওয়া গেছে (সঠিকতা: ±${accuracy}m)';
  }

  @override
  String get gpsWeakIndoorNotice =>
      'GPS দুর্বল/ইনডোর। স্যাটেলাইট মানচিত্রে সঠিক অবস্থান বাছতে \"মানচিত্রে দোকান পিন করুন\"-এ ট্যাপ করুন।';

  @override
  String failedToGetGps(String error) {
    return 'GPS অবস্থান পেতে ব্যর্থ: $error';
  }

  @override
  String failedToUploadBanner(String error) {
    return 'ব্যানার আপলোড করতে ব্যর্থ: $error';
  }

  @override
  String get uploadShopBannerRequired =>
      'অনুগ্রহ করে একটি দোকানের ব্যানার আপলোড করুন (16:9 ল্যান্ডস্কেপ)';

  @override
  String get selectLocationRequired =>
      'অনুগ্রহ করে মানচিত্রে আপনার দোকানের অবস্থান নির্বাচন করুন অথবা লাইভ GPS ব্যবহার করুন';

  @override
  String get shopUpdateRequestSubmitted =>
      'অ্যাডমিন পর্যালোচনার জন্য দোকান আপডেটের অনুরোধ পাঠানো হয়েছে!';

  @override
  String failedToSaveShop(String error) {
    return 'দোকান সংরক্ষণে ব্যর্থ: $error';
  }

  @override
  String get locationAddressMismatch => 'অবস্থান ও ঠিকানার অমিল';

  @override
  String get locationMismatchDesc =>
      'আপনার লেখা ঠিকানার বিবরণ নির্বাচিত মানচিত্র পিন/GPS স্থানাঙ্কের সাথে মিলছে না।';

  @override
  String get editAddress => 'ঠিকানা সম্পাদনা';

  @override
  String get movePinToAddress => 'ঠিকানায় পিন সরান';

  @override
  String get autoFillFromGps => 'GPS থেকে স্বয়ংক্রিয় পূরণ';

  @override
  String get noticeTitle => 'বিজ্ঞপ্তি';

  @override
  String get reviewBtn => 'পর্যালোচনা';

  @override
  String get proceedBtn => 'এগিয়ে যান';

  @override
  String mismatchState(String expected, String entered) {
    return 'রাজ্যের অমিল: মানচিত্রের পিন $expected-এ আছে, $entered-এ নয়।';
  }

  @override
  String mismatchPincode(String expected, String entered) {
    return 'পিনকোডের অমিল: পিনের অবস্থানের PIN $expected, $entered নয়।';
  }

  @override
  String mismatchManualPinDrift(String expected, String entered) {
    return 'পিনের অবস্থান ($expected) আপনার লেখা ঠিকানার ($entered) সাথে মিলছে না। \"ঠিকানায় পিন সরান\" ট্যাপ করুন বা মানচিত্রে পিন সাজান।';
  }

  @override
  String mismatchDistanceCritical(String distance) {
    return 'ঠিকানাটি আপনার বর্তমান GPS অবস্থান থেকে $distance km দূরে।';
  }

  @override
  String mismatchDistanceMinor(String distance) {
    return 'লেখা ঠিকানা GPS পিন থেকে ~$distance km দূরে। ম্যানুয়াল পিন দিয়ে এগিয়ে যাওয়া হচ্ছে।';
  }

  @override
  String mismatchDistrict(String expected, String entered) {
    return 'জেলার অমিল: পিন $expected জেলায় আছে, $entered-এ নয়।';
  }

  @override
  String get uploadStorefrontBanner => 'দোকানের ব্যানার আপলোড করুন *';

  @override
  String get required16by9 => 'প্রয়োজনীয় (16:9 ল্যান্ডস্কেপ)';

  @override
  String get shopBanner16by9 => 'দোকানের ব্যানার (16:9) *';

  @override
  String get shopNameMin3 => 'দোকানের নাম কমপক্ষে ৩ অক্ষরের হতে হবে';

  @override
  String get valid10DigitMobile => 'সঠিক ১০-অঙ্কের মোবাইল নম্বর দিন';

  @override
  String get businessTypeRequired => 'ব্যবসার ধরন *';

  @override
  String get shopLocationAndAddress => 'দোকানের অবস্থান ও ঠিকানা';

  @override
  String get autoDetectingAddress => 'স্বয়ংক্রিয়ভাবে ঠিকানা খোঁজা হচ্ছে...';

  @override
  String get pincode6DigitsRequired => '৬-অঙ্কের পিনকোড প্রয়োজন';

  @override
  String get hideProductsWhenClosed => 'বন্ধ থাকলে পণ্য লুকান';

  @override
  String get hideProductsWhenClosedSub =>
      'স্টোর CLOSED থাকলে ক্যাটালগ প্রকাশ্য আবিষ্কার থেকে লুকান।';

  @override
  String get exactMapPin => 'সঠিক মানচিত্র পিন';

  @override
  String get gpsReady => 'GPS প্রস্তুত';

  @override
  String get refreshLiveGps => 'লাইভ GPS রিফ্রেশ করুন';

  @override
  String get indoorGpsWarning =>
      'ভিতরে GPS কিছুটা সরে যেতে পারে। নিচের স্যাটেলাইট মানচিত্রে আপনার দোকানের সঠিক চিহ্ন যাচাই করুন।';

  @override
  String get pinpointShopOnMap => 'মানচিত্রে দোকান পিন করুন (স্যাটেলাইট)';

  @override
  String get adjustExactPinOnMap => 'মানচিত্রে সঠিক পিন ঠিক করুন (স্যাটেলাইট)';

  @override
  String get verifyingLocation => 'অবস্থান যাচাই হচ্ছে...';

  @override
  String get savingShop => 'দোকান সংরক্ষিত হচ্ছে...';

  @override
  String get editModeReviewNotice =>
      'বিবরণ আপডেট করলে অ্যাডমিনদের কাছে পর্যালোচনার অনুরোধ পাঠানো হয়।';

  @override
  String get uploadAtLeastOneProductImage =>
      'অনুগ্রহ করে অন্তত একটি পণ্যের ছবি আপলোড করুন';

  @override
  String get businessIdMissingCreateFirst =>
      'ব্যবসা ID অনুপস্থিত। অনুগ্রহ করে আগে একটি ব্যবসা তৈরি করুন।';

  @override
  String get productUpdatedSuccess => 'পণ্য সফলভাবে আপডেট হয়েছে';

  @override
  String get productAddedSuccess => 'পণ্য সফলভাবে যোগ হয়েছে';

  @override
  String get photos1To4Required => 'ছবি (১–৪) *';

  @override
  String get addPhoto => 'ছবি যোগ করুন';

  @override
  String get productNameRequired => 'পণ্যের নাম *';

  @override
  String get productNameMin2 => 'পণ্যের নাম কমপক্ষে ২ অক্ষরের হতে হবে';

  @override
  String get priceRupeesRequired => 'মূল্য (₹) *';

  @override
  String get validPriceRequired => 'বৈধ মূল্য প্রয়োজন';

  @override
  String get validQuantityRequired => 'বৈধ পরিমাণ প্রয়োজন';

  @override
  String get categoryRequiredStar => 'বিভাগ *';

  @override
  String get categoryRequired => 'বিভাগ প্রয়োজন';

  @override
  String get visibilityRequired => 'দৃশ্যমানতা *';

  @override
  String get qualityRequired => 'গুণমান *';

  @override
  String get orderTypeRequired => 'অর্ডারের ধরন *';

  @override
  String get badgeRequired => 'ব্যাজ *';

  @override
  String get descriptionRequiredStar => 'বিবরণ *';

  @override
  String get descriptionRequired => 'বিবরণ প্রয়োজন';

  @override
  String get updateProductBtn => 'পণ্য আপডেট করুন';

  @override
  String get uploadServiceThumbnailRequired =>
      'অনুগ্রহ করে একটি পরিষেবা থাম্বনেইল ছবি আপলোড করুন';

  @override
  String get serviceUpdatedSuccess => 'পরিষেবা সফলভাবে আপডেট হয়েছে';

  @override
  String get serviceAddedSuccess => 'পরিষেবা সফলভাবে যোগ হয়েছে';

  @override
  String get serviceThumbnailPhotoRequired => 'পরিষেবা থাম্বনেইল (ছবি) *';

  @override
  String get uploadServicePhoto => 'পরিষেবার ছবি আপলোড করুন';

  @override
  String get servicePromoVideoOptional => 'পরিষেবা প্রোমো ভিডিও (ঐচ্ছিক)';

  @override
  String get videoUploaded => 'ভিডিও আপলোড হয়েছে';

  @override
  String get addShortVideo => 'ছোট ভিডিও যোগ করুন';

  @override
  String get serviceNameRequired => 'পরিষেবার নাম *';

  @override
  String get serviceNameMin2 => 'পরিষেবার নাম কমপক্ষে ২ অক্ষরের হতে হবে';

  @override
  String get startingPriceRupeesRequired => 'শুরুর মূল্য (₹) *';

  @override
  String get durationExampleRequired => 'সময়কাল * (যেমন ১ ঘণ্টা)';

  @override
  String get durationRequired => 'সময়কাল প্রয়োজন';

  @override
  String get suggestionRequired => 'পরামর্শ *';

  @override
  String get serviceDescriptionRequired => 'পরিষেবার বিবরণ *';

  @override
  String get updateServiceBtn => 'পরিষেবা আপডেট করুন';

  @override
  String get uploadReelVideoRequired =>
      'অনুগ্রহ করে রিলের জন্য একটি ভিডিও আপলোড করুন';

  @override
  String get uploadReelCoverRequired =>
      'অনুগ্রহ করে রিলের জন্য একটি কভার থাম্বনেইল (9:16) আপলোড করুন';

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
  String get verifiedOnPlatform => 'Dhondoo To প্ল্যাটফর্মে যাচাইকৃত';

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
    return 'জমা দিতে ব্যর্থ: $error';
  }

  @override
  String get selectFileAndUpload => 'ফাইল বাছুন ও আপলোড করুন';

  @override
  String get uploadDocumentBtn => 'নথি আপলোড করুন';

  @override
  String get reelUpdatedSuccess => 'রিল সফলভাবে আপডেট হয়েছে';

  @override
  String get reelPublishedSuccess => 'রিল সফলভাবে প্রকাশিত হয়েছে';

  @override
  String failedToSaveReel(String error) {
    return 'রিল সংরক্ষণে ব্যর্থ: $error';
  }

  @override
  String get reelVideoRequired => 'রিল ভিডিও *';

  @override
  String get videoReady => 'ভিডিও প্রস্তুত';

  @override
  String get uploadVideoRequired => 'ভিডিও আপলোড করুন *';

  @override
  String get cover9by16Required => 'কভার (9:16) *';

  @override
  String get uploadCoverRequired => 'কভার আপলোড করুন *';

  @override
  String get reelTitleRequired => 'রিলের শিরোনাম *';

  @override
  String get reelTitleMin2 => 'রিলের শিরোনাম কমপক্ষে ২ অক্ষরের হতে হবে';

  @override
  String get descriptionCaptionRequired => 'বিবরণ / ক্যাপশন *';

  @override
  String get updateReelBtn => 'রিল আপডেট করুন';

  @override
  String get publishReelBtn => 'রিল প্রকাশ করুন';

  @override
  String get enumRefurbished => 'রিফার্বিশড';

  @override
  String get enumUsed => 'ব্যবহৃত';

  @override
  String get enumEconomy => 'ইকোনমি';

  @override
  String get enumCustom => 'কাস্টম';

  @override
  String get enumBulk => 'পাইকারি';

  @override
  String get enumRegular => 'নিয়মিত';

  @override
  String get enumFeatured => 'ফিচার্ড';

  @override
  String get enumBestseller => 'বেস্টসেলার';

  @override
  String get enumNewArrival => 'নতুন আগমন';

  @override
  String get enumDiscount => 'ছাড়';

  @override
  String get enumBooking => 'বুকিং';

  @override
  String get enumOnSite => 'অন-সাইট';

  @override
  String get enumRemote => 'রিমোট';

  @override
  String get enumDefault => 'ডিফল্ট';

  @override
  String get enumPopular => 'জনপ্রিয়';

  @override
  String get enumBestValue => 'সেরা মূল্য';

  @override
  String get enumTopRated => 'সর্বোচ্চ রেটেড';

  @override
  String get scanQrShort => 'QR স্ক্যান';

  @override
  String get yourBusiness => 'আপনার ব্যবসা';

  @override
  String get businessAlreadyVerified => 'এই ব্যবসাটি ইতিমধ্যেই যাচাইকৃত!';

  @override
  String get switchBusinessAccount => 'ব্যবসায়িক অ্যাকাউন্ট পরিবর্তন করুন';

  @override
  String get addBusiness => 'ব্যবসা যোগ করুন';

  @override
  String switchedActiveBusiness(String name) {
    return 'সক্রিয় ব্যবসা $name-এ পরিবর্তিত হয়েছে';
  }

  @override
  String errorLoadingBusinesses(String error) {
    return 'ব্যবসা লোড করতে ত্রুটি: $error';
  }

  @override
  String get addAnotherBusiness => 'আরেকটি ব্যবসা যোগ করুন';

  @override
  String get businessDocuments => 'ব্যবসার নথি';

  @override
  String get businessDocsSubtitle => 'ব্যবসায়িক নিবন্ধন ও ঠিকানা প্রমাণ';

  @override
  String get manageYourAccount => 'আপনার অ্যাকাউন্ট পরিচালনা করুন';

  @override
  String get updateInfo => 'তথ্য আপডেট করুন';

  @override
  String get deleteAcc => 'অ্যাকাউন্ট মুছুন';

  @override
  String get verifyYourBusinessBeta => 'আপনার ব্যবসা যাচাই করুন (বিটা)';

  @override
  String get viewSubscriptionBeta => 'সাবস্ক্রিপশন দেখুন (বিটা)';

  @override
  String get viewYourDocument => 'আপনার নথি দেখুন';

  @override
  String get radiusLabel => 'ব্যাসার্ধ:';

  @override
  String get radiusMax => '100km (সর্বোচ্চ)';

  @override
  String get previewLabel => 'প্রিভিউ';

  @override
  String get closeShop => 'দোকান বন্ধ করুন';

  @override
  String get openShop => 'দোকান খুলুন';

  @override
  String couldNotOpenLink(String error, Object url) {
    return 'লিঙ্ক খোলা যায়নি: $error';
  }

  @override
  String connectWithName(String name) {
    return '$name-এর সাথে যুক্ত হন';
  }

  @override
  String get connectWithUs => 'আমাদের সাথে যুক্ত হন';

  @override
  String get officialVerifiedMerchant => 'অফিশিয়াল যাচাইকৃত বিক্রেতা ✓';

  @override
  String get unavailableLabel => 'অনুপলব্ধ';

  @override
  String get businessVerificationPending => 'ব্যবসা যাচাইকরণ বাকি';

  @override
  String get officialPremisesVerificationVideo =>
      'অফিশিয়াল প্রাঙ্গণ যাচাইকরণ ভিডিও';

  @override
  String get failedToPlayVerificationVideo => 'যাচাইকরণ ভিডিও চালাতে ব্যর্থ';

  @override
  String get verifiedPremisesIdentity => 'যাচাইকৃত দোকান ও বিক্রেতার পরিচয়';

  @override
  String get createNewReceiptOrder => 'নতুন রসিদ ও অর্ডার তৈরি করুন';

  @override
  String itemsCount(int count) {
    return '$countটি আইটেম';
  }

  @override
  String get deliverToCustomer => 'গ্রাহককে ডেলিভারি:';

  @override
  String get deliveryAddressColon => 'ডেলিভারির ঠিকানা:';

  @override
  String get mapsShort => 'ম্যাপ';

  @override
  String get acceptOrderAction => 'অর্ডার গ্রহণ করুন 🟢';

  @override
  String get rejectOrderAction => 'অর্ডার প্রত্যাখ্যান করুন 🔴';

  @override
  String get confirmPaymentAction => 'পেমেন্ট নিশ্চিত করুন 🟢';

  @override
  String get cancelOrderAction => 'অর্ডার বাতিল করুন 🔴';

  @override
  String get markReadyAction => 'প্রস্তুত চিহ্নিত করুন 🟢';

  @override
  String get handedOverAction => 'হস্তান্তর করা হয়েছে 🟢';

  @override
  String get dispatchCourierAction => 'পাঠান / কুরিয়ার করুন 🟢';

  @override
  String get trackOrderAction => 'অর্ডার ট্র্যাক করুন 🛵';

  @override
  String get cancelCourierAction => 'কুরিয়ার বাতিল করুন 🔴';

  @override
  String get bookingCourierProgress =>
      'কুরিয়ার বুকিং / স্থিতি আপডেট হচ্ছে... ⏳';

  @override
  String get bookingCourierLabel => 'কুরিয়ার বুক হচ্ছে... ⏳';

  @override
  String get markDeliveredAction => 'ডেলিভারি হয়েছে চিহ্নিত করুন 🟢';

  @override
  String get createEditReceiptAction => 'রসিদ তৈরি / সম্পাদনা করুন 📄';

  @override
  String get payShopViaUpiAction =>
      'UPI (GPay/PhonePe/Paytm) দিয়ে দোকানকে পেমেন্ট করুন ⚡';

  @override
  String get viewDownloadReceiptAction => 'রসিদ দেখুন / ডাউনলোড করুন 📄';

  @override
  String get liveTrackDeliveryAction => 'লাইভ ডেলিভারি ট্র্যাক করুন 🛵';

  @override
  String get confirmParcelReceivedAction =>
      'পার্সেল পাওয়া নিশ্চিত করুন / ডেলিভারি চিহ্নিত করুন ✅';

  @override
  String get cancelCourierTitle => 'কুরিয়ার বাতিল করবেন?';

  @override
  String get cancelCourierConfirmBody =>
      'আপনি কি নিশ্চিত যে এই কুরিয়ার বুকিং বাতিল করতে চান? এটি গ্রাহককে জানাবে এবং অর্ডারটি প্রস্তুত অবস্থায় ফিরিয়ে আনবে।';

  @override
  String get noKeepBooking => 'না, বুকিং রাখুন';

  @override
  String get courierBookingCancelled => 'কুরিয়ার বুকিং বাতিল হয়েছে ❌';

  @override
  String failedToCancelCourier(String error) {
    return 'কুরিয়ার বাতিল করতে ব্যর্থ: $error';
  }

  @override
  String get yesCancelCourier => 'হ্যাঁ, কুরিয়ার বাতিল করুন';

  @override
  String couldNotOpenTrackingUrl(String url) {
    return 'ট্র্যাকিং URL খোলা যায়নি: $url';
  }

  @override
  String get liveTrackingUnavailable =>
      'লাইভ ট্র্যাকিং লিঙ্ক এখনও উপলব্ধ নয়। বিক্রেতার সাথে যোগাযোগ করুন বা কুরিয়ার পিকআপের জন্য অপেক্ষা করুন।';

  @override
  String get statusPaymentConfirmed => 'পেমেন্ট নিশ্চিত হয়েছে';

  @override
  String get statusDispatched => 'পাঠানো হয়েছে';

  @override
  String get statusOutForDelivery => 'ডেলিভারির জন্য বেরিয়েছে';

  @override
  String get statusOrderCancelled => 'অর্ডার বাতিল হয়েছে';

  @override
  String get statusOrderRejectedByShop => 'দোকান দ্বারা অর্ডার প্রত্যাখ্যাত';

  @override
  String get stepPlaced => 'অর্ডার হয়েছে';

  @override
  String get stepAccepted => 'গৃহীত';

  @override
  String get stepPreparing => 'প্রস্তুত হচ্ছে';

  @override
  String get stepOnWay => 'পথে';

  @override
  String get stepDelivered => 'ডেলিভারি';

  @override
  String get catalogEmptyNotice =>
      'আপনার দোকানের ক্যাটালগে এখনও কোনো পণ্য নেই।';

  @override
  String get pickProductFromShop => 'আপনার দোকান থেকে পণ্য বাছুন';

  @override
  String couldNotLoadShopProducts(String error) {
    return 'দোকানের পণ্য লোড করা যায়নি: $error';
  }

  @override
  String enterItemNameIndex(int index) {
    return 'অনুগ্রহ করে আইটেম #$index-এর নাম লিখুন';
  }

  @override
  String enterItemPricePositive(String name) {
    return 'অনুগ্রহ করে \"$name\"-এর জন্য মূল্য (> 0) লিখুন';
  }

  @override
  String failedToCreateReceiptOrder(String error) {
    return 'রসিদ ও অর্ডার তৈরি করতে ব্যর্থ: $error';
  }

  @override
  String get noShopToCreateReceipt =>
      'রসিদ তৈরি করতে আপনাকে প্রথমে একটি দোকান তৈরি করতে হবে।';

  @override
  String get createReceiptAndOrder => 'রসিদ ও অর্ডার তৈরি করুন';

  @override
  String get customerDetails => 'গ্রাহকের বিবরণ';

  @override
  String get customerNameRequired => 'গ্রাহকের নাম *';

  @override
  String get enterCustomerName => 'গ্রাহকের নাম লিখুন';

  @override
  String get customerPhoneRequired => 'গ্রাহকের ফোন নম্বর *';

  @override
  String get enterValidPhone => 'সঠিক ফোন নম্বর দিন';

  @override
  String get counterPickup => 'কাউন্টার / পিকআপ';

  @override
  String get homeDelivery => 'হোম ডেলিভারি 🚗💨';

  @override
  String get deliveryAddressRequired => 'ডেলিভারির ঠিকানা *';

  @override
  String get deliveryChargeOptional => 'ডেলিভারি চার্জ (₹) (ঐচ্ছিক)';

  @override
  String get orderPaymentStatus => 'অর্ডার / পেমেন্ট স্থিতি';

  @override
  String get deliveredPaid => 'ডেলিভারি / পরিশোধিত';

  @override
  String get acceptedPending => 'গৃহীত / বাকি';

  @override
  String get noteOptional => 'নোট (ঐচ্ছিক)';

  @override
  String get itemsParticulars => 'আইটেম / বিবরণ';

  @override
  String get catalogBtn => 'ক্যাটালগ';

  @override
  String itemIndexNameRequired(int index) {
    return 'আইটেম #$index নাম *';
  }

  @override
  String get unitPriceRequired => 'একক মূল্য (₹) *';

  @override
  String subtotalItemsCount(int count) {
    return 'উপ-মোট ($countটি আইটেম)';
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
  String get grandTotal => 'সর্বমোট';

  @override
  String get creatingOrderAndReceipt => 'অর্ডার ও রসিদ তৈরি হচ্ছে...';

  @override
  String get createOrderAndGenerateReceipt => 'অর্ডার তৈরি করুন ও রসিদ বানান';

  @override
  String get orderReceiptUpdated => 'অর্ডার ও রসিদ সফলভাবে আপডেট হয়েছে!';

  @override
  String failedToUpdateReceipt(String error) {
    return 'রসিদ আপডেট করতে ব্যর্থ: $error';
  }

  @override
  String shareOrderReceiptFromShop(String id, String shop) {
    return '$shop থেকে অর্ডার রসিদ #$id';
  }

  @override
  String shareOrderReceiptId(String id) {
    return 'অর্ডার রসিদ #$id';
  }

  @override
  String couldNotShareReceipt(String error) {
    return 'রসিদ শেয়ার করা যায়নি: $error';
  }

  @override
  String get editOrderAndReceipt => 'অর্ডার ও রসিদ সম্পাদনা';

  @override
  String get orderReceiptPreview => 'অর্ডার রসিদ প্রিভিউ';

  @override
  String get orderReceipt => 'অর্ডার রসিদ';

  @override
  String get editItemsDetailsTooltip => 'আইটেম / বিবরণ সম্পাদনা করুন';

  @override
  String get shareDownloadReceiptTooltip => 'রসিদ শেয়ার / ডাউনলোড করুন';

  @override
  String get shareDownloadReceiptBtn => 'রসিদ শেয়ার / ডাউনলোড করুন';

  @override
  String get editOrderReceiptDetails => 'অর্ডার ও রসিদের বিবরণ সম্পাদনা করুন';

  @override
  String get deliveryAddressOptional => 'ডেলিভারি ঠিকানা (ঐচ্ছিক)';

  @override
  String get saveAndUpdateReceipt => 'সংরক্ষণ ও রসিদ আপডেট করুন';

  @override
  String get officialOrderReceipt => 'অফিশিয়াল অর্ডার রসিদ';

  @override
  String get phonePrefix => 'ফোন: ';

  @override
  String get shopQr => 'দোকান QR';

  @override
  String get orderIdPrefix => 'অর্ডার ID: ';

  @override
  String get counterPickupUpper => 'কাউন্টার / পিকআপ';

  @override
  String get homeDeliveryUpper => 'হোম ডেলিভারি';

  @override
  String get customerNameUpper => 'গ্রাহকের নাম';

  @override
  String get customerPhoneUpper => 'গ্রাহকের ফোন';

  @override
  String get addressUpper => 'ঠিকানা';

  @override
  String get particularsUpper => 'বিবরণ';

  @override
  String get qtyUpper => 'পরিমাণ';

  @override
  String get rateUpper => 'দর';

  @override
  String get amountUpper => 'টাকা';

  @override
  String get totalUpper => 'মোট';

  @override
  String get rupeesInWordsPrefix => 'কথায় টাকা: ';

  @override
  String get notePrefix => 'নোট: ';

  @override
  String forShopUpper(String shop) {
    return 'পক্ষে $shop';
  }

  @override
  String get authorizedSignature => 'অনুমোদিত স্বাক্ষর';

  @override
  String get orderPaymentTitle => 'অর্ডার পেমেন্ট';

  @override
  String orderShopSubtitle(String id, String shop) {
    return 'অর্ডার #$id • $shop';
  }

  @override
  String get shareQr => 'QR শেয়ার';

  @override
  String get downloadQr => 'QR ডাউনলোড';

  @override
  String get totalPayableUpper => 'মোট প্রদেয়';

  @override
  String get noQrUploadedNotice =>
      'এই দোকানদার এখনও কোনো QR কোড আপলোড করেননি।\nআপনি নিচের তাদের UPI ID ব্যবহার করে পেমেন্ট করতে পারেন।';

  @override
  String get scanAndPayAnyUpi =>
      'যেকোনো UPI অ্যাপ (GPay, PhonePe, Paytm, BHIM) দিয়ে স্ক্যান ও পেমেন্ট করুন';

  @override
  String get payViaUpiAppTitle =>
      'UPI অ্যাপ (GPay / PhonePe / Paytm) দিয়ে পেমেন্ট করুন';

  @override
  String payViaSecondaryUpiWithId(String upi) {
    return 'দ্বিতীয় UPI ($upi) দিয়ে পেমেন্ট করুন';
  }

  @override
  String get payViaSecondaryUpi => 'দ্বিতীয় UPI দিয়ে পেমেন্ট করুন';

  @override
  String get primaryUpiId => 'প্রাথমিক UPI ID';

  @override
  String get secondaryUpiId => 'দ্বিতীয় UPI ID';

  @override
  String get shopPaymentNote => 'দোকানের পেমেন্ট নোট';

  @override
  String get copied => 'কপি হয়েছে';

  @override
  String copiedPasteUpi(String label) {
    return '$label কপি হয়েছে! আপনি আপনার UPI অ্যাপে পেস্ট করতে পারেন।';
  }

  @override
  String get couldNotOpenPaymentApp =>
      'পেমেন্ট অ্যাপ স্বয়ংক্রিয়ভাবে খোলা যায়নি। QR কোড ব্যবহার করুন বা UPI ID কপি করুন।';

  @override
  String get mainScannerQr => 'মূল স্ক্যানার QR';

  @override
  String get scannerQr1TapFlip => 'স্ক্যানার QR 1 (উল্টাতে ট্যাপ করুন 🔄)';

  @override
  String get scannerQr2TapFlip => 'স্ক্যানার QR 2 (উল্টাতে ট্যাপ করুন 🔄)';

  @override
  String get noAddressStringProvided => 'কোনো ঠিকানা দেওয়া হয়নি';

  @override
  String gpsCoordinatesValue(String coords) {
    return 'GPS স্থানাঙ্ক: $coords';
  }

  @override
  String get customTrackingLinkOptional =>
      'কাস্টম ট্র্যাকিং লিঙ্ক / URL (ঐচ্ছিক)';

  @override
  String get customTrackingHint => 'যেমন Uber/Porter/Dunzo ট্র্যাকিং লিঙ্ক...';

  @override
  String get driverPartnerName => 'ড্রাইভার / পার্টনারের নাম';

  @override
  String get driverNameExample => 'যেমন রমেশ';

  @override
  String get driverPhoneNumber => 'ড্রাইভারের ফোন নম্বর';

  @override
  String get statusMessageDeliveryNote => 'স্থিতি বার্তা / ডেলিভারি নোট';

  @override
  String get statusMessageExample =>
      'যেমন পথে আছে! আনুমানিক ডেলিভারি ২০ মিনিট।';

  @override
  String get updatingStatusDots => 'স্থিতি আপডেট হচ্ছে...';

  @override
  String get liveDeliveryTrackingTitle => 'লাইভ ডেলিভারি ট্র্যাকিং 🛵';

  @override
  String orderPartnerSubtitle(String id, String partner) {
    return 'অর্ডার: #$id • পার্টনার: $partner';
  }

  @override
  String statusWithColon(String status) {
    return 'স্থিতি: $status';
  }

  @override
  String trackingIdEtaSubtitle(String id, String eta) {
    return 'ট্র্যাকিং ID: $id • আনুমানিক সময়: $eta';
  }

  @override
  String get storePickupLocation => 'স্টোর পিকআপ অবস্থান';

  @override
  String get customerDropoffDestination => 'গ্রাহকের ড্রপ-অফ গন্তব্য';

  @override
  String get callAgent => 'এজেন্টকে কল করুন';

  @override
  String get liveGpsMapSimulationActive =>
      'লাইভ GPS মানচিত্র সিমুলেশন সক্রিয় 📍';

  @override
  String get riderPositionBroadcast =>
      'রাইডারের অবস্থান: লাইভ GPS সম্প্রচার সক্রিয়';

  @override
  String get openExternalTrackingWebsite =>
      'বাইরের ডেলিভারি পার্টনার ট্র্যাকিং ওয়েবসাইট খুলুন 🌐';

  @override
  String get defaultPartnerSelf => 'দোকান / নিজস্ব ডেলিভারি';

  @override
  String get defaultRiderAgent => 'ডেলিভারি এজেন্ট';

  @override
  String get defaultDeliveryNote =>
      'অর্ডার পাঠানো হয়েছে এবং ডেলিভারির জন্য বেরিয়েছে! 🛵';

  @override
  String get guidelinesRequiredError =>
      'এগিয়ে যাওয়ার আগে অনুগ্রহ করে যাচাইকরণ নির্দেশিকা গ্রহণ করুন';

  @override
  String get paymentFailedCancelledError =>
      'পেমেন্ট ব্যর্থ হয়েছে বা বাতিল করা হয়েছে';

  @override
  String get paymentInitFailedError => 'পেমেন্ট শুরু করতে ব্যর্থ';

  @override
  String get documentUploadFailedError => 'নথি আপলোড ব্যর্থ হয়েছে';

  @override
  String get videoSubmissionFailedError => 'ভিডিও জমা দিতে ব্যর্থ হয়েছে';

  @override
  String get tomorrowAt2Pm => 'আগামীকাল দুপুর ২:০০ টা';

  @override
  String get requestEnterpriseAppointment =>
      'এন্টারপ্রাইজ অ্যাপয়েন্টমেন্টের অনুরোধ করুন';

  @override
  String get contactPersonNameRequired => 'যোগাযোগের ব্যক্তির নাম *';

  @override
  String get mobilePhoneRequired => 'মোবাইল / ফোন নম্বর *';

  @override
  String get preferredMeetingDateTime => 'পছন্দের মিটিং তারিখ ও সময়';

  @override
  String get businessSizeSpecialReq => 'ব্যবসার আকার ও বিশেষ প্রয়োজনীয়তা';

  @override
  String get enterpriseRequirementsHint =>
      'যেমন ৫টি স্টোর চেইন ইন্টিগ্রেশন, ERP সেটআপ';

  @override
  String get fillNameAndPhoneError =>
      'অনুগ্রহ করে নাম এবং ফোন নম্বর পূরণ করুন।';

  @override
  String get appointmentRequestedTitle => 'অ্যাপয়েন্টমেন্টের অনুরোধ হয়েছে!';

  @override
  String get appointmentRequestedBody =>
      'আপনার এন্টারপ্রাইজ অ্যাপয়েন্টমেন্টের অনুরোধ সফলভাবে জমা হয়েছে। আমাদের এন্টারপ্রাইজ টিম শীঘ্রই আপনার সাথে যোগাযোগ করবে।';

  @override
  String get submittingRequest => 'অনুরোধ জমা হচ্ছে...';

  @override
  String get submitAppointmentRequest => 'অ্যাপয়েন্টমেন্টের অনুরোধ জমা দিন';

  @override
  String get subscriptionPlans => 'সাবস্ক্রিপশন প্ল্যান';

  @override
  String get businessVerificationRequired => 'ব্যবসা যাচাইকরণ প্রয়োজন 🛡️';

  @override
  String get verificationRequiredForSubDesc =>
      'সাবস্ক্রিপশন প্ল্যান কেনার বা সক্রিয় করার আগে আপনার ব্যবসার পরিচয় আনুষ্ঠানিকভাবে যাচাইকৃত হতে হবে।';

  @override
  String get goToBusinessVerification => 'ব্যবসা যাচাইকরণে যান';

  @override
  String get mostPopular => 'সবচেয়ে জনপ্রিয়';

  @override
  String get premiumPlan => 'প্রিমিয়াম প্ল্যান';

  @override
  String get perMonthSuffix => '/ মাস';

  @override
  String get planFeatureUnlimitedListings =>
      'সীমাহীন পণ্য, পরিষেবা ও রিল তালিকা';

  @override
  String get planFeaturePriorityGps =>
      'অগ্রাধিকার GPS অনুসন্ধান ও যাচাইকৃত বিক্রেতা ব্যাজ';

  @override
  String get planFeatureAnalyticsOrders =>
      'উন্নত অ্যানালিটিক্স ও সরাসরি গ্রাহক অর্ডার';

  @override
  String get planFeaturePrioritySupport => '২৪/৭ অগ্রাধিকার সহায়তা';

  @override
  String get subscribePremiumBtn => '₹299.00 / মাসে সাবস্ক্রাইব করুন';

  @override
  String get enterpriseUpper => 'এন্টারপ্রাইজ';

  @override
  String get enterprisePlan => 'এন্টারপ্রাইজ প্ল্যান';

  @override
  String get customMultiStorePricing => 'কাস্টম মাল্টি-স্টোর মূল্য';

  @override
  String get enterpriseFeatureMultiStore =>
      'মাল্টি-স্টোর ও চেইন ব্যবসা পরিচালনা';

  @override
  String get enterpriseFeatureAccountManager =>
      'নিবেদিত অ্যাকাউন্ট ম্যানেজার ও কাস্টম অনবোর্ডিং';

  @override
  String get enterpriseFeatureApiErp =>
      'কাস্টম API, ERP ও বিলিং সিস্টেম ইন্টিগ্রেশন';

  @override
  String get enterpriseFeatureMarketing =>
      'উপযোগী মার্কেটিং ও স্থানীয় প্রচারাভিযান';

  @override
  String get businessVerificationTitle => 'ব্যবসা যাচাইকরণ';

  @override
  String businessIdPrefix(String id) {
    return 'ব্যবসা ID: $id';
  }

  @override
  String get unverifiedLabel => 'অযাচাইকৃত';

  @override
  String get selectVerificationPlan => 'যাচাইকরণ প্ল্যান নির্বাচন করুন';

  @override
  String get recommendedSave49 => 'প্রস্তাবিত • ₹49 সাশ্রয়';

  @override
  String get verificationComboTitle => 'যাচাইকরণ + ১-মাসের সাবস্ক্রিপশন কম্বো';

  @override
  String get verificationComboBullets =>
      '• অফিশিয়াল যাচাইকরণ ব্যাজ পর্যালোচনা\n• ১ মাস সম্পূর্ণ অ্যাক্সেস: সীমাহীন পণ্য, রিলস ও ডেলিভারি\n• রিফান্ড নীতি: বাতিল করলে ₹250.00 ফেরত (₹149 যাচাইকরণ ফি রাখা হবে)';

  @override
  String get verificationOnly => 'শুধুমাত্র যাচাইকরণ';

  @override
  String get verificationOnlyBullets =>
      '• এককালীন যাচাইকরণ প্রসেসিং ফি\n• যাচাইকৃত ব্যাজের জন্য অ্যাডমিন পর্যালোচনা\n• সম্পূর্ণ অ-ফেরতযোগ্য';

  @override
  String get benefitsOfVerification => 'যাচাইকরণের সুবিধা';

  @override
  String get benefitVerifiedStatusDesc =>
      'সফল অ্যাডমিন অনুমোদনের পরে অফিশিয়াল যাচাইকৃত বিক্রেতার মর্যাদা পান।';

  @override
  String get benefitIdentityValidationTitle => 'পরিচয় ও প্রমাণ যাচাই';

  @override
  String get benefitIdentityValidationDesc =>
      'আপনার ব্যবসায়িক নিবন্ধন, ঠিকানার প্রমাণ এবং দোকানের ভিডিও প্রমাণীকরণ করে।';

  @override
  String get benefitSubscriptionGrowthTitle => 'সাবস্ক্রিপশন ও বৃদ্ধি';

  @override
  String get benefitSubscriptionGrowthDesc =>
      'সীমাহীন পণ্য, রিলস এবং ডেলিভারি সুবিধা ব্যবহার করুন।';

  @override
  String get comboRefundPolicyTitle => 'কম্বো অফার রিফান্ড নীতি';

  @override
  String get nonRefundablePolicyTitle => 'অ-ফেরতযোগ্য নীতি';

  @override
  String get comboRefundPolicyDesc =>
      'আপনি সাবস্ক্রিপশন প্ল্যান বাতিল করলে, আপনার পেমেন্ট মাধ্যমে ₹250.00 ফেরত দেওয়া হবে। ₹149 যাচাইকরণ প্রসেসিং ফি অ-ফেরতযোগ্য এবং রেখে দেওয়া হবে।';

  @override
  String get nonRefundablePolicyDesc =>
      '₹149 যাচাইকরণ ফি অ-ফেরতযোগ্য, এমনকি আপনার আবেদন প্রত্যাখ্যাত হলেও। অ্যাডমিন সঠিক প্রমাণ চাইলে আপনি অতিরিক্ত চার্জ ছাড়াই পুনরায় জমা দিতে পারবেন।';

  @override
  String get verificationProcess => 'যাচাইকরণ প্রক্রিয়া';

  @override
  String get verifStep1 => 'নির্দেশিকা পড়ুন এবং আপনার প্ল্যান নির্বাচন করুন।';

  @override
  String get verifStep2Combo =>
      'Razorpay-এর মাধ্যমে ₹399.00 (যাচাইকরণ + ১ মাস সাবস্ক্রিপশন) পরিশোধ করুন।';

  @override
  String get verifStep2Standard =>
      'Razorpay-এর মাধ্যমে ₹149.00 যাচাইকরণ ফি পরিশোধ করুন।';

  @override
  String get verifStep3 => 'ব্যবসায়িক নথি (GST/নিবন্ধন/পরিচয়পত্র) জমা দিন।';

  @override
  String get verifStep4 =>
      'নথি অনুমোদিত হলে ১৫-৩০ সেকেন্ডের দোকানের ভিডিও আপলোড করুন।';

  @override
  String get verifStep5 =>
      'অ্যাডমিন পর্যালোচনা ও অফিশিয়াল ব্যবসা যাচাইকরণ ব্যাজ!';

  @override
  String get guidelinesCheckboxCombo =>
      'আমি নির্দেশিকা পড়েছি এবং সম্মত। আমি বুঝি যে ₹399-এর মধ্যে সাবস্ক্রিপশন বাতিল করলে ₹250 ফেরতযোগ্য, আর ₹149 যাচাইকরণ ফি অ-ফেরতযোগ্য।';

  @override
  String get guidelinesCheckboxStandard =>
      'আমি যাচাইকরণ নির্দেশিকা পড়েছি ও বুঝেছি। আমি বুঝি যে ₹149 যাচাইকরণ ফি অ-ফেরতযোগ্য, আমার আবেদন অনুমোদিত না হলেও।';

  @override
  String get processingBillingTransaction =>
      'বিলিং লেনদেন প্রক্রিয়া করা হচ্ছে...';

  @override
  String get pay399Continue => '₹399.00 পরিশোধ করে এগিয়ে যান';

  @override
  String get pay149Continue => '₹149.00 পরিশোধ করে এগিয়ে যান';

  @override
  String get paymentInitiationVerified => 'পেমেন্ট প্রারম্ভিক যাচাই করা হয়েছে';

  @override
  String transactionIdLabel(String id) {
    return 'লেনদেন ID: $id';
  }

  @override
  String get createdStatus => 'তৈরি হয়েছে';

  @override
  String gatewayOrderIdLabel(String id) {
    return 'গেটওয়ে অর্ডার ID: $id';
  }

  @override
  String paymentInitiatedNextPhaseDesc(String amount) {
    return '₹$amount পেমেন্ট শুরু হয়েছে। পরবর্তী ধাপে, অ্যাডমিন পর্যালোচনার জন্য আপনার ব্যবসায়িক নথি এবং ভিডিও প্রমাণ জমা দেবেন।';
  }

  @override
  String get continueToVerificationDashboard =>
      'যাচাইকরণ ড্যাশবোর্ডে চালিয়ে যান';

  @override
  String get backToBusinessManagement => 'ব্যবসা ব্যবস্থাপনায় ফিরে যান';

  @override
  String get docTypeBusinessReg => 'ব্যবসায়িক নিবন্ধন / লাইসেন্স';

  @override
  String get docTypeTaxCert => 'কর / GST শংসাপত্র';

  @override
  String get docTypeIdentityProof => 'সরকারি পরিচয় প্রমাণ';

  @override
  String get docTypeAddressProof => 'ব্যবসার ঠিকানা প্রমাণ';

  @override
  String get docTypeTradeLicense => 'ট্রেড / FSSAI লাইসেন্স';

  @override
  String get docTypeOther => 'অন্যান্য সহায়ক নথি';

  @override
  String get addBusinessDocument => 'ব্যবসার নথি যোগ করুন';

  @override
  String get selectDocumentType => 'নথির ধরন নির্বাচন করুন:';

  @override
  String get documentNameOptional => 'নথির নাম (ঐচ্ছিক)';

  @override
  String get documentNumberOptional => 'নথি নম্বর / ID (ঐচ্ছিক)';

  @override
  String get verificationDashboard => 'যাচাইকরণ ড্যাশবোর্ড';

  @override
  String get refreshStatusTooltip => 'স্থিতি রিফ্রেশ করুন';

  @override
  String appIdPrefix(String id) {
    return 'আবেদন ID: $id';
  }

  @override
  String get step1VerificationFee => 'ধাপ ১: যাচাইকরণ ফি';

  @override
  String get oneTimeFee149 => '₹149.00 এককালীন ফি';

  @override
  String get pay149UnlockDesc =>
      'ব্যবসার নথি আপলোড ও ভিডিও যাচাইকরণ আনলক করতে ₹149 প্রসেসিং ফি পরিশোধ করুন।';

  @override
  String get pay149ViaRazorpay => 'Razorpay দিয়ে ₹149.00 পরিশোধ করুন';

  @override
  String get reviewerFeedback => 'পর্যালোচকের মতামত';

  @override
  String get uploadingVerificationVideo => 'যাচাইকরণ ভিডিও আপলোড হচ্ছে...';

  @override
  String get uploadingDocumentFile => 'নথি ফাইল আপলোড হচ্ছে...';

  @override
  String get step2BusinessDocuments => 'ধাপ ২: ব্যবসার নথি';

  @override
  String get addDocumentTooltip => 'নথি যোগ করুন';

  @override
  String get step2LockedDesc =>
      'ধাপ ২ লক করা: নথি আপলোড আনলক করতে ধাপ ১-এ ₹149 যাচাইকরণ ফি পরিশোধ করুন।';

  @override
  String get noDocumentsUploadedYet => 'এখনও কোনো নথি আপলোড করা হয়নি।';

  @override
  String get step3VerificationVideo => 'ধাপ ৩: যাচাইকরণ ভিডিও';

  @override
  String get verificationVideoUploaded => 'যাচাইকরণ ভিডিও আপলোড হয়েছে';

  @override
  String get recordSelectShopVideo =>
      '১৫-৩০ সেকেন্ডের দোকান ভিডিও রেকর্ড/বাছুন';

  @override
  String get shopVideoInstructions =>
      'ভিডিওতে আপনার প্রকৃত দোকানের সম্মুখভাগ, দোকানের নামের ব্যানার এবং মালিক/প্রাঙ্গণ দেখান।';

  @override
  String get step3LockedFeeDesc =>
      'ধাপ ৩ লক করা: প্রথমে ধাপ ১-এ ₹149 যাচাইকরণ ফি পরিশোধ করুন।';

  @override
  String get step3LockedDocsDesc =>
      'ধাপ ৩ লক করা: উপরে ধাপ ২-এ প্রয়োজনীয় ব্যবসার নথি আপলোড করুন এবং ভিডিও যাচাইকরণ আনলক করতে অ্যাডমিন অনুমোদনের জন্য অপেক্ষা করুন।';

  @override
  String get verificationCompleteApprovedDesc =>
      'যাচাইকরণ সম্পূর্ণ ও অনুমোদিত 🛡️ আর কোনো ভিডিও বা নথি আপলোডের প্রয়োজন নেই।';

  @override
  String get videoSubmittedUnderReviewDesc =>
      'ভিডিও জমা দেওয়া হয়েছে এবং অ্যাডমিন পর্যালোচনাধীন। যাচাই হলেই আপনাকে জানানো হবে।';

  @override
  String get rerecordLiveShopVideo =>
      'লাইভ দোকান ভিডিও পুনরায় রেকর্ড করে জমা দিন';

  @override
  String get record15to30sShopVideo =>
      '🎥 ১৫-৩০ সেকেন্ডের লাইভ দোকান ভিডিও রেকর্ড করুন';

  @override
  String get verifStatusApprovedDesc =>
      'অভিনন্দন! আপনার ব্যবসার পরিচয় আনুষ্ঠানিকভাবে যাচাইকৃত হয়েছে।';

  @override
  String get verifStatusRejectedDesc =>
      'আপনার যাচাইকরণের অনুরোধ প্রত্যাখ্যাত হয়েছে। অনুগ্রহ করে নিচে মতামত দেখুন।';

  @override
  String get videoReuploadRequired => 'ভিডিও পুনরায় আপলোড প্রয়োজন';

  @override
  String get videoReuploadRequiredDesc =>
      'পর্যালোচক একটি নতুন যাচাইকরণ ভিডিও চেয়েছেন।';

  @override
  String get videoUnderAdminReview => 'ভিডিও অ্যাডমিন পর্যালোচনাধীন';

  @override
  String get videoUnderAdminReviewDesc =>
      'আপনার জমা দেওয়া ভিডিও বর্তমানে অ্যাডমিন দ্বারা পর্যালোচিত হচ্ছে।';

  @override
  String get videoSubmitted => 'ভিডিও জমা হয়েছে';

  @override
  String get videoSubmittedDesc =>
      'যাচাইকরণ ভিডিও সফলভাবে জমা হয়েছে। অ্যাডমিন পর্যালোচনার অপেক্ষায়।';

  @override
  String get uploadVerificationVideoTitle => 'যাচাইকরণ ভিডিও আপলোড করুন';

  @override
  String get uploadVerificationVideoDesc =>
      'অনুগ্রহ করে নিচে ১৫-৩০ সেকেন্ডের দোকানের ভিডিও রেকর্ড করে জমা দিন।';

  @override
  String get verificationExpiredTitle => 'যাচাইকরণের মেয়াদ শেষ';

  @override
  String get verificationExpiredDesc =>
      'আপনার যাচাইকরণ সেশনের মেয়াদ শেষ হয়েছে। পুনরায় শুরু করতে রিফ্রেশ করুন।';

  @override
  String get verificationStarted => 'যাচাইকরণ শুরু হয়েছে';

  @override
  String get verificationStartedDesc =>
      'যাচাইকরণ শুরু হয়েছে। নিচে আপনার দোকানের ভিডিও রেকর্ড করে জমা দিন।';

  @override
  String typePrefix(String type) {
    return 'ধরন: $type';
  }

  @override
  String rejectionReasonPrefix(String reason) {
    return 'প্রত্যাখ্যানের কারণ: $reason';
  }

  @override
  String get paymentInitiated => 'পেমেন্ট শুরু হয়েছে';

  @override
  String get paymentCompleted => 'পেমেন্ট সম্পন্ন হয়েছে';

  @override
  String get documentUploadRequired => 'নথি আপলোড প্রয়োজন';

  @override
  String get documentUploaded => 'নথি আপলোড হয়েছে';

  @override
  String get adminUnderReview => 'অ্যাডমিন পর্যালোচনাধীন';

  @override
  String get documentApproved => 'নথি অনুমোদিত';

  @override
  String get trackerStep1Title => '১. যাচাইকরণ শুরু হয়েছে';

  @override
  String get trackerStep1Sub => 'ব্যবসার পরিচয় প্রক্রিয়া শুরু হয়েছে।';

  @override
  String get trackerStep2Title => '২. ফি পরিশোধিত - নথি আপলোড করুন';

  @override
  String get trackerStep2Sub =>
      '₹149.00 পেমেন্ট সম্পন্ন। ধাপ ২ (নথি) আনলক হয়েছে।';

  @override
  String get trackerStep3Title => '৩. নথি জমা দেওয়া হয়েছে';

  @override
  String get trackerStep3Sub =>
      'নথি আপলোড হয়েছে, অ্যাডমিন পর্যালোচনা ও অনুমোদনের অপেক্ষায়।';

  @override
  String get trackerStep4Title => '৪. নথি অনুমোদিত';

  @override
  String get trackerStep4Sub => 'নথি অনুমোদিত! ধাপ ৩ (ভিডিও) আনলক হয়েছে।';

  @override
  String get trackerStep5Title => '৫. ভিডিও জমা দেওয়া হয়েছে';

  @override
  String get trackerStep5Sub =>
      'দোকানের ভিডিও জমা হয়েছে, চূড়ান্ত অ্যাডমিন পর্যালোচনাধীন।';

  @override
  String get trackerStep6Title => '৬. ব্যবসা যাচাইকৃত';

  @override
  String get trackerStep6Sub => 'অফিশিয়াল যাচাইকৃত বিক্রেতা ব্যাজ সক্রিয়।';

  @override
  String get verificationProgress => 'যাচাইকরণের অগ্রগতি';

  @override
  String get rejectedFallbackDesc =>
      'অ্যাডমিন পর্যালোচনায় যাচাইকরণ প্রত্যাখ্যাত হয়েছে। অনুগ্রহ করে সহায়তায় যোগাযোগ করুন।';

  @override
  String get reuploadFallbackDesc =>
      'পুনরায় আপলোড প্রয়োজন: অনুগ্রহ করে নতুন যাচাইকরণ ভিডিও রেকর্ড করে জমা দিন।';

  @override
  String get expiredFallbackDesc =>
      'যাচাইকরণ সেশনের মেয়াদ শেষ হয়েছে। পুনরায় শুরু করতে রিফ্রেশ করুন।';

  @override
  String get youAreHere => 'আপনি এখানে আছেন';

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
    return 'বিজ্ঞপ্তি: সনাক্ত করা জেলা হলো \"$detectedDistrict\", কিন্তু আপনি \"$enteredDistrict\" দিয়েছেন। অনুগ্রহ করে মানচিত্রে যাচাই করুন।';
  }

  @override
  String get manageSocialMediaLinks => 'সোশ্যাল মিডিয়া লিঙ্ক পরিচালনা করুন';

  @override
  String get refreshLiveLinks => 'লাইভ লিঙ্ক রিফ্রেশ করুন';

  @override
  String get pleaseAddAtLeastOneSocialLink =>
      'সংরক্ষণ করার আগে দয়া করে অন্তত একটি সোশ্যাল মিডিয়া লিঙ্ক যোগ করুন।';

  @override
  String pleaseEnterValidLinkForPlatform(String platform) {
    return 'দয়া করে $platform-এর জন্য একটি বৈধ লিঙ্ক প্রবেশ করান। ক্ষেত্রটি খালি রাখা যাবে না।';
  }

  @override
  String get loginSessionExpired =>
      'আপনার লগইন সেশনের মেয়াদ শেষ হয়ে গেছে। পরিবর্তনগুলি সংরক্ষণ করতে দয়া করে আবার লগইন করুন।';

  @override
  String get addSocialLinksBannerText =>
      'সর্বোচ্চ ৫টি সোশ্যাল মিডিয়া বা ওয়েবসাইট লিঙ্ক যোগ করুন। আপনার পাবলিক দোকান পৃষ্ঠার ফুটারে অফিসিয়াল ব্র্যান্ড লোগো প্রদর্শিত হবে!';

  @override
  String get socialMediaLinksMax5 => 'সোশ্যাল মিডিয়া লিঙ্ক (সর্বোচ্চ ৫)';

  @override
  String socialLinksAddedCount(Object count) {
    return '$count/৫ যোগ করা হয়েছে';
  }

  @override
  String get noSocialLinksAddedYet =>
      'এখনও কোনো সোশ্যাল মিডিয়া লিঙ্ক যোগ করা হয়নি।\nশুরু করতে নিচে \"+ সোশ্যাল লিঙ্ক যোগ করুন\"-এ ট্যাপ করুন!';

  @override
  String get addSocialLinkBtn => '+ সোশ্যাল লিঙ্ক যোগ করুন';

  @override
  String get savingChanges => 'পরিবর্তনগুলি সংরক্ষণ করা হচ্ছে...';

  @override
  String get saveSocialLinks => 'সোশ্যাল লিঙ্ক সংরক্ষণ করুন';

  @override
  String get noBusinessRegisteredYet => 'এখনও কোনো ব্যবসা নিবন্ধিত হয়নি';

  @override
  String get storeStatus => 'স্টোরের স্ট্যাটাস';

  @override
  String get currentlyOpenAcceptingOrders =>
      'বর্তমানে খোলা এবং অর্ডার গ্রহণ করা হচ্ছে';

  @override
  String get currentlyClosed => 'বর্তমানে বন্ধ';

  @override
  String get shopQrCode => 'দোকানের QR কোড';

  @override
  String get manageSubscriptionPlans => 'সাবস্ক্রিপশন প্ল্যান পরিচালনা করুন';

  @override
  String get paymentMethodsAndQr => 'পেমেন্ট পদ্ধতি এবং QR';

  @override
  String get socialLinksSettings => 'সোশ্যাল লিঙ্ক সেটিংস';

  @override
  String get businessQrCode => 'বিজনেস QR কোড';

  @override
  String failedToShareQr(String error) {
    return 'QR শেয়ার করতে ব্যর্থ হয়েছে: $error';
  }

  @override
  String get scanToViewBusinessProfile =>
      'ব্যবসায়িক প্রোফাইল এবং ক্যাটালগ দেখতে স্ক্যান করুন';

  @override
  String get poweredByDhondooTo => 'Powered by Dhondoo To';

  @override
  String get shareQrCode => 'QR কোড শেয়ার করুন';

  @override
  String get editProfileName => 'প্রোফাইলের নাম সম্পাদনা করুন';

  @override
  String get deploymentAndSystemVersion => 'ডিপ্লয়মেন্ট এবং সিস্টেম সংস্করণ';

  @override
  String get updateAvailable => 'আপডেট উপলব্ধ 🚀';

  @override
  String get newDeploymentVersionReady =>
      'একটি নতুন ডিপ্লয়মেন্ট সংস্করণ প্রস্তুত। সর্বশেষ বৈশিষ্ট্য এবং ফিক্সগুলি অ্যাক্সেস করতে এখনই আপডেট করুন।';

  @override
  String get checkForDeploymentUpdates => 'আপডেটের জন্য পরীক্ষা করুন';

  @override
  String get runningOlderCommitBuild =>
      'আপনি একটি পুরানো কমিট বিল্ড চালাচ্ছেন।';

  @override
  String get appRunningLatestDeployedBuild =>
      'আপনার অ্যাপ/ওয়েবসাইটটি সর্বশেষ ডিপ্লয় করা বিল্ডটি চালাচ্ছে।';

  @override
  String get helpSupportHub => 'সাহায্য ও সহায়তা কেন্দ্র';

  @override
  String get howCanWeHelpYou => 'আমরা আপনাকে কীভাবে সাহায্য করতে পারি?';

  @override
  String get helpHubSubtitle =>
      'আমাদের সহায়তা টিমের সাথে যোগাযোগ করুন অথবা ভিডিও গাইড এবং সোশ্যাল চ্যানেলগুলি অন্বেষণ করুন।';

  @override
  String get directSupportChannels => 'প্রত্যক্ষ সহায়তা চ্যানেল';

  @override
  String get officialVideoGuidesAndSocials =>
      'অফিসিয়াল ভিডিও গাইড এবং সোশ্যাল';

  @override
  String get whatsAppSupport => 'WhatsApp সহায়তা';

  @override
  String get whatsAppSupportSub =>
      'WhatsApp-এ সরাসরি আমাদের সহায়তা টিমের সাথে চ্যাট করুন';

  @override
  String get emailSupport => 'ইমেল সহায়তা';

  @override
  String get emailSupportSub =>
      'dhondooto@gmail.com-এ আমাদের বিস্তারিত বার্তা পাঠান';

  @override
  String get youTubeChannelAndGuides => 'YouTube চ্যানেল এবং গাইড';

  @override
  String get youTubeChannelSub =>
      'ধাপে ধাপে ভিডিও টিউটোরিয়াল এবং অ্যাপ ওয়াকথ্রু দেখুন';

  @override
  String get instagramHandle => 'Instagram হ্যান্ডেল';

  @override
  String get instagramHandleSub =>
      'অফার এবং আপডেটের জন্য Instagram-এ আমাদের অনুসরণ করুন (@whoami_amarjeet)';

  @override
  String get facebookPage => 'Facebook পেজ';

  @override
  String get facebookPageSub =>
      'আমাদের Facebook সম্প্রদায় এবং ঘোষণার সাথে যুক্ত হন';

  @override
  String get merchantSubscriptions => 'মার্চেন্ট সাবস্ক্রিপশন';

  @override
  String get merchantFeatureOnly => 'শুধুমাত্র মার্চেন্ট ফিচার';

  @override
  String get merchantFeatureOnlySub =>
      'সাবস্ক্রিপশন প্ল্যানগুলি দোকানদার এবং ব্যবসার মালিকদের জন্য আনলিমিটেড পণ্য, রিল এবং পরিষেবা পোস্ট করার জন্য ডিজাইন করা হয়েছে।';

  @override
  String get createBusinessRegisterShop =>
      'ব্যবসা তৈরি করুন / দোকান নিবন্ধন করুন';

  @override
  String get subscriptionActivatedTitle => 'সাবস্ক্রিপশন সক্রিয় হয়েছে!';

  @override
  String get subscriptionActivatedContent =>
      'আপনার পেমেন্ট সফল হয়েছে এবং আপনার সাবস্ক্রিপশন এখন সক্রিয়।';

  @override
  String get paymentNotProcessed => 'পেমেন্ট প্রক্রিয়া করা হয়নি';

  @override
  String get unlimitedSubscriptionPlans => 'আনলিমিটেড সাবস্ক্রিপশন প্ল্যান';

  @override
  String get unableToFetchPlanPrices =>
      'আমরা সার্ভার থেকে প্ল্যানের মূল্য আনতে পারছি না। দয়া করে পরে আবার চেষ্টা করুন।';

  @override
  String get officialVerifiedAccountSubInfo =>
      'অফিসিয়াল ভেরিফাইড অ্যাকাউন্ট: সাবস্ক্রিপশন আনলিমিটেড ক্রিয়েশন আনলক করে।';

  @override
  String get unverifiedAccountSubInfo =>
      'আনভেরিফাইড অ্যাকাউন্ট: ফ্রি সীমার বাইরে পোস্ট করতে নিচে একটি সাবস্ক্রিপশন সক্রিয় করুন!';

  @override
  String get dailyPass24Hours => 'ডেইলি পাস • ২৪ ঘণ্টা আনলিমিটেড';

  @override
  String get dailyAccessPass => 'ডেইলি অ্যাক্সেস পাস';

  @override
  String get perDay => '/ দিন';

  @override
  String get dailyPassFeature1 =>
      '২৪ ঘণ্টা আনলিমিটেড পণ্য, পরিষেবা এবং রিল পোস্টিং';

  @override
  String get dailyPassFeature2 =>
      'ফ্রি টায়ারের সীমার বাইরে অবিলম্বে পোস্ট করুন';

  @override
  String get dailyPassFeature3 => 'কোন দীর্ঘমেয়াদী অঙ্গীকারের প্রয়োজন নেই';

  @override
  String subscriptionActiveUntil(String date) {
    return 'সাবস্ক্রিপশন সক্রিয় ($date পর্যন্ত)';
  }

  @override
  String payAndActivateDailyPass(String price) {
    return 'পেমেন্ট করুন এবং ডেইলি পাস সক্রিয় করুন (₹$price / দিন)';
  }

  @override
  String get mostPopularBestValue => 'সবচেয়ে জনপ্রিয় • সেরা মান';

  @override
  String get monthlySubscription => 'মাসিক সাবস্ক্রিপশন';

  @override
  String get perMonth => '/ মাস';

  @override
  String get monthlyPassFeature1 =>
      '৩০ দিন আনলিমিটেড পণ্য, পরিষেবা এবং রিল পোস্টিং';

  @override
  String get monthlyPassFeature2 =>
      'সম্পূর্ণ ৩০ দিনের জন্য ফ্রি সীমার বাইরে তৈরি করুন';

  @override
  String get monthlyPassFeature3 => 'অগ্রাধিকার GPS সার্চ এবং ফিড প্লেসমেন্ট';

  @override
  String get monthlyPassFeature4 => 'সরাসরি গ্রাহক অর্ডার ব্যবস্থাপনা';

  @override
  String payAndSubscribeMonthly(String price) {
    return 'পেমেন্ট করুন এবং ₹$price / মাসে সাবস্ক্রাইব করুন';
  }

  @override
  String get unlimitedPlanBenefits => 'আনলিমিটেড প্ল্যানের সুবিধা';

  @override
  String get unlimitedProductCreation => 'আনলিমিটেড পণ্য তৈরি';

  @override
  String get unlimitedProductCreationSub =>
      'সীমা ছাড়াই আপনার স্টোরফ্রন্টে আনলিমিটেড পণ্য যোগ করুন এবং প্রদর্শন করুন।';

  @override
  String get unlimitedServiceCreation => 'আনলিমিটেড পরিষেবা তৈরি';

  @override
  String get unlimitedServiceCreationSub =>
      'স্থানীয় গ্রাহকদের আনলিমিটেড ব্যবসায়িক পরিষেবা তৈরি করুন এবং অফার করুন।';

  @override
  String get unlimitedReelPosting => 'আনলিমিটেড রিল পোস্টিং';

  @override
  String get unlimitedReelPostingSub =>
      'গ্রাহকদের আকর্ষণ করতে আনলিমিটেড প্রচারমূলক ভিডিও রিল পোস্ট করুন।';

  @override
  String get unlimitedOrderCreation => 'আনলিমিটেড অর্ডার তৈরি';

  @override
  String get unlimitedOrderCreationSub =>
      'আনলিমিটেড গ্রাহক অর্ডার সহজে গ্রহণ এবং পরিচালনা করুন।';

  @override
  String get unlimitedReceiptCreation => 'আনলিমিটেড রসিদ তৈরি';

  @override
  String get unlimitedReceiptCreationSub =>
      'আনলিমিটেড জিএসটি / ডিজিটাল বিক্রয় রসিদ তৈরি এবং শেয়ার করুন।';

  @override
  String get officialVerificationBadge => 'অফিসিয়াল যাচাইকরণ';

  @override
  String get businessVerificationPlan => 'ব্যবসা যাচাইকরণ প্ল্যান';

  @override
  String get officialVerificationFeatures =>
      '• অফিসিয়াল ভেরিফাইড চেকমার্ক ব্যাজ পর্যালোচনা\n• সম্পূর্ণ পরিচয়, জিএসটি/নথি এবং ভিডিও যাচাইকরণ\n• এককালীন যাচাইকরণ প্রক্রিয়াকরণ ফি';

  @override
  String get verifiedBusinessStatusSub =>
      'সফল অ্যাডমিন অনুমোদনের পর অফিসিয়াল ভেরিফাইড মার্চেন্ট স্ট্যাটাস পান।';

  @override
  String get identityEvidenceValidation => 'পরিচয় ও প্রমাণ যাচাইকরণ';

  @override
  String get identityEvidenceValidationSub =>
      'আপনার ব্যবসা নিবন্ধন, ঠিকানার প্রমাণ এবং দোকানের ভিডিও প্রমাণীকৃত করে।';

  @override
  String get trustCustomerConversion => 'বিশ্বাস এবং গ্রাহক রূপান্তর';

  @override
  String get trustCustomerConversionSub =>
      'GPS অনুসন্ধান এবং শপ প্রোফাইলে নিকটবর্তী গ্রাহকদের সাথে দৃঢ় বিশ্বাস তৈরি করুন।';

  @override
  String get verificationProcessingPolicy => 'যাচাইকরণ প্রক্রিয়াকরণ নীতি';

  @override
  String verificationPolicySub(String price) {
    return '₹$price যাচাইকরণ ফি প্রশাসনিক পর্যালোচনা এবং যাচাইকরণ কভার করে। যদি অ্যাডমিন সংশোধন করা প্রমাণের অনুরোধ করে, আপনি অতিরিক্ত চার্জ ছাড়াই নথি পুনরায় জমা দিতে পারেন।';
  }

  @override
  String get verificationProcessTitle => 'যাচাইকরণ প্রক্রিয়া';

  @override
  String get verificationStep1 => 'নির্দেশিকা এবং শর্তাবলী পর্যালোচনা করুন।';

  @override
  String verificationStep2(String price) {
    return 'Razorpay-এর মাধ্যমে ₹$price যাচাইকরণ প্রক্রিয়াকরণ ফি প্রদান করুন।';
  }

  @override
  String get verificationStep3 =>
      'ব্যবসায়িক নথি (জিএসটি/নিবন্ধন/আইডি প্রমাণ) জমা দিন।';

  @override
  String get verificationStep4 =>
      'নথি অনুমোদিত হলে, ১৫-৩০ সেকেন্ডের শপ ভিডিও আপলোড করুন।';

  @override
  String get verificationStep5 =>
      'অ্যাডমিন পর্যালোচনা এবং অফিসিয়াল ব্যবসা যাচাইকরণ ব্যাজ!';

  @override
  String get verificationGuidelinesAgreement =>
      'আমি যাচাইকরণ নির্দেশিকা পড়েছি এবং বুঝেছি। আমি অ্যাডমিন পর্যালোচনার জন্য প্রয়োজনীয় ব্যবসায়িক নথি এবং দোকানের ভিডিও জমা দিতে সম্মত।';

  @override
  String payAndContinueVerification(String price) {
    return '₹$price প্রদান করুন এবং চালিয়ে যান';
  }

  @override
  String get unverifiedBadge => 'আনভেরিফাইড';

  @override
  String get upgradePlan => 'প্ল্যান আপগ্রেড করুন ⚡';

  @override
  String get checkoutOrder => 'চেকআউট অর্ডার';

  @override
  String get selfPickup => 'সেলফ-পিকআপ 🏪';

  @override
  String get selfPickupSelectedSub =>
      'সেলফ-পিকআপ নির্বাচিত: অর্ডার সংগ্রহ করতে সরাসরি স্টোরে যান। কোনো ডেলিভারি ফি নেই! 🏪';

  @override
  String get confirmAndPlaceOrder => 'নিশ্চিত করুন এবং অর্ডার করুন 🚗💨';

  @override
  String get placePickupOrder => 'পিকআপ অর্ডার দিন 🏪';

  @override
  String get createNewReceiptAndOrder => 'নতুন রসিদ এবং অর্ডার তৈরি করুন';

  @override
  String get orderItems => 'অর্ডারের আইটেম';

  @override
  String get deliveryAddressLabel => 'ডেলিভারি ঠিকানা:';

  @override
  String get maps => 'ম্যাপস';

  @override
  String get acceptOrder => 'অর্ডার গ্রহণ করুন 🟢';

  @override
  String get rejectOrder => 'অর্ডার প্রত্যাখ্যান করুন 🔴';

  @override
  String get confirmPayment => 'পেমেন্ট নিশ্চিত করুন 🟢';

  @override
  String get cancelOrder => 'অর্ডার বাতিল করুন 🔴';

  @override
  String get markReady => 'প্রস্তুত চিহ্নিত করুন 🟢';

  @override
  String get confirmParcelReceived =>
      'পার্সেল প্রাপ্তি নিশ্চিত করুন / ডেলিভারি চিহ্নিত করুন ✅';

  @override
  String get noQrCodeOrUpiUploaded =>
      'দোকান থেকে এখনো কোনো QR কোড বা UPI আইডি আপলোড করা হয়নি।\nদয়া করে সরাসরি UPI আইডি বা ব্যক্তিগতভাবে অর্থ প্রদান করুন।';

  @override
  String get scanAndPayWithUpiApps =>
      'যেকোনো UPI অ্যাপ (GPay, PhonePe, Paytm, BHIM) দিয়ে স্ক্যান করে পেমেন্ট করুন';

  @override
  String get amountQr => 'পরিমাণ QR';

  @override
  String get pleaseUpdateUpiDetailsFirst =>
      'কাস্টম পরিমাণের QR কোড তৈরি করার আগে দয়া করে আপনার UPI ID পেমেন্টের বিবরণ আপডেট করুন।';

  @override
  String get updateUpi => 'UPI আপডেট করুন';

  @override
  String get generateAmountQr => 'পরিমাণ QR তৈরি করুন';

  @override
  String get enterCustomPayableAmount =>
      'কাস্টম প্রদেয় পরিমাণ (₹) লিখুন। এই QR স্ক্যান করলে গ্রাহকের UPI অ্যাপে সঠিক পরিমাণ স্বয়ংক্রিয়ভাবে পূর্ণ হবে।';

  @override
  String get payableAmountRupees => 'প্রদেয় পরিমাণ (₹)';

  @override
  String get generateQrCode => 'QR কোড তৈরি করুন';

  @override
  String deleteSelectedMessagesConfirm(Object count) {
    return 'আপনি কি নিশ্চিত যে আপনি $countটি নির্বাচিত বার্তা মুছতে চান?';
  }

  @override
  String deletedMessagesSuccess(Object count) {
    return '$countটি বার্তা সফলভাবে মুছে ফেলা হয়েছে!';
  }

  @override
  String selectedCount(Object count) {
    return '$countটি নির্বাচিত';
  }

  @override
  String get copySelectedMessages => 'নির্বাচিত বার্তা অনুলিপি করুন';

  @override
  String get deleteSelectedMessages => 'নির্বাচিত বার্তা মুছুন';

  @override
  String get selectMessages => 'বার্তা নির্বাচন করুন';

  @override
  String get statusUpdate => 'স্ট্যাটাস আপডেট';

  @override
  String customPaymentAmount(String amount) {
    return 'কাস্টম পেমেন্ট • ₹$amount';
  }

  @override
  String get deleteShop => 'দোকান মুছে ফেলুন';

  @override
  String get subtotal => 'সাবটোটাল';

  @override
  String get deliveryFee => 'ডেলিভারি ফি';

  @override
  String get billedTo => 'যার নামে বিল';

  @override
  String get priceHeader => 'মূল্য';

  @override
  String get totalHeader => 'মোট';

  @override
  String get qtyHeader => 'পরিমাণ';

  @override
  String get receiptNo => 'রসিদ নং:';

  @override
  String get fulfillmentLabel => 'ফুলফিলমেন্ট:';

  @override
  String get notesLabel => 'নোট:';

  @override
  String get dynamicGeneratedQrPreview => 'ডাইনামিকভাবে তৈরি কিউআর পূর্বরূপ';

  @override
  String get pleaseEnterValidUpiFirst =>
      'অনুগ্রহ করে প্রথমে একটি বৈধ UPI ID দিন।';

  @override
  String get refreshQrCode => 'QR কোড রিফ্রেশ করুন';

  @override
  String get gotIt => 'বুঝেছি';

  @override
  String get openingTime => 'খোলার সময়';

  @override
  String get closingTime => 'বন্ধের সময়';

  @override
  String get acceptingCustomerOrders => 'গ্রাহকের অর্ডার গ্রহণ করা হচ্ছে';

  @override
  String get turnOnAcceptOrdersSub =>
      'অ্যাপের মাধ্যমে গ্রাহকের অর্ডার নিতে অন করুন।';

  @override
  String get autoOperationalStatus => 'স্বয়ংক্রিয় অপারেশনাল স্ট্যাটাস';

  @override
  String get openNow => 'এখন খোলা';

  @override
  String get visitStorefront => 'স্টোরফ্রন্ট ভিজিট করুন';

  @override
  String get removeLogo => 'লোগো সরান';

  @override
  String get stockAvailabilityStatus => 'স্টক প্রাপ্যতা স্থিতি';

  @override
  String get qualityTier => 'গুণমান স্তর';

  @override
  String get displayBadge => 'ডিসপ্লে ব্যাজ';

  @override
  String get suggestionTag => 'পরামর্শ ট্যাগ';

  @override
  String get customDurationClock => 'কাস্টম সময়কাল ঘড়ি';

  @override
  String get setDuration => 'সময়কাল নির্ধারণ করুন';

  @override
  String get setCustomTimeRequired =>
      'এই পরিষেবার জন্য প্রয়োজনীয় কাস্টম সময় সেট করুন:';

  @override
  String get deleteStatusTitle => 'স্ট্যাটাস মুছে ফেলবেন?';

  @override
  String get deleteStatusConfirm =>
      'আপনি কি নিশ্চিত যে আপনার লাইভ স্ট্যাটাস সরাতে চান?';

  @override
  String get dailyStatusRemoved => 'দৈনিক স্ট্যাটাস সরানো হয়েছে';

  @override
  String get applyTextToCanvas => 'ক্যানভাসে টেক্সট প্রয়োগ করুন';

  @override
  String get fontStyle => 'ফন্ট স্টাইল:';

  @override
  String get textColor => 'টেক্সটের রঙ:';

  @override
  String get textBackgroundTag => 'টেক্সট ব্যাকগ্রাউন্ড ট্যাগ:';

  @override
  String get pleaseEnterStatusOrPhoto =>
      'অনুগ্রহ করে স্ট্যাটাস লিখুন বা ফটো সংযুক্ত করুন';

  @override
  String get dailyStatusPublished =>
      'দৈনিক স্ট্যাটাস প্রকাশিত হয়েছে! অ্যানিমেটেড রিং সক্রিয় হয়েছে।';
}
