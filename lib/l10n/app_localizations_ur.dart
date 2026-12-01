// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get otp => 'او ٹی پی';

  @override
  String get today => 'آج';

  @override
  String get yesterday => 'کل';

  @override
  String get buyProduct => 'پروڈکٹ خریدیں';

  @override
  String get bookService => 'سروس بک کریں';

  @override
  String get justNow => 'ابھی ابھی';

  @override
  String mAgo(int count) {
    return '$count منٹ پہلے';
  }

  @override
  String hAgo(int count) {
    return '$count گھنٹے پہلے';
  }

  @override
  String get buyNow => 'ابھی خریدیں';

  @override
  String get watchNow => 'ابھی دیکھیں';

  @override
  String get trackOrder => 'آرڈر ٹریک کریں';

  @override
  String get dismiss => 'نظر انداز کریں';

  @override
  String get login => 'لاگ ان';

  @override
  String get logout => 'لاگ آؤٹ';

  @override
  String get save => 'محفوظ کریں';

  @override
  String saveSomething(String name) {
    return 'محفوظ کریں $name';
  }

  @override
  String get search => 'تلاش کریں';

  @override
  String get home => 'ہوم';

  @override
  String get settings => 'ترتیبات';

  @override
  String get notifications => 'اطلاعات';

  @override
  String get profile => 'پروفائل';

  @override
  String get followers => 'فالوورز';

  @override
  String get following => 'فالو کر رہے ہیں';

  @override
  String get follow => 'فالو کریں';

  @override
  String get viewShop => 'دکان دیکھیں';

  @override
  String get addProduct => 'پروڈکٹ شامل کریں';

  @override
  String get editProduct => 'پروڈکٹ میں ترمیم کریں';

  @override
  String get addReel => 'ریل شامل کریں';

  @override
  String get editReel => 'ریل میں ترمیم کریں';

  @override
  String get addService => 'سروس شامل کریں';

  @override
  String get editService => 'سروس میں ترمیم کریں';

  @override
  String get chat => 'چیٹ';

  @override
  String get orders => 'آرڈرز';

  @override
  String get dashboard => 'ڈیش بورڈ';

  @override
  String get reels => 'ریلز';

  @override
  String get services => 'خدمات';

  @override
  String get products => 'مصنوعات';

  @override
  String get shops => 'دکانیں';

  @override
  String get electronics => 'الیکٹرانکس';

  @override
  String get groceries => 'گروسری';

  @override
  String get vegetables => 'سبزیاں';

  @override
  String get fruits => 'پھل';

  @override
  String get dairy => 'ڈیری';

  @override
  String get bakery => 'بیکری';

  @override
  String get medicines => 'ادویات';

  @override
  String get fashion => 'فیشن';

  @override
  String get homeAppliances => 'گھریلو سامان';

  @override
  String get repairs => 'مرمت';

  @override
  String get cancel => 'منسوخ کریں';

  @override
  String get delete => 'ختم کریں';

  @override
  String get copy => 'کاپی کریں';

  @override
  String get retry => 'دوبارہ کوشش کریں';

  @override
  String get loading => 'لوڈ ہو رہا ہے...';

  @override
  String get pleaseWait => 'براہ کرم انتظار کریں';

  @override
  String get fetchingData => 'ڈیٹا حاصل کیا جا رہا ہے...';

  @override
  String get processing => 'پروسیسنگ ہو رہی ہے...';

  @override
  String get uploading => 'اپ لوڈ ہو رہا ہے...';

  @override
  String get downloading => 'ڈاؤن لوڈ ہو رہا ہے...';

  @override
  String get searching => 'تلاش ہو رہی ہے...';

  @override
  String get creatingShop => 'دکان بنائی جا رہی ہے...';

  @override
  String get creatingProduct => 'پروڈکٹ بنائی جا رہی ہے...';

  @override
  String get saving => 'محفوظ ہو رہا ہے...';

  @override
  String get updating => 'اپ ڈیٹ ہو رہا ہے...';

  @override
  String get deleting => 'حذف ہو رہا ہے...';

  @override
  String get noDataFound => 'کوئی ڈیٹا نہیں ملا';

  @override
  String get somethingWentWrong => 'کچھ غلط ہو گیا';

  @override
  String get successfullyUpdated => 'کامیابی سے اپ ڈیٹ ہو گیا';

  @override
  String hello(String name) {
    return 'ہیلو $name';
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
      other: '$countString فالوورز',
      one: '1 فالوور',
      zero: 'کوئی فالوور نہیں',
    );
    return '$_temp0';
  }

  @override
  String get productName => 'پروڈکٹ کا نام';

  @override
  String get quantity => 'مقدار';

  @override
  String get unit => 'یونٹ';

  @override
  String get username => 'صارف کا نام';

  @override
  String get email => 'ای میل';

  @override
  String get password => 'پاس ورڈ';

  @override
  String get confirmPassword => 'پاس ورڈ کی تصدیق کریں';

  @override
  String get createAccount => 'اکاؤنٹ بنائیں';

  @override
  String get alreadyHaveAccount => 'پہلے سے اکاؤنٹ ہے؟ سائن ان کریں';

  @override
  String get verification => 'تصدیق';

  @override
  String get registration => 'رجسٹریشن';

  @override
  String get otpSent => 'او ٹی پی ای میل پر بھیج دیا گیا ہے';

  @override
  String get verify => 'تصدیق کریں';

  @override
  String get editDetails => 'تفصیلات میں ترمیم کریں';

  @override
  String get forgotPassword => 'پاس ورڈ بھول گئے؟';

  @override
  String get sendResetCode => 'ری سیٹ کوڈ بھیجیں';

  @override
  String get otpCode => 'او ٹی پی کوڈ';

  @override
  String get selectLanguage => 'زبان منتخب کریں';

  @override
  String get shoppingCart => 'شاپنگ کارٹ';

  @override
  String get startShopping => 'شاپنگ شروع کریں';

  @override
  String get totalAmount => 'کل رقم';

  @override
  String get deliveryAddress => 'ڈیلیوری کا پتہ';

  @override
  String get placeOrder => 'آرڈر دیں';

  @override
  String get clearCart => 'کارٹ صاف کریں';

  @override
  String get createShoppingList => 'شاپنگ لسٹ بنائیں';

  @override
  String get manualEntry => 'دستی اندراج';

  @override
  String get qty => 'مقدار';

  @override
  String get addItem => 'آئٹم شامل کریں';

  @override
  String get editItem => 'آئٹم میں ترمیم کریں';

  @override
  String get update => 'اپ ڈیٹ کریں';

  @override
  String get viewProfile => 'پروفائل دیکھیں';

  @override
  String get blockUser => 'صارف کو بلاک کریں';

  @override
  String get clearChat => 'چیٹ صاف کریں';

  @override
  String get savedMessages => 'محفوظ شدہ پیغامات';

  @override
  String get galleryVideo => 'گیلری ویڈیو';

  @override
  String get galleryImageTest => 'گیلری امیج ٹیسٹ';

  @override
  String get cloudinaryUploadTest => 'کلاؤڈ نری اپ لوڈ ٹیسٹ';

  @override
  String get cropImage => 'تصویر کراپ کریں';

  @override
  String get sessionExpired => 'سیشن ختم ہو گیا ہے';

  @override
  String get appRecovery => 'ایپ ریکوری';

  @override
  String get nearbyLocation => 'قریبی مقام';

  @override
  String get refreshFeed => 'فیڈ ریفریش کریں';

  @override
  String get retryNow => 'ابھی دوبارہ کوشش کریں';

  @override
  String get notificationOrder => 'آرڈر';

  @override
  String get notificationChat => 'چیٹ';

  @override
  String get notificationShop => 'دکان';

  @override
  String get notificationProduct => 'پروڈکٹ';

  @override
  String get notificationReel => 'ریل';

  @override
  String get notificationService => 'سروس';

  @override
  String notificationFollow(String name) {
    return '$name نے آپ کو فالو کرنا شروع کیا';
  }

  @override
  String get notificationAdmin => 'ایڈمن';

  @override
  String get notificationSystem => 'سسٹم';

  @override
  String get notificationPromotion => 'پروموشن';

  @override
  String get notificationShopCreated => 'دکان بنا دی گئی';

  @override
  String get notificationShopOpened => 'دکان کھل گئی';

  @override
  String get notificationShopClosed => 'دکان بند ہو گئی';

  @override
  String get notificationProductHidden => 'پروڈکٹ چھپا دی گئی';

  @override
  String get notificationProductOutOfStock => 'اسٹاک ختم';

  @override
  String get notificationProductBackInStock => 'اسٹاک میں واپس';

  @override
  String get notificationNewService => 'نئی سروس';

  @override
  String get notificationServiceUnavailable => 'سروس دستیاب نہیں ہے';

  @override
  String get notificationServiceAvailable => 'سروس دستیاب ہے';

  @override
  String get notificationNewReel => 'نئی ریل';

  @override
  String get notificationReelFeatured => 'ریل فیچر کی گئی';

  @override
  String get notificationReelUpdated => 'ریل اپ ڈیٹ کی گئی';

  @override
  String get notificationChatMessage => 'نیا پیغام';

  @override
  String get notificationChatSharedShop => 'دکان شیئر کی گئی';

  @override
  String get notificationChatSharedProduct => 'پروڈکٹ شیئر کی گئی';

  @override
  String get notificationChatSharedService => 'سروس شیئر کی گئی';

  @override
  String get notificationChatSharedReel => 'ریل شیئر کی گئی';

  @override
  String get notificationOrderCreated => 'آرڈر دے دیا گیا';

  @override
  String get notificationOrderAccepted => 'آرڈر قبول کر لیا گیا';

  @override
  String get notificationOrderCompleted => 'آرڈر مکمل ہو گیا';

  @override
  String get notificationOrderCancelled => 'آرڈر منسوخ کر دیا گیا ہے';

  @override
  String notificationNewProductMessage(String productName, String price) {
    return '$productName @ ₹$price';
  }

  @override
  String get loginFailed => 'لاگ ان ناکام رہا';

  @override
  String get registrationFailed => 'رجسٹریشن ناکام رہی';

  @override
  String get required => 'ضروری ہے';

  @override
  String get invalid => 'غلط';

  @override
  String get min8Chars => 'کم از کم 8 حروف';

  @override
  String get cartEmpty => 'آپ کی کارٹ خالی ہے';

  @override
  String get shop => 'دکان';

  @override
  String get addNote => 'نوٹ شامل کریں (اختیاری)';

  @override
  String get orderPlacedSuccess => 'آرڈر کامیابی سے دے دیا گیا!';

  @override
  String get orderFailed => 'آرڈر دینے میں ناکامی';

  @override
  String get enterAddress => 'براہ کرم ڈیلیوری کا پتہ درج کریں';

  @override
  String get changeLogo => 'لوگو تبدیل کریں';

  @override
  String get changeEmail => 'ای میل تبدیل کریں';

  @override
  String get changePassword => 'پاس ورڈ تبدیل کریں';

  @override
  String get viewAnalytics => 'تجزیات دیکھیں';

  @override
  String get manageShop => 'دکان کا انتظام کریں';

  @override
  String get createShop => 'دکان بنائیں';

  @override
  String get yourReels => 'آپ کی ریلز';

  @override
  String get yourOrders => 'آپ کے آرڈرز';

  @override
  String get yourProducts => 'آپ کی مصنوعات';

  @override
  String get yourServices => 'آپ کی خدمات';

  @override
  String get language => 'زبان';

  @override
  String get developerTools => 'ڈویلپر ٹولز';

  @override
  String get deleteAccount => 'اکاؤنٹ ختم کریں';

  @override
  String get signOut => 'سائن آؤٹ';

  @override
  String get cameraNotSupported => 'ویب پر کیمرہ سپورٹ نہیں کرتا';

  @override
  String get failedToSaveProduct => 'پروڈکٹ محفوظ کرنے میں ناکامی';

  @override
  String get priceWithCurrency => 'قیمت (₹)';

  @override
  String priceDisplay(String price) {
    return '₹$price';
  }

  @override
  String get errorPickingImage => 'تصویر منتخب کرنے میں غلطی';

  @override
  String get errorPickingVideo => 'ویڈیو منتخب کرنے میں غلطی';

  @override
  String get pageNotFound => 'صفحہ نہیں ملا';

  @override
  String get goHome => 'ہوم پر جائیں';

  @override
  String get noData => 'کوئی ڈیٹا نہیں ہے';

  @override
  String get ok => 'ٹھیک ہے';

  @override
  String get stayInApp => 'ایپ میں رہیں';

  @override
  String get openWebVersion => 'ویب ورژن کھولیں';

  @override
  String get locationUpdated => 'مقام کامیابی سے اپ ڈیٹ ہو گیا';

  @override
  String get refreshingFeed => 'فیڈ ریفریش ہو رہی ہے...';

  @override
  String get feedUpdated => 'فیڈ اپ ڈیٹ ہو گئی!';

  @override
  String addedToCart(String name) {
    return '$name کارٹ میں شامل کر دیا گیا';
  }

  @override
  String get passwordsDoNotMatch => 'پاس ورڈ مطابقت نہیں رکھتے';

  @override
  String get otpSentEmail => 'او ٹی پی آپ کی ای میل پر بھیج دیا گیا ہے';

  @override
  String get otpExact6Digits => 'او ٹی پی ٹھیک 6 ہندسوں کا ہونا چاہیے';

  @override
  String get copiedToClipboard => 'کلپ بورڈ پر کاپی ہو گیا';

  @override
  String get contactInfo => 'رابطے کی معلومات';

  @override
  String get direction => 'سمت';

  @override
  String distanceKm(String distance) {
    return '$distance کلومیٹر';
  }

  @override
  String get about => 'بارے میں';

  @override
  String get markAllAsRead => 'تمام کو پڑھا ہوا قرار دیں';

  @override
  String get noNotifications => 'ابھی تک کوئی اطلاع نہیں ہے';

  @override
  String get activityLog => 'سرگرمیوں کا لاگ';

  @override
  String get noActivity => 'ابھی تک کوئی سرگرمی نہیں ہے';

  @override
  String get accept => 'قبول کریں';

  @override
  String get reject => 'مسترد کریں';

  @override
  String get startPreparing => 'تیاری شروع کریں';

  @override
  String get readyForDelivery => 'ڈیلیوری کے لیے تیار';

  @override
  String get markDelivered => 'ڈیلیور ہو گیا';

  @override
  String get newReel => 'نئی ریل';

  @override
  String get shopTimings => 'دکان کے اوقات';

  @override
  String get opening => 'کھلنے کا وقت';

  @override
  String get closing => 'بند ہونے کا وقت';

  @override
  String get fetchingLocation => 'مقام حاصل کیا جا رہا ہے...';

  @override
  String get nearbyShops => 'قریبی دکانیں';

  @override
  String get noShopsNearby => 'قریبی کوئی دکان نہیں ملی';

  @override
  String get exploreMore => 'مزید دریافت کریں';

  @override
  String get muteNotifications => 'اطلاعات خاموش کریں';

  @override
  String get mediaLinksDocs => 'میڈیا، لنکس اور دستاویزات';

  @override
  String get starredMessages => 'اسٹار شدہ پیغامات';

  @override
  String get reportUser => 'صارف کی رپورٹ کریں';

  @override
  String get reportContent => 'مواد کی رپورٹ کریں';

  @override
  String get whyReporting => 'آپ اس کی رپورٹ کیوں کر رہے ہیں؟';

  @override
  String get additionalDetailsOptional => 'مزید تفصیلات (اختیاری)';

  @override
  String get reportSubmittedSuccessfully => 'رپورٹ کامیابی سے جمع کر دی گئی';

  @override
  String get deleteChat => 'چیٹ ختم کریں';

  @override
  String get successful => 'کامیاب';

  @override
  String get replyingTo => 'جواب دے رہے ہیں';

  @override
  String get explore => 'دریافت کریں';

  @override
  String get messages => 'پیغامات';

  @override
  String get unread => 'ان پڑھ';

  @override
  String get favorites => 'پسندیدہ';

  @override
  String get all => 'تمام';

  @override
  String get business => 'کاروبار';

  @override
  String get noMessagesYet => 'ابھی تک کوئی پیغام نہیں ہے';

  @override
  String get startConversation =>
      'بات چیت شروع کرنے کے لیے کسی دکان یا صارف کو تلاش کریں۔';

  @override
  String get searchPeopleMessages => 'لوگوں یا پیغامات کو تلاش کریں';

  @override
  String get typing => 'ٹائپ کر رہا ہے...';

  @override
  String get online => 'آن لائن';

  @override
  String get failedToSaveService => 'سروس محفوظ کرنے میں ناکامی';

  @override
  String get promoVideo => 'پرومو ویڈیو';

  @override
  String get serviceName => 'سروس کا نام';

  @override
  String get duration => 'دورانیہ';

  @override
  String get suggestions => 'تجاویز';

  @override
  String get badges => 'بیجز';

  @override
  String get offline => 'آف لائن';

  @override
  String lastSeen(String time) {
    return 'آخری بار دیکھا گیا $time';
  }

  @override
  String get seen => 'دیکھا گیا';

  @override
  String get delivered => 'ڈیلیور ہو گیا';

  @override
  String get sending => 'بھیجا جا رہا ہے...';

  @override
  String get reply => 'جواب دیں';

  @override
  String get forward => 'آگے بھیجیں';

  @override
  String get searchMessages => 'پیغامات تلاش کریں';

  @override
  String get media => 'میڈیا';

  @override
  String get documents => 'دستاویزات';

  @override
  String get camera => 'کیمرہ';

  @override
  String get gallery => 'گیلری';

  @override
  String get validationRequired => 'یہ فیلڈ ضروری ہے';

  @override
  String get validationInvalidEmail => 'غلط ای میل';

  @override
  String get validationInvalidPhone => 'غلط فون نمبر';

  @override
  String get validationPasswordShort => 'پاس ورڈ بہت چھوٹا ہے';

  @override
  String get validationNameRequired => 'نام ضروری ہے';

  @override
  String get validationSelectCategory => 'زمرہ منتخب کریں';

  @override
  String get validationSelectLocation => 'مقام منتخب کریں';

  @override
  String get validationEnterQuantity => 'مقدار درج کریں';

  @override
  String get validationEnterPrice => 'قیمت درج کریں';

  @override
  String get errorNetwork => 'نیٹ ورک کی غلطی';

  @override
  String get errorUnauthorized => 'غیر مجاز';

  @override
  String get errorServerOffline =>
      'سرور آف لائن ہے۔ ہم دوبارہ منسلک ہونے کی کوشش کر رہے ہیں...';

  @override
  String get errorTimeout => 'درخواست کا وقت ختم ہو گیا';

  @override
  String get errorConnection =>
      'انٹرنیٹ کنکشن نہیں ہے یا سرور تک رسائی ممکن نہیں ہے';

  @override
  String get errorUserNotFound => 'صارف نہیں ملا';

  @override
  String get errorInvalidOtp => 'غلط او ٹی پی';

  @override
  String get errorShopClosed => 'دکان فی الحال بند ہے';

  @override
  String get errorOutOfStock => 'اسٹاک ختم ہو گیا ہے';

  @override
  String get errorInvalidCredentials => 'غلط ای میل یا پاس ورڈ';

  @override
  String get errorEmailExists => 'ای میل پہلے سے موجود ہے';

  @override
  String get errorWeakPassword => 'پاس ورڈ بہت کمزور ہے';

  @override
  String get errorPermissionDenied => 'اجازت نہیں ہے';

  @override
  String get errorNotFound => 'وسیلہ نہیں ملا';

  @override
  String get errorInternal => 'اندرونی سرور کی غلطی';

  @override
  String notificationNewMessage(String name) {
    return '$name کی طرف سے نیا پیغام';
  }

  @override
  String notificationNewProduct(String shopName) {
    return '$shopName نے ایک نئی پروڈکٹ شامل کی';
  }

  @override
  String get notificationOrderReceived => 'نیا آرڈر موصول ہوا!';

  @override
  String get notificationOrderConfirmed => 'آپ کے آرڈر کی تصدیق ہو گئی ہے';

  @override
  String get notificationPaymentSuccess => 'ادائیگی کامیاب رہی';

  @override
  String get cameraNotSupportedOnWeb =>
      'ویب پر کیمرہ سپورٹ نہیں کرتا۔ براہ کرم فزیکل ڈیوائس پر ٹیسٹ کریں۔';

  @override
  String errorUsingCamera(String error) {
    return 'کیمرہ استعمال کرنے میں غلطی: $error';
  }

  @override
  String get scanner => 'اسکینر';

  @override
  String get updateGpsLocation => 'GPS مقام اپ ڈیٹ کریں';

  @override
  String get nearby => 'قریب';

  @override
  String updateFailed(String error) {
    return 'اپ ڈیٹ ناکام رہی: $error';
  }

  @override
  String errorWithDetails(String error) {
    return 'غلطی: $error';
  }

  @override
  String get confirmClearCart => 'کیا آپ واقعی تمام اشیاء ختم کرنا چاہتے ہیں؟';

  @override
  String addedToCartSuccess(String name) {
    return '$name کارٹ میں شامل کر دیا گیا!';
  }

  @override
  String failedToAddToCart(String error) {
    return 'کارٹ میں شامل کرنے میں ناکامی: $error';
  }

  @override
  String failedToUpdateQuantity(String error) {
    return 'مقدار اپ ڈیٹ کرنے میں ناکامی: $error';
  }

  @override
  String get downloadStarted => 'ڈاؤن لوڈ شروع ہو گیا...';

  @override
  String sharedTo(String name) {
    return '$name کو شیئر کیا گیا';
  }

  @override
  String get shareToChat => 'چیٹ پر شیئر کریں';

  @override
  String get send => 'بھیجیں';

  @override
  String get viewReel => 'ریل دیکھیں';

  @override
  String get reportReel => 'ریل کی رپورٹ کریں';

  @override
  String get saveReel => 'ریل محفوظ کریں';

  @override
  String get editReelPost => 'ریل پوسٹ میں ترمیم کریں';

  @override
  String get whoCanComment => 'آپ کی پوسٹ پر کون تبصرہ کر سکتا ہے؟';

  @override
  String get editPrivacy => 'رازداری میں ترمیم کریں';

  @override
  String get moveToArchive => 'آرکائیو میں منتقل کریں';

  @override
  String get moveToTrash => 'کوڑے دان میں منتقل کریں';

  @override
  String get trashDeletionNotice =>
      'آپ کے کوڑے دان میں موجود اشیاء 30 دن کے بعد حذف کر دی جاتی ہیں۔';

  @override
  String get turnOffStars => 'اس پوسٹ کے لیے ستارے بند کریں';

  @override
  String get turnOffNotifications => 'اس پوسٹ کے لیے اطلاعات بند کریں';

  @override
  String get copyLink => 'لنک کاپی کریں';

  @override
  String get sharePartnershipCode => 'پارٹنرشپ اشتہاری کوڈ شیئر کریں';

  @override
  String get locatoCreator => 'Dhondoo To تخلیق کار';

  @override
  String get viewProduct => 'پروڈکٹ دیکھیں';

  @override
  String get cameraTest => 'کیمرہ ٹیسٹ';

  @override
  String get openCamera => 'کیمرہ کھولیں';

  @override
  String get imagePreviewNotAvailable =>
      'ویب پر تصویر کا پیش نظارہ دستیاب نہیں ہے';

  @override
  String get metadata => 'میٹا ڈیٹا';

  @override
  String get retakePhoto => 'دوبارہ تصویر لیں';

  @override
  String get capturePhoto => 'تصویر لیں';

  @override
  String get recordVideo => 'ویڈیو ریکارڈ کریں';

  @override
  String get retake => 'دوبارہ لیں';

  @override
  String get upload => 'اپ لوڈ کریں';

  @override
  String get uploadingToCloudinary => 'Cloudinary پر اپ لوڈ ہو رہا ہے...';

  @override
  String get uploadResult => 'اپ لوڈ کا نتیجہ';

  @override
  String get startNewTest => 'نیا ٹیسٹ شروع کریں';

  @override
  String get mediaDiagnostics => 'میڈیا تشخیص';

  @override
  String get permissionsStatus => 'اجازت کی حیثیت';

  @override
  String get deviceInformation => 'ڈیوائس کی معلومات';

  @override
  String get refreshDiagnostics => 'ریفریش کریں';

  @override
  String get reset => 'ری سیٹ';

  @override
  String get videoRecordingTest => 'ویڈیو ریکارڈنگ ٹیسٹ';

  @override
  String get recordAgain => 'دوبارہ ریکارڈ کریں';

  @override
  String get notificationSettings => 'اطلاعات کی ترتیبات';

  @override
  String get alerts => 'الرٹس';

  @override
  String get orderNotifications => 'آرڈر کی اطلاعات';

  @override
  String get orderNotificationsSub => 'آپ کے آرڈرز کے بارے میں اپ ڈیٹس';

  @override
  String get chatNotifications => 'چیٹ کی اطلاعات';

  @override
  String get chatNotificationsSub => 'دکانوں اور صارفین کے براہ راست پیغامات';

  @override
  String get reelNotifications => 'ریل کی اطلاعات';

  @override
  String get reelNotificationsSub =>
      'ان چینلز کی نئی ریلز جنہیں آپ فالو کرتے ہیں';

  @override
  String get shopping => 'شاپنگ';

  @override
  String get productUpdates => 'پروڈکٹ اپ ڈیٹس';

  @override
  String get productUpdatesSub => 'قیمتوں میں کمی اور نئی آمد';

  @override
  String get shopUpdates => 'دکان کی اپ ڈیٹس';

  @override
  String get shopUpdatesSub => 'دکانوں کی جانب سے اعلانات';

  @override
  String get other => 'دیگر';

  @override
  String get promotions => 'پروموشنز';

  @override
  String get promotionsSub => 'خصوصی پیشکشیں اور رعایتیں';

  @override
  String get followersNotification => 'فالوور کی اطلاعات';

  @override
  String get followersNotificationSub => 'جب کوئی آپ کو فالو کرے';

  @override
  String get adminMessages => 'ایڈمن پیغامات';

  @override
  String get adminMessagesSub => 'Dhondoo To کی جانب سے اہم اپ ڈیٹس';

  @override
  String get markAsRead => 'پڑھا ہوا قرار دیں';

  @override
  String get total => 'کل';

  @override
  String get comments => 'تبصرے';

  @override
  String get noCommentsYet => 'ریل کے تبصرے یہاں نظر آئیں گے';

  @override
  String get failedToPostReel => 'ریل پوسٹ کرنے میں ناکامی';

  @override
  String get selectVideo => 'ویڈیو منتخب کریں';

  @override
  String get thumbnail => 'تھمب نیل';

  @override
  String get writeCaption => 'کیپشن لکھیں...';

  @override
  String get category => 'زمرہ';

  @override
  String get share => 'شیئر کریں';

  @override
  String get noShareOptions => 'شیئرنگ کے اختیارات یہاں نظر آئیں گے';

  @override
  String get reelLinkCopied => 'ریل کا لنک کاپی ہو گیا!';

  @override
  String get linkCopied => 'لنک کاپی ہو گیا!';

  @override
  String get logoUpdated => 'لوگو کامیابی سے اپ ڈیٹ ہو گیا';

  @override
  String failedToUpdateLogo(String error) {
    return 'لوگو اپ ڈیٹ کرنے میں ناکامی: $error';
  }

  @override
  String get bannerUpdated => 'بینر کامیابی سے اپ ڈیٹ ہو گیا';

  @override
  String failedToUpdateBanner(String error) {
    return 'بینر اپ ڈیٹ کرنے میں ناکامی: $error';
  }

  @override
  String get themeModeSystem => 'تھیم سسٹم کی ترتیبات کے مطابق رہے گی';

  @override
  String errorLoadingAccount(String error) {
    return 'اکاؤنٹ لوڈ کرنے میں غلطی: $error';
  }

  @override
  String failedToUpdateEmail(String error) {
    return 'ای میل اپ ڈیٹ کرنے میں ناکامی: $error';
  }

  @override
  String get confirmDeleteAccount =>
      'کیا آپ واقعی اپنا اکاؤنٹ ختم کرنا چاہتے ہیں؟ یہ عمل مستقل ہے۔';

  @override
  String get createShopFirst => 'پہلے آپ کو اپنی دکان بنانی ہوگی';

  @override
  String get fillRequiredFields => 'ضروری خانوں کو پُر کریں';

  @override
  String get productImages => 'مصنوعات کی تصاویر';

  @override
  String get videoAndCaptionRequired => 'ویڈیو اور کیپشن ضروری ہیں';

  @override
  String get mediaAssets => 'میڈیا اثاثے';

  @override
  String get locationPermissionRequired =>
      'دکان بنانے کے لیے براہ کرم مقام کی اجازت دیں';

  @override
  String get shopDetails => 'دکان کی تفصیلات';

  @override
  String get addressInformation => 'پتے کی معلومات';

  @override
  String get operationalSettings => 'آپریشنل ترتیبات';

  @override
  String get open => 'کھلا ہے';

  @override
  String get closed => 'بند ہے';

  @override
  String get autoTimeBased => 'آٹو (وقت کی بنیاد پر)';

  @override
  String get acceptingOrders => 'آرڈرز قبول کر رہے ہیں';

  @override
  String get allowPlaceOrders => 'صارفین کو آرڈر دینے کی اجازت دیں';

  @override
  String get autoMode => 'آٹو موڈ';

  @override
  String get autoModeDescription => 'وقت کے مطابق کھولیں/بند کریں';

  @override
  String get location => 'مقام';

  @override
  String get moreFromThisShop => 'اس دکان سے مزید';

  @override
  String get noOtherItems => 'کوئی اور آئٹم نہیں ہے۔';

  @override
  String get storeClosedOrderingDisabled =>
      'آرڈر دینا غیر فعال ہے۔ دکان بند ہے۔';

  @override
  String get moreFromThisProvider => 'اس فراہم کنندہ سے مزید';

  @override
  String get noDescription => 'کوئی تفصیل فراہم نہیں کی گئی۔';

  @override
  String get description => 'تفصیل';

  @override
  String get myShopQr => 'میری دکان کا QR';

  @override
  String get myOrdersBuying => 'میرے آرڈرز (خریداری)';

  @override
  String get yourOrdersSelling => 'آپ کے آرڈرز (فروخت)';

  @override
  String get noOrdersReceived => 'ابھی تک کوئی آرڈر موصول نہیں ہوا۔';

  @override
  String get noOrdersYet => 'آپ کا ابھی تک کوئی آرڈر نہیں ہے۔';

  @override
  String get seller => 'بیچنے والا';

  @override
  String get customer => 'گاہک';

  @override
  String get orderRequested => 'درخواست کی گئی';

  @override
  String get orderAccepted => 'قبول کر لیا گیا';

  @override
  String get orderPreparing => 'تیار کیا جا رہا ہے';

  @override
  String get orderReady => 'تیار ہے';

  @override
  String get orderDelivered => 'ڈیلیور کر دیا گیا';

  @override
  String get orderCancelled => 'منسوخ کر دیا گیا';

  @override
  String get orderRejected => 'مسترد کر دیا گیا';

  @override
  String qrCodeSaved(String path) {
    return 'QR کوڈ $path پر محفوظ کر لیا گیا';
  }

  @override
  String get download => 'ڈاؤن لوڈ';

  @override
  String get createListManually => 'دستی طور پر فہرست بنائیں';

  @override
  String get productNameExample => 'مثلاً دودھ';

  @override
  String get unitExample => 'مثلاً کلو، عدد، پیکٹ';

  @override
  String get unitKg => 'کلو';

  @override
  String get unitGm => 'گرام';

  @override
  String get unitMl => 'ملی لیٹر';

  @override
  String get unitLtr => 'لیٹر';

  @override
  String get unitPcs => 'عدد';

  @override
  String get unitPkt => 'پیکٹ';

  @override
  String get noItemsAddedYet => 'ابھی تک کوئی آئٹم شامل نہیں کیا گیا';

  @override
  String get confirmList => 'فہرست کی تصدیق کریں';

  @override
  String get reviewList => 'فہرست کا جائزہ لیں';

  @override
  String get reviews => 'جائزے';

  @override
  String get noReviewsYet =>
      'ابھی تک کوئی جائزہ نہیں ہے۔ اپنے خیالات شیئر کرنے والے پہلے بنیں!';

  @override
  String get writeReview => 'جائزہ لکھیں';

  @override
  String get shareExperience => 'اپنا تجربہ شیئر کریں...';

  @override
  String get submitReview => 'جائزہ جمع کریں';

  @override
  String get submitReport => 'رپورٹ جمع کریں';

  @override
  String get testKey => 'ٹیسٹ';

  @override
  String get reviewSubmitted => 'جائزہ جمع کر دیا گیا!';

  @override
  String get anonymous => 'گمنام';

  @override
  String get matchingProducts => 'مطابقت رکھنے والی مصنوعات';

  @override
  String get noItemsInList => 'آپ کی فہرست میں کوئی آئٹم نہیں ہے';

  @override
  String get noMatchesFoundNearby => 'قریب میں کچھ نہیں ملا';

  @override
  String shareProductText(String title, String price) {
    return 'Dhondoo To پر ₹$price میں یہ $title دیکھیں!';
  }

  @override
  String get pleaseLoginToComment => 'تبصرہ کرنے کے لیے براہ کرم لاگ ان کریں';

  @override
  String get addComment => 'تبصرہ شامل کریں...';

  @override
  String get noCommentsYetBeFirst =>
      'ابھی تک کوئی تبصرہ نہیں ہے۔ تبصرہ کرنے والے پہلے بنیں!';

  @override
  String get review => 'جائزہ';

  @override
  String get report => 'رپورٹ';

  @override
  String get addToCart => 'کارٹ میں شامل کریں';

  @override
  String bookingDisabledStoreClosed(String status) {
    return 'آرڈر دینا غیر فعال ہے۔ دکان فی الحال $status ہے';
  }

  @override
  String get stockStatus => 'اسٹاک کی حیثیت';

  @override
  String get visibility => 'مرئی ہونا';

  @override
  String get orderType => 'آرڈر کی قسم';

  @override
  String get quality => 'معیار';

  @override
  String get available => 'دستیاب';

  @override
  String get lowStock => 'اسٹاک کم ہے';

  @override
  String get outOfStock => 'اسٹاک ختم';

  @override
  String get public => 'عوامی';

  @override
  String get private => 'نجی';

  @override
  String get hidden => 'چھپا ہوا';

  @override
  String get preOrder => 'پری آرڈر';

  @override
  String get standard => 'معیاری';

  @override
  String get premium => 'پریمیم';

  @override
  String get luxury => 'لگژری';

  @override
  String get recommended => 'تجویز کردہ';

  @override
  String get new_badge => 'نیا';

  @override
  String get low_stock => 'کم اسٹاک';

  @override
  String get thisWeek => 'اس ہفتے';

  @override
  String get older => 'پرانا';

  @override
  String get messageDeleted => 'پیغام حذف کر دیا گیا';

  @override
  String get english => 'انگریزی';

  @override
  String get hindi => 'ہندی';

  @override
  String get bengali => 'بنگالی';

  @override
  String get marathi => 'مراٹھی';

  @override
  String get tamil => 'تامل';

  @override
  String get telugu => 'تیلگو';

  @override
  String get kannada => 'کنڑ';

  @override
  String get malayalam => 'ملیالم';

  @override
  String get gujarati => 'گجراتی';

  @override
  String get punjabi => 'پنجابی';

  @override
  String get odia => 'اڑیہ';

  @override
  String get assamese => 'آسامی';

  @override
  String get suspended => 'معطل';

  @override
  String get underReview => 'زیر جائزہ';

  @override
  String get toggleTheme => 'تھیم تبدیل کریں';

  @override
  String deleteConfirmation(String type) {
    return 'کیا آپ واقعی اس $type کو حذف کرنا چاہتے ہیں؟';
  }

  @override
  String get village => 'گاؤں';

  @override
  String get block => 'بلاک';

  @override
  String get district => 'ضلع';

  @override
  String get state => 'ریاست';

  @override
  String get country => 'ملک';

  @override
  String get pincode => 'پن کوڈ';

  @override
  String get mobileNumber => 'موبا‏‏ئل نمبر';

  @override
  String get businessEmail => 'کاروباری ای میل';

  @override
  String get manualOverrideStatus => 'دستی اوور رائیڈ کی حیثیت';

  @override
  String get updateShop => 'دکان اپ ڈیٹ کریں';

  @override
  String get shopUpdated => 'دکان کامیابی سے اپ ڈیٹ ہو گئی!';

  @override
  String get shopCreated => 'دکان کامیابی سے بن گئی!';

  @override
  String get locationNotDetected => 'مقام کا پتہ نہیں چلا';

  @override
  String coordinates(Object lat, Object lng) {
    return 'کوآرڈینیٹس: $lat, $lng';
  }

  @override
  String get you => 'آپ';

  @override
  String get newUser => 'نیا صارف؟';

  @override
  String get newToLocato => 'Dhondoo To پر نئے ہیں؟';

  @override
  String get like => 'پسند کریں';

  @override
  String get product => 'پروڈکٹ';

  @override
  String get service => 'سروس';

  @override
  String get reasonSpam => 'اسپیم';

  @override
  String get reasonFakeInfo => 'غلط معلومات';

  @override
  String get reasonHarassment => 'ہراساں کرنا';

  @override
  String get reasonAbuse => 'بدسلوکی';

  @override
  String get reasonCopyright => 'کاپی رائٹ';

  @override
  String get reasonAdultContent => 'بالغوں کا مواد';

  @override
  String get reasonViolence => 'تشدد';

  @override
  String get reasonOther => 'دیگر';

  @override
  String get ocrLanguage => 'OCR زبان';

  @override
  String get fromCamera => 'کیمرے سے';

  @override
  String get fromGallery => 'گیلری سے';

  @override
  String get testCameraCapture => 'CamerAwesome فوٹو کیپچر ٹیسٹ کریں';

  @override
  String get testVideoRecording => 'CamerAwesome ویڈیو ریکارڈنگ ٹیسٹ کریں';

  @override
  String get testImagePicking => 'گیلری سے تصویر منتخب کرنے کا ٹیسٹ کریں';

  @override
  String get testVideoPicking => 'گیلری سے ویڈیو منتخب کرنے کا ٹیسٹ کریں';

  @override
  String get testCloudinaryUpload => 'کلاؤڈ نری پر میڈیا اپ لوڈ ٹیسٹ کریں';

  @override
  String get checkPermissionsInfo =>
      'اجازت نامے اور ڈیوائس کی معلومات چیک کریں';

  @override
  String get books => 'کتابیں';

  @override
  String get toys => 'کھلونے';

  @override
  String get stationery => 'اسٹیشنری';

  @override
  String get hardware => 'ہارڈ ویئر';

  @override
  String get electricals => 'الیکٹریکلز';

  @override
  String get petSupplies => 'پالتو جانوروں کا سامان';

  @override
  String get sports => 'کھیل';

  @override
  String get beauty => 'خوبصورتی';

  @override
  String get health => 'صحت';

  @override
  String get jewelry => 'زیورات';

  @override
  String get automotive => 'آٹوموٹو';

  @override
  String get furniture => 'فرنیچر';

  @override
  String get mobilePhones => 'موبائل فونز';

  @override
  String get laptops => 'لیپ ٹاپس';

  @override
  String get fileName => 'فائل کا نام';

  @override
  String get filePath => 'فائل کا راستہ';

  @override
  String get fileSize => 'فائل کا سائز';

  @override
  String get captureTime => 'کیپچر کا وقت';

  @override
  String get resolution => 'ریزولوشن';

  @override
  String get unknown => 'نامعلوم';

  @override
  String get pickVideo => 'ویڈیو منتخب کریں';

  @override
  String get pickImage => 'تصویر منتخب کریں';

  @override
  String get sentImage => 'ایک تصویر بھیجی';

  @override
  String get sentVideo => 'ایک ویڈیو بھیجی';

  @override
  String get photo => 'فوٹو';

  @override
  String get video => 'ویڈیو';

  @override
  String get pleaseLoginToUpdateLocation =>
      'مقام اپ ڈیٹ کرنے کے لیے براہ کرم لاگ ان کریں';

  @override
  String get couldNotGetLocation => 'موجودہ مقام حاصل نہیں کیا جا سکا';

  @override
  String get pending => 'زیر التواء';

  @override
  String get active => 'فعال';

  @override
  String get inactive => 'غیر فعال';

  @override
  String get approved => 'منظور شدہ';

  @override
  String get rejected => 'مسترد شدہ';

  @override
  String get sessionExpiredMessage =>
      'آپ کا سیشن ختم ہو گیا ہے۔ جاری رکھنے کے لیے براہ کرم دوبارہ لاگ ان کریں۔';

  @override
  String get appRecoveredFromCrash => 'ایپ غیر متوقع غلطی سے بحال ہو گئی ہے۔';

  @override
  String get call => 'کال کریں';

  @override
  String shareLocationText(String url) {
    return 'یہ مقام دیکھیں: $url';
  }

  @override
  String shareProfileText(String name, String id) {
    return 'Dhondoo To پر $name کے ساتھ چیٹ کریں! آئی ڈی: $id';
  }

  @override
  String get status => 'حیثیت';

  @override
  String get success => 'کامیابی';

  @override
  String get failed => 'ناکام رہا';

  @override
  String get seconds => 'سیکنڈز';

  @override
  String get account => 'اکاؤنٹ';

  @override
  String get preferences => 'ترجیحات';

  @override
  String get support => 'سپورٹ';

  @override
  String get helpSupport => 'مدد اور سپورٹ';

  @override
  String get dangerZone => 'خطرے کا علاقہ';

  @override
  String get admin => 'ایڈمن';

  @override
  String get general => 'عمومی';

  @override
  String get beFirstInArea =>
      'اپنے علاقے میں اپنی دکان آن لائن لانے والے پہلے فرد بنیں!';

  @override
  String get promoteWithReels =>
      'صارفین کو متوجہ کرنے کے لیے ریلز بنائیں اور اپنی دکان کی تشہیر کریں!';

  @override
  String get addFirstProductHook =>
      'فروخت شروع کرنے کے لیے اپنی پہلی مصنوعات شامل کریں!';

  @override
  String get addFirstServiceHook =>
      'اپنی خدمات پیش کرنے کے لیے اپنی پہلی سروس شامل کریں!';

  @override
  String get watchGuide => 'گائیڈ دیکھیں';

  @override
  String get createShopNow => 'ابھی دکان بنائیں';

  @override
  String get analytics => 'تجزیات';

  @override
  String get totalRevenue => 'کل آمدنی';

  @override
  String get totalOrders => 'کل آرڈرز';

  @override
  String get productsSold => 'فروخت شدہ مصنوعات';

  @override
  String get servicesBooked => 'بک کی گئی خدمات';

  @override
  String get last7Days => 'پچھلے 7 دن';

  @override
  String get last30Days => 'پچھلے 30 دن';

  @override
  String get thisMonth => 'اس مہینے';

  @override
  String get lastMonth => 'پچھلا مہینہ';

  @override
  String get noSalesFound => 'کوئی فروخت نہیں ملی';

  @override
  String get noSalesFoundDescription =>
      'صارفین کے آرڈر دینے کے بعد فروخت یہاں ظاہر ہوگی۔';

  @override
  String get createShopToAccessAnalytics =>
      'تجزیات دیکھنے کے لیے ایک دکان بنائیں۔';

  @override
  String get filter => 'فلٹر';

  @override
  String get calculator => 'کیلکولیٹر';

  @override
  String get fullName => 'پورا نام';

  @override
  String get managePaymentMethods => 'ادائیگی کے طریقے اور QR منظم کریں';

  @override
  String get shopUpiId => 'دکان UPI آئی ڈی / VPA';

  @override
  String get payViaUpiApp => 'GPay / PhonePe / Paytm کے ذریعے ادائیگی کریں ⚡';

  @override
  String get copyUpiId => 'کاپی کریں';

  @override
  String upiIdCopied(String upi) {
    return 'UPI آئی ڈی کاپی ہو گئی: $upi! 📋';
  }

  @override
  String get scanShopQrCode => 'یا دکان کا QR کوڈ اسکین کریں 📷';

  @override
  String get paymentNotesInstructions =>
      'صارفین کے لیے ادائیگی کے نوٹس اور ہدایات';

  @override
  String get savePaymentDetails => 'ادائیگی کی تفصیلات محفوظ کریں';

  @override
  String get bookCourierDispatch => 'پارسل بک کریں / آرڈر بھیجیں 🛵';

  @override
  String get openInGoogleMaps => 'Google Maps / Uber میں کھولیں 🗺️';

  @override
  String get customerDeliveryLocation => 'صارف کی ڈیلیوری لوکیشن';

  @override
  String get confirmDispatchNotifyCustomer =>
      'ڈسپیچ کی تصدیق کریں اور صارف کو مطلع کریں 🛵';

  @override
  String get payShopViaQrUpi => 'QR / UPI ایپ کے ذریعے دکان کو ادائیگی کریں ⚡';

  @override
  String get urdu => 'اردو';

  @override
  String get autoDetectLanguage => 'مقام سے زبان خودکار طور پر پہچانیں 🌐';

  @override
  String get autoDetectLanguageSub =>
      'اپنی GPS لوکیشن استعمال کرتے ہوئے علاقائی زبان خودکار منتخب کریں';

  @override
  String get manageBusiness => 'کاروبار منظم کریں';

  @override
  String get createBusiness => 'کاروبار بنائیں';

  @override
  String get authRequired => 'لاگ ان درکار ہے';

  @override
  String get loginToViewOrders =>
      'اپنے آرڈرز دیکھنے اور خریداری کی تاریخ ٹریک کرنے کے لیے براہ کرم لاگ ان کریں۔';

  @override
  String get loginToViewCart =>
      'اپنا شاپنگ کارٹ دیکھنے، اشیاء شامل کرنے اور آرڈر دینے کے لیے براہ کرم لاگ ان کریں۔';

  @override
  String get loginRegisterBtn => 'لاگ ان / رجسٹر کریں';

  @override
  String get termsOfService => 'سروس کی شرائط';

  @override
  String get privacyPolicy => 'رازداری کی پالیسی';

  @override
  String get readPrivacyPolicy => 'رازداری کی پالیسی پڑھیں';

  @override
  String get viewTermsOfService => 'سروس کی شرائط دیکھیں';

  @override
  String get acknowledgeAndClose => 'تسلیم کریں اور بند کریں';

  @override
  String get iAgreeToThe => 'میں متفق ہوں ';

  @override
  String get andWord => ' اور ';

  @override
  String get acceptTermsPrivacyError =>
      'آگے بڑھنے کے لیے براہ کرم سروس کی شرائط اور رازداری کی پالیسی کو قبول کریں۔';

  @override
  String get governedUnderIndianLaw => 'بھارتی قوانین کے تحت';

  @override
  String get dpdpaCompliantBadge => 'DPDPA 2023 اور IT قواعد 2021 کے مطابق';

  @override
  String get effectiveDateLabel => 'مؤثر تاریخ: نومبر 2026';

  @override
  String get lastUpdatedLabel => 'آخری اپڈیٹ: 30 نومبر 2026';

  @override
  String get jurisdictionLabel => 'دائرہ اختیار: جمہوریہ بھارت';

  @override
  String get allRightsReservedFooter =>
      '© 2026 Dhondoo To۔ جملہ حقوق محفوظ ہیں۔';
}
