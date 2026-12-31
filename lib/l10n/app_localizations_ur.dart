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
  String get customerDeliveryLocation => 'گاہک کی ترسیل کا مقام';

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

  @override
  String get channelChatName => 'چیٹ پیغامات';

  @override
  String get channelChatDesc => 'ریئل ٹائم براہِ راست چیٹ پیغامات';

  @override
  String get channelOrdersName => 'آرڈرز';

  @override
  String get channelOrdersDesc => 'آرڈر کی حیثیت اور اپ ڈیٹس';

  @override
  String get channelShopUpdatesName => 'دکان کی اپ ڈیٹس';

  @override
  String get channelShopUpdatesDesc => 'دکان کی حیثیت اور اعلانات';

  @override
  String get channelProductUpdatesName => 'پروڈکٹ اپ ڈیٹس';

  @override
  String get channelProductUpdatesDesc =>
      'نئی مصنوعات، اسٹاک اپ ڈیٹس اور پیشکشیں';

  @override
  String get channelServiceUpdatesName => 'سروس اپ ڈیٹس';

  @override
  String get channelServiceUpdatesDesc => 'نئی خدمات اور دستیابی کی اپ ڈیٹس';

  @override
  String get channelReelUpdatesName => 'ریل اپ ڈیٹس';

  @override
  String get channelReelUpdatesDesc => 'نئی ریلز اور نمایاں ویڈیو اپ ڈیٹس';

  @override
  String get channelFollowUpdatesName => 'فالو اپ ڈیٹس';

  @override
  String get channelFollowUpdatesDesc => 'نئے فالوورز اور سماجی سرگرمیاں';

  @override
  String get channelGeneralUpdatesName => 'عمومی اپ ڈیٹس';

  @override
  String get channelGeneralUpdatesDesc => 'ایپ کی اطلاعات اور اعلانات';

  @override
  String brandBulletTime(String time) {
    return 'Dhondoo To • $time';
  }

  @override
  String get userNotLoggedIn => 'صارف لاگ ان نہیں ہے';

  @override
  String get shopIdRequiredUpdateOrder =>
      'آرڈر کی حیثیت اپ ڈیٹ کرنے کے لیے دکان کی ID درکار ہے';

  @override
  String get invalidResponseFormat => 'غلط جوابی فارمیٹ';

  @override
  String get otpVerificationFailed => 'OTP کی تصدیق ناکام ہو گئی';

  @override
  String get failedToSendOtp => 'OTP بھیجنے میں ناکامی';

  @override
  String get passwordResetFailed => 'پاس ورڈ ری سیٹ ناکام ہو گیا';

  @override
  String get googleUserDetailsFailed =>
      'Google سے صارف کی تفصیلات حاصل کرنے میں ناکامی';

  @override
  String get firebaseIdTokenFailed => 'Firebase ID ٹوکن حاصل کرنے میں ناکامی';

  @override
  String get googleAuthFailed => 'Google تصدیق ناکام ہو گئی';

  @override
  String get failedToChangeEmail => 'ای میل تبدیل کرنے میں ناکامی';

  @override
  String get failedToDeleteAccount => 'اکاؤنٹ حذف کرنے میں ناکامی';

  @override
  String get startupCheckingInternet => 'انٹرنیٹ چیک کیا جا رہا ہے...';

  @override
  String get startupNoInternet => 'انٹرنیٹ کنکشن نہیں ہے';

  @override
  String get startupAuthenticating => 'تصدیق ہو رہی ہے...';

  @override
  String get startupCheckingPermissions => 'اجازتیں چیک کی جا رہی ہیں...';

  @override
  String get startupLoadingSystem => 'سسٹم ڈیٹا لوڈ ہو رہا ہے...';

  @override
  String get startupPreparingMarketplace => 'مارکیٹ پلیس تیار کی جا رہی ہے...';

  @override
  String get startupLoadingProfile => 'پروفائل لوڈ ہو رہی ہے...';

  @override
  String get startupAlmostReady => 'تقریباً تیار ہے...';

  @override
  String get installPwaTitle => 'Dhondoo To ویب ایپ انسٹال کریں';

  @override
  String get installPwaSubtitle =>
      'تیز، فل اسکرین رسائی کے لیے ہوم اسکرین پر شامل کریں';

  @override
  String get installBtn => 'انسٹال کریں';

  @override
  String get serverUnreachableRetrying =>
      'سرور فی الحال دستیاب نہیں ہے۔ دوبارہ کوشش کی جا رہی ہے...';

  @override
  String get newWebsiteDeploymentTitle => 'نئی ویب سائٹ ڈپلائمنٹ دستیاب ہے!';

  @override
  String deploymentCommitsCompare(String current, String latest) {
    return 'موجودہ: $current → تازہ ترین: $latest';
  }

  @override
  String get moveToLatestDeployment => 'جدید ترین ورژن پر جائیں';

  @override
  String get selectLocation => 'مقام منتخب کریں';

  @override
  String get confirmLocation => 'مقام کی تصدیق کریں';

  @override
  String pincodeLabel(String pincode) {
    return 'پن کوڈ $pincode';
  }

  @override
  String get currentGpsLocation => 'موجودہ GPS مقام';

  @override
  String get changeBtn => 'تبدیل کریں';

  @override
  String get pinpointExactLocation => 'عین مطابق مقام کی نشاندہی کریں';

  @override
  String get confirmExactPin => 'عین مطابق پن کی تصدیق کریں';

  @override
  String get gpsSignalUnavailable => 'GPS سگنل دستیاب نہیں ہے';

  @override
  String get gpsHardwareDisabledMsg =>
      'ڈیوائس کا GPS ہارڈویئر بند ہے یا بلاک ہے۔ براہِ کرم سیٹنگز میں لوکیشن سروسز آن کریں، یا اوپر سرچ بار میں اپنا پن کوڈ / شہر ٹائپ کریں۔';

  @override
  String get searchAreaExample => 'مثلاً 110001 یا جے پور';

  @override
  String get searchArea => 'علاقہ تلاش کریں';

  @override
  String get closeLocationMap => 'مقام کا نقشہ بند کریں';

  @override
  String get satelliteOn => 'سیٹلائٹ آن';

  @override
  String get satellite => 'سیٹلائٹ';

  @override
  String get moveMapToPlacePin => 'پن لگانے کے لیے نقشہ حرکت دیں';

  @override
  String get exactShopAreaPin => 'عین مطابق دکان / علاقے کا پن';

  @override
  String get searchLocationHint =>
      '6 ہندسوں کا پن کوڈ، شہر یا مشہور جگہ ٹائپ کریں...';

  @override
  String get liveGpsChip => '📍 لائیو GPS';

  @override
  String get enterPincodeChip => '📮 پن کوڈ درج کریں';

  @override
  String get cityDelhiNcr => 'دہلی NCR';

  @override
  String get cityMumbai => 'ممبئی';

  @override
  String get cityBengaluru => 'بنگلورو';

  @override
  String get cityKolkata => 'کولکتہ';

  @override
  String get cityChennai => 'چنئی';

  @override
  String get cityHyderabad => 'حیدرآباد';

  @override
  String get cityPune => 'پونے';

  @override
  String get cityJaipur => 'جے پور';

  @override
  String get mapDragGuidance =>
      'اپنے علاقے یا دکان پر براہِ راست سرخ پن رکھنے کے لیے نقشے کو گھسیٹیں۔ عمارتیں دیکھنے کے لیے سیٹلائٹ ویو استعمال کریں۔';

  @override
  String get mapTileSlowWarning =>
      'نیٹ ورک سست ہے — سیٹلائٹ نقشہ لوڈ ہو رہا ہے۔ آپ اب بھی پن کو آزادانہ طور پر حرکت دے سکتے ہیں!';

  @override
  String get zoomIn => 'زوم ان';

  @override
  String get zoomOut => 'زوم آؤٹ';

  @override
  String get recenterToLiveGps => 'لائیو GPS پر دوبارہ مرکز کریں';

  @override
  String get useAutoGps => 'آٹو GPS استعمال کریں';

  @override
  String get detectingExactAddress => 'عین مطابق پتہ تلاش کیا جا رہا ہے...';

  @override
  String get pinnedMapLocation => 'پن کیا گیا نقشے کا مقام';

  @override
  String get dragMapOrSearchHint => 'اوپر اپنا علاقہ تلاش کریں یا نقشہ گھسیٹیں';

  @override
  String get adjustImage => 'تصویر ایڈجسٹ کریں';

  @override
  String get adjustImageSub =>
      'تصویر کو فریم کے اندر رکھیں۔ اندر نظر آنے والا حصہ صاف کراپ ہو جائے گا۔';

  @override
  String get adjustLogoCircle => 'دائرے میں لوگو ایڈجسٹ کریں';

  @override
  String get adjustLogoCircleSub =>
      'اپنا لوگو دائرے کے اندر رکھیں۔ آپ کی دکان کی پروفائل کے لیے دائرے والا حصہ صاف کراپ ہو جائے گا۔';

  @override
  String get adjustShopBanner => 'دکان کا بینر ایڈجسٹ کریں (16:9)';

  @override
  String get adjustShopBannerSub =>
      'تمام اسکرینوں پر صاف نظر آنے کے لیے اپنے بینر کو 16:9 فریم کے اندر رکھیں۔';

  @override
  String get adjustReelCover => 'ریل کور ایڈجسٹ کریں (9:16)';

  @override
  String get adjustReelCoverSub =>
      'ریل پیش نظارہ کے لیے اپنا عمودی کور 9:16 فریم کے اندر رکھیں۔';

  @override
  String get adjustSquare => 'مربع میں ایڈجسٹ کریں (1:1)';

  @override
  String get adjustSquareSub =>
      'تصویر کو مربع باکس میں رکھیں۔ جو آپ دیکھتے ہیں وہی بالکل کراپ اور اپ لوڈ ہوتا ہے۔';

  @override
  String get croppingProgress => 'کراپ کیا جا رہا ہے...';

  @override
  String get cropAndConfirm => 'کراپ کریں اور تصدیق کریں';

  @override
  String get selectDiscoveryLocation => 'تلاش کا مقام منتخب کریں';

  @override
  String get searchAroundThisPin => 'اس پن کے آس پاس تلاش کریں';

  @override
  String get pinAreaPincodeOnMap => 'نقشے پر علاقہ / پن کوڈ پن کریں';

  @override
  String get close => 'بند کریں';

  @override
  String get pleaseLoginToContinue => 'جاری رکھنے کے لیے براہِ کرم لاگ ان کریں';

  @override
  String get cameraNotAccessible => 'کیمرہ ڈیوائس تک رسائی نہیں ہے';

  @override
  String get cameraPermissionDeniedBrowser =>
      'کیمرے کی اجازت مسترد کر دی گئی۔ براہِ کرم براؤزر سیٹنگز میں کیمرے تک رسائی کی اجازت دیں۔';

  @override
  String couldNotConnectCamera(String error) {
    return 'کیمرے سے منسلک نہیں ہو سکا: $error';
  }

  @override
  String get tryAgain => 'دوبارہ کوشش کریں';

  @override
  String get orDivider => 'یا';

  @override
  String get continueWithGoogle => 'Google کے ساتھ جاری رکھیں';

  @override
  String get accountVerifiedSuccess =>
      'اکاؤنٹ کی کامیابی سے تصدیق ہو گئی! براہِ کرم لاگ ان کریں۔';

  @override
  String get deploymentSystemVersion => 'ڈپلائمنٹ اور سسٹم ورژن';

  @override
  String get checkForUpdates => 'اپ ڈیٹس چیک کریں';

  @override
  String get developerOptions => 'ڈیولپر کے اختیارات';

  @override
  String get updateAvailableTitle => 'اپ ڈیٹ دستیاب ہے 🚀';

  @override
  String get updateAvailableBody =>
      'ایک نیا ڈپلائمنٹ ورژن تیار ہے۔ تازہ ترین خصوصیات اور اصلاحات کے لیے ابھی اپ ڈیٹ کریں۔';

  @override
  String get later => 'بعد میں';

  @override
  String get updateNow => 'ابھی اپ ڈیٹ کریں';

  @override
  String get runningLatestVersion => 'آپ تازہ ترین ورژن استعمال کر رہے ہیں!';

  @override
  String get newDeploymentAvailable => 'نیا ورژن دستیاب ہے';

  @override
  String get latestDeploymentActive => 'جدید ترین ورژن فعال ہے';

  @override
  String runningCommitLabel(String commit) {
    return 'جاری کمٹ: $commit';
  }

  @override
  String get checkDeploymentUpdatesTooltip => 'ڈپلائمنٹ اپ ڈیٹس چیک کریں';

  @override
  String get olderCommitBuildNotice => 'آپ ایک پرانی کمٹ بلڈ چلا رہے ہیں۔';

  @override
  String commitComparisonLines(String current, String latest) {
    return 'موجودہ کمٹ: $current\nتازہ ترین کمٹ: $latest';
  }

  @override
  String get latestCommitActiveDesc =>
      'آپ کی ایپ/ویب سائٹ تازہ ترین ڈپلائے شدہ کمٹ بلڈ پر چل رہی ہے۔';

  @override
  String versionBuildLabel(String version, String build) {
    return 'ورژن $version ($build)';
  }

  @override
  String commitHashLabel(String commit) {
    return 'کمٹ: $commit';
  }

  @override
  String latestServerCommitLabel(String commit) {
    return 'تازہ ترین سرور کمٹ: $commit';
  }

  @override
  String buildDateLabel(String date) {
    return 'بلڈ کی تاریخ: $date';
  }

  @override
  String environmentLabel(String env) {
    return 'ماحول: $env';
  }

  @override
  String get detectingGpsLanguage =>
      'GPS مقام تلاش کیا جا رہا ہے اور علاقائی زبان اپ ڈیٹ ہو رہی ہے... 🌐';

  @override
  String exactDeliveryGpsCaptured(int accuracy) {
    return 'عین مطابق ڈیلیوری GPS حاصل کر لیا گیا (±${accuracy}m) 📍';
  }

  @override
  String get gpsWeakTapPin =>
      'GPS کمزور/بند ہے۔ اپنا عین مطابق ڈیلیوری مقام منتخب کرنے کے لیے نقشہ پن آئیکن پر ٹیپ کریں۔';

  @override
  String get backToExplore => 'ایکسپلور پر واپس جائیں';

  @override
  String get shopSubtotal => 'دکان کا ذیلی مجموعہ:';

  @override
  String get homeDeliveryChip => 'ہوم ڈیلیوری 🚗💨';

  @override
  String get selfPickupChip => 'سیلف پک اپ 🏪';

  @override
  String get itemsSubtotalLabel => 'اشیاء کا ذیلی مجموعہ:';

  @override
  String get deliveryChargeLabel => 'ڈیلیوری چارج';

  @override
  String get addedByShopkeeper => 'دکاندار کی طرف سے شامل کردہ';

  @override
  String get deliveryChargeConfirmNotice =>
      'ڈیلیوری چارج دکاندار شامل کرے گا۔ ادائیگی سے پہلے براہِ کرم تصدیق کریں۔';

  @override
  String get itemsTotal => 'کل اشیاء';

  @override
  String get pinDeliveryLocationOnMap => 'نقشے پر ڈیلیوری کا مقام پن کریں';

  @override
  String get useCurrentGpsLocation => 'موجودہ GPS مقام استعمال کریں';

  @override
  String get selfPickupSelectedNotice =>
      'سیلف پک اپ منتخب ہے: اپنا آرڈر لینے کے لیے براہِ راست دکان پر جائیں۔ کوئی ڈیلیوری فیس نہیں! 🏪';

  @override
  String get confirmAndPlaceOrderBtn => 'تصدیق کریں اور آرڈر دیں 🚗💨';

  @override
  String get placePickupOrderBtn => 'پک اپ آرڈر دیں 🏪';

  @override
  String gpsPrefixCoords(String lat, String lng) {
    return 'GPS: $lat, $lng';
  }

  @override
  String get removeAttachment => 'منسلکہ ہٹائیں';

  @override
  String unblockedUser(String name) {
    return '$name کو ان بلاک کر دیا گیا';
  }

  @override
  String blockedUser(String name) {
    return '$name کو بلاک کر دیا گیا';
  }

  @override
  String blockUserQuestion(String name) {
    return '$name کو بلاک کریں؟';
  }

  @override
  String get blockedContactsNotice =>
      'بلاک کیے گئے رابطے اب آپ کو کال یا پیغام نہیں بھیج سکیں گے۔';

  @override
  String get clearChatConfirm =>
      'کیا آپ واقعی اس گفتگو کے تمام پیغامات صاف کرنا چاہتے ہیں؟';

  @override
  String unblockUser(String name) {
    return '$name کو ان بلاک کریں';
  }

  @override
  String copiedPhoneClipboard(String phone) {
    return '$phone کلپ بورڈ پر کاپی ہو گیا';
  }

  @override
  String get copyPhone => 'فون نمبر کاپی کریں';

  @override
  String muteNotificationsOn(String label) {
    return 'اطلاعات خاموش کریں (آن)';
  }

  @override
  String muteNotificationsEnabled(String label) {
    return 'اطلاعات خاموش کرنا فعال ہو گیا';
  }

  @override
  String muteNotificationsDisabled(String label) {
    return 'اطلاعات خاموش کرنا غیر فعال ہو گیا';
  }

  @override
  String get deleteChatConfirm =>
      'کیا آپ واقعی اس گفتگو کو حذف کرنا چاہتے ہیں؟ پیغامات آپ کی چیٹ لسٹ سے ہٹا دیے جائیں گے۔';

  @override
  String get analyticsBetaNotice => 'تجزیات فی الحال بیٹا ورژن میں ہیں 🚀';

  @override
  String get createReceipt => 'رسید بنائیں';

  @override
  String get feedSubtitleTagline => 'مقامی خریداری اور ریلز کی دریافت';

  @override
  String get updateGpsLocationTooltip => 'GPS مقام اپ ڈیٹ کریں';

  @override
  String get yourLocation => 'آپ کا مقام';

  @override
  String nearbyWithArea(String area) {
    return 'قریب میں ($area)';
  }

  @override
  String noShopsNearbyRadius(int radius) {
    return 'آپ کے مقام سے ${radius}km کے اندر کوئی دکان نہیں ملی';
  }

  @override
  String get expandSearchRadiusHint =>
      'اپنی تلاش بڑھانے کے لیے اوپر فاصلے کا فلٹر بڑھانے کی کوشش کریں۔';

  @override
  String get checkBackLaterHint =>
      'بعد میں دوبارہ چیک کریں یا کسی دوسرے علاقے کو دریافت کریں۔';

  @override
  String get noItemsFound => 'کوئی چیز نہیں ملی';

  @override
  String get tryAdjustingSearchOrCategory =>
      'اپنی تلاش یا زمرہ ایڈجسٹ کرنے کی کوشش کریں';

  @override
  String get verifyYourBusiness => 'اپنے کاروبار کی تصدیق کریں';

  @override
  String get loadingApplicationStatus => 'درخواست کی حیثیت لوڈ ہو رہی ہے...';

  @override
  String get getVerifiedBadgeDesc =>
      'Dhondoo To پر تصدیق شدہ بیج، ویڈیو ثبوت اور اعتماد حاصل کریں';

  @override
  String get applicationSubmitted => 'درخواست جمع کرا دی گئی';

  @override
  String get applicationSubmittedDesc =>
      'آگے بڑھنے کے لیے کاروباری رجسٹریشن یا شناختی دستاویزات اپ لوڈ کریں';

  @override
  String get documentsUnderReview => 'دستاویزات زیرِ جائزہ ہیں';

  @override
  String get documentsUnderReviewDesc =>
      'ہماری ٹیم آپ کی دستاویزات کا جائزہ لے رہی ہے (1–2 گھنٹے)';

  @override
  String get recordPremisesVideo => 'احاطے کی ویڈیو ریکارڈ کریں';

  @override
  String get recordPremisesVideoDesc =>
      'دستاویزات منظور ہو گئیں! حتمی منظوری کے لیے دکان/کام کی جگہ کی 30 سیکنڈ کی ویڈیو ریکارڈ کریں';

  @override
  String get videoUnderFinalReview => 'ویڈیو حتمی جائزے میں ہے';

  @override
  String get videoUnderFinalReviewDesc =>
      'ہماری ٹیم آپ کے احاطے کی ویڈیو چیک کر رہی ہے';

  @override
  String get verifiedBusinessStatus => 'تصدیق شدہ کاروباری حیثیت';

  @override
  String get verifiedBusinessStatusDesc =>
      'سرکاری Dhondoo To تصدیقی بیج اور ویڈیو ثبوت فعال ہیں!';

  @override
  String get reuploadRequired => 'دوبارہ اپ لوڈ درکار ہے';

  @override
  String get reuploadRequiredDesc =>
      'کارروائی درکار ہے: براہِ کرم مطلوبہ دستاویزات یا ویڈیو دوبارہ اپ لوڈ کریں';

  @override
  String get verificationRejected => 'تصدیق مسترد کر دی گئی';

  @override
  String get verificationRejectedDesc =>
      'رائے کا جائزہ لیں اور کاروبار کی تصدیق کے لیے دوبارہ درخواست دیں';

  @override
  String get subscriptionExpired => 'سبسکرپشن کی میعاد ختم ہو گئی';

  @override
  String get subscriptionExpiredDesc =>
      'اپنا تصدیقی بیج دوبارہ فعال کرنے کے لیے پلان کی تجدید کریں';

  @override
  String get resumePrefix => 'جاری رکھیں: ';

  @override
  String get verificationLabel => 'تصدیق';

  @override
  String get reuploadBadge => 'دوبارہ اپ لوڈ';

  @override
  String get uploadDocsBadge => 'دستاویزات اپ لوڈ';

  @override
  String get recordVideoBadge => 'ویڈیو ریکارڈ';

  @override
  String get inReviewBadge => 'جائزے میں';

  @override
  String get viewStatusBadge => 'حیثیت دیکھیں';

  @override
  String get verifyNowBadge => 'ابھی تصدیق کریں';

  @override
  String businessStatusUpdated(String status) {
    return 'کاروبار کی حیثیت $status پر اپ ڈیٹ ہو گئی';
  }

  @override
  String failedToUpdateStatus(String error) {
    return 'حیثیت اپ ڈیٹ کرنے میں ناکامی: $error';
  }

  @override
  String errorWithColon(String error) {
    return 'خرابی: $error';
  }

  @override
  String get editBusinessInfo => 'کاروبار کی معلومات میں ترمیم کریں';

  @override
  String get switchOrAddBusiness => 'کاروبار تبدیل کریں یا شامل کریں';

  @override
  String get noBusinessRegistered => 'کوئی کاروبار رجسٹرڈ نہیں ہے';

  @override
  String get createShopPrompt =>
      'Dhondoo To پر فروخت شروع کرنے کے لیے دکان یا سروس پروفائل بنائیں';

  @override
  String get createBusinessNow => 'ابھی کاروبار بنائیں';

  @override
  String get shopOperatingStatus => 'دکان کے کام کرنے کی حیثیت';

  @override
  String get autoBasedOnTimings => 'آٹو (اوقات کی بنیاد پر)';

  @override
  String get openManuallyOpened => 'کھلا ہے (دستی طور پر کھولا گیا)';

  @override
  String get closedManuallyClosed => 'بند ہے (دستی طور پر بند کیا گیا)';

  @override
  String get manualOverrideLabel => 'دستی اوور رائیڈ';

  @override
  String get openLabel => 'کھلا';

  @override
  String get closedLabel => 'بند';

  @override
  String get autoScheduleLabel => 'آٹو شیڈول';

  @override
  String acceptingOrdersStatus(String status) {
    return 'آرڈرز قبول کیے جا رہے ہیں ($status)';
  }

  @override
  String autoTimingsValue(String open, String close) {
    return 'آٹو ($open - $close)';
  }

  @override
  String get noPaymentQrNoteAdded => 'کوئی ادائیگی QR یا نوٹ شامل نہیں کیا گیا';

  @override
  String get socialMediaLinks => 'سوشل میڈیا لنکس';

  @override
  String socialLinksCount(int count) {
    return '$count لنکس شامل کیے گئے';
  }

  @override
  String get noSocialLinksAdded => 'کوئی سوشل لنکس شامل نہیں کیے گئے';

  @override
  String get createBillingReceipt => 'بلنگ اور رسید بنائیں';

  @override
  String get createReceiptSubtitle =>
      'سرکاری بل بنائیں، کل حساب لگائیں اور آرڈرز ٹریک کریں';

  @override
  String get viewDashboardAndOrders => 'ڈیش بورڈ اور آرڈرز دیکھیں';

  @override
  String get manageProductsAndServices =>
      'مصنوعات، خدمات اور آرڈرز کا انتظام کریں';

  @override
  String get businessInfoSaved => 'کاروباری معلومات';

  @override
  String get businessNameLabel => 'کاروبار کا نام';

  @override
  String get typeLabel => 'قسم';

  @override
  String get slugLabel => 'سلگ';

  @override
  String get statusLabel => 'حالت:';

  @override
  String get changeProfileLogo => 'پروفائل لوگو تبدیل کریں';

  @override
  String get changeShopBanner => 'دکان کا بینر تبدیل کریں (16:9)';

  @override
  String get deleteBusiness => 'کاروبار حذف کریں';

  @override
  String get areYouSure => 'کیا آپ کو یقین ہے؟';

  @override
  String deleteBusinessWarning(String name) {
    return 'اس سے \"$name\" اور اس سے منسلک تمام مصنوعات، خدمات اور ریلز مستقل طور پر حذف ہو جائیں گی۔ اسے واپس نہیں لایا جا سکتا۔';
  }

  @override
  String get businessDeletedSuccess => 'کاروبار کامیابی سے حذف ہو گیا';

  @override
  String failedToDelete(String error) {
    return 'حذف کرنے میں ناکامی: $error';
  }

  @override
  String get primaryUpiRequiredForLink =>
      'لنک QR کوڈ بنانے کے لیے براہِ کرم پہلے اپنا بنیادی UPI ID درج کریں۔';

  @override
  String get qrGeneratedFromUpi =>
      'آپ کے UPI ID سے QR کوڈ بن گیا! اپ لوڈ کرنے کے لیے محفوظ کریں پر ٹیپ کریں۔';

  @override
  String failedToGenerateQr(String error) {
    return 'QR بنانے میں ناکامی: $error';
  }

  @override
  String get qr1Uploaded => 'QR 1 کامیابی سے اپ لوڈ ہو گیا!';

  @override
  String get qr2Uploaded => 'QR 2 کامیابی سے اپ لوڈ ہو گیا!';

  @override
  String failedToUploadQr(String error) {
    return 'QR اپ لوڈ کرنے میں ناکامی: $error';
  }

  @override
  String get paymentDetailsSaved =>
      'ادائیگی کی تفصیلات کامیابی سے محفوظ ہو گئیں! 💰';

  @override
  String failedToSavePayment(String error) {
    return 'ادائیگی کی تفصیلات محفوظ کرنے میں ناکامی: $error';
  }

  @override
  String get primaryQrLabel => 'بنیادی QR کوڈ';

  @override
  String get primaryQrTitle => 'بنیادی ادائیگی QR ایڈجسٹ کریں';

  @override
  String get secondaryQrTitle => 'ثانوی ادائیگی QR ایڈجسٹ کریں';

  @override
  String get upiIdInvalidAt =>
      'براہِ کرم \"@\" پر مشتمل ایک درست UPI ID درج کریں (مثلاً name@okaxis)';

  @override
  String get paymentSetupHeaderDesc =>
      'آرڈرز کی ادائیگی کرتے وقت صارفین آپ کے اپ لوڈ کردہ QR کوڈز اور UPI IDs دیکھیں گے۔';

  @override
  String get primaryUpiRequiredHint => 'مثلاً myshop@okicici یا 9876543210@ybl';

  @override
  String get secondaryUpiOptionalLabel => 'ثانوی UPI ID (اختیاری)';

  @override
  String get secondaryUpiHint => 'مثلاً backup@paytm';

  @override
  String get qrCodesSectionTitle => 'ادائیگی کے QR کوڈز (زیادہ سے زیادہ 2)';

  @override
  String get qr1Label => 'QR کوڈ 1 (بنیادی)';

  @override
  String get qr2Label => 'QR کوڈ 2 (بیک اپ / اختیاری)';

  @override
  String get generateFromUpiBtn => 'UPI سے بنائیں';

  @override
  String get uploadQrBtn => 'QR اپ لوڈ کریں';

  @override
  String get paymentInstructionsHint =>
      'مثلاً ادائیگی کے بعد چیٹ پر اسکرین شاٹ بھیجیں، یا کیش آن ڈیلیوری کے لیے کال کریں۔';

  @override
  String get socialLinksUpdated => 'سوشل لنکس اپ ڈیٹ ہو گئے!';

  @override
  String failedToSaveSocialLinks(String error) {
    return 'سوشل میڈیا لنکس کو محفوظ کرنے میں ناکامی: $error';
  }

  @override
  String get manageSocialLinks => 'سوشل لنکس منظم کریں';

  @override
  String get socialLinksHeaderDesc =>
      'اپنی دکان کے صفحے کے نیچے براہِ راست لنکس دکھانے کے لیے اپنے سوشل پروفائلز شامل کریں۔';

  @override
  String get instagramProfileUrl => 'Instagram پروفائل URL';

  @override
  String get facebookPageUrl => 'Facebook پیج URL';

  @override
  String get youtubeChannelUrl => 'YouTube چینل URL';

  @override
  String get whatsappNumberOrLink => 'WhatsApp نمبر / لنک';

  @override
  String get whatsappHint => '10 ہندسوں کا نمبر یا https://wa.me/...';

  @override
  String get snapchatProfileUrl => 'Snapchat پروفائل URL';

  @override
  String get linkedinProfileUrl => 'LinkedIn پروفائل URL';

  @override
  String get emailAddress => 'ای میل پتہ';

  @override
  String get emailHint => 'contact@yourshop.com';

  @override
  String get saveSocialLinksBtn => 'سوشل لنکس محفوظ کریں';

  @override
  String get savingDots => 'محفوظ ہو رہا ہے...';

  @override
  String get qrCodeDownloaded => 'QR کوڈ ڈاؤن لوڈ ہو گیا!';

  @override
  String failedToSaveQr(String error) {
    return 'QR محفوظ کرنے میں ناکامی: $error';
  }

  @override
  String shareShopQrText(String name, String url) {
    return 'Dhondoo To پر $name دیکھنے کے لیے اسکین کریں!\n$url';
  }

  @override
  String copiedProfileUrl(String url) {
    return '$url کاپی ہو گیا';
  }

  @override
  String get verifiedMerchant => 'تصدیق شدہ تاجر';

  @override
  String get scanQrToOpenShop => 'دکان براہِ راست کھولنے کے لیے QR اسکین کریں';

  @override
  String get shareLink => 'لنک شیئر کریں';

  @override
  String get saveQr => 'QR محفوظ کریں';

  @override
  String get openShopUrl => 'دکان کا URL کھولیں';

  @override
  String get selectYourRole => 'اپنا کردار منتخب کریں';

  @override
  String get roleCustomerTitle => 'صارف';

  @override
  String get roleCustomerSubtitle =>
      'قریبی دکانیں دریافت کریں اور مصنوعات خریدیں';

  @override
  String get roleShopkeeperTitle => 'دکاندار / کاروبار';

  @override
  String get roleShopkeeperSubtitle => 'اپنی ڈیجیٹل دکان بنائیں اور منظم کریں';

  @override
  String get businessTypeRetail => 'ریٹیل اسٹور';

  @override
  String get businessTypeGrocery => 'کریانہ / گروسری اسٹور';

  @override
  String get businessTypeRestaurant => 'ریسٹورنٹ / کیفے';

  @override
  String get businessTypePharmacy => 'فارمیسی / میڈیکل';

  @override
  String get businessTypeService => 'سروس فراہم کنندہ';

  @override
  String get businessTypeB2b => 'B2B سپلائر / ہول سیل';

  @override
  String get businessTypeOther => 'دیگر';

  @override
  String failedToPickBanner(String error) {
    return 'بینر منتخب کرنے میں ناکامی: $error';
  }

  @override
  String gpsAcquiredHighAccuracy(int accuracy) {
    return 'لائیو GPS حاصل کر لیا گیا (درستگی: ±${accuracy}m)';
  }

  @override
  String get gpsWeakIndoorNotice =>
      'GPS کمزور/انڈور ہے۔ سیٹلائٹ نقشے پر عین مقام منتخب کرنے کے لیے \"نقشے پر دکان کی نشاندہی کریں\" پر ٹیپ کریں۔';

  @override
  String failedToGetGps(String error) {
    return 'GPS مقام حاصل کرنے میں ناکامی: $error';
  }

  @override
  String failedToUploadBanner(String error) {
    return 'بینر اپ لوڈ کرنے میں ناکامی: $error';
  }

  @override
  String get uploadShopBannerRequired =>
      'براہِ کرم دکان کا بینر اپ لوڈ کریں (16:9 لینڈ اسکیپ)';

  @override
  String get selectLocationRequired =>
      'براہِ کرم نقشے پر اپنی دکان کا مقام منتخب کریں یا لائیو GPS استعمال کریں';

  @override
  String get shopUpdateRequestSubmitted =>
      'دکان اپ ڈیٹ کرنے کی درخواست ایڈمن کے جائزے کے لیے جمع کرا دی گئی!';

  @override
  String failedToSaveShop(String error) {
    return 'دکان محفوظ کرنے میں ناکامی: $error';
  }

  @override
  String get locationAddressMismatch => 'مقام اور پتے میں تضاد';

  @override
  String get locationMismatchDesc =>
      'آپ کا ٹائپ کردہ پتہ آپ کے منتخب کردہ نقشہ پن / GPS نقاط سے مطابقت نہیں رکھتا۔';

  @override
  String get editAddress => 'پتہ تبدیل کریں';

  @override
  String get movePinToAddress => 'پن کو پتے پر لے جائیں';

  @override
  String get autoFillFromGps => 'GPS سے خودکار پُر کریں';

  @override
  String get noticeTitle => 'اطلاع';

  @override
  String get reviewBtn => 'جائزہ لیں';

  @override
  String get proceedBtn => 'آگے بڑھیں';

  @override
  String mismatchState(String expected, String entered) {
    return 'ریاست کا تضاد: نقشہ پن $expected میں ہے، $entered میں نہیں۔';
  }

  @override
  String mismatchPincode(String expected, String entered) {
    return 'پن کوڈ کا تضاد: پن کا مقام PIN $expected ہے، $entered نہیں۔';
  }

  @override
  String mismatchManualPinDrift(String expected, String entered) {
    return 'پن کا مقام ($expected) آپ کے ٹائپ کردہ پتے ($entered) سے مطابقت نہیں رکھتا۔ \"پن کو پتے پر لے جائیں\" پر ٹیپ کریں یا نقشے پر پن ایڈجسٹ کریں۔';
  }

  @override
  String mismatchDistanceCritical(String distance) {
    return 'پتہ آپ کے موجودہ GPS مقام سے $distance km دور ہے۔';
  }

  @override
  String mismatchDistanceMinor(String distance) {
    return 'ٹائپ کردہ پتہ GPS پن سے ~$distance km دور ہے۔ دستی پن کے ساتھ آگے بڑھا جا رہا ہے۔';
  }

  @override
  String mismatchDistrict(String expected, String entered) {
    return 'ضلع کا تضاد: پن $expected ضلع میں ہے، $entered میں نہیں۔';
  }

  @override
  String get uploadStorefrontBanner => 'اسٹور فرنٹ بینر اپ لوڈ کریں *';

  @override
  String get required16by9 => 'درکار ہے (16:9 لینڈ اسکیپ)';

  @override
  String get shopBanner16by9 => 'دکان کا بینر (16:9) *';

  @override
  String get shopNameMin3 => 'دکان کا نام کم از کم 3 حروف کا ہونا چاہیے';

  @override
  String get valid10DigitMobile => 'درست 10 ہندسوں کا موبائل نمبر درج کریں';

  @override
  String get businessTypeRequired => 'کاروبار کی قسم *';

  @override
  String get shopLocationAndAddress => 'دکان کا مقام اور پتہ';

  @override
  String get autoDetectingAddress => 'پتہ خودکار طور پر تلاش کیا جا رہا ہے...';

  @override
  String get pincode6DigitsRequired => '6 ہندسوں کا پن کوڈ درکار ہے';

  @override
  String get hideProductsWhenClosed => 'بند ہونے پر پروڈکٹس چھپائیں';

  @override
  String get hideProductsWhenClosedSub =>
      'اسٹور CLOSED ہونے پر کیٹلاگ چھپائیں۔';

  @override
  String get exactMapPin => 'عین مطابق نقشہ پن';

  @override
  String get gpsReady => 'GPS تیار ہے';

  @override
  String get refreshLiveGps => 'لائیو GPS ریفریش کریں';

  @override
  String get indoorGpsWarning =>
      'انڈور GPS تھوڑا ہل سکتا ہے۔ نیچے سیٹلائٹ نقشے پر اپنی دکان پر عین نشان کی تصدیق کریں۔';

  @override
  String get pinpointShopOnMap => 'نقشے پر دکان کی نشاندہی کریں (سیٹلائٹ)';

  @override
  String get adjustExactPinOnMap => 'نقشے پر عین پن ایڈجسٹ کریں (سیٹلائٹ)';

  @override
  String get verifyingLocation => 'مقام کی تصدیق ہو رہی ہے...';

  @override
  String get savingShop => 'دکان محفوظ ہو رہی ہے...';

  @override
  String get editModeReviewNotice =>
      'تفصیلات اپ ڈیٹ کرنے سے ایڈمن کو جائزے کی درخواست بھیجی جاتی ہے۔';

  @override
  String get uploadAtLeastOneProductImage =>
      'براہِ کرم کم از کم ایک پروڈکٹ کی تصویر اپ لوڈ کریں';

  @override
  String get businessIdMissingCreateFirst =>
      'کاروبار کی ID غائب ہے۔ براہِ کرم پہلے کاروبار بنائیں۔';

  @override
  String get productUpdatedSuccess => 'پروڈکٹ کامیابی سے اپ ڈیٹ ہو گیا';

  @override
  String get productAddedSuccess => 'پروڈکٹ کامیابی سے شامل ہو گیا';

  @override
  String get photos1To4Required => 'تصاویر (1–4) *';

  @override
  String get addPhoto => 'تصویر شامل کریں';

  @override
  String get productNameRequired => 'پروڈکٹ کا نام *';

  @override
  String get productNameMin2 => 'پروڈکٹ کا نام کم از کم 2 حروف کا ہونا چاہیے';

  @override
  String get priceRupeesRequired => 'قیمت (₹) *';

  @override
  String get validPriceRequired => 'درست قیمت درکار ہے';

  @override
  String get validQuantityRequired => 'درست مقدار درکار ہے';

  @override
  String get categoryRequiredStar => 'زمرہ *';

  @override
  String get categoryRequired => 'زمرہ درکار ہے';

  @override
  String get visibilityRequired => 'مرئیت *';

  @override
  String get qualityRequired => 'معیار *';

  @override
  String get orderTypeRequired => 'آرڈر کی قسم *';

  @override
  String get badgeRequired => 'بیج *';

  @override
  String get descriptionRequiredStar => 'تفصیل *';

  @override
  String get descriptionRequired => 'تفصیل درکار ہے';

  @override
  String get updateProductBtn => 'پروڈکٹ اپ ڈیٹ کریں';

  @override
  String get uploadServiceThumbnailRequired =>
      'براہِ کرم سروس کا تھمب نیل فوٹو اپ لوڈ کریں';

  @override
  String get serviceUpdatedSuccess => 'سروس کامیابی سے اپ ڈیٹ ہو گئی';

  @override
  String get serviceAddedSuccess => 'سروس کامیابی سے شامل ہو گئی';

  @override
  String get serviceThumbnailPhotoRequired => 'سروس تھمب نیل (تصویر) *';

  @override
  String get uploadServicePhoto => 'سروس کی تصویر اپ لوڈ کریں';

  @override
  String get servicePromoVideoOptional => 'سروس پرومو ویڈیو (اختیاری)';

  @override
  String get videoUploaded => 'ویڈیو اپ لوڈ ہو گئی';

  @override
  String get addShortVideo => 'مختصر ویڈیو شامل کریں';

  @override
  String get serviceNameRequired => 'سروس کا نام *';

  @override
  String get serviceNameMin2 => 'سروس کا نام کم از کم 2 حروف کا ہونا چاہیے';

  @override
  String get startingPriceRupeesRequired => 'ابتدائی قیمت (₹) *';

  @override
  String get durationExampleRequired => 'دورانیہ * (مثلاً 1 گھنٹہ)';

  @override
  String get durationRequired => 'دورانیہ درکار ہے';

  @override
  String get suggestionRequired => 'تجویز *';

  @override
  String get serviceDescriptionRequired => 'سروس کی تفصیل *';

  @override
  String get updateServiceBtn => 'سروس اپ ڈیٹ کریں';

  @override
  String get uploadReelVideoRequired =>
      'براہِ کرم ریل کے لیے ایک ویڈیو اپ لوڈ کریں';

  @override
  String get uploadReelCoverRequired =>
      'براہِ کرم ریل کے لیے کور تھمب نیل (9:16) اپ لوڈ کریں';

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
  String get verifiedOnPlatform => 'Dhondoo To پلیٹ فارم پر تصدیق شدہ';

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
    return 'جمع کرانے میں ناکامی: $error';
  }

  @override
  String get selectFileAndUpload => 'فائل منتخب کریں اور اپ لوڈ کریں';

  @override
  String get uploadDocumentBtn => 'دستاویز اپ لوڈ کریں';

  @override
  String get reelUpdatedSuccess => 'ریل کامیابی سے اپ ڈیٹ ہو گئی';

  @override
  String get reelPublishedSuccess => 'ریل کامیابی سے شائع ہو گئی';

  @override
  String failedToSaveReel(String error) {
    return 'ریل محفوظ کرنے میں ناکامی: $error';
  }

  @override
  String get reelVideoRequired => 'ریل ویڈیو *';

  @override
  String get videoReady => 'ویڈیو تیار ہے';

  @override
  String get uploadVideoRequired => 'ویڈیو اپ لوڈ کریں *';

  @override
  String get cover9by16Required => 'کور (9:16) *';

  @override
  String get uploadCoverRequired => 'کور اپ لوڈ کریں *';

  @override
  String get reelTitleRequired => 'ریل کا عنوان *';

  @override
  String get reelTitleMin2 => 'ریل کا عنوان کم از کم 2 حروف کا ہونا چاہیے';

  @override
  String get descriptionCaptionRequired => 'تفصیل / کیپشن *';

  @override
  String get updateReelBtn => 'ریل اپ ڈیٹ کریں';

  @override
  String get publishReelBtn => 'ریل شائع کریں';

  @override
  String get enumRefurbished => 'تجدید شدہ';

  @override
  String get enumUsed => 'استعمال شدہ (سیکنڈ ہینڈ)';

  @override
  String get enumEconomy => 'اکانومی';

  @override
  String get enumCustom => 'کسٹم';

  @override
  String get enumBulk => 'تھوک';

  @override
  String get enumRegular => 'باقاعدہ';

  @override
  String get enumFeatured => 'نمایاں';

  @override
  String get enumBestseller => 'سب سے زیادہ فروخت';

  @override
  String get enumNewArrival => 'نئی آمد';

  @override
  String get enumDiscount => 'رعایت';

  @override
  String get enumBooking => 'بکنگ';

  @override
  String get enumOnSite => 'آن سائٹ';

  @override
  String get enumRemote => 'ریموٹ';

  @override
  String get enumDefault => 'ڈیفالٹ';

  @override
  String get enumPopular => 'مقبول';

  @override
  String get enumBestValue => 'بہترین قدر';

  @override
  String get enumTopRated => 'اعلیٰ درجہ';

  @override
  String get scanQrShort => 'QR اسکین';

  @override
  String get yourBusiness => 'آپ کا کاروبار';

  @override
  String get businessAlreadyVerified => 'یہ کاروبار پہلے ہی تصدیق شدہ ہے!';

  @override
  String get switchBusinessAccount => 'کاروباری اکاؤنٹ تبدیل کریں';

  @override
  String get addBusiness => 'کاروبار شامل کریں';

  @override
  String switchedActiveBusiness(String name) {
    return 'فعال کاروبار $name پر تبدیل کر دیا گیا';
  }

  @override
  String errorLoadingBusinesses(String error) {
    return 'کاروبار لوڈ کرنے میں خرابی: $error';
  }

  @override
  String get addAnotherBusiness => 'ایک اور کاروبار شامل کریں';

  @override
  String get businessDocuments => 'کاروباری دستاویزات';

  @override
  String get businessDocsSubtitle => 'کاروباری رجسٹریشن اور پتے کا ثبوت';

  @override
  String get manageYourAccount => 'اپنا اکاؤنٹ منظم کریں';

  @override
  String get updateInfo => 'معلومات اپ ڈیٹ کریں';

  @override
  String get deleteAcc => 'اکاؤنٹ حذف کریں';

  @override
  String get verifyYourBusinessBeta => 'اپنے کاروبار کی تصدیق کریں (بیٹا)';

  @override
  String get viewSubscriptionBeta => 'سبسکرپشن دیکھیں (بیٹا)';

  @override
  String get viewYourDocument => 'اپنی دستاویز دیکھیں';

  @override
  String get radiusLabel => 'دائرہ:';

  @override
  String get radiusMax => '100km (زیادہ سے زیادہ)';

  @override
  String get previewLabel => 'پیش نظارہ';

  @override
  String get closeShop => 'دکان بند کریں';

  @override
  String get openShop => 'دکان کھولیں';

  @override
  String couldNotOpenLink(String error, Object url) {
    return 'لنک نہیں کھولا جا سکا: $error';
  }

  @override
  String connectWithName(String name) {
    return '$name سے جڑیں';
  }

  @override
  String get connectWithUs => 'ہم سے جڑیں';

  @override
  String get officialVerifiedMerchant => 'سرکاری تصدیق شدہ تاجر ✓';

  @override
  String get unavailableLabel => 'دستیاب نہیں';

  @override
  String get businessVerificationPending => 'کاروبار کی تصدیق زیرِ التواء ہے';

  @override
  String get officialPremisesVerificationVideo =>
      'سرکاری احاطے کی تصدیق کی ویڈیو';

  @override
  String get failedToPlayVerificationVideo => 'تصدیقی ویڈیو چلانے میں ناکامی';

  @override
  String get verifiedPremisesIdentity =>
      'تصدیق شدہ طبعی احاطہ اور تاجر کی شناخت';

  @override
  String get createNewReceiptOrder => 'نئی رسید اور آرڈر بنائیں';

  @override
  String itemsCount(int count) {
    return '$count اشیاء';
  }

  @override
  String get deliverToCustomer => 'گاہک کو ڈیلیوری:';

  @override
  String get deliveryAddressColon => 'ڈیلیوری کا پتہ:';

  @override
  String get mapsShort => 'نقشے';

  @override
  String get acceptOrderAction => 'آرڈر قبول کریں 🟢';

  @override
  String get rejectOrderAction => 'آرڈر مسترد کریں 🔴';

  @override
  String get confirmPaymentAction => 'ادائیگی کی تصدیق کریں 🟢';

  @override
  String get cancelOrderAction => 'آرڈر منسوخ کریں 🔴';

  @override
  String get markReadyAction => 'تیار نشان زد کریں 🟢';

  @override
  String get handedOverAction => 'حوالے کیا گیا 🟢';

  @override
  String get dispatchCourierAction => 'روانہ کریں / کوریئر بک کریں 🟢';

  @override
  String get trackOrderAction => 'آرڈر ٹریک کریں 🛵';

  @override
  String get cancelCourierAction => 'کوریئر منسوخ کریں 🔴';

  @override
  String get bookingCourierProgress =>
      'کوریئر بک ہو رہا ہے / حیثیت اپ ڈیٹ ہو رہی ہے... ⏳';

  @override
  String get bookingCourierLabel => 'کوریئر بک ہو رہا ہے... ⏳';

  @override
  String get markDeliveredAction => 'ڈیلیور شدہ نشان زد کریں 🟢';

  @override
  String get createEditReceiptAction => 'رسید بنائیں / ترمیم کریں 📄';

  @override
  String get payShopViaUpiAction =>
      'UPI کے ذریعے دکان کو ادائیگی کریں (GPay/PhonePe/Paytm) ⚡';

  @override
  String get viewDownloadReceiptAction => 'رسید دیکھیں / ڈاؤن لوڈ کریں 📄';

  @override
  String get liveTrackDeliveryAction => 'لائیو ڈیلیوری ٹریک کریں 🛵';

  @override
  String get confirmParcelReceivedAction =>
      'پارسل موصول ہونے کی تصدیق کریں / ڈیلیور شدہ نشان زد کریں ✅';

  @override
  String get cancelCourierTitle => 'کوریئر منسوخ کریں؟';

  @override
  String get cancelCourierConfirmBody =>
      'کیا آپ واقعی یہ کوریئر بکنگ منسوخ کرنا چاہتے ہیں؟ اس سے صارف کو مطلع کیا جائے گا اور آرڈر تیار حالت میں واپس آ جائے گا۔';

  @override
  String get noKeepBooking => 'نہیں، بکنگ برقرار رکھیں';

  @override
  String get courierBookingCancelled => 'کوریئر بکنگ منسوخ کر دی گئی ❌';

  @override
  String failedToCancelCourier(String error) {
    return 'کوریئر منسوخ کرنے میں ناکامی: $error';
  }

  @override
  String get yesCancelCourier => 'جی ہاں، کوریئر منسوخ کریں';

  @override
  String couldNotOpenTrackingUrl(String url) {
    return 'ٹریکنگ URL نہیں کھل سکا: $url';
  }

  @override
  String get liveTrackingUnavailable =>
      'لائیو ٹریکنگ لنک ابھی دستیاب نہیں ہے۔ بیچنے والے سے رابطہ کریں یا کوریئر پک اپ کا انتظار کریں۔';

  @override
  String get statusPaymentConfirmed => 'ادائیگی کی تصدیق ہو گئی';

  @override
  String get statusDispatched => 'روانہ کر دیا گیا';

  @override
  String get statusOutForDelivery => 'ڈیلیوری کے لیے نکلا ہے';

  @override
  String get statusOrderCancelled => 'آرڈر منسوخ ہو گیا';

  @override
  String get statusOrderRejectedByShop => 'دکان نے آرڈر مسترد کر دیا';

  @override
  String get stepPlaced => 'دیا گیا';

  @override
  String get stepAccepted => 'قبول کیا گیا';

  @override
  String get stepPreparing => 'تیار ہو رہا ہے';

  @override
  String get stepOnWay => 'راستے میں ہے';

  @override
  String get stepDelivered => 'پہنچا دیا گیا';

  @override
  String get catalogEmptyNotice =>
      'آپ کی دکان کے کیٹلاگ میں ابھی تک کوئی پروڈکٹ نہیں ہے۔';

  @override
  String get pickProductFromShop => 'اپنی دکان سے پروڈکٹ منتخب کریں';

  @override
  String couldNotLoadShopProducts(String error) {
    return 'دکان کی مصنوعات لوڈ نہیں ہو سکیں: $error';
  }

  @override
  String enterItemNameIndex(int index) {
    return 'براہِ کرم آئٹم #$index کا نام درج کریں';
  }

  @override
  String enterItemPricePositive(String name) {
    return 'براہِ کرم \"$name\" کے لیے قیمت (> 0) درج کریں';
  }

  @override
  String failedToCreateReceiptOrder(String error) {
    return 'رسید اور آرڈر بنانے میں ناکامی: $error';
  }

  @override
  String get noShopToCreateReceipt =>
      'رسید بنانے کے لیے آپ کو پہلے ایک دکان بنانی ہوگی۔';

  @override
  String get createReceiptAndOrder => 'رسید اور آرڈر بنائیں';

  @override
  String get customerDetails => 'صارف کی تفصیلات';

  @override
  String get customerNameRequired => 'صارف کا نام *';

  @override
  String get enterCustomerName => 'صارف کا نام درج کریں';

  @override
  String get customerPhoneRequired => 'صارف کا فون نمبر *';

  @override
  String get enterValidPhone => 'درست فون نمبر درج کریں';

  @override
  String get counterPickup => 'کاؤنٹر / پک اپ';

  @override
  String get homeDelivery => 'ہوم ڈیلیوری 🚗💨';

  @override
  String get deliveryAddressRequired => 'ڈیلیوری کا پتہ *';

  @override
  String get deliveryChargeOptional => 'ڈیلیوری چارج (₹) (اختیاری)';

  @override
  String get orderPaymentStatus => 'آرڈر / ادائیگی کی حیثیت';

  @override
  String get deliveredPaid => 'پہنچا دیا گیا / ادا شدہ';

  @override
  String get acceptedPending => 'قبول شدہ / زیرِ التواء';

  @override
  String get noteOptional => 'نوٹ (اختیاری)';

  @override
  String get itemsParticulars => 'اشیاء / تفصیلات';

  @override
  String get catalogBtn => 'کیٹلاگ';

  @override
  String itemIndexNameRequired(int index) {
    return 'آئٹم #$index نام *';
  }

  @override
  String get unitPriceRequired => 'فی اکائی قیمت (₹) *';

  @override
  String subtotalItemsCount(int count) {
    return 'ذیلی مجموعہ ($count اشیاء)';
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
  String get grandTotal => 'مجموعی کل';

  @override
  String get creatingOrderAndReceipt => 'آرڈر اور رسید بنائی جا رہی ہے...';

  @override
  String get createOrderAndGenerateReceipt => 'آرڈر بنائیں اور رسید تیار کریں';

  @override
  String get orderReceiptUpdated => 'آرڈر اور رسید کامیابی سے اپ ڈیٹ ہو گئے!';

  @override
  String failedToUpdateReceipt(String error) {
    return 'رسید اپ ڈیٹ کرنے میں ناکامی: $error';
  }

  @override
  String shareOrderReceiptFromShop(String id, String shop) {
    return '$shop کی طرف سے آرڈر رسید #$id';
  }

  @override
  String shareOrderReceiptId(String id) {
    return 'آرڈر رسید #$id';
  }

  @override
  String couldNotShareReceipt(String error) {
    return 'رسید شیئر نہیں ہو سکی: $error';
  }

  @override
  String get editOrderAndReceipt => 'آرڈر اور رسید میں ترمیم کریں';

  @override
  String get orderReceiptPreview => 'آرڈر رسید کا پیش نظارہ';

  @override
  String get orderReceipt => 'آرڈر رسید';

  @override
  String get editItemsDetailsTooltip => 'اشیاء / تفصیلات میں ترمیم کریں';

  @override
  String get shareDownloadReceiptTooltip => 'رسید شیئر / ڈاؤن لوڈ کریں';

  @override
  String get shareDownloadReceiptBtn => 'رسید شیئر / ڈاؤن لوڈ کریں';

  @override
  String get editOrderReceiptDetails =>
      'آرڈر اور رسید کی تفصیلات میں ترمیم کریں';

  @override
  String get deliveryAddressOptional => 'ڈیلیوری کا پتہ (اختیاری)';

  @override
  String get saveAndUpdateReceipt => 'محفوظ کریں اور رسید اپ ڈیٹ کریں';

  @override
  String get officialOrderReceipt => 'سرکاری آرڈر رسید';

  @override
  String get phonePrefix => 'فون: ';

  @override
  String get shopQr => 'دکان QR';

  @override
  String get orderIdPrefix => 'آرڈر ID: ';

  @override
  String get counterPickupUpper => 'کاؤنٹر / پک اپ';

  @override
  String get homeDeliveryUpper => 'ہوم ڈیلیوری';

  @override
  String get customerNameUpper => 'صارف کا نام';

  @override
  String get customerPhoneUpper => 'صارف کا فون';

  @override
  String get addressUpper => 'پتہ';

  @override
  String get particularsUpper => 'تفصیلات';

  @override
  String get qtyUpper => 'مقدار';

  @override
  String get rateUpper => 'شرح';

  @override
  String get amountUpper => 'رقم';

  @override
  String get totalUpper => 'کل';

  @override
  String get rupeesInWordsPrefix => 'الفاظ میں روپے: ';

  @override
  String get notePrefix => 'نوٹ: ';

  @override
  String forShopUpper(String shop) {
    return 'برائے $shop';
  }

  @override
  String get authorizedSignature => 'مجاز دستخط';

  @override
  String get orderPaymentTitle => 'آرڈر کی ادائیگی';

  @override
  String orderShopSubtitle(String id, String shop) {
    return 'آرڈر #$id • $shop';
  }

  @override
  String get shareQr => 'QR شیئر کریں';

  @override
  String get downloadQr => 'QR ڈاؤن لوڈ کریں';

  @override
  String get totalPayableUpper => 'کل قابلِ ادائیگی';

  @override
  String get noQrUploadedNotice =>
      'اس دکاندار نے ابھی تک کوئی QR کوڈ اپ لوڈ نہیں کیا ہے۔\nآپ نیچے دی گئی ان کی UPI ID استعمال کر کے ادائیگی کر سکتے ہیں۔';

  @override
  String get scanAndPayAnyUpi =>
      'کسی بھی UPI ایپ سے اسکین کریں اور ادائیگی کریں (GPay, PhonePe, Paytm, BHIM)';

  @override
  String get payViaUpiAppTitle =>
      'UPI ایپ کے ذریعے ادائیگی کریں (GPay / PhonePe / Paytm)';

  @override
  String payViaSecondaryUpiWithId(String upi) {
    return 'ثانوی UPI کے ذریعے ادائیگی کریں ($upi)';
  }

  @override
  String get payViaSecondaryUpi => 'ثانوی UPI کے ذریعے ادائیگی کریں';

  @override
  String get primaryUpiId => 'بنیادی UPI ID';

  @override
  String get secondaryUpiId => 'ثانوی UPI ID';

  @override
  String get shopPaymentNote => 'دکان ادائیگی نوٹ';

  @override
  String get copied => 'کاپی ہو گیا';

  @override
  String copiedPasteUpi(String label) {
    return '$label کاپی ہو گئی! آپ اسے اپنی UPI ایپ میں پیسٹ کر سکتے ہیں۔';
  }

  @override
  String get couldNotOpenPaymentApp =>
      'ادائیگی ایپ خودکار طور پر نہیں کھل سکی۔ براہِ کرم QR کوڈ استعمال کریں یا UPI ID کاپی کریں۔';

  @override
  String get mainScannerQr => 'مرکزی اسکینر QR';

  @override
  String get scannerQr1TapFlip => 'اسکینر QR 1 (پلٹنے کے لیے ٹیپ کریں 🔄)';

  @override
  String get scannerQr2TapFlip => 'اسکینر QR 2 (پلٹنے کے لیے ٹیپ کریں 🔄)';

  @override
  String get noAddressStringProvided => 'کوئی پتہ فراہم نہیں کیا گیا';

  @override
  String gpsCoordinatesValue(String coords) {
    return 'GPS نقاط: $coords';
  }

  @override
  String get customTrackingLinkOptional => 'کسٹم ٹریکنگ لنک / URL (اختیاری)';

  @override
  String get customTrackingHint => 'مثلاً Uber/Porter/Dunzo ٹریکنگ لنک...';

  @override
  String get driverPartnerName => 'ڈرائیور / پارٹنر کا نام';

  @override
  String get driverNameExample => 'مثلاً رمیش';

  @override
  String get driverPhoneNumber => 'ڈرائیور کا فون نمبر';

  @override
  String get statusMessageDeliveryNote => 'حیثیت کا پیغام / ڈیلیوری نوٹ';

  @override
  String get statusMessageExample =>
      'مثلاً راستے میں ہے! متوقع ڈیلیوری 20 منٹ۔';

  @override
  String get updatingStatusDots => 'حیثیت اپ ڈیٹ ہو رہی ہے...';

  @override
  String get liveDeliveryTrackingTitle => 'لائیو ڈیلیوری ٹریکنگ 🛵';

  @override
  String orderPartnerSubtitle(String id, String partner) {
    return 'آرڈر: #$id • پارٹنر: $partner';
  }

  @override
  String statusWithColon(String status) {
    return 'حیثیت: $status';
  }

  @override
  String trackingIdEtaSubtitle(String id, String eta) {
    return 'ٹریکنگ ID: $id • ETA: $eta';
  }

  @override
  String get storePickupLocation => 'اسٹور پک اپ کا مقام';

  @override
  String get customerDropoffDestination => 'گاہک کی ڈراپ آف منزل';

  @override
  String get callAgent => 'ایجنٹ کو کال کریں';

  @override
  String get liveGpsMapSimulationActive => 'لائیو GPS نقشہ سمولیشن فعال ہے 📍';

  @override
  String get riderPositionBroadcast =>
      'رائیڈر کی پوزیشن: لائیو GPS براڈکاسٹ فعال ہے';

  @override
  String get openExternalTrackingWebsite =>
      'بیرونی ڈیلیوری پارٹنر ٹریکنگ ویب سائٹ کھولیں 🌐';

  @override
  String get defaultPartnerSelf => 'دکان / سیلف ڈیلیوری';

  @override
  String get defaultRiderAgent => 'ڈیلیوری ایجنٹ';

  @override
  String get defaultDeliveryNote =>
      'آرڈر روانہ کر دیا گیا اور ڈیلیوری کے لیے راستے میں ہے! 🛵';

  @override
  String get guidelinesRequiredError =>
      'آگے بڑھنے سے پہلے براہِ کرم تصدیقی رہنما اصول قبول کریں';

  @override
  String get paymentFailedCancelledError =>
      'ادائیگی ناکام ہو گئی یا منسوخ کر دی گئی';

  @override
  String get paymentInitFailedError => 'ادائیگی شروع کرنے میں ناکامی';

  @override
  String get documentUploadFailedError => 'دستاویز اپ لوڈ ناکام ہو گئی';

  @override
  String get videoSubmissionFailedError => 'ویڈیو جمع کرانے میں ناکامی';

  @override
  String get tomorrowAt2Pm => 'کل دوپہر 2:00 بجے';

  @override
  String get requestEnterpriseAppointment =>
      'انٹرپرائز اپائنٹمنٹ کی درخواست کریں';

  @override
  String get contactPersonNameRequired => 'رابطہ شخص کا نام *';

  @override
  String get mobilePhoneRequired => 'موبائل / فون نمبر *';

  @override
  String get preferredMeetingDateTime => 'پسندیدہ ملاقات کی تاریخ اور وقت';

  @override
  String get businessSizeSpecialReq => 'کاروبار کا حجم اور خصوصی تقاضے';

  @override
  String get enterpriseRequirementsHint =>
      'مثلاً 5 اسٹور چین انضمام، ERP سیٹ اپ';

  @override
  String get fillNameAndPhoneError =>
      'براہِ کرم اپنا نام اور فون نمبر درج کریں۔';

  @override
  String get appointmentRequestedTitle => 'اپائنٹمنٹ کی درخواست کر دی گئی!';

  @override
  String get appointmentRequestedBody =>
      'آپ کی انٹرپرائز اپائنٹمنٹ کی درخواست کامیابی سے جمع کرا دی گئی ہے۔ ہماری انٹرپرائز ٹیم جلد ہی آپ سے رابطہ کرے گی۔';

  @override
  String get submittingRequest => 'درخواست جمع ہو رہی ہے...';

  @override
  String get submitAppointmentRequest => 'اپائنٹمنٹ کی درخواست جمع کریں';

  @override
  String get subscriptionPlans => 'سبسکرپشن پلانز';

  @override
  String get businessVerificationRequired => 'کاروبار کی تصدیق درکار ہے 🛡️';

  @override
  String get verificationRequiredForSubDesc =>
      'سبسکرپشن پلان خریدنے یا فعال کرنے سے پہلے آپ کے کاروبار کی شناخت کی سرکاری طور پر تصدیق ہونی ضروری ہے۔';

  @override
  String get goToBusinessVerification => 'کاروبار کی تصدیق پر جائیں';

  @override
  String get mostPopular => 'سب سے مقبول';

  @override
  String get premiumPlan => 'پریمیم پلان';

  @override
  String get perMonthSuffix => '/ مہینہ';

  @override
  String get planFeatureUnlimitedListings =>
      'لامحدود پروڈکٹ، سروس اور ریل لسٹنگز';

  @override
  String get planFeaturePriorityGps => 'ترجیحی GPS تلاش اور تصدیق شدہ تاجر بیج';

  @override
  String get planFeatureAnalyticsOrders =>
      'جدید تجزیات اور براہِ راست صارف آرڈرز';

  @override
  String get planFeaturePrioritySupport => '24/7 ترجیحی سپورٹ';

  @override
  String get subscribePremiumBtn => '₹299.00 / مہینہ میں سبسکرائب کریں';

  @override
  String get enterpriseUpper => 'انٹرپرائز';

  @override
  String get enterprisePlan => 'انٹرپرائز پلان';

  @override
  String get customMultiStorePricing => 'کسٹم ملٹی اسٹور قیمتیں';

  @override
  String get enterpriseFeatureMultiStore =>
      'ملٹی اسٹور اور چین کاروباری انتظام';

  @override
  String get enterpriseFeatureAccountManager =>
      'مخصوص اکاؤنٹ مینیجر اور کسٹم آن بورڈنگ';

  @override
  String get enterpriseFeatureApiErp => 'کسٹم API، ERP اور بلنگ سسٹم انضمام';

  @override
  String get enterpriseFeatureMarketing => 'موزوں مارکیٹنگ اور مقامی مہمات';

  @override
  String get businessVerificationTitle => 'کاروبار کی تصدیق';

  @override
  String businessIdPrefix(String id) {
    return 'کاروبار ID: $id';
  }

  @override
  String get unverifiedLabel => 'غیر تصدیق شدہ';

  @override
  String get selectVerificationPlan => 'تصدیقی پلان منتخب کریں';

  @override
  String get recommendedSave49 => 'تجویز کردہ • ₹49 بچائیں';

  @override
  String get verificationComboTitle => 'تصدیق + 1 ماہ کا سبسکرپشن کومبو';

  @override
  String get verificationComboBullets =>
      '• سرکاری تصدیقی بیج کا جائزہ\n• 1 ماہ کی مکمل رسائی: لامحدود مصنوعات، ریلز اور ڈیلیوری\n• رقم واپسی کی پالیسی: منسوخی پر ₹250.00 واپس (₹149 تصدیقی فیس رکھی جائے گی)';

  @override
  String get verificationOnly => 'صرف تصدیق';

  @override
  String get verificationOnlyBullets =>
      '• یک بارگی تصدیقی پروسیسنگ فیس\n• تصدیق شدہ بیج کے لیے ایڈمن کا جائزہ\n• سختی سے ناقابلِ واپسی';

  @override
  String get benefitsOfVerification => 'تصدیق کے فوائد';

  @override
  String get benefitVerifiedStatusDesc =>
      'کامیاب ایڈمن منظوری کے بعد سرکاری تصدیق شدہ تاجر کی حیثیت حاصل کریں۔';

  @override
  String get benefitIdentityValidationTitle => 'شناخت اور ثبوت کی توثیق';

  @override
  String get benefitIdentityValidationDesc =>
      'آپ کی کاروباری رجسٹریشن، پتے کا ثبوت اور دکان کے احاطے کی ویڈیو کی توثیق کرتا ہے۔';

  @override
  String get benefitSubscriptionGrowthTitle => 'سبسکرپشن اور ترقی';

  @override
  String get benefitSubscriptionGrowthDesc =>
      'لامحدود مصنوعات، ریلز اور ڈیلیوری خصوصیات کو غیر مقفل کریں۔';

  @override
  String get comboRefundPolicyTitle => 'کومبو آفر رقم واپسی کی پالیسی';

  @override
  String get nonRefundablePolicyTitle => 'ناقابلِ واپسی پالیسی';

  @override
  String get comboRefundPolicyDesc =>
      'اگر آپ سبسکرپشن پلان منسوخ کرتے ہیں تو ₹250.00 آپ کے اصل ادائیگی کے طریقے میں واپس کر دیے جائیں گے۔ ₹149 تصدیقی پروسیسنگ فیس ناقابلِ واپسی ہے اور رکھی جائے گی۔';

  @override
  String get nonRefundablePolicyDesc =>
      '₹149 تصدیقی فیس ناقابلِ واپسی ہے، چاہے آپ کی تصدیقی درخواست مسترد ہی کیوں نہ ہو جائے۔ اگر ایڈمن درست شدہ ثبوت مانگے تو آپ دوبارہ ادائیگی کیے بغیر جمع کرا سکتے ہیں۔';

  @override
  String get verificationProcess => 'تصدیق کا عمل';

  @override
  String get verifStep1 => 'رہنما اصول پڑھیں اور اپنا پلان منتخب کریں۔';

  @override
  String get verifStep2Combo =>
      'Razorpay کے ذریعے ₹399.00 (تصدیق + 1 ماہ کی سبسکرپشن) ادا کریں۔';

  @override
  String get verifStep2Standard =>
      'Razorpay کے ذریعے ₹149.00 تصدیقی فیس ادا کریں۔';

  @override
  String get verifStep3 =>
      'کاروباری دستاویزات جمع کرائیں (GST/رجسٹریشن/شناختی ثبوت)۔';

  @override
  String get verifStep4 =>
      'دستاویزات منظور ہونے کے بعد، دکان کے احاطے کی 15-30 سیکنڈ کی ویڈیو اپ لوڈ کریں۔';

  @override
  String get verifStep5 => 'ایڈمن کا جائزہ اور سرکاری کاروباری تصدیقی بیج!';

  @override
  String get guidelinesCheckboxCombo =>
      'میں نے رہنما اصول پڑھ لیے ہیں اور ان سے متفق ہوں۔ میں سمجھتا/سمجھتی ہوں کہ سبسکرپشن منسوخ کرنے پر ₹399 میں سے ₹250 قابلِ واپسی ہیں، جبکہ ₹149 تصدیقی فیس ناقابلِ واپسی ہے۔';

  @override
  String get guidelinesCheckboxStandard =>
      'میں نے تصدیق کے رہنما اصول پڑھ لیے ہیں اور سمجھ لیے ہیں۔ میں سمجھتا/سمجھتی ہوں کہ اگر میری درخواست منظور نہ ہو تب بھی ₹149 تصدیقی فیس ناقابلِ واپسی ہے۔';

  @override
  String get processingBillingTransaction => 'ادائیگی کا عمل جاری ہے...';

  @override
  String get pay399Continue => '₹399.00 ادا کریں اور جاری رکھیں';

  @override
  String get pay149Continue => '₹149.00 ادا کریں اور جاری رکھیں';

  @override
  String get paymentInitiationVerified => 'ادائیگی کی شروعات کی تصدیق ہو گئی';

  @override
  String transactionIdLabel(String id) {
    return 'ٹرانزیکشن ID: $id';
  }

  @override
  String get createdStatus => 'تخلیق شدہ';

  @override
  String gatewayOrderIdLabel(String id) {
    return 'گیٹ وے آرڈر ID: $id';
  }

  @override
  String paymentInitiatedNextPhaseDesc(String amount) {
    return '₹$amount ادائیگی شروع کر دی گئی۔ اگلے تصدیقی مرحلے میں، آپ ایڈمن کے جائزے کے لیے اپنی کاروباری دستاویزات اور احاطے کی ویڈیو کا ثبوت جمع کرائیں گے۔';
  }

  @override
  String get continueToVerificationDashboard => 'تصدیقی ڈیش بورڈ پر جائیں';

  @override
  String get backToBusinessManagement => 'کاروباری مینجمنٹ پر واپس جائیں';

  @override
  String get docTypeBusinessReg => 'کاروباری رجسٹریشن / لائسنس';

  @override
  String get docTypeTaxCert => 'ٹیکس / GST سرٹیفکیٹ';

  @override
  String get docTypeIdentityProof => 'سرکاری شناختی ثبوت';

  @override
  String get docTypeAddressProof => 'کاروباری پتے کا ثبوت';

  @override
  String get docTypeTradeLicense => 'تجارت / FSSAI لائسنس';

  @override
  String get docTypeOther => 'دیگر معاون دستاویز';

  @override
  String get addBusinessDocument => 'کاروباری دستاویز شامل کریں';

  @override
  String get selectDocumentType => 'دستاویز کی قسم منتخب کریں:';

  @override
  String get documentNameOptional => 'دستاویز کا نام (اختیاری)';

  @override
  String get documentNumberOptional => 'دستاویز نمبر / ID (اختیاری)';

  @override
  String get verificationDashboard => 'تصدیقی ڈیش بورڈ';

  @override
  String get refreshStatusTooltip => 'حیثیت ریفریش کریں';

  @override
  String appIdPrefix(String id) {
    return 'درخواست ID: $id';
  }

  @override
  String get step1VerificationFee => 'مرحلہ 1: تصدیقی فیس';

  @override
  String get oneTimeFee149 => '₹149.00 یک بارگی فیس';

  @override
  String get pay149UnlockDesc =>
      'کاروباری دستاویزات اپ لوڈ کرنے اور احاطے کی ویڈیو تصدیق کو غیر مقفل کرنے کے لیے ₹149 پروسیسنگ فیس ادا کریں۔';

  @override
  String get pay149ViaRazorpay => 'Razorpay کے ذریعے ₹149.00 ادا کریں';

  @override
  String get reviewerFeedback => 'جائزہ کار کی رائے';

  @override
  String get uploadingVerificationVideo => 'تصدیقی ویڈیو اپ لوڈ ہو رہی ہے...';

  @override
  String get uploadingDocumentFile => 'دستاویز فائل اپ لوڈ ہو رہی ہے...';

  @override
  String get step2BusinessDocuments => 'مرحلہ 2: کاروباری دستاویزات';

  @override
  String get addDocumentTooltip => 'دستاویز شامل کریں';

  @override
  String get step2LockedDesc =>
      'مرحلہ 2 مقفل ہے: دستاویزات اپ لوڈ کرنے کو غیر مقفل کرنے کے لیے مرحلہ 1 میں ₹149 تصدیقی فیس ادا کریں۔';

  @override
  String get noDocumentsUploadedYet =>
      'ابھی تک کوئی دستاویز اپ لوڈ نہیں کی گئی۔';

  @override
  String get step3VerificationVideo => 'مرحلہ 3: احاطے کی ویڈیو';

  @override
  String get verificationVideoUploaded => 'احاطے کی ویڈیو اپ لوڈ ہو گئی';

  @override
  String get recordSelectShopVideo =>
      '15-30 سیکنڈ کی دکان کی ویڈیو ریکارڈ/منتخب کریں';

  @override
  String get shopVideoInstructions =>
      'ویڈیو میں اپنی دکان کا سامنے والا حصہ، دکان کے نام کا بورڈ، اور مالک/احاطے کو واضح طور پر دکھائیں۔';

  @override
  String get step3LockedFeeDesc =>
      'مرحلہ 3 مقفل ہے: پہلے مرحلہ 1 میں ₹149 تصدیقی فیس ادا کریں۔';

  @override
  String get step3LockedDocsDesc =>
      'مرحلہ 3 مقفل ہے: اوپر مرحلہ 2 میں مطلوبہ کاروباری دستاویزات اپ لوڈ کریں اور ویڈیو تصدیق کو غیر مقفل کرنے کے لیے ایڈمن کی منظوری کا انتظار کریں۔';

  @override
  String get verificationCompleteApprovedDesc =>
      'تصدیق مکمل اور منظور ہو گئی 🛡️ کسی اضافی ویڈیو یا دستاویز کے اپ لوڈ کی ضرورت نہیں ہے۔';

  @override
  String get videoSubmittedUnderReviewDesc =>
      'ویڈیو جمع کرا دی گئی ہے اور ایڈمن کے جائزے میں ہے۔ تصدیق ہونے کے بعد آپ کو مطلع کیا جائے گا۔';

  @override
  String get rerecordLiveShopVideo =>
      'دوبارہ ریکارڈ کریں اور لائیو دکان کی ویڈیو جمع کرائیں';

  @override
  String get record15to30sShopVideo =>
      '🎥 15-30 سیکنڈ کی لائیو دکان کی ویڈیو ریکارڈ کریں';

  @override
  String get verifStatusApprovedDesc =>
      'مبارک ہو! آپ کے کاروبار کی شناخت سرکاری طور پر تصدیق ہو چکی ہے۔';

  @override
  String get verifStatusRejectedDesc =>
      'آپ کی تصدیق کی درخواست مسترد کر دی گئی ہے۔ براہِ کرم نیچے دی گئی رائے کا جائزہ لیں۔';

  @override
  String get videoReuploadRequired => 'ویڈیو دوبارہ اپ لوڈ درکار ہے';

  @override
  String get videoReuploadRequiredDesc =>
      'جائزہ کار نے نئی احاطے کی تصدیقی ویڈیو کی درخواست کی ہے۔';

  @override
  String get videoUnderAdminReview => 'ویڈیو ایڈمن کے جائزے میں ہے';

  @override
  String get videoUnderAdminReviewDesc =>
      'آپ کی جمع کرائی گئی ویڈیو کی فی الحال ایڈمن کے ذریعے تصدیق کی جا رہی ہے۔';

  @override
  String get videoSubmitted => 'ویڈیو جمع کرا دی گئی';

  @override
  String get videoSubmittedDesc =>
      'احاطے کی ویڈیو کامیابی سے جمع کرا دی گئی۔ ایڈمن کے جائزے کا انتظار ہے۔';

  @override
  String get uploadVerificationVideoTitle => 'تصدیقی ویڈیو اپ لوڈ کریں';

  @override
  String get uploadVerificationVideoDesc =>
      'براہِ کرم نیچے 15-30 سیکنڈ کی دکان کے احاطے کی ویڈیو ریکارڈ کر کے جمع کرائیں۔';

  @override
  String get verificationExpiredTitle => 'تصدیق کی میعاد ختم ہو گئی';

  @override
  String get verificationExpiredDesc =>
      'آپ کے تصدیقی سیشن کی میعاد ختم ہو گئی ہے۔ دوبارہ شروع کرنے کے لیے براہِ کرم ریفریش کریں۔';

  @override
  String get verificationStarted => 'تصدیق شروع ہو گئی';

  @override
  String get verificationStartedDesc =>
      'تصدیق شروع ہو گئی۔ نیچے اپنی دکان کی ویڈیو ریکارڈ کر کے جمع کرائیں۔';

  @override
  String typePrefix(String type) {
    return 'قسم: $type';
  }

  @override
  String rejectionReasonPrefix(String reason) {
    return 'مسترد ہونے کی وجہ: $reason';
  }

  @override
  String get paymentInitiated => 'ادائیگی شروع کی گئی';

  @override
  String get paymentCompleted => 'ادائیگی مکمل ہو گئی';

  @override
  String get documentUploadRequired => 'دستاویز اپ لوڈ درکار ہے';

  @override
  String get documentUploaded => 'دستاویز اپ لوڈ ہو گئی';

  @override
  String get adminUnderReview => 'ایڈمن کے جائزے میں';

  @override
  String get documentApproved => 'دستاویز منظور ہو گئی';

  @override
  String get trackerStep1Title => '1. تصدیق شروع ہو گئی';

  @override
  String get trackerStep1Sub => 'کاروباری شناخت کا عمل شروع کر دیا گیا۔';

  @override
  String get trackerStep2Title =>
      '2. فیس ادا کر دی گئی - دستاویزات اپ لوڈ کریں';

  @override
  String get trackerStep2Sub =>
      '₹149.00 ادائیگی مکمل۔ مرحلہ 2 (دستاویزات) غیر مقفل ہو گیا۔';

  @override
  String get trackerStep3Title => '3. دستاویزات جمع کرا دی گئیں';

  @override
  String get trackerStep3Sub =>
      'دستاویزات اپ لوڈ ہو گئیں، ایڈمن کے جائزے اور منظوری کا انتظار ہے۔';

  @override
  String get trackerStep4Title => '4. دستاویزات منظور ہو گئیں';

  @override
  String get trackerStep4Sub =>
      'دستاویزات منظور ہو گئیں! مرحلہ 3 (ویڈیو) غیر مقفل ہو گیا۔';

  @override
  String get trackerStep5Title => '5. ویڈیو جمع کرا دی گئی';

  @override
  String get trackerStep5Sub =>
      'دکان کے احاطے کی ویڈیو جمع کرا دی گئی، حتمی ایڈمن جائزے میں ہے۔';

  @override
  String get trackerStep6Title => '6. کاروبار تصدیق شدہ';

  @override
  String get trackerStep6Sub => 'سرکاری تصدیق شدہ تاجر بیج فعال ہے۔';

  @override
  String get verificationProgress => 'تصدیق کی پیشرفت';

  @override
  String get rejectedFallbackDesc =>
      'ایڈمن کے جائزے کے ذریعے تصدیق مسترد کر دی گئی۔ براہِ کرم سپورٹ سے رابطہ کریں۔';

  @override
  String get reuploadFallbackDesc =>
      'دوبارہ اپ لوڈ درکار ہے: براہِ کرم نئی احاطے کی ویڈیو ریکارڈ کر کے جمع کرائیں۔';

  @override
  String get expiredFallbackDesc =>
      'تصدیقی سیشن کی میعاد ختم ہو گئی۔ تصدیق دوبارہ شروع کرنے کے لیے براہِ کرم ریفریش کریں۔';

  @override
  String get youAreHere => 'آپ یہاں ہیں';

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
    return 'نوٹس: معلوم شدہ ضلع \"$detectedDistrict\" ہے، لیکن آپ نے \"$enteredDistrict\" درج کیا ہے۔ برائے مہربانی نقشے پر تصدیق کریں۔';
  }

  @override
  String get manageSocialMediaLinks => 'سوشل میڈیا لنکس کو منظم کریں';

  @override
  String get refreshLiveLinks => 'لائیو لنکس کو تازگی بخشیں';

  @override
  String get pleaseAddAtLeastOneSocialLink =>
      'براہ کرم محفوظ کرنے سے پہلے کم از کم ایک سوشل میڈیا لنک شامل کریں۔';

  @override
  String pleaseEnterValidLinkForPlatform(String platform) {
    return 'براہ کرم $platform کے لیے ایک درست لنک درج کریں۔ فیلڈ خالی نہیں ہو سکتا۔';
  }

  @override
  String get loginSessionExpired =>
      'آپ کا لاگ ان سیشن ختم ہو گیا ہے۔ برائے مہربانی تبدیلیوں کو محفوظ کرنے کے لیے دوبارہ لاگ ان کریں۔';

  @override
  String get addSocialLinksBannerText =>
      'زیادہ سے زیادہ 5 سوشل میڈیا یا ویب سائٹ لنکس شامل کریں۔ باضابطہ برانڈ لوگو آپ کے عوامی دکان کے صفحے پر دکھائے جائیں گے!';

  @override
  String get socialMediaLinksMax5 => 'سوشل میڈیا لنکس (زیادہ سے زیادہ 5)';

  @override
  String socialLinksAddedCount(Object count) {
    return '$count/5 شامل کیے گئے';
  }

  @override
  String get noSocialLinksAddedYet =>
      'ابھی تک کوئی سوشل میڈیا لنک شامل نہیں کیا گیا۔\nشروع کرنے کے لیے نیچے \"+ سوشل لنک شامل کریں\" پر ٹیپ کریں!';

  @override
  String get addSocialLinkBtn => '+ سوشل لنک شامل کریں';

  @override
  String get savingChanges => 'تبدیلیاں محفوظ ہو رہی ہیں...';

  @override
  String get saveSocialLinks => 'سوشل لنکس محفوظ کریں';

  @override
  String get noBusinessRegisteredYet => 'ابھی تک کوئی کاروبار رجسٹرڈ نہیں ہے';

  @override
  String get storeStatus => 'اسٹور کی حیثیت';

  @override
  String get currentlyOpenAcceptingOrders =>
      'فی الحال کھلا ہے اور آرڈر قبول کر رہا ہے';

  @override
  String get currentlyClosed => 'فی الحال بند ہے';

  @override
  String get shopQrCode => 'دکان کا QR کوڈ';

  @override
  String get manageSubscriptionPlans => 'سبسکرپشن پلانز کو منظم کریں';

  @override
  String get paymentMethodsAndQr => 'ادائیگی کے طریقے اور QR';

  @override
  String get socialLinksSettings => 'سوشل لنکس کی ترتیبات';

  @override
  String get businessQrCode => 'کاروباری QR کوڈ';

  @override
  String failedToShareQr(String error) {
    return 'QR شیئر کرنے میں ناکامی: $error';
  }

  @override
  String get scanToViewBusinessProfile =>
      'کاروباری پروفائل اور کیٹلاگ دیکھنے کے لیے اسکین کریں';

  @override
  String get poweredByDhondooTo => 'Powered by Dhondoo To';

  @override
  String get shareQrCode => 'QR کوڈ شیئر کریں';

  @override
  String get editProfileName => 'پروفائل نام میں ترمیم کریں';

  @override
  String get deploymentAndSystemVersion => 'ڈپلومینٹ اور سسٹم کا ورژن';

  @override
  String get updateAvailable => 'آپ ڈیٹ دستیاب ہے 🚀';

  @override
  String get newDeploymentVersionReady =>
      'نیا ورژن تیار ہے۔ جدید ترین خصوصیات حاصل کرنے کے لیے ابھی اپ ڈیٹ کریں۔';

  @override
  String get checkForDeploymentUpdates => 'اپ ڈیٹس کے لیے چیک کریں';

  @override
  String get runningOlderCommitBuild => 'آپ ایک پرانا بلڈ استعمال کر رہے ہیں۔';

  @override
  String get appRunningLatestDeployedBuild =>
      'آپ کی ایپ جدید ترین بلڈ پر چل رہی ہے۔';

  @override
  String get helpSupportHub => 'مدد اور معاونت کا مرکز';

  @override
  String get howCanWeHelpYou => 'ہم آپ کی کیا مدد کر سکتے ہیں؟';

  @override
  String get helpHubSubtitle =>
      'ہماری سپورٹ ٹیم سے رابطہ کریں یا ویڈیو گائیڈز دیکھیں۔';

  @override
  String get directSupportChannels => 'براہ راست سپورٹ کے ذرائع';

  @override
  String get officialVideoGuidesAndSocials => 'باضابطہ ویڈیو گائیڈز اور سوشل';

  @override
  String get whatsAppSupport => 'WhatsApp سپورٹ';

  @override
  String get whatsAppSupportSub =>
      'WhatsApp پر ہماری سپورٹ ٹیم سے براہ راست چیٹ کریں';

  @override
  String get emailSupport => 'ای میل سپورٹ';

  @override
  String get emailSupportSub =>
      'ہمیں dhondooto@gmail.com پر تفصیلی پیغام بھیجیں';

  @override
  String get youTubeChannelAndGuides => 'YouTube چینل اور گائیڈز';

  @override
  String get youTubeChannelSub => 'مرحلہ وار ویڈیو سبق دیکھیں';

  @override
  String get instagramHandle => 'Instagram ہینڈل';

  @override
  String get instagramHandleSub =>
      'تحديثات کے لیے ہمیں Instagram پر فالو کریں (@whoami_amarjeet)';

  @override
  String get facebookPage => 'Facebook صفحہ';

  @override
  String get facebookPageSub => 'ہماری Facebook کمیونٹی سے جڑیں';

  @override
  String get merchantSubscriptions => 'تاجر کی سبسکرپشنز';

  @override
  String get merchantFeatureOnly => 'صرف تاجروں کے لیے خاصیت';

  @override
  String get merchantFeatureOnlySub =>
      'لامحدود پراڈکٹس، ریلز اور خدمات پوسٹ کرنے کے لیے تاجروں کے لیے بنائے گئے پلانز۔';

  @override
  String get createBusinessRegisterShop => 'کاروبار بنائیں / دکان رجسٹر کریں';

  @override
  String get subscriptionActivatedTitle => 'سبسکرپشن فعال ہو گئی!';

  @override
  String get subscriptionActivatedContent =>
      'آپ کی ادائیگی کامیاب رہی اور آپ کی سبسکرپشن اب فعال ہے۔';

  @override
  String get paymentNotProcessed => 'ادائیگی عمل میں نہیں آئی';

  @override
  String get unlimitedSubscriptionPlans => 'لامحدود سبسکرپشن پلانز';

  @override
  String get unableToFetchPlanPrices =>
      'سرور سے پلان کی قیمتیں حاصل کرنے میں ناکامی۔ بعد میں دوبارہ کوشش کریں۔';

  @override
  String get officialVerifiedAccountSubInfo =>
      'باضابطہ تصدیق شدہ اکاؤنٹ: سبسکرپشن لامحدود تخلیق کی اجازت دیتی ہے۔';

  @override
  String get unverifiedAccountSubInfo =>
      'غیر تصدیق شدہ اکاؤنٹ: مفت حد سے آگے پوسٹ کرنے کے لیے نیچے سبسکرپشن فعال کریں!';

  @override
  String get dailyPass24Hours => 'ڈیلی پاس • 24 گھنٹے لامحدود';

  @override
  String get dailyAccessPass => 'ڈیلی ایکسیس پاس';

  @override
  String get perDay => '/ دن';

  @override
  String get dailyPassFeature1 =>
      '24 گھنٹے لامحدود پراڈکٹ، سروس اور ریل پوسٹنگ';

  @override
  String get dailyPassFeature2 => 'مفت حد سے فوراً آگے پوسٹ کریں';

  @override
  String get dailyPassFeature3 => 'کسی طویل مدتی معاہدے کی ضرورت نہیں';

  @override
  String subscriptionActiveUntil(String date) {
    return 'سبسکرپشن فعال ہے ($date تک)';
  }

  @override
  String payAndActivateDailyPass(String price) {
    return 'ادائیگی کریں اور ڈیلی پاس فعال کریں (₹$price / دن)';
  }

  @override
  String get mostPopularBestValue => 'سب سے مقبول • بہترین قیمت';

  @override
  String get monthlySubscription => 'ماہانہ سبسکرپشن';

  @override
  String get perMonth => '/ مہینہ';

  @override
  String get monthlyPassFeature1 => '30 دن لامحدود پراڈکٹ، سروس اور ریل پوسٹنگ';

  @override
  String get monthlyPassFeature2 => 'پورے 30 دنوں کے لیے لامحدود بنائیں';

  @override
  String get monthlyPassFeature3 => 'ترجیحی GPS تلاش اور فیڈ ڈسپلے';

  @override
  String get monthlyPassFeature4 => 'براہ راست کسٹمر آرڈر مینجمنٹ';

  @override
  String payAndSubscribeMonthly(String price) {
    return 'ادائیگی کریں اور ₹$price / مہینہ میں سبسکرائب کریں';
  }

  @override
  String get unlimitedPlanBenefits => 'لامحدود پلان کے فوائد';

  @override
  String get unlimitedProductCreation => 'لامحدود مصنوعات کی تخلیق';

  @override
  String get unlimitedProductCreationSub =>
      'اپنی دکان میں بغیر کسی حد کے مصنوعات شامل کریں۔';

  @override
  String get unlimitedServiceCreation => 'لامحدود خدمات کی تخلیق';

  @override
  String get unlimitedServiceCreationSub =>
      'مقامی گاہکوں کو لامحدود خدمات فراہم کریں۔';

  @override
  String get unlimitedReelPosting => 'لامحدود ریل پوسٹنگ';

  @override
  String get unlimitedReelPostingSub =>
      'گاہکوں کو راغب کرنے کے لیے ویڈیو ریلز پوسٹ کریں۔';

  @override
  String get unlimitedOrderCreation => 'لامحدود آرڈر قبولیت';

  @override
  String get unlimitedOrderCreationSub =>
      'گاہکوں کے آرڈرز کو آسانی سے منظم کریں۔';

  @override
  String get unlimitedReceiptCreation => 'لامحدود رسیدوں کی تخلیق';

  @override
  String get unlimitedReceiptCreationSub =>
      'لامحدود جی ایس ٹی / ڈیجیٹલ رسیدیں بنائیں اور شیئر کریں۔';

  @override
  String get officialVerificationBadge => 'باضابطہ تصدیق';

  @override
  String get businessVerificationPlan => 'کاروبار کی تصدیق کا پلان';

  @override
  String get officialVerificationFeatures =>
      '• باضابطہ تصدیق شدہ بیج کا جائزہ\n• مکمل شناخت، جی ایس ٹی/دستاویز اور ویڈیو تصدیق\n• ایک بار کی تصدیق کی فیس';

  @override
  String get verifiedBusinessStatusSub =>
      'ایڈمن کی منظوری کے بعد باضابطہ تصدیق شدہ حیثیت حاصل کریں۔';

  @override
  String get identityEvidenceValidation => 'شناخت اور ثبوت کی تصدیق';

  @override
  String get identityEvidenceValidationSub =>
      'آپ کی رجسٹریشن اور دکان کی ویڈیو کی تصدیق کرتا ہے۔';

  @override
  String get trustCustomerConversion => 'اعتماد اور کسٹمر کی توجہ';

  @override
  String get trustCustomerConversionSub =>
      'GPS تلاش اور پروفائل پر گاہکوں کا اعتماد حاصل کریں۔';

  @override
  String get verificationProcessingPolicy => 'تصدیق کی کارروائی کی پالیسی';

  @override
  String verificationPolicySub(String price) {
    return '₹$price فیس میں جائزہ شامل ہے۔ دوبارہ دستاویزات جمع کرانے پر اضافی فیس نہیں ہے۔';
  }

  @override
  String get verificationProcessTitle => 'تصدیق کا طریقہ کار';

  @override
  String get verificationStep1 => 'ہدایات اور شرائط دیکھیں۔';

  @override
  String verificationStep2(String price) {
    return 'Razorpay کے ذریعے ₹$price تصدیقی فیس ادا کریں۔';
  }

  @override
  String get verificationStep3 =>
      'کاروباری دستاویزات (جی ایس ٹی/آئی ڈی ثبوت) جمع کرائیں۔';

  @override
  String get verificationStep4 =>
      'دستاویزات کی منظوری کے بعد 15-30 سیکنڈ کی ویڈیو اپ لوڈ کریں۔';

  @override
  String get verificationStep5 => 'ایڈمن کا جائزہ اور باضابطہ تصدیقی بیج!';

  @override
  String get verificationGuidelinesAgreement =>
      'میں نے ہدایات پڑھ اور سمجھ لی ہیں۔ میں ضروری دستاویزات اور ویڈیو جمع کرانے پر رضامند ہوں۔';

  @override
  String payAndContinueVerification(String price) {
    return '₹$price ادا کریں اور جاری رکھیں';
  }

  @override
  String get unverifiedBadge => 'غیر تصدیق شدہ';

  @override
  String get upgradePlan => 'پلان اپ گریڈ کریں ⚡';

  @override
  String get checkoutOrder => 'چیک آؤٹ آرڈر';

  @override
  String get selfPickup => 'خود پک اپ 🏪';

  @override
  String get selfPickupSelectedSub =>
      'خود پک اپ منتخب ہوا: آرڈر لینے کے لیے براہ راست اسٹور پر جائیں। کوئی ڈیلیوری فیس نہیں! 🏪';

  @override
  String get confirmAndPlaceOrder => 'تصدیق کریں اور آرڈر دیں 🚗💨';

  @override
  String get placePickupOrder => 'پک اپ آرڈر دیں 🏪';

  @override
  String get createNewReceiptAndOrder => 'نئی رسید اور آرڈر بنائیں';

  @override
  String get orderItems => 'آرڈر کی اشیاء';

  @override
  String get deliveryAddressLabel => 'ڈیلیوری کا پتہ:';

  @override
  String get maps => 'نقشہ جات';

  @override
  String get acceptOrder => 'آرڈر قبول کریں 🟢';

  @override
  String get rejectOrder => 'آرڈر مسترد کریں 🔴';

  @override
  String get confirmPayment => 'ادائیگی کی تصدیق کریں 🟢';

  @override
  String get cancelOrder => 'آرڈر منسوخ کریں 🔴';

  @override
  String get markReady => 'تیار نشان زد کریں 🟢';

  @override
  String get confirmParcelReceived =>
      'پارسل کی وصولی کی تصدیق کریں / ڈیلیور نشان زد کریں ✅';

  @override
  String get noQrCodeOrUpiUploaded =>
      'دکان کی طرف سے ابھی تک کوئی QR کوڈ یا UPI ID اپ لوڈ نہیں کی گئی۔\nبراہ کرم براہ راست UPI ID کے ذریعے یا نقد ادائیگی کریں۔';

  @override
  String get scanAndPayWithUpiApps =>
      'کسی بھی UPI ایپ (GPay, PhonePe, Paytm, BHIM) سے اسکین کرکے ادائیگی کریں';

  @override
  String get amountQr => 'رقم QR';

  @override
  String get pleaseUpdateUpiDetailsFirst =>
      'رقم کا QR کوڈ بنانے سے پہلے براہ کرم اپنی UPI ID ادائیگی کی تفصیلات اپ ڈیٹ کریں۔';

  @override
  String get updateUpi => 'UPI اپ ڈیٹ کریں';

  @override
  String get generateAmountQr => 'رقم QR بنائیں';

  @override
  String get enterCustomPayableAmount =>
      'قابل ادائیگی رقم (₹) درج کریں۔ اس QR کو اسکین کرنے سے گاہک کی UPI ایپ میں درست رقم خود بخود بھر جائے گی۔';

  @override
  String get payableAmountRupees => 'قابل ادائیگی رقم (₹)';

  @override
  String get generateQrCode => 'QR کوڈ بنائیں';

  @override
  String deleteSelectedMessagesConfirm(Object count) {
    return 'کیا آپ واقعی $count منتخب کردہ پیغامات حذف کرنا چاہتے ہیں؟';
  }

  @override
  String deletedMessagesSuccess(Object count) {
    return '$count پیغامات کامیابی کے ساتھ حذف ہو گئے!';
  }

  @override
  String selectedCount(Object count) {
    return '$count منتخب کردہ';
  }

  @override
  String get copySelectedMessages => 'منتخب کردہ پیغامات کاپی کریں';

  @override
  String get deleteSelectedMessages => 'منتخب کردہ پیغامات حذف کریں';

  @override
  String get selectMessages => 'پیغامات منتخب کریں';

  @override
  String get statusUpdate => 'اسٹیٹس اپ ڈیٹ';

  @override
  String customPaymentAmount(String amount) {
    return 'کسٹم ادائیگی • ₹$amount';
  }

  @override
  String get deleteShop => 'دکان حذف کریں';

  @override
  String get subtotal => 'ذیلی کل';

  @override
  String get deliveryFee => 'ڈیلیوری فیس';

  @override
  String get billedTo => 'بل بھیجا گیا';

  @override
  String get priceHeader => 'قیمت';

  @override
  String get totalHeader => 'کل';

  @override
  String get qtyHeader => 'مقدار';

  @override
  String get receiptNo => 'رسید نمبر:';

  @override
  String get fulfillmentLabel => 'تکمیل:';

  @override
  String get notesLabel => 'نوٹس:';

  @override
  String get dynamicGeneratedQrPreview =>
      'ڈائنامک طور پر تیار کردہ QR کا پیش نظارہ';

  @override
  String get pleaseEnterValidUpiFirst =>
      'برائے مہربانی پہلے ایک درست UPI ID درج کریں۔';

  @override
  String get refreshQrCode => 'کیو آر کوڈ کو تازہ کریں';

  @override
  String get gotIt => 'سمجھ گیا';

  @override
  String get openingTime => 'کھولنے کا وقت';

  @override
  String get closingTime => 'بند ہونے کا وقت';

  @override
  String get acceptingCustomerOrders => 'گاہک کے آرڈرز قبول کیے جا رہے ہیں';

  @override
  String get turnOnAcceptOrdersSub =>
      'ایپ کے ذریعے آرڈرز قبول کرنے کے لیے آن کریں۔';

  @override
  String get autoOperationalStatus => 'خودکار فعال حالت';

  @override
  String get openNow => 'ابھی کھلا ہے';

  @override
  String get visitStorefront => 'اسٹور فرنٹ دیکھیں';

  @override
  String get removeLogo => 'لوگو ہٹائیں';

  @override
  String get stockAvailabilityStatus => 'اسٹاک کی دستیابی کی حالت';

  @override
  String get qualityTier => 'معیار کا درجہ';

  @override
  String get displayBadge => 'ڈسپلے بیج';

  @override
  String get suggestionTag => 'تجویز کردہ ٹیگ';

  @override
  String get customDurationClock => 'کسٹم مدت کی گھڑی';

  @override
  String get setDuration => 'مدت مقرر کریں';

  @override
  String get setCustomTimeRequired => 'اس سروس کے لیے درکار وقت سیٹ کریں:';

  @override
  String get deleteStatusTitle => 'اسٹیٹس حذف کریں؟';

  @override
  String get deleteStatusConfirm =>
      'کیا آپ واقعی اپنا لائیو اسٹیٹس ہٹانا چاہتے ہیں؟';

  @override
  String get dailyStatusRemoved => 'روزانہ کا اسٹیٹس ہٹا دیا گیا';

  @override
  String get applyTextToCanvas => 'کینوس پر متن لاگو کریں';

  @override
  String get fontStyle => 'فونٹ کا انداز:';

  @override
  String get textColor => 'متن کا رنگ:';

  @override
  String get textBackgroundTag => 'متن کے پس منظر ਦਾ ٹیگ:';

  @override
  String get pleaseEnterStatusOrPhoto =>
      'برائے مہربانی اسٹیٹس ٹیکسٹ درج کریں یا تصویر منسلک کریں';

  @override
  String get dailyStatusPublished =>
      'روزانہ کا اسٹیٹس شائع ہو گیا! اینیمیٹڈ رنگ فعال ہو گئی۔';
}
