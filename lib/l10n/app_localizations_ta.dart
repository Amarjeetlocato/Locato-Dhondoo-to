// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get otp => 'OTP';

  @override
  String get today => 'இன்று';

  @override
  String get yesterday => 'நேற்று';

  @override
  String get buyProduct => 'பொருளை வாங்கு';

  @override
  String get bookService => 'சேவையை முன்பதிவு செய்';

  @override
  String get justNow => 'சற்று முன்';

  @override
  String mAgo(int count) {
    return '$count நிமி முன்';
  }

  @override
  String hAgo(int count) {
    return '$count மணி முன்';
  }

  @override
  String get buyNow => 'இப்போதே வாங்கு';

  @override
  String get watchNow => 'இப்போதே பார்';

  @override
  String get trackOrder => 'ஆர்டரைக் கவனி';

  @override
  String get dismiss => 'விலக்கு';

  @override
  String get login => 'உள்நுழை';

  @override
  String get logout => 'வெளியேறு';

  @override
  String get save => 'சேமி';

  @override
  String saveSomething(String name) {
    return '$name சேமி';
  }

  @override
  String get search => 'தேடு';

  @override
  String get home => 'முகப்பு';

  @override
  String get settings => 'அமைப்புகள்';

  @override
  String get notifications => 'அறிவிப்புகள்';

  @override
  String get profile => 'சுயவிவரம்';

  @override
  String get followers => 'பின்தொடர்பவர்கள்';

  @override
  String get following => 'பின்தொடர்கிறீர்கள்';

  @override
  String get follow => 'பின்தொடர்';

  @override
  String get viewShop => 'கடையைப் பார்';

  @override
  String get addProduct => 'பொருளைச் சேர்';

  @override
  String get editProduct => 'பொருளைத் திருத்து';

  @override
  String get addReel => 'ரீல் சேர்';

  @override
  String get editReel => 'ரீலைத் திருத்து';

  @override
  String get addService => 'சேவையைச் சேர்';

  @override
  String get editService => 'சேவையைத் திருத்து';

  @override
  String get chat => 'அரட்டை';

  @override
  String get orders => 'ஆர்டர்கள்';

  @override
  String get dashboard => 'டாஷ்போர்டு';

  @override
  String get reels => 'ரீல்ஸ்';

  @override
  String get services => 'சேவைகள்';

  @override
  String get products => 'பொருட்கள்';

  @override
  String get shops => 'கடைகள்';

  @override
  String get electronics => 'மின்சாதனங்கள்';

  @override
  String get groceries => 'மளிகைப் பொருட்கள்';

  @override
  String get vegetables => 'காய்கறிகள்';

  @override
  String get fruits => 'பழங்கள்';

  @override
  String get dairy => 'பால் பொருட்கள்';

  @override
  String get bakery => 'பேக்கரி';

  @override
  String get medicines => 'மருந்துகள்';

  @override
  String get fashion => 'ஃபேஷன்';

  @override
  String get homeAppliances => 'வீட்டு உபயோகப் பொருட்கள்';

  @override
  String get repairs => 'பழுதுபார்ப்பு';

  @override
  String get cancel => 'ரத்துசெய்';

  @override
  String get delete => 'நீக்கு';

  @override
  String get copy => 'நகலெடு';

  @override
  String get retry => 'மீண்டும் முயற்சி செய்';

  @override
  String get loading => 'ஏற்றப்படுகிறது...';

  @override
  String get pleaseWait => 'காத்திருக்கவும்';

  @override
  String get fetchingData => 'தரவு பெறப்படுகிறது...';

  @override
  String get processing => 'செயலாக்கப்படுகிறது...';

  @override
  String get uploading => 'பதிவேற்றப்படுகிறது...';

  @override
  String get downloading => 'பதிவிறக்கப்படுகிறது...';

  @override
  String get searching => 'தேடப்படுகிறது...';

  @override
  String get creatingShop => 'கடை உருவாக்கப்படுகிறது...';

  @override
  String get creatingProduct => 'பொருள் உருவாக்கப்படுகிறது...';

  @override
  String get saving => 'சேமிக்கப்படுகிறது...';

  @override
  String get updating => 'புதுப்பிக்கப்படுகிறது...';

  @override
  String get deleting => 'நீக்கப்படுகிறது...';

  @override
  String get noDataFound => 'தரவு எதுவும் இல்லை';

  @override
  String get somethingWentWrong => 'ஏதோ தவறு நடந்துவிட்டது';

  @override
  String get successfullyUpdated => 'வெற்றிகரமாக புதுப்பிக்கப்பட்டது';

  @override
  String hello(String name) {
    return 'வணக்கம் $name';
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
      other: '$countString பின்தொடர்பவர்கள்',
      one: '1 பின்தொடர்பவர்',
      zero: 'பின்தொடர்பவர்கள் இல்லை',
    );
    return '$_temp0';
  }

  @override
  String get productName => 'பொருள் பெயர்';

  @override
  String get quantity => 'அளவு';

  @override
  String get unit => 'அலகு';

  @override
  String get username => 'பயனர் பெயர்';

  @override
  String get email => 'மின்னஞ்சல்';

  @override
  String get password => 'கடவுச்சொல்';

  @override
  String get confirmPassword => 'கடவுச்சொல்லை உறுதிப்படுத்து';

  @override
  String get createAccount => 'கணக்கை உருவாக்கு';

  @override
  String get alreadyHaveAccount => 'ஏற்கனவே கணக்கு உள்ளதா? உள்நுழைக';

  @override
  String get verification => 'சரிபார்ப்பு';

  @override
  String get registration => 'பதிவு';

  @override
  String get otpSent => 'OTP மின்னஞ்சலுக்கு அனுப்பப்பட்டது';

  @override
  String get verify => 'சரிபார்';

  @override
  String get editDetails => 'விவரங்களைத் திருத்து';

  @override
  String get forgotPassword => 'கடவுச்சொல்லை மறந்துவிட்டீர்களா?';

  @override
  String get sendResetCode => 'மீட்டமைப்பு குறியீட்டை அனுப்பு';

  @override
  String get otpCode => 'OTP குறியீடு';

  @override
  String get selectLanguage => 'மொழியைத் தேர்ந்தெடு';

  @override
  String get shoppingCart => 'கூடை';

  @override
  String get startShopping => 'வாங்கத் தொடங்கு';

  @override
  String get totalAmount => 'மொத்தத் தொகை';

  @override
  String get deliveryAddress => 'டெலிவரி முகவரி';

  @override
  String get placeOrder => 'ஆர்டர் செய்';

  @override
  String get clearCart => 'கூடையை காலி செய்';

  @override
  String get createShoppingList => 'ஷாப்பிங் பட்டியலை உருவாக்கு';

  @override
  String get manualEntry => 'கைமுறை உள்ளீடு';

  @override
  String get qty => 'அளவு';

  @override
  String get addItem => 'பொருளைச் சேர்';

  @override
  String get editItem => 'பொருளைத் திருத்து';

  @override
  String get update => 'புதுப்பி';

  @override
  String get viewProfile => 'சுயவிவரத்தைப் பார்';

  @override
  String get blockUser => 'பயனரைத் தடை செய்';

  @override
  String get clearChat => 'அரட்டையைத் துடை';

  @override
  String get savedMessages => 'சேமிக்கப்பட்ட செய்திகள்';

  @override
  String get galleryVideo => 'கேலரி வீடியோ';

  @override
  String get galleryImageTest => 'கேலரி பட சோதனை';

  @override
  String get cloudinaryUploadTest => 'Cloudinary பதிவேற்ற சோதனை';

  @override
  String get cropImage => 'படத்தைச் சுருக்கு';

  @override
  String get sessionExpired => 'அமர்வு முடிந்தது';

  @override
  String get appRecovery => 'பயன்பாட்டு மீட்பு';

  @override
  String get nearbyLocation => 'அருகிலுள்ள இடம்';

  @override
  String get refreshFeed => 'புதுப்பி';

  @override
  String get retryNow => 'இப்போது மீண்டும் முயற்சி';

  @override
  String get notificationOrder => 'ஆர்டர்';

  @override
  String get notificationChat => 'அரட்டை';

  @override
  String get notificationShop => 'கடை';

  @override
  String get notificationProduct => 'பொருள்';

  @override
  String get notificationReel => 'ரீல்';

  @override
  String get notificationService => 'சேவை';

  @override
  String notificationFollow(String name) {
    return '$name உங்களைப் பின்தொடரத் தொடங்கினார்';
  }

  @override
  String get notificationAdmin => 'நிர்வாகி';

  @override
  String get notificationSystem => 'சிஸ்டம்';

  @override
  String get notificationPromotion => 'விளம்பரம்';

  @override
  String get notificationShopCreated => 'கடை உருவாக்கப்பட்டது';

  @override
  String get notificationShopOpened => 'கடை திறக்கப்பட்டது';

  @override
  String get notificationShopClosed => 'கடை மூடப்பட்டது';

  @override
  String get notificationProductHidden => 'பொருள் மறைக்கப்பட்டது';

  @override
  String get notificationProductOutOfStock => 'இருப்பு இல்லை';

  @override
  String get notificationProductBackInStock => 'மீண்டும் இருப்பு வந்துள்ளது';

  @override
  String get notificationNewService => 'புதிய சேவை';

  @override
  String get notificationServiceUnavailable => 'சேவை கிடைக்கவில்லை';

  @override
  String get notificationServiceAvailable => 'சேவை கிடைக்கிறது';

  @override
  String get notificationNewReel => 'புதிய ரீல்';

  @override
  String get notificationReelFeatured => 'ரீல் சிறப்பிக்கப்பட்டது';

  @override
  String get notificationReelUpdated => 'ரீல் புதுப்பிக்கப்பட்டது';

  @override
  String get notificationChatMessage => 'புதிய செய்தி';

  @override
  String get notificationChatSharedShop => 'பகிரப்பட்ட கடை';

  @override
  String get notificationChatSharedProduct => 'பகிரப்பட்ட பொருள்';

  @override
  String get notificationChatSharedService => 'பகிரப்பட்ட சேவை';

  @override
  String get notificationChatSharedReel => 'பகிரப்பட்ட ரீல்';

  @override
  String get notificationOrderCreated => 'ஆர்டர் செய்யப்பட்டது';

  @override
  String get notificationOrderAccepted => 'ஆர்டர் ஏற்றுக் கொள்ளப்பட்டது';

  @override
  String get notificationOrderCompleted => 'ஆர்டர் முடிந்தது';

  @override
  String get notificationOrderCancelled => 'ஆர்டர் ரத்து செய்யப்பட்டது';

  @override
  String notificationNewProductMessage(String productName, String price) {
    return '$productName @ ₹$price';
  }

  @override
  String get loginFailed => 'உள்நுழைவு தோல்வியடைந்தது';

  @override
  String get registrationFailed => 'பதிவு தோல்வியடைந்தது';

  @override
  String get required => 'தேவை';

  @override
  String get invalid => 'தவறானது';

  @override
  String get min8Chars => 'குறைந்தது 8 எழுத்துகள்';

  @override
  String get cartEmpty => 'உங்கள் கூடை காலியாக உள்ளது';

  @override
  String get shop => 'கடை';

  @override
  String get addNote => 'குறிப்பு சேர் (விரும்பினால்)';

  @override
  String get orderPlacedSuccess => 'ஆர்டர் வெற்றிகரமாக செய்யப்பட்டது!';

  @override
  String get orderFailed => 'ஆர்டர் செய்வதில் தோல்வி';

  @override
  String get enterAddress => 'டெலிவரி முகவரியை உள்ளிடவும்';

  @override
  String get changeLogo => 'லோகோவை மாற்று';

  @override
  String get changeEmail => 'மின்னஞ்சலை மாற்று';

  @override
  String get changePassword => 'கடவுச்சொல்லை மாற்று';

  @override
  String get viewAnalytics => 'பகுப்பாய்வைப் பார்';

  @override
  String get manageShop => 'கடையை நிர்வகி';

  @override
  String get createShop => 'கடையை உருவாக்கு';

  @override
  String get yourReels => 'உங்கள் ரீல்ஸ்';

  @override
  String get yourOrders => 'உங்கள் ஆர்டர்கள்';

  @override
  String get yourProducts => 'உங்கள் பொருட்கள்';

  @override
  String get yourServices => 'உங்கள் சேவைகள்';

  @override
  String get language => 'மொழி';

  @override
  String get developerTools => 'டெவலப்பர் கருவிகள்';

  @override
  String get deleteAccount => 'கணக்கை நீக்கு';

  @override
  String get signOut => 'வெளியேறு';

  @override
  String get cameraNotSupported => 'இணையத்தில் கேமரா ஆதரிக்கப்படவில்லை';

  @override
  String get failedToSaveProduct => 'பொருளைச் சேமிக்க முடியவில்லை';

  @override
  String get priceWithCurrency => 'விலை (₹)';

  @override
  String priceDisplay(String price) {
    return '₹$price';
  }

  @override
  String get errorPickingImage => 'படம் எடுப்பதில் பிழை';

  @override
  String get errorPickingVideo => 'வீடியோ எடுப்பதில் பிழை';

  @override
  String get pageNotFound => 'பக்கம் காணப்படவில்லை';

  @override
  String get goHome => 'முகப்பிற்குச் செல்';

  @override
  String get noData => 'தரவு இல்லை';

  @override
  String get ok => 'சரி';

  @override
  String get stayInApp => 'பயன்பாட்டிலேயே இருங்கள்';

  @override
  String get openWebVersion => 'இணையப் பதிப்பைத் திற';

  @override
  String get locationUpdated => 'இடம் வெற்றிகரமாக புதுப்பிக்கப்பட்டது';

  @override
  String get refreshingFeed => 'புதுப்பிக்கப்படுகிறது...';

  @override
  String get feedUpdated => 'புதுப்பிக்கப்பட்டது!';

  @override
  String addedToCart(String name) {
    return '$name கூடையில் சேர்க்கப்பட்டது';
  }

  @override
  String get passwordsDoNotMatch => 'கடவுச்சொற்கள் பொருந்தவில்லை';

  @override
  String get otpSentEmail => 'OTP உங்கள் மின்னஞ்சலுக்கு அனுப்பப்பட்டது';

  @override
  String get otpExact6Digits => 'OTP சரியாக 6 இலக்கங்களாக இருக்க வேண்டும்';

  @override
  String get copiedToClipboard => 'நகலெடுக்கப்பட்டது';

  @override
  String get contactInfo => 'தொடர்பு விவரங்கள்';

  @override
  String get direction => 'திசை';

  @override
  String distanceKm(String distance) {
    return '$distance கி.மீ';
  }

  @override
  String get about => 'பற்றி';

  @override
  String get markAllAsRead => 'அனைத்தையும் படித்ததாகக் குறி';

  @override
  String get noNotifications => 'அறிவிப்புகள் ஏதுமில்லை';

  @override
  String get activityLog => 'செயல்பாட்டுப் பதிவு';

  @override
  String get noActivity => 'செயல்பாடுகள் ஏதுமில்லை';

  @override
  String get accept => 'ஏற்றுக்கொள்';

  @override
  String get reject => 'நிராகரி';

  @override
  String get startPreparing => 'தயாரிக்கத் தொடங்கு';

  @override
  String get readyForDelivery => 'டெலிவரிக்குத் தயார்';

  @override
  String get markDelivered => 'டெலிவரி செய்யப்பட்டது';

  @override
  String get newReel => 'புதிய ரீல்';

  @override
  String get shopTimings => 'கடை நேரம்';

  @override
  String get opening => 'திறக்கும் நேரம்';

  @override
  String get closing => 'மூடும் நேரம்';

  @override
  String get fetchingLocation => 'இடம் பெறப்படுகிறது...';

  @override
  String get nearbyShops => 'அருகிலுள்ள கடைகள்';

  @override
  String get noShopsNearby => 'அருகில் கடைகள் எதுவும் இல்லை';

  @override
  String get exploreMore => 'மேலும் பார்';

  @override
  String get muteNotifications => 'அறிவிப்புகளை அமைதியாக்கு';

  @override
  String get mediaLinksDocs => 'மீடியா, இணைப்புகள் மற்றும் ஆவணங்கள்';

  @override
  String get starredMessages => 'நட்சத்திரமிட்ட செய்திகள்';

  @override
  String get reportUser => 'பயனரைப் புகாரளி';

  @override
  String get reportContent => 'உள்ளடக்கத்தைப் புகாரளி';

  @override
  String get whyReporting => 'நீங்கள் ஏன் இதைப் புகாரளிக்கிறீர்கள்?';

  @override
  String get additionalDetailsOptional => 'கூடுதல் விவரங்கள் (விரும்பினால்)';

  @override
  String get reportSubmittedSuccessfully =>
      'புகார் வெற்றிகரமாக சமர்ப்பிக்கப்பட்டது';

  @override
  String get deleteChat => 'அரட்டையை நீக்கு';

  @override
  String get successful => 'வெற்றி';

  @override
  String get replyingTo => 'பதிலளிக்கிறீர்கள்';

  @override
  String get explore => 'ஆராயுங்கள்';

  @override
  String get messages => 'செய்திகள்';

  @override
  String get unread => 'படிக்காதவை';

  @override
  String get favorites => 'விருப்பமானவை';

  @override
  String get all => 'அனைத்தும்';

  @override
  String get business => 'வணிகம்';

  @override
  String get noMessagesYet => 'செய்திகள் ஏதுமில்லை';

  @override
  String get startConversation =>
      'உரையாடலைத் தொடங்க ஒரு கடை அல்லது பயனரைத் தேடுங்கள்.';

  @override
  String get searchPeopleMessages => 'நபர்கள் அல்லது செய்திகளைத் தேடு';

  @override
  String get typing => 'தட்டச்சு செய்கிறார்...';

  @override
  String get online => 'ஆன்லைன்';

  @override
  String get failedToSaveService => 'சேவையைச் சேமிக்க முடியவில்லை';

  @override
  String get promoVideo => 'விளம்பர வீடியோ';

  @override
  String get serviceName => 'சேவை பெயர்';

  @override
  String get duration => 'கால அளவு';

  @override
  String get suggestions => 'பரிந்துரைகள்';

  @override
  String get badges => 'பேட்ஜ்கள்';

  @override
  String get offline => 'ஆஃப்லைனில்';

  @override
  String lastSeen(String time) {
    return 'கடைசியாகப் பார்த்தது $time';
  }

  @override
  String get seen => 'பார்க்கப்பட்டது';

  @override
  String get delivered => 'சேர்க்கப்பட்டது';

  @override
  String get sending => 'அனுப்பப்படுகிறது...';

  @override
  String get reply => 'பதில்';

  @override
  String get forward => 'முன்னனுப்பு';

  @override
  String get searchMessages => 'செய்திகளைத் தேடு';

  @override
  String get media => 'மீடியா';

  @override
  String get documents => 'ஆவணங்கள்';

  @override
  String get camera => 'கேமரா';

  @override
  String get gallery => 'கேலரி';

  @override
  String get validationRequired => 'தேவையான புலம்';

  @override
  String get validationInvalidEmail => 'தவறான மின்னஞ்சல்';

  @override
  String get validationInvalidPhone => 'தவறான தொலைபேசி எண்';

  @override
  String get validationPasswordShort => 'கடவுச்சொல் மிகவும் சிறியது';

  @override
  String get validationNameRequired => 'பெயர் தேவை';

  @override
  String get validationSelectCategory => 'வகையைத் தேர்ந்தெடு';

  @override
  String get validationSelectLocation => 'இடத்தைத் தேர்ந்தெடு';

  @override
  String get validationEnterQuantity => 'அளவை உள்ளிடு';

  @override
  String get validationEnterPrice => 'விலையை உள்ளிடு';

  @override
  String get errorNetwork => 'பிணையப் பிழை';

  @override
  String get errorUnauthorized => 'அனுமதி இல்லை';

  @override
  String get errorServerOffline =>
      'சர்வர் ஆஃப்லைனில் உள்ளது. நாங்கள் மீண்டும் இணைக்க முயற்சிக்கிறோம்...';

  @override
  String get errorTimeout => 'கோரிக்கை காலாவதியானது';

  @override
  String get errorConnection =>
      'இணைய இணைப்பு இல்லை அல்லது சர்வரை அணுக முடியவில்லை';

  @override
  String get errorUserNotFound => 'பயனர் காணப்படவில்லை';

  @override
  String get errorInvalidOtp => 'தவறான OTP';

  @override
  String get errorShopClosed => 'கடை தற்போது மூடப்பட்டுள்ளது';

  @override
  String get errorOutOfStock => 'இருப்பு இல்லை';

  @override
  String get errorInvalidCredentials => 'தவறான மின்னஞ்சல் அல்லது கடவுச்சொல்';

  @override
  String get errorEmailExists => 'மின்னஞ்சல் ஏற்கனவே உள்ளது';

  @override
  String get errorWeakPassword => 'கடவுச்சொல் மிகவும் பலவீனமாக உள்ளது';

  @override
  String get errorPermissionDenied => 'அனுமதி மறுக்கப்பட்டது';

  @override
  String get errorNotFound => 'வளம் காணப்படவில்லை';

  @override
  String get errorInternal => 'உள் சர்வர் பிழை';

  @override
  String notificationNewMessage(String name) {
    return '$name என்பவரிடமிருந்து புதிய செய்தி';
  }

  @override
  String notificationNewProduct(String shopName) {
    return '$shopName ஒரு புதிய பொருளைச் சேர்த்துள்ளார்';
  }

  @override
  String get notificationOrderReceived => 'புதிய ஆர்டர் வந்துள்ளது!';

  @override
  String get notificationOrderConfirmed => 'உங்கள் ஆர்டர் உறுதி செய்யப்பட்டது';

  @override
  String get notificationPaymentSuccess => 'பணம் செலுத்துதல் வெற்றி';

  @override
  String get cameraNotSupportedOnWeb =>
      'இணையத்தில் கேமரா ஆதரிக்கப்படவில்லை. தயவுசெய்து இயற்பியல் சாதனத்தில் சோதிக்கவும்.';

  @override
  String errorUsingCamera(String error) {
    return 'கேமராவைப் பயன்படுத்துவதில் பிழை: $error';
  }

  @override
  String get scanner => 'ஸ்கேனர்';

  @override
  String get updateGpsLocation => 'GPS இடத்தை புதுப்பி';

  @override
  String get nearby => 'அருகில்';

  @override
  String updateFailed(String error) {
    return 'புதுப்பித்தல் தோல்வியடைந்தது: $error';
  }

  @override
  String errorWithDetails(String error) {
    return 'பிழை: $error';
  }

  @override
  String get confirmClearCart => 'அனைத்தையும் நீக்க விரும்புகிறீர்களா?';

  @override
  String addedToCartSuccess(String name) {
    return '$name கூடையில் சேர்க்கப்பட்டது!';
  }

  @override
  String failedToAddToCart(String error) {
    return 'கூடையில் சேர்க்க முடியவில்லை: $error';
  }

  @override
  String failedToUpdateQuantity(String error) {
    return 'அளவைப் புதுப்பிக்க முடியவில்லை: $error';
  }

  @override
  String get downloadStarted => 'பதிவிறக்கம் தொடங்கியது...';

  @override
  String sharedTo(String name) {
    return '$name உடன் பகிரப்பட்டது';
  }

  @override
  String get shareToChat => 'அரட்டையில் பகிர்';

  @override
  String get send => 'அனுப்பு';

  @override
  String get viewReel => 'ரீலைப் பார்';

  @override
  String get reportReel => 'ரீலைப் புகாரளி';

  @override
  String get saveReel => 'ரீலைச் சேமி';

  @override
  String get editReelPost => 'ரீலைத் திருத்து';

  @override
  String get whoCanComment => 'உங்கள் பதிவில் யார் கருத்து தெரிவிக்கலாம்?';

  @override
  String get editPrivacy => 'தனியுரிமையைத் திருத்து';

  @override
  String get moveToArchive => 'காப்பகத்திற்கு நகர்த்து';

  @override
  String get moveToTrash => 'குப்பைக்கு நகர்த்து';

  @override
  String get trashDeletionNotice =>
      'குப்பையில் உள்ள பொருட்கள் 30 நாட்களுக்குப் பிறகு நீக்கப்படும்.';

  @override
  String get turnOffStars => 'இந்தப் பதிவிற்கான ஸ்டார்களை அணைக்கவும்';

  @override
  String get turnOffNotifications =>
      'இந்தப் பதிவிற்கான அறிவிப்புகளை அணைக்கவும்';

  @override
  String get copyLink => 'இணைப்பை நகலெடு';

  @override
  String get sharePartnershipCode => 'கூட்டு விளம்பரக் குறியீட்டைப் பகிர்';

  @override
  String get locatoCreator => 'Dhondoo To கிரியேட்டர்';

  @override
  String get viewProduct => 'பொருளைப் பார்';

  @override
  String get cameraTest => 'கேமரா சோதனை';

  @override
  String get openCamera => 'கேமராவைத் திற';

  @override
  String get imagePreviewNotAvailable => 'இணையத்தில் பட முன்னோட்டம் இல்லை';

  @override
  String get metadata => 'மெட்டாடேட்டா';

  @override
  String get retakePhoto => 'மீண்டும் படம் எடு';

  @override
  String get capturePhoto => 'படம் எடு';

  @override
  String get recordVideo => 'வீடியோ பதிவு செய்';

  @override
  String get retake => 'மீண்டும்';

  @override
  String get upload => 'பதிவேற்று';

  @override
  String get uploadingToCloudinary => 'Cloudinary இல் பதிவேற்றப்படுகிறது...';

  @override
  String get uploadResult => 'பதிவேற்ற முடிவு';

  @override
  String get startNewTest => 'புதிய சோதனையைத் தொடங்கு';

  @override
  String get mediaDiagnostics => 'மீடியா கண்டறிதல்';

  @override
  String get permissionsStatus => 'அனுமதி நிலை';

  @override
  String get deviceInformation => 'சாதனத் தகவல்';

  @override
  String get refreshDiagnostics => 'புதுப்பி';

  @override
  String get reset => 'மீட்டமை';

  @override
  String get videoRecordingTest => 'வீடியோ பதிவு சோதனை';

  @override
  String get recordAgain => 'மீண்டும் பதிவு செய்';

  @override
  String get notificationSettings => 'அறிவிப்பு அமைப்புகள்';

  @override
  String get alerts => 'எச்சரிக்கைகள்';

  @override
  String get orderNotifications => 'ஆர்டர் அறிவிப்புகள்';

  @override
  String get orderNotificationsSub => 'உங்கள் ஆர்டர்கள் பற்றிய புதுப்பிப்புகள்';

  @override
  String get chatNotifications => 'அரட்டை அறிவிப்புகள்';

  @override
  String get chatNotificationsSub =>
      'கடைகள் மற்றும் பயனர்களிடமிருந்து நேரடி செய்திகள்';

  @override
  String get reelNotifications => 'ரீல் அறிவிப்புகள்';

  @override
  String get reelNotificationsSub =>
      'நீங்கள் பின்தொடரும் சேனல்களிலிருந்து புதிய ரீல்ஸ்';

  @override
  String get shopping => 'ஷாப்பிங்';

  @override
  String get productUpdates => 'பொருள் புதுப்பிப்புகள்';

  @override
  String get productUpdatesSub => 'விலை குறைப்பு மற்றும் புதிய வருகைகள்';

  @override
  String get shopUpdates => 'கடை புதுப்பிப்புகள்';

  @override
  String get shopUpdatesSub => 'கடைகளிலிருந்து அறிவிப்புகள்';

  @override
  String get other => 'மற்றவை';

  @override
  String get promotions => 'விளம்பரங்கள்';

  @override
  String get promotionsSub => 'சிறப்பு சலுகைகள் மற்றும் தள்ளுபடிகள்';

  @override
  String get followersNotification => 'பின்தொடர்பவர் அறிவிப்புகள்';

  @override
  String get followersNotificationSub => 'யாராவது உங்களைப் பின்தொடரும்போது';

  @override
  String get adminMessages => 'நிர்வாக செய்திகள்';

  @override
  String get adminMessagesSub => 'Dhondoo To-விடமிருந்து முக்கியமான செய்திகள்';

  @override
  String get markAsRead => 'படித்ததாகக் குறி';

  @override
  String get total => 'மொத்தம்';

  @override
  String get comments => 'கருத்துகள்';

  @override
  String get noCommentsYet => 'கருத்துகள் இங்கே தோன்றும்';

  @override
  String get failedToPostReel => 'ரீலை பதிவிட முடியவில்லை';

  @override
  String get selectVideo => 'வீடியோவைத் தேர்ந்தெடு';

  @override
  String get thumbnail => 'சிறுபடம்';

  @override
  String get writeCaption => 'தலைப்பு எழுதுங்கள்...';

  @override
  String get category => 'வகை';

  @override
  String get share => 'பகிர்';

  @override
  String get noShareOptions => 'பகிர்வு விருப்பங்கள் இங்கே தோன்றும்';

  @override
  String get reelLinkCopied => 'ரீல் இணைப்பு நகலெடுக்கப்பட்டது!';

  @override
  String get linkCopied => 'இணைப்பு நகலெடுக்கப்பட்டது!';

  @override
  String get logoUpdated => 'லோகோ புதுப்பிக்கப்பட்டது';

  @override
  String failedToUpdateLogo(String error) {
    return 'லோகோவை புதுப்பிக்க முடியவில்லை: $error';
  }

  @override
  String get bannerUpdated => 'பானர் புதுப்பிக்கப்பட்டது';

  @override
  String failedToUpdateBanner(String error) {
    return 'பானரை புதுப்பிக்க முடியவில்லை: $error';
  }

  @override
  String get themeModeSystem => 'சிஸ்டம் அமைப்பைப் பின்பற்றும்';

  @override
  String errorLoadingAccount(String error) {
    return 'கணக்கை ஏற்றுவதில் பிழை: $error';
  }

  @override
  String failedToUpdateEmail(String error) {
    return 'மின்னஞ்சலை புதுப்பிக்க முடியவில்லை: $error';
  }

  @override
  String get confirmDeleteAccount =>
      'நிச்சயமாக கணக்கை நீக்க வேண்டுமா? இதை மாற்ற முடியாது.';

  @override
  String get createShopFirst => 'முதலில் உங்கள் கடையை உருவாக்குங்கள்';

  @override
  String get fillRequiredFields => 'தேவையான இடங்களை நிரப்பவும்';

  @override
  String get productImages => 'பொருள் படங்கள்';

  @override
  String get videoAndCaptionRequired => 'வீடியோ மற்றும் தலைப்பு தேவை';

  @override
  String get mediaAssets => 'மீடியா சொத்துக்கள்';

  @override
  String get locationPermissionRequired => 'இட அனுமதி தேவை';

  @override
  String get shopDetails => 'கடை விவரங்கள்';

  @override
  String get addressInformation => 'முகவரி விவரங்கள்';

  @override
  String get operationalSettings => 'செயல்பாட்டு அமைப்புகள்';

  @override
  String get open => 'திறந்திருக்கும்';

  @override
  String get closed => 'மூடப்பட்டுள்ளது';

  @override
  String get autoTimeBased => 'தானியங்கி (நேரம்)';

  @override
  String get acceptingOrders => 'ஆர்டர்களை ஏற்றுக்கொள்கிறது';

  @override
  String get allowPlaceOrders => 'ஆர்டர் செய்ய அனுமதி';

  @override
  String get autoMode => 'தானியங்கி முறை';

  @override
  String get autoModeDescription => 'நேரத்திற்கு ஏற்ப திறக்கும்/மூடும்';

  @override
  String get location => 'இடம்';

  @override
  String get moreFromThisShop => 'இந்த கடையின் மற்றவை';

  @override
  String get noOtherItems => 'வேறொன்றுமில்லை.';

  @override
  String get storeClosedOrderingDisabled =>
      'கடை மூடப்பட்டுள்ளது. ஆர்டர் செய்ய முடியாது.';

  @override
  String get moreFromThisProvider => 'இந்த வழங்குநரின் மற்றவை';

  @override
  String get noDescription => 'விளக்கம் இல்லை.';

  @override
  String get description => 'விளக்கம்';

  @override
  String get myShopQr => 'எனது கடை QR';

  @override
  String get myOrdersBuying => 'எனது ஆர்டர்கள் (வாங்குபவர்)';

  @override
  String get yourOrdersSelling => 'உங்கள் ஆர்டர்கள் (விற்பனையாளர்)';

  @override
  String get noOrdersReceived => 'இதுவரை ஆர்டர்கள் எதுவும் வரவில்லை.';

  @override
  String get noOrdersYet => 'உங்களுக்கு இன்னும் ஆர்டர்கள் இல்லை.';

  @override
  String get seller => 'விற்பனையாளர்';

  @override
  String get customer => 'வாடிக்கையாளர்';

  @override
  String get orderRequested => 'கோரப்பட்டது';

  @override
  String get orderAccepted => 'ஏற்றுக்கொள்ளப்பட்டது';

  @override
  String get orderPreparing => 'தயாரிக்கப்படுகிறது';

  @override
  String get orderReady => 'தயார்';

  @override
  String get orderDelivered => 'டெலிவரி செய்யப்பட்டது';

  @override
  String get orderCancelled => 'ரத்து செய்யப்பட்டது';

  @override
  String get orderRejected => 'நிராகரிக்கப்பட்டது';

  @override
  String qrCodeSaved(String path) {
    return 'QR குறியீடு $path இல் சேமிக்கப்பட்டது';
  }

  @override
  String get download => 'பதிவிறக்கு';

  @override
  String get createListManually => 'பட்டியலை நீங்களே உருவாக்குங்கள்';

  @override
  String get productNameExample => 'எ.கா. பால்';

  @override
  String get unitExample => 'எ.கா. கிலோ, கிராம், லிட்டர்';

  @override
  String get unitKg => 'கிலோ';

  @override
  String get unitGm => 'கிராம்';

  @override
  String get unitMl => 'மி.லி';

  @override
  String get unitLtr => 'லிட்டர்';

  @override
  String get unitPcs => 'எண்ணிக்கை';

  @override
  String get unitPkt => 'பாக்கெட்';

  @override
  String get noItemsAddedYet => 'பொருட்கள் எதுவும் சேர்க்கப்படவில்லை';

  @override
  String get confirmList => 'பட்டியலை உறுதிப்படுத்து';

  @override
  String get reviewList => 'பட்டியலைச் சரிபார்';

  @override
  String get reviews => 'மதிப்புரைகள்';

  @override
  String get noReviewsYet =>
      'இன்னும் மதிப்புரைகள் இல்லை. முதலில் உங்கள் கருத்தைப் பகிருங்கள்!';

  @override
  String get writeReview => 'மதிப்புரை எழுது';

  @override
  String get shareExperience => 'உங்கள் அனுபவத்தைப் பகிருங்கள்...';

  @override
  String get submitReview => 'மதிப்புரையைச் சமர்ப்பி';

  @override
  String get submitReport => 'புகாரைச் சமர்ப்பி';

  @override
  String get testKey => 'சோதனை';

  @override
  String get reviewSubmitted => 'மதிப்புரை சமர்ப்பிக்கப்பட்டது!';

  @override
  String get anonymous => 'அநாமதேய';

  @override
  String get matchingProducts => 'பொருந்தும் பொருட்கள்';

  @override
  String get noItemsInList => 'பட்டியலில் எதுவும் இல்லை';

  @override
  String get noMatchesFoundNearby => 'அருகில் எதுவும் இல்லை';

  @override
  String shareProductText(String title, String price) {
    return 'Dhondoo To-வில் ₹$price விலையில் இந்த $title-ஐப் பாருங்கள்!';
  }

  @override
  String get pleaseLoginToComment => 'கருத்து தெரிவிக்க உள்நுழையவும்';

  @override
  String get addComment => 'கருத்துச் சேர்...';

  @override
  String get noCommentsYetBeFirst =>
      'இன்னும் கருத்துகள் இல்லை. முதலில் கருத்துத் தெரிவியுங்கள்!';

  @override
  String get review => 'மதிப்புரை';

  @override
  String get report => 'புகார்';

  @override
  String get addToCart => 'கூடையில் சேர்';

  @override
  String bookingDisabledStoreClosed(String status) {
    return 'கடை தற்போது $status நிலையில் உள்ளதால் ஆர்டர் செய்ய முடியாது';
  }

  @override
  String get stockStatus => 'இருப்பு நிலை';

  @override
  String get visibility => 'தெரியும் நிலை';

  @override
  String get orderType => 'ஆர்டர் வகை';

  @override
  String get quality => 'தரம்';

  @override
  String get available => 'கிடைக்கிறது';

  @override
  String get lowStock => 'குறைந்த இருப்பு';

  @override
  String get outOfStock => 'இருப்பு இல்லை';

  @override
  String get public => 'பொது';

  @override
  String get private => 'தனிப்பட்டது';

  @override
  String get hidden => 'மறைக்கப்பட்டது';

  @override
  String get preOrder => 'முன்பதிவு';

  @override
  String get standard => 'சாதாரண';

  @override
  String get premium => 'பிரீமியம்';

  @override
  String get luxury => 'லக்சரி';

  @override
  String get recommended => 'பரிந்துரைக்கப்படுகிறது';

  @override
  String get new_badge => 'புதிய';

  @override
  String get low_stock => 'குறைந்த இருப்பு';

  @override
  String get thisWeek => 'இந்த வாரம்';

  @override
  String get older => 'பழையவை';

  @override
  String get messageDeleted => 'செய்தி நீக்கப்பட்டது';

  @override
  String get english => 'ஆங்கிலம்';

  @override
  String get hindi => 'இந்தி';

  @override
  String get bengali => 'வங்காளம்';

  @override
  String get marathi => 'மராத்தி';

  @override
  String get tamil => 'தமிழ்';

  @override
  String get telugu => 'தெலுங்கு';

  @override
  String get kannada => 'கன்னடம்';

  @override
  String get malayalam => 'மலையாளம்';

  @override
  String get gujarati => 'குஜராத்தி';

  @override
  String get punjabi => 'பஞ்சாபி';

  @override
  String get odia => 'ஒடியா';

  @override
  String get assamese => 'அசாமிய';

  @override
  String get suspended => 'நிறுத்தி வைக்கப்பட்டது';

  @override
  String get underReview => 'ஆய்வில் உள்ளது';

  @override
  String get toggleTheme => 'தீமை மாற்று';

  @override
  String deleteConfirmation(String type) {
    return 'நிச்சயமாக இந்த $type-ஐ நீக்க வேண்டுமா?';
  }

  @override
  String get village => 'கிராமம்';

  @override
  String get block => 'பிளாக்';

  @override
  String get district => 'மாவட்டம்';

  @override
  String get state => 'மாநிலம்';

  @override
  String get country => 'நாடு';

  @override
  String get pincode => 'பின்கோடு';

  @override
  String get mobileNumber => 'மொபைல் எண்';

  @override
  String get businessEmail => 'வணிக மின்னஞ்சல்';

  @override
  String get manualOverrideStatus => 'கைமுறை மேலெழுதல் நிலை';

  @override
  String get updateShop => 'கடையைப் புதுப்பி';

  @override
  String get shopUpdated => 'கடை வெற்றிகரமாக புதுப்பிக்கப்பட்டது!';

  @override
  String get shopCreated => 'கடை வெற்றிகரமாக உருவாக்கப்பட்டது!';

  @override
  String get locationNotDetected => 'இடம் கண்டறியப்படவில்லை';

  @override
  String coordinates(Object lat, Object lng) {
    return 'ஆயத்தொலைவுகள்: $lat, $lng';
  }

  @override
  String get you => 'நீங்கள்';

  @override
  String get newUser => 'புதிய பயனரா?';

  @override
  String get newToLocato => 'Dhondoo To-விற்கு புதியவரா?';

  @override
  String get like => 'விருப்பம்';

  @override
  String get product => 'பொருள்';

  @override
  String get service => 'சேவை';

  @override
  String get reasonSpam => 'ஸ்பேம்';

  @override
  String get reasonFakeInfo => 'தவறான தகவல்';

  @override
  String get reasonHarassment => 'துன்புறுத்தல்';

  @override
  String get reasonAbuse => 'துஷ்பிரயோகம்';

  @override
  String get reasonCopyright => 'பதிப்புரிமை';

  @override
  String get reasonAdultContent => 'வயது வந்தோருக்கான உள்ளடக்கம்';

  @override
  String get reasonViolence => 'வன்முறை';

  @override
  String get reasonOther => 'மற்றவை';

  @override
  String get ocrLanguage => 'OCR மொழி';

  @override
  String get fromCamera => 'கேமராவிலிருந்து';

  @override
  String get fromGallery => 'கேலரியிலிருந்து';

  @override
  String get testCameraCapture => 'CamerAwesome புகைப்பட பிடிப்பை சோதிக்கவும்';

  @override
  String get testVideoRecording => 'CamerAwesome வீடியோ பதிவை சோதிக்கவும்';

  @override
  String get testImagePicking => 'கேலரியிலிருந்து படம் எடுப்பதை சோதிக்கவும்';

  @override
  String get testVideoPicking => 'கேலரியிலிருந்து வீடியோ எடுப்பதை சோதிக்கவும்';

  @override
  String get testCloudinaryUpload =>
      'Cloudinary-இல் மீடியா பதிவேற்றத்தை சோதிக்கவும்';

  @override
  String get checkPermissionsInfo =>
      'அனுமதிகள் மற்றும் சாதனத் தகவலைச் சரிபார்க்கவும்';

  @override
  String get books => 'புத்தகங்கள்';

  @override
  String get toys => 'பொம்மைகள்';

  @override
  String get stationery => 'எழுதிப்பொருள்';

  @override
  String get hardware => 'ஹார்டுவேர்';

  @override
  String get electricals => 'மின்சாதனங்கள்';

  @override
  String get petSupplies => 'செல்லப்பிராணி பொருட்கள்';

  @override
  String get sports => 'விளையாட்டு';

  @override
  String get beauty => 'அழகு';

  @override
  String get health => 'ஆரோக்கியம்';

  @override
  String get jewelry => 'நகைகள்';

  @override
  String get automotive => 'ஆட்டோமோட்டிவ்';

  @override
  String get furniture => 'தளபாடங்கள்';

  @override
  String get mobilePhones => 'மொபைல் போன்கள்';

  @override
  String get laptops => 'லேப்டாப்கள்';

  @override
  String get fileName => 'கோப்பு பெயர்';

  @override
  String get filePath => 'கோப்பு பாதை';

  @override
  String get fileSize => 'கோப்பு அளவு';

  @override
  String get captureTime => 'பிடிக்கப்பட்ட நேரம்';

  @override
  String get resolution => 'தெளிவுத்திறன்';

  @override
  String get unknown => 'தெரியவில்லை';

  @override
  String get pickVideo => 'வீடியோவைத் தேர்ந்தெடு';

  @override
  String get pickImage => 'படத்தைத் தேர்ந்தெடு';

  @override
  String get sentImage => 'ஒரு படத்தை அனுப்பினார்';

  @override
  String get sentVideo => 'ஒரு வீடியோவை அனுப்பினார்';

  @override
  String get photo => 'புகைப்படம்';

  @override
  String get video => 'வீடியோ';

  @override
  String get pleaseLoginToUpdateLocation => 'இடத்தைப் புதுப்பிக்க உள்நுழையவும்';

  @override
  String get couldNotGetLocation => 'தற்போதைய இடத்தைப் பெற முடியவில்லை';

  @override
  String get pending => 'நிலுவையில் உள்ளது';

  @override
  String get active => 'செயலில் உள்ளது';

  @override
  String get inactive => 'செயலில் இல்லை';

  @override
  String get approved => 'அங்கீகரிக்கப்பட்டது';

  @override
  String get rejected => 'நிராகரிக்கப்பட்டது';

  @override
  String get sessionExpiredMessage =>
      'உங்கள் அமர்வு முடிந்தது. தொடர மீண்டும் உள்நுழையவும்.';

  @override
  String get appRecoveredFromCrash =>
      'பயன்பாடு எதிர்பாராத பிழையிலிருந்து மீண்டுள்ளது.';

  @override
  String get call => 'அழைப்பு';

  @override
  String shareLocationText(String url) {
    return 'இந்த இடத்தைப் பாருங்கள்: $url';
  }

  @override
  String shareProfileText(String name, String id) {
    return 'Dhondoo To-வில் $name-உடன் அரட்டையடிக்கவும்! ID: $id';
  }

  @override
  String get status => 'நிலை';

  @override
  String get success => 'வெற்றி';

  @override
  String get failed => 'தோல்வி';

  @override
  String get seconds => 'வினாடிகள்';

  @override
  String get account => 'கணக்கு';

  @override
  String get preferences => 'விருப்பங்கள்';

  @override
  String get support => 'ஆதரவு';

  @override
  String get helpSupport => 'உதவி & ஆதரவு';

  @override
  String get dangerZone => 'ஆபத்து மண்டலம்';

  @override
  String get admin => 'நிர்வாகி';

  @override
  String get general => 'பொது';

  @override
  String get beFirstInArea =>
      'உங்கள் பகுதியில் உங்கள் கடையை ஆன்லைனில் கொண்டுவரும் முதல் நபராக இருங்கள்!';

  @override
  String get promoteWithReels =>
      'வாடிக்கையாளர்களை ஈர்க்க ரீல்களை உருவாக்கி உங்கள் கடையை விளம்பரப்படுத்துங்கள்!';

  @override
  String get addFirstProductHook =>
      'விற்பனையைத் தொடங்க உங்கள் முதல் பொருளைச் சேர்க்கவும்!';

  @override
  String get addFirstServiceHook =>
      'உங்கள் சேவைகளை வழங்க உங்கள் முதல் சேவையைச் சேர்க்கவும்!';

  @override
  String get watchGuide => 'வழிகாட்டியைப் பார்க்கவும்';

  @override
  String get createShopNow => 'இப்போதே கடையை உருவாக்குங்கள்';

  @override
  String get analytics => 'பகுப்பாய்வு';

  @override
  String get totalRevenue => 'மொத்த வருவாய்';

  @override
  String get totalOrders => 'மொத்த ஆர்டர்கள்';

  @override
  String get productsSold => 'விற்கப்பட்ட பொருட்கள்';

  @override
  String get servicesBooked => 'முன்பதிவு செய்யப்பட்ட சேவைகள்';

  @override
  String get last7Days => 'கடந்த 7 நாட்கள்';

  @override
  String get last30Days => 'கடந்த 30 நாட்கள்';

  @override
  String get thisMonth => 'இந்த மாதம்';

  @override
  String get lastMonth => 'கடந்த மாதம்';

  @override
  String get noSalesFound => 'விற்பனை எதுவும் இல்லை';

  @override
  String get noSalesFoundDescription =>
      'வாடிக்கையாளர்கள் ஆர்டர் செய்த பிறகு விற்பனை இங்கே தோன்றும்.';

  @override
  String get createShopToAccessAnalytics =>
      'பகுப்பாய்வைப் பார்க்க ஒரு கடையை உருவாக்கவும்.';

  @override
  String get filter => 'வடிகட்டி';

  @override
  String get calculator => 'கால்குலேட்டர்';

  @override
  String get fullName => 'முழுப் பெயர்';

  @override
  String get managePaymentMethods => 'கட்டண முறைகள் & QR ஐ நிர்வகிக்கவும்';

  @override
  String get shopUpiId => 'கடை UPI ஐடி / VPA';

  @override
  String get payViaUpiApp => 'GPay / PhonePe / Paytm வழியாக செலுத்துங்கள் ⚡';

  @override
  String get copyUpiId => 'நகலெடு';

  @override
  String upiIdCopied(String upi) {
    return 'UPI ஐடி நகலெடுக்கப்பட்டது: $upi! 📋';
  }

  @override
  String get scanShopQrCode =>
      'அல்லது கடையின் QR குறியீட்டை ஸ்கேன் செய்யவும் 📷';

  @override
  String get paymentNotesInstructions =>
      'வாடிக்கையாளர்களுக்கான கட்டணக் குறிப்புகள் & வழிமுறைகள்';

  @override
  String get savePaymentDetails => 'கட்டண விவரங்களைச் சேமி';

  @override
  String get bookCourierDispatch => 'பார்சல் பதிவு / ஆர்டர் அனுப்பு 🛵';

  @override
  String get openInGoogleMaps => 'Google Maps / Uber இல் திற 🗺️';

  @override
  String get customerDeliveryLocation => 'வாடிக்கையாளர் டெலிவரி இடம்';

  @override
  String get confirmDispatchNotifyCustomer =>
      'அனுப்புதலை உறுதிசெய்து வாடிக்கையாளருக்குத் தெரிவிக்கவும் 🛵';

  @override
  String get payShopViaQrUpi => 'QR / UPI செயலி மூலம் கடைக்கு செலுத்துங்கள் ⚡';

  @override
  String get urdu => 'உருது';

  @override
  String get autoDetectLanguage =>
      'இருப்பிடத்திலிருந்து மொழியைத் தானாகக் கண்டறியவும் 🌐';

  @override
  String get autoDetectLanguageSub =>
      'உங்கள் GPS இருப்பிடத்தைப் பயன்படுத்தி பிராந்திய மொழியைத் தானாகத் தேர்ந்தெடுக்கவும்';

  @override
  String get manageBusiness => 'வணிகத்தை நிர்வகி';

  @override
  String get createBusiness => 'வணிகத்தை உருவாக்கு';

  @override
  String get authRequired => 'உள்நுழைவு தேவை';

  @override
  String get loginToViewOrders =>
      'உங்கள் ஆர்டர்களைப் பார்க்கவும் கொள்முதல் வரலாற்றைக் கண்காணிக்கவும் உள்நுழையவும்.';

  @override
  String get loginToViewCart =>
      'உங்கள் ஷாப்பிங் கார்ட்டைப் பார்க்கவும், பொருட்களைச் சேர்க்கவும், ஆர்டர் செய்யவும் உள்நுழையவும்.';

  @override
  String get loginRegisterBtn => 'உள்நுழைக / பதிவு செய்க';

  @override
  String get termsOfService => 'சேவை விதிமுறைகள்';

  @override
  String get privacyPolicy => 'தனியுரிமைக் கொள்கை';

  @override
  String get readPrivacyPolicy => 'தனியுரிமைக் கொள்கையைப் படிக்கவும்';

  @override
  String get viewTermsOfService => 'சேவை விதிமுறைகளைக் காண்க';

  @override
  String get acknowledgeAndClose => 'ஏற்றுக்கொண்டு மூடவும்';

  @override
  String get iAgreeToThe => 'நான் ஒப்புக்கொள்கிறேன் ';

  @override
  String get andWord => ' மற்றும் ';

  @override
  String get acceptTermsPrivacyError =>
      'தொடர சேவை விதிமுறைகள் மற்றும் தனியுரிமைக் கொள்கையை ஏற்கவும்.';

  @override
  String get governedUnderIndianLaw => 'இந்திய சட்டங்களுக்கு உட்பட்டது';

  @override
  String get dpdpaCompliantBadge => 'DPDPA 2023 & IT விதிகள் 2021 இணக்கம்';

  @override
  String get effectiveDateLabel => 'நடைமுறைத் தேதி: நவம்பர் 2026';

  @override
  String get lastUpdatedLabel => 'கடைசி புதுப்பிப்பு: நவம்பர் 30, 2026';

  @override
  String get jurisdictionLabel => 'அதிகார வரம்பு: இந்தியக் குடியரசு';

  @override
  String get allRightsReservedFooter =>
      '© 2026 Dhondoo To. அனைத்து உரிமைகளும் பாதுகாக்கப்பட்டவை.';

  @override
  String get channelChatName => 'அரட்டை செய்திகள்';

  @override
  String get channelChatDesc => 'நிகழ்நேர நேரடி அரட்டை செய்திகள்';

  @override
  String get channelOrdersName => 'ஆர்டர்கள்';

  @override
  String get channelOrdersDesc => 'ஆர்டர் நிலை மற்றும் புதுப்பிப்புகள்';

  @override
  String get channelShopUpdatesName => 'கடை புதுப்பிப்புகள்';

  @override
  String get channelShopUpdatesDesc => 'கடை நிலை மற்றும் அறிவிப்புகள்';

  @override
  String get channelProductUpdatesName => 'பொருள் புதுப்பிப்புகள்';

  @override
  String get channelProductUpdatesDesc =>
      'புதிய பொருட்கள், இருப்பு மற்றும் சலுகைகள்';

  @override
  String get channelServiceUpdatesName => 'சேவை புதுப்பிப்புகள்';

  @override
  String get channelServiceUpdatesDesc =>
      'புதிய சேவைகள் மற்றும் கிடைக்கும் நிலை புதுப்பிப்புகள்';

  @override
  String get channelReelUpdatesName => 'ரீல் புதுப்பிப்புகள்';

  @override
  String get channelReelUpdatesDesc =>
      'புதிய ரீல்கள் மற்றும் சிறப்பம்ச வீடியோ புதுப்பிப்புகள்';

  @override
  String get channelFollowUpdatesName => 'பின்தொடர்பு புதுப்பிப்புகள்';

  @override
  String get channelFollowUpdatesDesc =>
      'புதிய பின்தொடர்பவர்கள் மற்றும் சமூக செயல்பாடுகள்';

  @override
  String get channelGeneralUpdatesName => 'பொது புதுப்பிப்புகள்';

  @override
  String get channelGeneralUpdatesDesc => 'செயலி அறிவிப்புகள் மற்றும் தகவல்கள்';

  @override
  String brandBulletTime(String time) {
    return 'Dhondoo To • $time';
  }

  @override
  String get userNotLoggedIn => 'பயனர் உள்நுழையவில்லை';

  @override
  String get shopIdRequiredUpdateOrder =>
      'ஆர்டர் நிலையைப் புதுப்பிக்க கடை ID தேவை';

  @override
  String get invalidResponseFormat => 'தவறான பதில் வடிவம்';

  @override
  String get otpVerificationFailed => 'OTP சரிபார்ப்பு தோல்வியடைந்தது';

  @override
  String get failedToSendOtp => 'OTP அனுப்ப முடியவில்லை';

  @override
  String get passwordResetFailed => 'கடவுச்சொல் மீட்டமைப்பு தோல்வியடைந்தது';

  @override
  String get googleUserDetailsFailed =>
      'Google இலிருந்து பயனர் விவரங்களைப் பெற முடியவில்லை';

  @override
  String get firebaseIdTokenFailed => 'Firebase ID டோக்கனைப் பெற முடியவில்லை';

  @override
  String get googleAuthFailed => 'Google அங்கீகாரம் தோல்வியடைந்தது';

  @override
  String get failedToChangeEmail => 'மின்னஞ்சலை மாற்ற முடியவில்லை';

  @override
  String get failedToDeleteAccount => 'கணக்கை நீக்க முடியவில்லை';

  @override
  String get startupCheckingInternet => 'இணையம் சரிபார்க்கப்படுகிறது...';

  @override
  String get startupNoInternet => 'இணைய இணைப்பு இல்லை';

  @override
  String get startupAuthenticating => 'அங்கீகரிக்கப்படுகிறது...';

  @override
  String get startupCheckingPermissions => 'அனுமதிகள் சரிபார்க்கப்படுகின்றன...';

  @override
  String get startupLoadingSystem => 'கணினி தரவு ஏற்றப்படுகிறது...';

  @override
  String get startupPreparingMarketplace => 'சந்தை தயாராகிறது...';

  @override
  String get startupLoadingProfile => 'சுயவிவரம் ஏற்றப்படுகிறது...';

  @override
  String get startupAlmostReady => 'கிட்டத்தட்ட தயார்...';

  @override
  String get installPwaTitle => 'Dhondoo To வலை செயலியை நிறுவவும்';

  @override
  String get installPwaSubtitle =>
      'வேகமான, முழுத்திரை அணுகலுக்கு முகப்புத் திரையில் சேர்க்கவும்';

  @override
  String get installBtn => 'நிறுவு';

  @override
  String get serverUnreachableRetrying =>
      'சேவையகம் தற்போது அணுக முடியவில்லை. மீண்டும் முயற்சிக்கிறது...';

  @override
  String get newWebsiteDeploymentTitle =>
      'புதிய இணையதளப் புதுப்பிப்பு கிடைக்கிறது!';

  @override
  String deploymentCommitsCompare(String current, String latest) {
    return 'தற்போது: $current → சமீபத்தியது: $latest';
  }

  @override
  String get moveToLatestDeployment => 'சமீபத்திய பதிப்பிற்கு மாறவும்';

  @override
  String get selectLocation => 'இடத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String get confirmLocation => 'இடத்தை உறுதிப்படுத்தவும்';

  @override
  String pincodeLabel(String pincode) {
    return 'பின்கோடு $pincode';
  }

  @override
  String get currentGpsLocation => 'தற்போதைய GPS இடம்';

  @override
  String get changeBtn => 'மாற்று';

  @override
  String get pinpointExactLocation => 'துல்லியமான இடத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String get confirmExactPin => 'துல்லியமான பின்னை உறுதிப்படுத்தவும்';

  @override
  String get gpsSignalUnavailable => 'GPS சிக்னல் கிடைக்கவில்லை';

  @override
  String get gpsHardwareDisabledMsg =>
      'சாதனத்தின் GPS முடக்கப்பட்டுள்ளது அல்லது தடுக்கப்பட்டுள்ளது. அமைப்புகளில் இருப்பிட சேவைகளை இயக்கவும், அல்லது மேலே உள்ள தேடல் பட்டியில் உங்கள் பின்கோடு / நகரத்தை தட்டச்சு செய்யவும்.';

  @override
  String get searchAreaExample => 'எ.கா. 600001 அல்லது சென்னை';

  @override
  String get searchArea => 'பகுதியைத் தேடு';

  @override
  String get closeLocationMap => 'இருப்பிட வரைபடத்தை மூடு';

  @override
  String get satelliteOn => 'செயற்கைக்கோள் இயக்கத்தில்';

  @override
  String get satellite => 'செயற்கைக்கோள்';

  @override
  String get moveMapToPlacePin => 'பின் வைக்க வரைபடத்தை நகர்த்தவும்';

  @override
  String get exactShopAreaPin => 'கடை / பகுதியின் துல்லியமான பின்';

  @override
  String get searchLocationHint =>
      '6 இலக்க பின்கோடு, நகரம் அல்லது அடையாளத்தைத் தட்டச்சு செய்யவும்...';

  @override
  String get liveGpsChip => '📍 நேரலை GPS';

  @override
  String get enterPincodeChip => '📮 பின்கோடு உள்ளிடவும்';

  @override
  String get cityDelhiNcr => 'டெல்லி NCR';

  @override
  String get cityMumbai => 'மும்பை';

  @override
  String get cityBengaluru => 'பெங்களூரு';

  @override
  String get cityKolkata => 'கொல்கத்தா';

  @override
  String get cityChennai => 'சென்னை';

  @override
  String get cityHyderabad => 'ஹைதராபாத்';

  @override
  String get cityPune => 'புனே';

  @override
  String get cityJaipur => 'ஜெய்ப்பூர்';

  @override
  String get mapDragGuidance =>
      'உங்கள் பகுதி அல்லது கடையில் சிவப்பு பின்னை வைக்க வரைபடத்தை இழுக்கவும். கட்டிடங்களைப் பார்க்க செயற்கைக்கோள் காட்சியைப் பயன்படுத்தவும்.';

  @override
  String get mapTileSlowWarning =>
      'இணையம் மெதுவாக உள்ளது — செயற்கைக்கோள் வரைபடம் ஏற்றப்படுகிறது. நீங்கள் பின்னை சுதந்திரமாக நகர்த்தலாம்!';

  @override
  String get zoomIn => 'பெரிதாக்கு';

  @override
  String get zoomOut => 'சிறிதாக்கு';

  @override
  String get recenterToLiveGps => 'நேரலை GPS-க்கு மையப்படுத்து';

  @override
  String get useAutoGps => 'தானியங்கி GPS பயன்படுத்து';

  @override
  String get detectingExactAddress => 'துல்லியமான முகவரி கண்டறியப்படுகிறது...';

  @override
  String get pinnedMapLocation => 'பின் செய்யப்பட்ட வரைபட இடம்';

  @override
  String get dragMapOrSearchHint =>
      'மேலே உங்கள் பகுதியைத் தேடுங்கள் அல்லது வரைபடத்தை இழுக்கவும்';

  @override
  String get adjustImage => 'படத்தைச் சரிசெய்யவும்';

  @override
  String get adjustImageSub =>
      'சட்டகத்திற்குள் படத்தை அமைக்கவும். உள்ளே தெரிவது தெளிவாக வெட்டப்படும்.';

  @override
  String get adjustLogoCircle => 'வட்டத்தில் லோகோவைச் சரிசெய்யவும்';

  @override
  String get adjustLogoCircleSub =>
      'வட்டத்திற்குள் உங்கள் லோகோவை வைக்கவும். உங்கள் கடை சுயவிவரத்திற்காக வட்டப் பகுதி தெளிவாக வெட்டப்படும்.';

  @override
  String get adjustShopBanner => 'கடை பேனரைச் சரிசெய்யவும் (16:9)';

  @override
  String get adjustShopBannerSub =>
      'அனைத்து திரைகளிலும் தெளிவாகத் தெரிய உங்கள் பேனரை 16:9 சட்டகத்தில் வைக்கவும்.';

  @override
  String get adjustReelCover => 'ரீல் அட்டையைச் சரிசெய்யவும் (9:16)';

  @override
  String get adjustReelCoverSub =>
      'ரீல் முன்னோட்டத்திற்காக செங்குத்து அட்டையை 9:16 சட்டகத்தில் வைக்கவும்.';

  @override
  String get adjustSquare => 'சதுரத்தில் சரிசெய்யவும் (1:1)';

  @override
  String get adjustSquareSub =>
      'சதுரப் பெட்டியில் படத்தை வைக்கவும். நீங்கள் பார்ப்பதே வெட்டப்பட்டு பதிவேற்றப்படும்.';

  @override
  String get croppingProgress => 'வெட்டப்படுகிறது...';

  @override
  String get cropAndConfirm => 'வெட்டி உறுதிப்படுத்து';

  @override
  String get selectDiscoveryLocation => 'தேடல் இடத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String get searchAroundThisPin => 'இந்த பின்னைச் சுற்றி தேடு';

  @override
  String get pinAreaPincodeOnMap => 'வரைபடத்தில் பகுதி / பின்கோடை பின் செய்';

  @override
  String get close => 'மூடு';

  @override
  String get pleaseLoginToContinue => 'தொடர உள்நுழையவும்';

  @override
  String get cameraNotAccessible => 'கேமரா சாதனம் அணுக முடியவில்லை';

  @override
  String get cameraPermissionDeniedBrowser =>
      'கேமரா அனுமதி மறுக்கப்பட்டது. உலாவி அமைப்புகளில் கேமரா அணுகலை அனுமதிக்கவும்.';

  @override
  String couldNotConnectCamera(String error) {
    return 'கேமராவுடன் இணைக்க முடியவில்லை: $error';
  }

  @override
  String get tryAgain => 'மீண்டும் முயற்சிக்கவும்';

  @override
  String get orDivider => 'அல்லது';

  @override
  String get continueWithGoogle => 'Google உடன் தொடரவும்';

  @override
  String get accountVerifiedSuccess =>
      'கணக்கு வெற்றிகரமாக சரிபார்க்கப்பட்டது! தயவுசெய்து உள்நுழையவும்.';

  @override
  String get deploymentSystemVersion => 'பயன்பாடு & கணினி பதிப்பு';

  @override
  String get checkForUpdates => 'புதுப்பிப்புகளைச் சரிபார்';

  @override
  String get developerOptions => 'மேம்பாட்டாளர் விருப்பங்கள்';

  @override
  String get updateAvailableTitle => 'புதுப்பிப்பு கிடைக்கிறது 🚀';

  @override
  String get updateAvailableBody =>
      'புதிய பதிப்பு தயாராக உள்ளது. சமீபத்திய அம்சங்கள் மற்றும் திருத்தங்களுக்கு இப்போதே புதுப்பிக்கவும்.';

  @override
  String get later => 'பின்னர்';

  @override
  String get updateNow => 'இப்போது புதுப்பி';

  @override
  String get runningLatestVersion =>
      'நீங்கள் சமீபத்திய பதிப்பைப் பயன்படுத்துகிறீர்கள்!';

  @override
  String get newDeploymentAvailable => 'புதிய பதிப்பு கிடைக்கிறது';

  @override
  String get latestDeploymentActive => 'சமீபத்திய பதிப்பு செயலில் உள்ளது';

  @override
  String runningCommitLabel(String commit) {
    return 'தற்போதைய கமிட்: $commit';
  }

  @override
  String get checkDeploymentUpdatesTooltip =>
      'பதிப்பு புதுப்பிப்புகளைச் சரிபார்';

  @override
  String get olderCommitBuildNotice =>
      'நீங்கள் பழைய பில்ட் பதிப்பைப் பயன்படுத்துகிறீர்கள்.';

  @override
  String commitComparisonLines(String current, String latest) {
    return 'தற்போதைய கமிட்: $current\nசமீபத்திய கமிட்: $latest';
  }

  @override
  String get latestCommitActiveDesc =>
      'உங்கள் செயலி/இணையதளம் சமீபத்திய பதிப்பில் இயங்குகிறது.';

  @override
  String versionBuildLabel(String version, String build) {
    return 'பதிப்பு $version ($build)';
  }

  @override
  String commitHashLabel(String commit) {
    return 'கமிட்: $commit';
  }

  @override
  String latestServerCommitLabel(String commit) {
    return 'சமீபத்திய சர்வர் கமிட்: $commit';
  }

  @override
  String buildDateLabel(String date) {
    return 'பில்ட் தேதி: $date';
  }

  @override
  String environmentLabel(String env) {
    return 'சூழல்: $env';
  }

  @override
  String get detectingGpsLanguage =>
      'GPS இடம் கண்டறியப்பட்டு பிராந்திய மொழி புதுப்பிக்கப்படுகிறது... 🌐';

  @override
  String exactDeliveryGpsCaptured(int accuracy) {
    return 'துல்லியமான டெலிவரி GPS பெறப்பட்டது (±${accuracy}m) 📍';
  }

  @override
  String get gpsWeakTapPin =>
      'GPS பலவீனமாக/முடக்கப்பட்டுள்ளது. துல்லியமான டெலிவரி இடத்தைத் தேர்ந்தெடுக்க வரைபட பின் ஐகானைத் தட்டவும்.';

  @override
  String get backToExplore => 'தேடலுக்குத் திரும்பு';

  @override
  String get shopSubtotal => 'கடை துணைத்தொகை:';

  @override
  String get homeDeliveryChip => 'வீட்டு டெலிவரி 🚗💨';

  @override
  String get selfPickupChip => 'சுய-எடுப்பு 🏪';

  @override
  String get itemsSubtotalLabel => 'பொருட்கள் துணைத்தொகை:';

  @override
  String get deliveryChargeLabel => 'டெலிவரி கட்டணம்';

  @override
  String get addedByShopkeeper => 'கடைக்காரரால் சேர்க்கப்பட்டது';

  @override
  String get deliveryChargeConfirmNotice =>
      'டெலிவரி கட்டணம் கடைக்காரரால் சேர்க்கப்படும். பணம் செலுத்தும் முன் உறுதிப்படுத்தவும்.';

  @override
  String get itemsTotal => 'மொத்த பொருட்கள்';

  @override
  String get pinDeliveryLocationOnMap =>
      'வரைபடத்தில் விநியோக இடத்தைக் குறிக்கவும்';

  @override
  String get useCurrentGpsLocation => 'தற்போதைய GPS இடத்தைப் பயன்படுத்தவும்';

  @override
  String get selfPickupSelectedNotice =>
      'சுய-எடுப்பு தேர்ந்தெடுக்கப்பட்டது: ஆர்டரைப் பெற நேரடியாகக் கடைக்குச் செல்லவும். டெலிவரி கட்டணம் இல்லை! 🏪';

  @override
  String get confirmAndPlaceOrderBtn => 'உறுதிசெய்து ஆர்டர் செய் 🚗💨';

  @override
  String get placePickupOrderBtn => 'பிக்அப் ஆர்டர் செய் 🏪';

  @override
  String gpsPrefixCoords(String lat, String lng) {
    return 'GPS: $lat, $lng';
  }

  @override
  String get removeAttachment => 'இணைப்பை அகற்று';

  @override
  String unblockedUser(String name) {
    return '$name தடையிலிருந்து நீக்கப்பட்டார்';
  }

  @override
  String blockedUser(String name) {
    return '$name தடுக்கப்பட்டார்';
  }

  @override
  String blockUserQuestion(String name) {
    return '$name-ஐ தடுக்கவா?';
  }

  @override
  String get blockedContactsNotice =>
      'தடுக்கப்பட்ட தொடர்புகள் இனி உங்களுக்கு அழைக்கவோ செய்தி அனுப்பவோ முடியாது.';

  @override
  String get clearChatConfirm =>
      'இந்த உரையாடலில் உள்ள அனைத்து செய்திகளையும் அழிக்க விரும்புகிறீர்களா?';

  @override
  String unblockUser(String name) {
    return '$name-ஐ தடையிலிருந்து நீக்கு';
  }

  @override
  String copiedPhoneClipboard(String phone) {
    return '$phone கிளிப்போர்டில் நகலெடுக்கப்பட்டது';
  }

  @override
  String get copyPhone => 'தொலைபேசி எண்ணை நகலெடு';

  @override
  String muteNotificationsOn(String label) {
    return 'அறிவிப்புகளை முடக்கு (ஆன்)';
  }

  @override
  String muteNotificationsEnabled(String label) {
    return 'அறிவிப்பு முடக்கம் இயக்கப்பட்டது';
  }

  @override
  String muteNotificationsDisabled(String label) {
    return 'அறிவிப்பு முடக்கம் முடக்கப்பட்டது';
  }

  @override
  String get deleteChatConfirm =>
      'இந்த உரையாடலை நீக்க விரும்புகிறீர்களா? உங்கள் அரட்டைப் பட்டியலிலிருந்து செய்திகள் அகற்றப்படும்.';

  @override
  String get analyticsBetaNotice =>
      'பகுப்பாய்வு தற்போது பீட்டா பதிப்பில் உள்ளது 🚀';

  @override
  String get createReceipt => 'ரசீது உருவாக்கு';

  @override
  String get feedSubtitleTagline => 'உள்ளூர் ஷாப்பிங் & ரீல்கள் தேடல்';

  @override
  String get updateGpsLocationTooltip => 'GPS இடத்தைப் புதுப்பி';

  @override
  String get yourLocation => 'உங்கள் இடம்';

  @override
  String nearbyWithArea(String area) {
    return 'அருகில் ($area)';
  }

  @override
  String noShopsNearbyRadius(int radius) {
    return 'உங்கள் இடத்திலிருந்து ${radius}km சுற்றளவில் கடைகள் எதுவும் இல்லை';
  }

  @override
  String get expandSearchRadiusHint =>
      'தேடலை விரிவாக்க மேலே உள்ள தூர வடிகட்டியை அதிகரிக்க முயற்சிக்கவும்.';

  @override
  String get checkBackLaterHint =>
      'பின்னர் பார்க்கவும் அல்லது வேறு பகுதியைத் தேடவும்.';

  @override
  String get noItemsFound => 'பொருட்கள் எதுவும் கிடைக்கவில்லை';

  @override
  String get tryAdjustingSearchOrCategory =>
      'உங்கள் தேடல் அல்லது வகையை மாற்றி முயற்சிக்கவும்';

  @override
  String get verifyYourBusiness => 'உங்கள் வணிகத்தைச் சரிபார்க்கவும்';

  @override
  String get loadingApplicationStatus => 'விண்ணப்ப நிலை ஏற்றப்படுகிறது...';

  @override
  String get getVerifiedBadgeDesc =>
      'Dhondoo To-வில் சரிபார்க்கப்பட்ட பேட்ஜ், வீடியோ சான்று மற்றும் நம்பிக்கையைப் பெறுங்கள்';

  @override
  String get applicationSubmitted => 'விண்ணப்பம் சமர்ப்பிக்கப்பட்டது';

  @override
  String get applicationSubmittedDesc =>
      'தொடர வணிகப் பதிவு அல்லது அடையாள ஆவணங்களைப் பதிவேற்றவும்';

  @override
  String get documentsUnderReview => 'ஆவணங்கள் மதிப்பாய்வில் உள்ளன';

  @override
  String get documentsUnderReviewDesc =>
      'எங்கள் குழு உங்கள் ஆவணங்களைச் சரிபார்க்கிறது (1–2 மணி நேரம்)';

  @override
  String get recordPremisesVideo => 'வளாக வீடியோவைப் பதிவு செய்யவும்';

  @override
  String get recordPremisesVideoDesc =>
      'ஆவணங்கள் அங்கீகரிக்கப்பட்டன! இறுதி ஒப்புதலுக்கு 30 வினாடி கடை/பணியிட வீடியோவைப் பதிவு செய்யவும்';

  @override
  String get videoUnderFinalReview => 'வீடியோ இறுதி மதிப்பாய்வில் உள்ளது';

  @override
  String get videoUnderFinalReviewDesc =>
      'எங்கள் குழு உங்கள் வளாக வீடியோவைச் சரிபார்க்கிறது';

  @override
  String get verifiedBusinessStatus => 'சரிபார்க்கப்பட்ட வணிக நிலை';

  @override
  String get verifiedBusinessStatusDesc =>
      'அதிகாரப்பூர்வ Dhondoo To சரிபார்ப்பு பேட்ஜ் மற்றும் வீடியோ சான்று செயலில் உள்ளது!';

  @override
  String get reuploadRequired => 'மறு பதிவேற்றம் தேவை';

  @override
  String get reuploadRequiredDesc =>
      'நடவடிக்கை தேவை: கோரப்பட்ட ஆவணங்கள் அல்லது வீடியோவை மீண்டும் பதிவேற்றவும்';

  @override
  String get verificationRejected => 'சரிபார்ப்பு நிராகரிக்கப்பட்டது';

  @override
  String get verificationRejectedDesc =>
      'கருத்தைப் பார்த்து வணிக சரிபார்ப்புக்கு மீண்டும் விண்ணப்பிக்கவும்';

  @override
  String get subscriptionExpired => 'சந்தா காலாவதியானது';

  @override
  String get subscriptionExpiredDesc =>
      'உங்கள் சரிபார்ப்பு பேட்ஜை மீண்டும் செயல்படுத்த திட்டத்தைப் புதுப்பிக்கவும்';

  @override
  String get resumePrefix => 'தொடரவும்: ';

  @override
  String get verificationLabel => 'சரிபார்ப்பு';

  @override
  String get reuploadBadge => 'மறு பதிவேற்றம்';

  @override
  String get uploadDocsBadge => 'ஆவணங்களைப் பதிவேற்று';

  @override
  String get recordVideoBadge => 'வீடியோ பதிவு';

  @override
  String get inReviewBadge => 'மதிப்பாய்வில்';

  @override
  String get viewStatusBadge => 'நிலையைப் பார்';

  @override
  String get verifyNowBadge => 'இப்போது சரிபார்';

  @override
  String businessStatusUpdated(String status) {
    return 'வணிக நிலை $status எனப் புதுப்பிக்கப்பட்டது';
  }

  @override
  String failedToUpdateStatus(String error) {
    return 'நிலையைப் புதுப்பிக்க முடியவில்லை: $error';
  }

  @override
  String errorWithColon(String error) {
    return 'பிழை: $error';
  }

  @override
  String get editBusinessInfo => 'வணிகத் தகவலைத் திருத்து';

  @override
  String get switchOrAddBusiness => 'வணிகத்தை மாற்று அல்லது சேர்';

  @override
  String get noBusinessRegistered => 'வணிகம் எதுவும் பதிவு செய்யப்படவில்லை';

  @override
  String get createShopPrompt =>
      'Dhondoo To-வில் விற்பனையைத் தொடங்க கடை அல்லது சேவை சுயவிவரத்தை உருவாக்கவும்';

  @override
  String get createBusinessNow => 'இப்போதே வணிகத்தை உருவாக்கு';

  @override
  String get shopOperatingStatus => 'கடை செயல்பாட்டு நிலை';

  @override
  String get autoBasedOnTimings => 'தானியங்கி (நேரத்தின் அடிப்படையில்)';

  @override
  String get openManuallyOpened => 'திறந்துள்ளது (கைமுறையாகத் திறக்கப்பட்டது)';

  @override
  String get closedManuallyClosed => 'மூடப்பட்டுள்ளது (கைமுறையாக மூடப்பட்டது)';

  @override
  String get manualOverrideLabel => 'கைமுறை மாற்றம்';

  @override
  String get openLabel => 'திறந்துள்ளது';

  @override
  String get closedLabel => 'மூடப்பட்டுள்ளது';

  @override
  String get autoScheduleLabel => 'தானியங்கி அட்டவணை';

  @override
  String acceptingOrdersStatus(String status) {
    return 'ஆர்டர்களை ஏற்கிறது ($status)';
  }

  @override
  String autoTimingsValue(String open, String close) {
    return 'தானியங்கி ($open - $close)';
  }

  @override
  String get noPaymentQrNoteAdded =>
      'கட்டண QR அல்லது குறிப்பு எதுவும் சேர்க்கப்படவில்லை';

  @override
  String get socialMediaLinks => 'சமூக ஊடக இணைப்புகள்';

  @override
  String socialLinksCount(int count) {
    return '$count இணைப்புகள் சேர்க்கப்பட்டுள்ளன';
  }

  @override
  String get noSocialLinksAdded => 'சமூக இணைப்புகள் எதுவும் சேர்க்கப்படவில்லை';

  @override
  String get createBillingReceipt => 'பில்லிங் & ரசீது உருவாக்கு';

  @override
  String get createReceiptSubtitle =>
      'அதிகாரப்பூர்வ பில்களை உருவாக்குங்கள், மொத்தம் கணக்கிடுங்கள் & ஆர்டர்களைக் கண்காணிக்கவும்';

  @override
  String get viewDashboardAndOrders => 'டாஷ்போர்டு & ஆர்டர்களைப் பார்';

  @override
  String get manageProductsAndServices =>
      'பொருட்கள், சேவைகள் & ஆர்டர்களை நிர்வகிக்கவும்';

  @override
  String get businessInfoSaved => 'வணிகத் தகவல்';

  @override
  String get businessNameLabel => 'வணிகப் பெயர்';

  @override
  String get typeLabel => 'வகை';

  @override
  String get slugLabel => 'ஸ்லக்';

  @override
  String get statusLabel => 'நிலை:';

  @override
  String get changeProfileLogo => 'சுயவிவர லோகோவை மாற்று';

  @override
  String get changeShopBanner => 'கடை பேனரை மாற்று (16:9)';

  @override
  String get deleteBusiness => 'வணிகத்தை நீக்கு';

  @override
  String get areYouSure => 'நீங்கள் உறுதியாக உள்ளீர்களா?';

  @override
  String deleteBusinessWarning(String name) {
    return 'இது \"$name\" மற்றும் அதனுடன் தொடர்புடைய அனைத்து பொருட்கள், சேவைகள் மற்றும் ரீல்களை நிரந்தரமாக நீக்கும். இதைத் திரும்பப் பெற முடியாது.';
  }

  @override
  String get businessDeletedSuccess => 'வணிகம் வெற்றிகரமாக நீக்கப்பட்டது';

  @override
  String failedToDelete(String error) {
    return 'நீக்க முடியவில்லை: $error';
  }

  @override
  String get primaryUpiRequiredForLink =>
      'இணைப்பிலிருந்து QR குறியீட்டை உருவாக்க முதலில் உங்கள் முதன்மை UPI ID-ஐ உள்ளிடவும்.';

  @override
  String get qrGeneratedFromUpi =>
      'உங்கள் UPI ID-யிலிருந்து QR குறியீடு உருவாக்கப்பட்டது! பதிவேற்ற சேமி என்பதைத் தட்டவும்.';

  @override
  String failedToGenerateQr(String error) {
    return 'QR உருவாக்க முடியவில்லை: $error';
  }

  @override
  String get qr1Uploaded => 'QR 1 வெற்றிகரமாகப் பதிவேற்றப்பட்டது!';

  @override
  String get qr2Uploaded => 'QR 2 வெற்றிகரமாகப் பதிவேற்றப்பட்டது!';

  @override
  String failedToUploadQr(String error) {
    return 'QR பதிவேற்ற முடியவில்லை: $error';
  }

  @override
  String get paymentDetailsSaved =>
      'கட்டண விவரங்கள் வெற்றிகரமாகச் சேமிக்கப்பட்டன! 💰';

  @override
  String failedToSavePayment(String error) {
    return 'கட்டண விவரங்களைச் சேமிக்க முடியவில்லை: $error';
  }

  @override
  String get primaryQrLabel => 'முதன்மை QR குறியீடு';

  @override
  String get primaryQrTitle => 'முதன்மை கட்டண QR-ஐ சரிசெய்';

  @override
  String get secondaryQrTitle => 'இரண்டாம் கட்டண QR-ஐ சரிசெய்';

  @override
  String get upiIdInvalidAt =>
      '\"@\" உள்ள சரியான UPI ID-ஐ உள்ளிடவும் (எ.கா. name@okaxis)';

  @override
  String get paymentSetupHeaderDesc =>
      'ஆர்டர்களுக்குப் பணம் செலுத்தும்போது வாடிக்கையாளர்கள் உங்கள் பதிவேற்றிய QR குறியீடுகள் மற்றும் UPI ID-களைப் பார்ப்பார்கள்.';

  @override
  String get primaryUpiRequiredHint =>
      'எ.கா. myshop@okicici அல்லது 9876543210@ybl';

  @override
  String get secondaryUpiOptionalLabel =>
      'இரண்டாம் UPI ID (விருப்பத்திற்குரியது)';

  @override
  String get secondaryUpiHint => 'எ.கா. backup@paytm';

  @override
  String get qrCodesSectionTitle => 'கட்டண QR குறியீடுகள் (அதிகபட்சம் 2)';

  @override
  String get qr1Label => 'QR குறியீடு 1 (முதன்மை)';

  @override
  String get qr2Label => 'QR குறியீடு 2 (மாற்று / விருப்பத்திற்குரியது)';

  @override
  String get generateFromUpiBtn => 'UPI-யிலிருந்து உருவாக்கு';

  @override
  String get uploadQrBtn => 'QR பதிவேற்று';

  @override
  String get paymentInstructionsHint =>
      'எ.கா. பணம் செலுத்திய பிறகு அரட்டையில் ஸ்கிரீன்ஷாட் அனுப்பவும், அல்லது கேஷ் ஆன் டெலிவரிக்கு அழைக்கவும்.';

  @override
  String get socialLinksUpdated => 'சமூக இணைப்புகள் புதுப்பிக்கப்பட்டன!';

  @override
  String failedToSaveSocialLinks(String error) {
    return 'சமூக ஊடக இணைப்புகளைச் சேமிப்பதில் தோல்வி: $error';
  }

  @override
  String get manageSocialLinks => 'சமூக இணைப்புகளை நிர்வகி';

  @override
  String get socialLinksHeaderDesc =>
      'உங்கள் கடை பக்கத்தின் கீழே நேரடி இணைப்புகளைக் காட்ட உங்கள் சமூக சுயவிவரங்களைச் சேர்க்கவும்.';

  @override
  String get instagramProfileUrl => 'Instagram சுயவிவர URL';

  @override
  String get facebookPageUrl => 'Facebook பக்கம் URL';

  @override
  String get youtubeChannelUrl => 'YouTube சேனல் URL';

  @override
  String get whatsappNumberOrLink => 'WhatsApp எண் / இணைப்பு';

  @override
  String get whatsappHint => '10 இலக்க எண் அல்லது https://wa.me/...';

  @override
  String get snapchatProfileUrl => 'Snapchat சுயவிவர URL';

  @override
  String get linkedinProfileUrl => 'LinkedIn சுயவிவர URL';

  @override
  String get emailAddress => 'மின்னஞ்சல் முகவரி';

  @override
  String get emailHint => 'contact@yourshop.com';

  @override
  String get saveSocialLinksBtn => 'சமூக இணைப்புகளைச் சேமி';

  @override
  String get savingDots => 'சேமிக்கிறது...';

  @override
  String get qrCodeDownloaded => 'QR குறியீடு பதிவிறக்கப்பட்டது!';

  @override
  String failedToSaveQr(String error) {
    return 'QR சேமிக்க முடியவில்லை: $error';
  }

  @override
  String shareShopQrText(String name, String url) {
    return 'Dhondoo To-வில் $name-ஐப் பார்க்க ஸ்கேன் செய்யவும்!\n$url';
  }

  @override
  String copiedProfileUrl(String url) {
    return '$url நகலெடுக்கப்பட்டது';
  }

  @override
  String get verifiedMerchant => 'சரிபார்க்கப்பட்ட வணிகர்';

  @override
  String get scanQrToOpenShop =>
      'கடையை நேரடியாகத் திறக்க QR-ஐ ஸ்கேன் செய்யவும்';

  @override
  String get shareLink => 'இணைப்பைப் பகிர்';

  @override
  String get saveQr => 'QR சேமி';

  @override
  String get openShopUrl => 'கடை URL-ஐத் திற';

  @override
  String get selectYourRole => 'உங்கள் பாத்திரத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String get roleCustomerTitle => 'வாடிக்கையாளர்';

  @override
  String get roleCustomerSubtitle =>
      'அருகிலுள்ள கடைகளைப் பார்த்து பொருட்களை வாங்கவும்';

  @override
  String get roleShopkeeperTitle => 'கடைக்காரர் / வணிகம்';

  @override
  String get roleShopkeeperSubtitle =>
      'உங்கள் டிஜிட்டல் கடையை உருவாக்கி நிர்வகிக்கவும்';

  @override
  String get businessTypeRetail => 'சில்லறை கடை';

  @override
  String get businessTypeGrocery => 'மளிகை / கிரானா';

  @override
  String get businessTypeRestaurant => 'உணவகம் / கஃபே';

  @override
  String get businessTypePharmacy => 'மருந்தகம் / மெடிக்கல்';

  @override
  String get businessTypeService => 'சேவை வழங்குநர்';

  @override
  String get businessTypeB2b => 'B2B சப்ளையர் / மொத்த விற்பனை';

  @override
  String get businessTypeOther => 'மற்றவை';

  @override
  String failedToPickBanner(String error) {
    return 'பேனரைத் தேர்ந்தெடுக்க முடியவில்லை: $error';
  }

  @override
  String gpsAcquiredHighAccuracy(int accuracy) {
    return 'நேரலை GPS பெறப்பட்டது (துல்லியம்: ±${accuracy}m)';
  }

  @override
  String get gpsWeakIndoorNotice =>
      'GPS பலவீனமாக/உள்ளரங்கில் உள்ளது. செயற்கைக்கோள் வரைபடத்தில் சரியான இடத்தைத் தேர்ந்தெடுக்க \"வரைபடத்தில் கடையை பின் செய்\" என்பதைத் தட்டவும்.';

  @override
  String failedToGetGps(String error) {
    return 'GPS இடத்தைப் பெற முடியவில்லை: $error';
  }

  @override
  String failedToUploadBanner(String error) {
    return 'பேனரைப் பதிவேற்ற முடியவில்லை: $error';
  }

  @override
  String get uploadShopBannerRequired =>
      'கடை பேனரைப் பதிவேற்றவும் (16:9 நிலப்பரப்பு)';

  @override
  String get selectLocationRequired =>
      'வரைபடத்தில் உங்கள் கடையின் இடத்தைத் தேர்ந்தெடுக்கவும் அல்லது நேரலை GPS பயன்படுத்தவும்';

  @override
  String get shopUpdateRequestSubmitted =>
      'நிர்வாக மதிப்பாய்வுக்காக கடை புதுப்பிப்பு கோரிக்கை சமர்ப்பிக்கப்பட்டது!';

  @override
  String failedToSaveShop(String error) {
    return 'கடையைச் சேமிக்க முடியவில்லை: $error';
  }

  @override
  String get locationAddressMismatch => 'இடம் & முகவரி பொருத்தமின்மை';

  @override
  String get locationMismatchDesc =>
      'நீங்கள் தட்டச்சு செய்த முகவரி நீங்கள் தேர்ந்தெடுத்த வரைபட பின்/GPS ஆயத்தொலைவுகளுடன் பொருந்தவில்லை.';

  @override
  String get editAddress => 'முகவரியைத் திருத்து';

  @override
  String get movePinToAddress => 'பின்னை முகவரிக்கு நகர்த்து';

  @override
  String get autoFillFromGps => 'GPS-லிருந்து தானாக நிரப்பு';

  @override
  String get noticeTitle => 'அறிவிப்பு';

  @override
  String get reviewBtn => 'மதிப்பாய்வு செய்';

  @override
  String get proceedBtn => 'தொடரவும்';

  @override
  String mismatchState(String expected, String entered) {
    return 'மாநில பொருத்தமின்மை: வரைபட பின் $expected-ல் உள்ளது, $entered-ல் இல்லை.';
  }

  @override
  String mismatchPincode(String expected, String entered) {
    return 'பின்கோடு பொருத்தமின்மை: பின் இடம் PIN $expected, $entered அல்ல.';
  }

  @override
  String mismatchManualPinDrift(String expected, String entered) {
    return 'பின் இடம் ($expected) நீங்கள் தட்டச்சு செய்த முகவரியுடன் ($entered) பொருந்தவில்லை. \"பின்னை முகவரிக்கு நகர்த்து\" என்பதைத் தட்டவும் அல்லது வரைபடத்தில் பின்னைச் சரிசெய்யவும்.';
  }

  @override
  String mismatchDistanceCritical(String distance) {
    return 'உங்கள் தற்போதைய GPS இடத்திலிருந்து முகவரி $distance km தொலைவில் உள்ளது.';
  }

  @override
  String mismatchDistanceMinor(String distance) {
    return 'தட்டச்சு செய்த முகவரி GPS பின்னிலிருந்து ~$distance km தொலைவில் உள்ளது. கைமுறை பின்னுடன் தொடர்கிறது.';
  }

  @override
  String mismatchDistrict(String expected, String entered) {
    return 'மாவட்ட பொருத்தமின்மை: பின் $expected மாவட்டத்தில் உள்ளது, $entered-ல் இல்லை.';
  }

  @override
  String get uploadStorefrontBanner => 'கடை பேனரைப் பதிவேற்றுக *';

  @override
  String get required16by9 => 'தேவை (16:9 நிலப்பரப்பு)';

  @override
  String get shopBanner16by9 => 'கடை பேனர் (16:9) *';

  @override
  String get shopNameMin3 =>
      'கடை பெயர் குறைந்தது 3 எழுத்துக்கள் இருக்க வேண்டும்';

  @override
  String get valid10DigitMobile => 'சரியான 10 இலக்க மொபைல் எண்ணை உள்ளிடவும்';

  @override
  String get businessTypeRequired => 'வணிக வகை *';

  @override
  String get shopLocationAndAddress => 'கடை இடம் & முகவரி';

  @override
  String get autoDetectingAddress => 'முகவரி தானாகக் கண்டறியப்படுகிறது...';

  @override
  String get pincode6DigitsRequired => '6 இலக்க பின்கோடு தேவை';

  @override
  String get hideProductsWhenClosed =>
      'மூடியிருக்கும் போது தயாரிப்புகளை மறைக்கவும்';

  @override
  String get hideProductsWhenClosedSub =>
      'கடை CLOSED ஆக இருக்கும் போது மறைக்கவும்.';

  @override
  String get exactMapPin => 'துல்லியமான வரைபட பின்';

  @override
  String get gpsReady => 'GPS தயார்';

  @override
  String get refreshLiveGps => 'நேரலை GPS புதுப்பி';

  @override
  String get indoorGpsWarning =>
      'உள்ளரங்கு GPS சிறிது நகரக்கூடும். கீழே உள்ள செயற்கைக்கோள் வரைபடத்தில் உங்கள் கடையின் சரியான குறியைச் சரிபார்க்கவும்.';

  @override
  String get pinpointShopOnMap => 'வரைபடத்தில் கடையை பின் செய் (செயற்கைக்கோள்)';

  @override
  String get adjustExactPinOnMap =>
      'வரைபடத்தில் துல்லியமான பின்னைச் சரிசெய் (செயற்கைக்கோள்)';

  @override
  String get verifyingLocation => 'இடம் சரிபார்க்கப்படுகிறது...';

  @override
  String get savingShop => 'கடை சேமிக்கப்படுகிறது...';

  @override
  String get editModeReviewNotice =>
      'விவரங்களைப் புதுப்பிப்பது நிர்வாகிக்கு மதிப்பாய்வு கோரிக்கையை அனுப்பும்.';

  @override
  String get uploadAtLeastOneProductImage =>
      'குறைந்தது ஒரு பொருள் படத்தையாவது பதிவேற்றவும்';

  @override
  String get businessIdMissingCreateFirst =>
      'வணிக ID இல்லை. முதலில் ஒரு வணிகத்தை உருவாக்கவும்.';

  @override
  String get productUpdatedSuccess =>
      'பொருள் வெற்றிகரமாகப் புதுப்பிக்கப்பட்டது';

  @override
  String get productAddedSuccess => 'பொருள் வெற்றிகரமாகச் சேர்க்கப்பட்டது';

  @override
  String get photos1To4Required => 'புகைப்படங்கள் (1–4) *';

  @override
  String get addPhoto => 'புகைப்படம் சேர்';

  @override
  String get productNameRequired => 'பொருளின் பெயர் *';

  @override
  String get productNameMin2 =>
      'பொருளின் பெயர் குறைந்தது 2 எழுத்துக்கள் இருக்க வேண்டும்';

  @override
  String get priceRupeesRequired => 'விலை (₹) *';

  @override
  String get validPriceRequired => 'சரியான விலை தேவை';

  @override
  String get validQuantityRequired => 'சரியான அளவு தேவை';

  @override
  String get categoryRequiredStar => 'வகை *';

  @override
  String get categoryRequired => 'வகை தேவை';

  @override
  String get visibilityRequired => 'தெரிவுநிலை *';

  @override
  String get qualityRequired => 'தரம் *';

  @override
  String get orderTypeRequired => 'ஆர்டர் வகை *';

  @override
  String get badgeRequired => 'பேட்ஜ் *';

  @override
  String get descriptionRequiredStar => 'விளக்கம் *';

  @override
  String get descriptionRequired => 'விளக்கம் தேவை';

  @override
  String get updateProductBtn => 'பொருளைப் புதுப்பி';

  @override
  String get uploadServiceThumbnailRequired =>
      'சேவை சிறுபடப் புகைப்படத்தைப் பதிவேற்றவும்';

  @override
  String get serviceUpdatedSuccess => 'சேவை வெற்றிகரமாகப் புதுப்பிக்கப்பட்டது';

  @override
  String get serviceAddedSuccess => 'சேவை வெற்றிகரமாகச் சேர்க்கப்பட்டது';

  @override
  String get serviceThumbnailPhotoRequired => 'சேவை சிறுபடம் (புகைப்படம்) *';

  @override
  String get uploadServicePhoto => 'சேவை புகைப்படம் பதிவேற்று';

  @override
  String get servicePromoVideoOptional =>
      'சேவை விளம்பர வீடியோ (விருப்பத்திற்குரியது)';

  @override
  String get videoUploaded => 'வீடியோ பதிவேற்றப்பட்டது';

  @override
  String get addShortVideo => 'குறு வீடியோ சேர்';

  @override
  String get serviceNameRequired => 'சேவைப் பெயர் *';

  @override
  String get serviceNameMin2 =>
      'சேவைப் பெயர் குறைந்தது 2 எழுத்துக்கள் இருக்க வேண்டும்';

  @override
  String get startingPriceRupeesRequired => 'தொடக்க விலை (₹) *';

  @override
  String get durationExampleRequired => 'கால அளவு * (எ.கா. 1 மணி நேரம்)';

  @override
  String get durationRequired => 'கால அளவு தேவை';

  @override
  String get suggestionRequired => 'பரிந்துரை *';

  @override
  String get serviceDescriptionRequired => 'சேவை விளக்கம் *';

  @override
  String get updateServiceBtn => 'சேவையைப் புதுப்பி';

  @override
  String get uploadReelVideoRequired => 'ரீலுக்கான வீடியோவைப் பதிவேற்றவும்';

  @override
  String get uploadReelCoverRequired =>
      'ரீலுக்கான அட்டைப் படத்தை (9:16) பதிவேற்றவும்';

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
  String get verifiedOnPlatform => 'Dhondoo To தளத்தில் சரிபார்க்கப்பட்டது';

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
    return 'சமர்ப்பிப்பு தோல்வி: $error';
  }

  @override
  String get selectFileAndUpload => 'கோப்பைத் தேர்ந்தெடுத்து பதிவேற்று';

  @override
  String get uploadDocumentBtn => 'ஆவணம் பதிவேற்று';

  @override
  String get reelUpdatedSuccess => 'ரீல் வெற்றிகரமாகப் புதுப்பிக்கப்பட்டது';

  @override
  String get reelPublishedSuccess => 'ரீல் வெற்றிகரமாக வெளியிடப்பட்டது';

  @override
  String failedToSaveReel(String error) {
    return 'ரீலைச் சேமிக்க முடியவில்லை: $error';
  }

  @override
  String get reelVideoRequired => 'ரீல் வீடியோ *';

  @override
  String get videoReady => 'வீடியோ தயார்';

  @override
  String get uploadVideoRequired => 'வீடியோ பதிவேற்று *';

  @override
  String get cover9by16Required => 'அட்டை (9:16) *';

  @override
  String get uploadCoverRequired => 'அட்டை பதிவேற்று *';

  @override
  String get reelTitleRequired => 'ரீல் தலைப்பு *';

  @override
  String get reelTitleMin2 =>
      'ரீல் தலைப்பு குறைந்தது 2 எழுத்துக்கள் இருக்க வேண்டும்';

  @override
  String get descriptionCaptionRequired => 'விளக்கம் / தலைப்பு உரை *';

  @override
  String get updateReelBtn => 'ரீலைப் புதுப்பி';

  @override
  String get publishReelBtn => 'ரீலை வெளியிடு';

  @override
  String get enumRefurbished => 'புதுப்பிக்கப்பட்டது';

  @override
  String get enumUsed => 'பயன்படுத்தப்பட்டது';

  @override
  String get enumEconomy => 'பொருளாதார';

  @override
  String get enumCustom => 'தனிப்பயன்';

  @override
  String get enumBulk => 'மொத்த';

  @override
  String get enumRegular => 'வழக்கமான';

  @override
  String get enumFeatured => 'சிறப்பு';

  @override
  String get enumBestseller => 'அதிக விற்பனை';

  @override
  String get enumNewArrival => 'புதிய வரவு';

  @override
  String get enumDiscount => 'தள்ளுபடி';

  @override
  String get enumBooking => 'முன்பதிவு';

  @override
  String get enumOnSite => 'நேரடி இடம்';

  @override
  String get enumRemote => 'தொலைநிலை';

  @override
  String get enumDefault => 'இயல்புநிலை';

  @override
  String get enumPopular => 'பிரபலமான';

  @override
  String get enumBestValue => 'சிறந்த மதிப்பு';

  @override
  String get enumTopRated => 'உயர் மதிப்பீடு';

  @override
  String get scanQrShort => 'QR ஸ்கேன்';

  @override
  String get yourBusiness => 'உங்கள் வணிகம்';

  @override
  String get businessAlreadyVerified =>
      'இந்த வணிகம் ஏற்கனவே சரிபார்க்கப்பட்டது!';

  @override
  String get switchBusinessAccount => 'வணிகக் கணக்கை மாற்று';

  @override
  String get addBusiness => 'வணிகம் சேர்';

  @override
  String switchedActiveBusiness(String name) {
    return 'செயலில் உள்ள வணிகம் $name-ஆக மாற்றப்பட்டது';
  }

  @override
  String errorLoadingBusinesses(String error) {
    return 'வணிகங்களை ஏற்றுவதில் பிழை: $error';
  }

  @override
  String get addAnotherBusiness => 'மற்றொரு வணிகத்தைச் சேர்';

  @override
  String get businessDocuments => 'வணிக ஆவணங்கள்';

  @override
  String get businessDocsSubtitle => 'வணிகப் பதிவு & முகவரி சான்று';

  @override
  String get manageYourAccount => 'உங்கள் கணக்கை நிர்வகிக்கவும்';

  @override
  String get updateInfo => 'தகவலைப் புதுப்பி';

  @override
  String get deleteAcc => 'கணக்கை நீக்கு';

  @override
  String get verifyYourBusinessBeta =>
      'உங்கள் வணிகத்தைச் சரிபார்க்கவும் (பீட்டா)';

  @override
  String get viewSubscriptionBeta => 'சந்தாவைப் பார் (பீட்டா)';

  @override
  String get viewYourDocument => 'உங்கள் ஆவணத்தைப் பார்';

  @override
  String get radiusLabel => 'ஆரம்:';

  @override
  String get radiusMax => '100km (அதிகபட்சம்)';

  @override
  String get previewLabel => 'முன்னோட்டம்';

  @override
  String get closeShop => 'கடையை மூடு';

  @override
  String get openShop => 'கடையைத் திற';

  @override
  String couldNotOpenLink(String error, Object url) {
    return 'இணைப்பைத் திறக்க முடியவில்லை: $error';
  }

  @override
  String connectWithName(String name) {
    return '$name உடன் இணையுங்கள்';
  }

  @override
  String get connectWithUs => 'எங்களுடன் இணையுங்கள்';

  @override
  String get officialVerifiedMerchant =>
      'அதிகாரப்பூர்வ சரிபார்க்கப்பட்ட வணிகர் ✓';

  @override
  String get unavailableLabel => 'கிடைக்கவில்லை';

  @override
  String get businessVerificationPending => 'வணிக சரிபார்ப்பு நிலுவையில்';

  @override
  String get officialPremisesVerificationVideo =>
      'அதிகாரப்பூர்வ வளாக சரிபார்ப்பு வீடியோ';

  @override
  String get failedToPlayVerificationVideo =>
      'சரிபார்ப்பு வீடியோவை இயக்க முடியவில்லை';

  @override
  String get verifiedPremisesIdentity =>
      'சரிபார்க்கப்பட்ட நேரடி வளாகம் & வணிகர் அடையாளம்';

  @override
  String get createNewReceiptOrder => 'புதிய ரசீது & ஆர்டர் உருவாக்கு';

  @override
  String itemsCount(int count) {
    return '$count பொருட்கள்';
  }

  @override
  String get deliverToCustomer => 'வாடிக்கையாளருக்கு விநியோகித்தல்:';

  @override
  String get deliveryAddressColon => 'டெலிவரி முகவரி:';

  @override
  String get mapsShort => 'வரைபடம்';

  @override
  String get acceptOrderAction => 'ஆர்டரை ஏற்றுக்கொள் 🟢';

  @override
  String get rejectOrderAction => 'ஆர்டரை நிராகரி 🔴';

  @override
  String get confirmPaymentAction => 'கட்டணத்தை உறுதிப்படுத்து 🟢';

  @override
  String get cancelOrderAction => 'ஆர்டரை ரத்து செய் 🔴';

  @override
  String get markReadyAction => 'தயார் எனக் குறி 🟢';

  @override
  String get handedOverAction => 'ஒப்படைக்கப்பட்டது 🟢';

  @override
  String get dispatchCourierAction => 'கூரியர் / அனுப்பு 🟢';

  @override
  String get trackOrderAction => 'ஆர்டரைக் கண்காணி 🛵';

  @override
  String get cancelCourierAction => 'கூரியரை ரத்து செய் 🔴';

  @override
  String get bookingCourierProgress =>
      'கூரியர் முன்பதிவு / நிலை புதுப்பிக்கப்படுகிறது... ⏳';

  @override
  String get bookingCourierLabel => 'கூரியர் முன்பதிவு செய்யப்படுகிறது... ⏳';

  @override
  String get markDeliveredAction => 'டெலிவரி ஆனதாகக் குறி 🟢';

  @override
  String get createEditReceiptAction => 'ரசீது உருவாக்கு / திருத்து 📄';

  @override
  String get payShopViaUpiAction =>
      'UPI (GPay/PhonePe/Paytm) மூலம் கடைக்குச் செலுத்து ⚡';

  @override
  String get viewDownloadReceiptAction => 'ரசீது பார் / பதிவிறக்கு 📄';

  @override
  String get liveTrackDeliveryAction => 'டெலிவரியை நேரலையில் கண்காணி 🛵';

  @override
  String get confirmParcelReceivedAction =>
      'பார்சல் கிடைத்ததை உறுதிசெய் / டெலிவரி ஆனதாகக் குறி ✅';

  @override
  String get cancelCourierTitle => 'கூரியரை ரத்து செய்யவா?';

  @override
  String get cancelCourierConfirmBody =>
      'இந்த கூரியர் முன்பதிவை ரத்து செய்ய விரும்புகிறீர்களா? இது வாடிக்கையாளருக்குத் தெரிவிக்கும் மற்றும் ஆர்டரை மீண்டும் தயார் நிலைக்கு மாற்றும்.';

  @override
  String get noKeepBooking => 'இல்லை, முன்பதிவை வைத்திரு';

  @override
  String get courierBookingCancelled =>
      'கூரியர் முன்பதிவு ரத்து செய்யப்பட்டது ❌';

  @override
  String failedToCancelCourier(String error) {
    return 'கூரியரை ரத்து செய்ய முடியவில்லை: $error';
  }

  @override
  String get yesCancelCourier => 'ஆம், கூரியரை ரத்து செய்';

  @override
  String couldNotOpenTrackingUrl(String url) {
    return 'கண்காணிப்பு URL-ஐத் திறக்க முடியவில்லை: $url';
  }

  @override
  String get liveTrackingUnavailable =>
      'நேரலை கண்காணிப்பு இணைப்பு இன்னும் கிடைக்கவில்லை. விற்பனையாளரைத் தொடர்பு கொள்ளவும் அல்லது கூரியர் பிக்அப் வரை காத்திருக்கவும்.';

  @override
  String get statusPaymentConfirmed => 'கட்டணம் உறுதிசெய்யப்பட்டது';

  @override
  String get statusDispatched => 'அனுப்பப்பட்டது';

  @override
  String get statusOutForDelivery => 'டெலிவரிக்குப் புறப்பட்டது';

  @override
  String get statusOrderCancelled => 'ஆர்டர் ரத்து செய்யப்பட்டது';

  @override
  String get statusOrderRejectedByShop => 'கடையால் ஆர்டர் நிராகரிக்கப்பட்டது';

  @override
  String get stepPlaced => 'வைக்கப்பட்டது';

  @override
  String get stepAccepted => 'ஏற்கப்பட்டது';

  @override
  String get stepPreparing => 'தயாராகிறது';

  @override
  String get stepOnWay => 'வழியில்';

  @override
  String get stepDelivered => 'டெலிவரி';

  @override
  String get catalogEmptyNotice =>
      'உங்கள் கடை பட்டியலில் இன்னும் பொருட்கள் இல்லை.';

  @override
  String get pickProductFromShop =>
      'உங்கள் கடையிலிருந்து பொருளைத் தேர்ந்தெடுக்கவும்';

  @override
  String couldNotLoadShopProducts(String error) {
    return 'கடை பொருட்களை ஏற்ற முடியவில்லை: $error';
  }

  @override
  String enterItemNameIndex(int index) {
    return 'பொருள் #$index பெயரை உள்ளிடவும்';
  }

  @override
  String enterItemPricePositive(String name) {
    return '\"$name\" என்பதற்கான விலையை (> 0) உள்ளிடவும்';
  }

  @override
  String failedToCreateReceiptOrder(String error) {
    return 'ரசீது & ஆர்டரை உருவாக்க முடியவில்லை: $error';
  }

  @override
  String get noShopToCreateReceipt =>
      'ரசீது உருவாக்க முதலில் ஒரு கடையை உருவாக்க வேண்டும்.';

  @override
  String get createReceiptAndOrder => 'ரசீது & ஆர்டர் உருவாக்கு';

  @override
  String get customerDetails => 'வாடிக்கையாளர் விவரங்கள்';

  @override
  String get customerNameRequired => 'வாடிக்கையாளர் பெயர் *';

  @override
  String get enterCustomerName => 'வாடிக்கையாளர் பெயரை உள்ளிடவும்';

  @override
  String get customerPhoneRequired => 'வாடிக்கையாளர் தொலைபேசி எண் *';

  @override
  String get enterValidPhone => 'சரியான தொலைபேசி எண்ணை உள்ளிடவும்';

  @override
  String get counterPickup => 'கவுண்டர் / பிக்அப்';

  @override
  String get homeDelivery => 'வீட்டு விநியோகம் 🚗💨';

  @override
  String get deliveryAddressRequired => 'டெலிவரி முகவரி *';

  @override
  String get deliveryChargeOptional =>
      'டெலிவரி கட்டணம் (₹) (விருப்பத்திற்குரியது)';

  @override
  String get orderPaymentStatus => 'ஆர்டர் / கட்டண நிலை';

  @override
  String get deliveredPaid => 'டெலிவரி / பணம் செலுத்தப்பட்டது';

  @override
  String get acceptedPending => 'ஏற்கப்பட்டது / நிலுவை';

  @override
  String get noteOptional => 'குறிப்பு (விருப்பத்திற்குரியது)';

  @override
  String get itemsParticulars => 'பொருட்கள் / விவரங்கள்';

  @override
  String get catalogBtn => 'பட்டியல்';

  @override
  String itemIndexNameRequired(int index) {
    return 'பொருள் #$index பெயர் *';
  }

  @override
  String get unitPriceRequired => 'ஒற்றை விலை (₹) *';

  @override
  String subtotalItemsCount(int count) {
    return 'துணைத்தொகை ($count பொருட்கள்)';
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
  String get grandTotal => 'மொத்தத் தொகை';

  @override
  String get creatingOrderAndReceipt => 'ஆர்டர் & ரசீது உருவாக்கப்படுகிறது...';

  @override
  String get createOrderAndGenerateReceipt => 'ஆர்டர் உருவாக்கி ரசீது பெறுக';

  @override
  String get orderReceiptUpdated =>
      'ஆர்டர் & ரசீது வெற்றிகரமாகப் புதுப்பிக்கப்பட்டது!';

  @override
  String failedToUpdateReceipt(String error) {
    return 'ரசீதைப் புதுப்பிக்க முடியவில்லை: $error';
  }

  @override
  String shareOrderReceiptFromShop(String id, String shop) {
    return '$shop கடையிலிருந்து ஆர்டர் ரசீது #$id';
  }

  @override
  String shareOrderReceiptId(String id) {
    return 'ஆர்டர் ரசீது #$id';
  }

  @override
  String couldNotShareReceipt(String error) {
    return 'ரசீதைப் பகிர முடியவில்லை: $error';
  }

  @override
  String get editOrderAndReceipt => 'ஆர்டர் & ரசீதைத் திருத்து';

  @override
  String get orderReceiptPreview => 'ஆர்டர் ரசீது முன்னோட்டம்';

  @override
  String get orderReceipt => 'ஆர்டர் ரசீது';

  @override
  String get editItemsDetailsTooltip => 'பொருட்கள் / விவரங்களைத் திருத்து';

  @override
  String get shareDownloadReceiptTooltip => 'ரசீதைப் பகிர் / பதிவிறக்கு';

  @override
  String get shareDownloadReceiptBtn => 'ரசீதைப் பகிர் / பதிவிறக்கு';

  @override
  String get editOrderReceiptDetails => 'ஆர்டர் & ரசீது விவரங்களைத் திருத்து';

  @override
  String get deliveryAddressOptional => 'டெலிவரி முகவரி (விருப்பத்திற்குரியது)';

  @override
  String get saveAndUpdateReceipt => 'சேமித்து ரசீதைப் புதுப்பி';

  @override
  String get officialOrderReceipt => 'அதிகாரப்பூர்வ ஆர்டர் ரசீது';

  @override
  String get phonePrefix => 'தொலைபேசி: ';

  @override
  String get shopQr => 'கடை QR';

  @override
  String get orderIdPrefix => 'ஆர்டர் ID: ';

  @override
  String get counterPickupUpper => 'கவுண்டர் / பிக்அப்';

  @override
  String get homeDeliveryUpper => 'வீட்டு டெலிவரி';

  @override
  String get customerNameUpper => 'வாடிக்கையாளர் பெயர்';

  @override
  String get customerPhoneUpper => 'வாடிக்கையாளர் எண்';

  @override
  String get addressUpper => 'முகவரி';

  @override
  String get particularsUpper => 'விவரங்கள்';

  @override
  String get qtyUpper => 'அளவு';

  @override
  String get rateUpper => 'வீதம்';

  @override
  String get amountUpper => 'தொகை';

  @override
  String get totalUpper => 'மொத்தம்';

  @override
  String get rupeesInWordsPrefix => 'ரூபாய் எழுத்தில்: ';

  @override
  String get notePrefix => 'குறிப்பு: ';

  @override
  String forShopUpper(String shop) {
    return '$shop சார்பில்';
  }

  @override
  String get authorizedSignature => 'அங்கீகரிக்கப்பட்ட கையொப்பம்';

  @override
  String get orderPaymentTitle => 'ஆர்டர் கட்டணம்';

  @override
  String orderShopSubtitle(String id, String shop) {
    return 'ஆர்டர் #$id • $shop';
  }

  @override
  String get shareQr => 'QR பகிர்';

  @override
  String get downloadQr => 'QR பதிவிறக்கு';

  @override
  String get totalPayableUpper => 'செலுத்த வேண்டிய மொத்தம்';

  @override
  String get noQrUploadedNotice =>
      'இந்த கடைக்காரரால் இன்னும் QR குறியீடு பதிவேற்றப்படவில்லை.\nகீழே உள்ள அவர்களின் UPI ID மூலம் பணம் செலுத்தலாம்.';

  @override
  String get scanAndPayAnyUpi =>
      'எந்த UPI செயலியிலும் (GPay, PhonePe, Paytm, BHIM) ஸ்கேன் செய்து செலுத்தவும்';

  @override
  String get payViaUpiAppTitle =>
      'UPI செயலி (GPay / PhonePe / Paytm) மூலம் செலுத்தவும்';

  @override
  String payViaSecondaryUpiWithId(String upi) {
    return 'இரண்டாம் UPI ($upi) மூலம் செலுத்தவும்';
  }

  @override
  String get payViaSecondaryUpi => 'இரண்டாம் UPI மூலம் செலுத்தவும்';

  @override
  String get primaryUpiId => 'முதன்மை UPI ID';

  @override
  String get secondaryUpiId => 'இரண்டாம் UPI ID';

  @override
  String get shopPaymentNote => 'கடை கட்டண குறிப்பு';

  @override
  String get copied => 'நகலெடுக்கப்பட்டது';

  @override
  String copiedPasteUpi(String label) {
    return '$label நகலெடுக்கப்பட்டது! உங்கள் UPI செயலியில் ஒட்டலாம்.';
  }

  @override
  String get couldNotOpenPaymentApp =>
      'கட்டண செயலியைத் தானாகத் திறக்க முடியவில்லை. QR குறியீட்டைப் பயன்படுத்தவும் அல்லது UPI ID-ஐ நகலெடுக்கவும்.';

  @override
  String get mainScannerQr => 'முதன்மை ஸ்கேனர் QR';

  @override
  String get scannerQr1TapFlip => 'ஸ்கேனர் QR 1 (திருப்ப தட்டவும் 🔄)';

  @override
  String get scannerQr2TapFlip => 'ஸ்கேனர் QR 2 (திருப்ப தட்டவும் 🔄)';

  @override
  String get noAddressStringProvided => 'முகவரி எதுவும் வழங்கப்படவில்லை';

  @override
  String gpsCoordinatesValue(String coords) {
    return 'GPS ஆயத்தொலைவுகள்: $coords';
  }

  @override
  String get customTrackingLinkOptional =>
      'தனிப்பயன் கண்காணிப்பு இணைப்பு / URL (விருப்பத்திற்குரியது)';

  @override
  String get customTrackingHint =>
      'எ.கா. Uber/Porter/Dunzo கண்காணிப்பு இணைப்பு...';

  @override
  String get driverPartnerName => 'ஓட்டுநர் / கூட்டாளர் பெயர்';

  @override
  String get driverNameExample => 'எ.கா. ரமேஷ்';

  @override
  String get driverPhoneNumber => 'ஓட்டுனரின் தொலைபேசி எண்';

  @override
  String get statusMessageDeliveryNote => 'நிலை செய்தி / டெலிவரி குறிப்பு';

  @override
  String get statusMessageExample =>
      'எ.கா. வழியில் உள்ளது! மதிப்பிடப்பட்ட டெலிவரி 20 நிமிடங்கள்.';

  @override
  String get updatingStatusDots => 'நிலை புதுப்பிக்கப்படுகிறது...';

  @override
  String get liveDeliveryTrackingTitle => 'நேரலை டெலிவரி கண்காணிப்பு 🛵';

  @override
  String orderPartnerSubtitle(String id, String partner) {
    return 'ஆர்டர்: #$id • கூட்டாளர்: $partner';
  }

  @override
  String statusWithColon(String status) {
    return 'நிலை: $status';
  }

  @override
  String trackingIdEtaSubtitle(String id, String eta) {
    return 'கண்காணிப்பு ID: $id • மதிப்பிடப்பட்ட நேரம்: $eta';
  }

  @override
  String get storePickupLocation => 'ஸ்டோர் பிக்கப் இடம்';

  @override
  String get customerDropoffDestination => 'வாடிக்கையாளர் டிராப்-ஆஃப் இடம்';

  @override
  String get callAgent => 'முகவரை அழைக்கவும்';

  @override
  String get liveGpsMapSimulationActive =>
      'நேரலை GPS வரைபட உருவகப்படுத்துதல் செயலில் 📍';

  @override
  String get riderPositionBroadcast =>
      'ஓட்டுநர் நிலை: நேரலை GPS ஒளிபரப்பு செயலில்';

  @override
  String get openExternalTrackingWebsite =>
      'வெளிப்புற டெலிவரி கூட்டாளர் கண்காணிப்பு இணையதளத்தைத் திற 🌐';

  @override
  String get defaultPartnerSelf => 'கடை / சுய-டெலிவரி';

  @override
  String get defaultRiderAgent => 'டெலிவரி முகவர்';

  @override
  String get defaultDeliveryNote =>
      'ஆர்டர் அனுப்பப்பட்டு டெலிவரிக்குப் புறப்பட்டுவிட்டது! 🛵';

  @override
  String get guidelinesRequiredError =>
      'தொடர்வதற்கு முன் சரிபார்ப்பு வழிகாட்டுதல்களை ஏற்கவும்';

  @override
  String get paymentFailedCancelledError =>
      'கட்டணம் தோல்வியடைந்தது அல்லது ரத்து செய்யப்பட்டது';

  @override
  String get paymentInitFailedError => 'கட்டணத்தைத் தொடங்க முடியவில்லை';

  @override
  String get documentUploadFailedError => 'ஆவணம் பதிவேற்றம் தோல்வியடைந்தது';

  @override
  String get videoSubmissionFailedError => 'வீடியோ சமர்ப்பிப்பு தோல்வியடைந்தது';

  @override
  String get tomorrowAt2Pm => 'நாளை மதியம் 2:00 மணிக்கு';

  @override
  String get requestEnterpriseAppointment => 'என்டர்பிரைஸ் சந்திப்பைக் கோரவும்';

  @override
  String get contactPersonNameRequired => 'தொடர்பு நபர் பெயர் *';

  @override
  String get mobilePhoneRequired => 'மொபைல் / தொலைபேசி எண் *';

  @override
  String get preferredMeetingDateTime => 'விருப்பமான சந்திப்பு தேதி & நேரம்';

  @override
  String get businessSizeSpecialReq => 'வணிக அளவு & சிறப்புத் தேவைகள்';

  @override
  String get enterpriseRequirementsHint =>
      'எ.கா. 5 கடை சங்கிலி ஒருங்கிணைப்பு, ERP அமைப்பு';

  @override
  String get fillNameAndPhoneError =>
      'உங்கள் பெயர் மற்றும் தொலைபேசி எண்ணை உள்ளிடவும்.';

  @override
  String get appointmentRequestedTitle => 'சந்திப்பு கோரப்பட்டது!';

  @override
  String get appointmentRequestedBody =>
      'உங்கள் என்டர்பிரைஸ் சந்திப்பு கோரிக்கை வெற்றிகரமாகச் சமர்ப்பிக்கப்பட்டது. எங்கள் என்டர்பிரைஸ் குழு விரைவில் உங்களைத் தொடர்பு கொள்ளும்.';

  @override
  String get submittingRequest => 'கோரிக்கை சமர்ப்பிக்கப்படுகிறது...';

  @override
  String get submitAppointmentRequest => 'சந்திப்பு கோரிக்கையைச் சமர்ப்பி';

  @override
  String get subscriptionPlans => 'சந்தா திட்டங்கள்';

  @override
  String get businessVerificationRequired => 'வணிக சரிபார்ப்பு தேவை 🛡️';

  @override
  String get verificationRequiredForSubDesc =>
      'சந்தா திட்டத்தை வாங்குவதற்கு அல்லது செயல்படுத்துவதற்கு முன் உங்கள் வணிக அடையாளம் அதிகாரப்பூர்வமாக சரிபார்க்கப்பட வேண்டும்.';

  @override
  String get goToBusinessVerification => 'வணிக சரிபார்ப்பிற்குச் செல்';

  @override
  String get mostPopular => 'மிகவும் பிரபலமானது';

  @override
  String get premiumPlan => 'பிரீமியம் திட்டம்';

  @override
  String get perMonthSuffix => '/ மாதம்';

  @override
  String get planFeatureUnlimitedListings =>
      'வரம்பற்ற பொருள், சேவை & ரீல் பட்டியல்கள்';

  @override
  String get planFeaturePriorityGps =>
      'முன்னுரிமை GPS தேடல் & சரிபார்க்கப்பட்ட வணிகர் பேட்ஜ்';

  @override
  String get planFeatureAnalyticsOrders =>
      'மேம்பட்ட பகுப்பாய்வு & நேரடி வாடிக்கையாளர் ஆர்டர்கள்';

  @override
  String get planFeaturePrioritySupport => '24/7 முன்னுரிமை ஆதரவு';

  @override
  String get subscribePremiumBtn => '₹299.00 / மாதத்திற்கு சந்தா செலுத்தவும்';

  @override
  String get enterpriseUpper => 'என்டர்பிரைஸ்';

  @override
  String get enterprisePlan => 'என்டர்பிரைஸ் திட்டம்';

  @override
  String get customMultiStorePricing => 'தனிப்பயன் பல-கடை விலை';

  @override
  String get enterpriseFeatureMultiStore => 'பல-கடை & சங்கிலி வணிக மேலாண்மை';

  @override
  String get enterpriseFeatureAccountManager =>
      'பிரத்யேக கணக்கு மேலாளர் & தனிப்பயன் ஆன்போர்டிங்';

  @override
  String get enterpriseFeatureApiErp =>
      'தனிப்பயன் API, ERP & பில்லிங் சிஸ்டம் ஒருங்கிணைப்புகள்';

  @override
  String get enterpriseFeatureMarketing =>
      'தனிப்பயனாக்கப்பட்ட சந்தைப்படுத்தல் & உள்ளூர் பிரச்சாரங்கள்';

  @override
  String get businessVerificationTitle => 'வணிக சரிபார்ப்பு';

  @override
  String businessIdPrefix(String id) {
    return 'வணிக ID: $id';
  }

  @override
  String get unverifiedLabel => 'சரிபார்க்கப்படாதது';

  @override
  String get selectVerificationPlan =>
      'சரிபார்ப்பு திட்டத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String get recommendedSave49 => 'பரிந்துரைக்கப்பட்டது • ₹49 சேமிக்கவும்';

  @override
  String get verificationComboTitle => 'சரிபார்ப்பு + 1-மாத சந்தா காம்போ';

  @override
  String get verificationComboBullets =>
      '• அதிகாரப்பூர்வ சரிபார்ப்பு பேட்ஜ் மதிப்பாய்வு\n• 1 மாதம் முழு அணுகல்: வரம்பற்ற பொருட்கள், ரீல்கள் & டெலிவரி\n• பணம் திரும்பப் பெறும் கொள்கை: ரத்து செய்தால் ₹250.00 திரும்பப் பெறப்படும் (₹149 சரிபார்ப்பு கட்டணம் பிடித்தம்)';

  @override
  String get verificationOnly => 'சரிபார்ப்பு மட்டும்';

  @override
  String get verificationOnlyBullets =>
      '• ஒருமுறை சரிபார்ப்பு செயலாக்கக் கட்டணம்\n• சரிபார்க்கப்பட்ட பேட்ஜுக்கான நிர்வாக மதிப்பாய்வு\n• முற்றிலும் திரும்பப் பெற முடியாதது';

  @override
  String get benefitsOfVerification => 'சரிபார்ப்பின் நன்மைகள்';

  @override
  String get benefitVerifiedStatusDesc =>
      'வெற்றிகரமான நிர்வாக ஒப்புதலுக்குப் பிறகு அதிகாரப்பூர்வ சரிபார்க்கப்பட்ட வணிகர் அந்தஸ்தைப் பெறுங்கள்.';

  @override
  String get benefitIdentityValidationTitle => 'அடையாள & சான்று சரிபார்ப்பு';

  @override
  String get benefitIdentityValidationDesc =>
      'உங்கள் வணிகப் பதிவு, முகவரி சான்று மற்றும் கடை வளாக வீடியோவைச் சரிபார்க்கிறது.';

  @override
  String get benefitSubscriptionGrowthTitle => 'சந்தா & வளர்ச்சி';

  @override
  String get benefitSubscriptionGrowthDesc =>
      'வரம்பற்ற பொருட்கள், ரீல்கள் மற்றும் டெலிவரி அம்சங்களைத் திறக்கவும்.';

  @override
  String get comboRefundPolicyTitle =>
      'காம்போ சலுகை பணம் திரும்பப் பெறும் கொள்கை';

  @override
  String get nonRefundablePolicyTitle => 'திரும்பப் பெற முடியாத கொள்கை';

  @override
  String get comboRefundPolicyDesc =>
      'நீங்கள் சந்தா திட்டத்தை ரத்து செய்தால், ₹250.00 உங்கள் கட்டண முறைக்குத் திரும்ப வழங்கப்படும். ₹149 சரிபார்ப்பு செயலாக்கக் கட்டணம் திரும்பப் பெற முடியாதது மற்றும் பிடித்தம் செய்யப்படும்.';

  @override
  String get nonRefundablePolicyDesc =>
      'உங்கள் சரிபார்ப்பு விண்ணப்பம் நிராகரிக்கப்பட்டாலும் ₹149 சரிபார்ப்பு கட்டணம் திரும்பப் பெற முடியாதது. நிர்வாகி திருத்தப்பட்ட சான்று கோரினால், மீண்டும் பணம் செலுத்தாமல் சமர்ப்பிக்கலாம்.';

  @override
  String get verificationProcess => 'சரிபார்ப்பு செயல்முறை';

  @override
  String get verifStep1 =>
      'வழிகாட்டுதல்களைப் படித்து உங்கள் திட்டத்தைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get verifStep2Combo =>
      'Razorpay மூலம் ₹399.00 (சரிபார்ப்பு + 1 மாத சந்தா) செலுத்தவும்.';

  @override
  String get verifStep2Standard =>
      'Razorpay மூலம் ₹149.00 சரிபார்ப்பு கட்டணம் செலுத்தவும்.';

  @override
  String get verifStep3 =>
      'வணிக ஆவணங்களை (GST/பதிவு/அடையாளச் சான்று) சமர்ப்பிக்கவும்.';

  @override
  String get verifStep4 =>
      'ஆவணங்கள் அங்கீகரிக்கப்பட்டதும், 15-30 வினாடி கடை வளாக வீடியோவைப் பதிவேற்றவும்.';

  @override
  String get verifStep5 =>
      'நிர்வாக மதிப்பாய்வு & அதிகாரப்பூர்வ வணிக சரிபார்ப்பு பேட்ஜ்!';

  @override
  String get guidelinesCheckboxCombo =>
      'நான் வழிகாட்டுதல்களைப் படித்து ஏற்றுக்கொள்கிறேன். சந்தா ரத்து செய்யப்பட்டால் ₹399-இல் ₹250 திரும்பப் பெறப்படும் என்றும், ₹149 சரிபார்ப்பு கட்டணம் திரும்பப் பெற முடியாதது என்றும் புரிந்துகொள்கிறேன்.';

  @override
  String get guidelinesCheckboxStandard =>
      'சரிபார்ப்பு வழிகாட்டுதல்களைப் படித்துப் புரிந்துகொண்டேன். எனது விண்ணப்பம் அங்கீகரிக்கப்படாவிட்டாலும் ₹149 சரிபார்ப்பு கட்டணம் திரும்பப் பெற முடியாதது என்பதைப் புரிந்துகொள்கிறேன்.';

  @override
  String get processingBillingTransaction =>
      'பரிவர்த்தனை செயலாக்கப்படுகிறது...';

  @override
  String get pay399Continue => '₹399.00 செலுத்தி தொடரவும்';

  @override
  String get pay149Continue => '₹149.00 செலுத்தி தொடரவும்';

  @override
  String get paymentInitiationVerified => 'கட்டணத் தொடக்கம் சரிபார்க்கப்பட்டது';

  @override
  String transactionIdLabel(String id) {
    return 'பரிவர்த்தனை ID: $id';
  }

  @override
  String get createdStatus => 'உருவாக்கப்பட்டது';

  @override
  String gatewayOrderIdLabel(String id) {
    return 'கேட்வே ஆர்டர் ID: $id';
  }

  @override
  String paymentInitiatedNextPhaseDesc(String amount) {
    return '₹$amount கட்டணம் தொடங்கப்பட்டது. அடுத்த சரிபார்ப்பு கட்டத்தில், நிர்வாக மதிப்பாய்வுக்காக உங்கள் வணிக ஆவணங்கள் மற்றும் வளாக வீடியோ சான்றைச் சமர்ப்பிப்பீர்கள்.';
  }

  @override
  String get continueToVerificationDashboard =>
      'சரிபார்ப்பு கட்டுப்பாட்டுப் பலகத்திற்குச் செல்';

  @override
  String get backToBusinessManagement => 'வணிக நிர்வாகத்திற்குத் திரும்பு';

  @override
  String get docTypeBusinessReg => 'வணிகப் பதிவு / உரிமம்';

  @override
  String get docTypeTaxCert => 'வரி / GST சான்றிதழ்';

  @override
  String get docTypeIdentityProof => 'அரசு அடையாளச் சான்று';

  @override
  String get docTypeAddressProof => 'வணிக முகவரிச் சான்று';

  @override
  String get docTypeTradeLicense => 'வர்த்தக / FSSAI உரிமம்';

  @override
  String get docTypeOther => 'மற்ற துணை ஆவணம்';

  @override
  String get addBusinessDocument => 'வணிக ஆவணத்தைச் சேர்';

  @override
  String get selectDocumentType => 'ஆவண வகையைத் தேர்ந்தெடுக்கவும்:';

  @override
  String get documentNameOptional => 'ஆவணத்தின் பெயர் (விருப்பத்திற்குரியது)';

  @override
  String get documentNumberOptional => 'ஆவண எண் / ID (விருப்பத்திற்குரியது)';

  @override
  String get verificationDashboard => 'சரிபார்ப்பு டாஷ்போர்டு';

  @override
  String get refreshStatusTooltip => 'நிலையைப் புதுப்பி';

  @override
  String appIdPrefix(String id) {
    return 'விண்ணப்ப ID: $id';
  }

  @override
  String get step1VerificationFee => 'படி 1: சரிபார்ப்பு கட்டணம்';

  @override
  String get oneTimeFee149 => '₹149.00 ஒருமுறை கட்டணம்';

  @override
  String get pay149UnlockDesc =>
      'வணிக ஆவணப் பதிவேற்றம் மற்றும் வளாக வீடியோ சரிபார்ப்பைத் திறக்க ₹149 செயலாக்கக் கட்டணத்தைச் செலுத்தவும்.';

  @override
  String get pay149ViaRazorpay => 'Razorpay மூலம் ₹149.00 செலுத்தவும்';

  @override
  String get reviewerFeedback => 'மதிப்பாய்வாளர் கருத்து';

  @override
  String get uploadingVerificationVideo =>
      'சரிபார்ப்பு வீடியோ பதிவேற்றப்படுகிறது...';

  @override
  String get uploadingDocumentFile => 'ஆவணக் கோப்பு பதிவேற்றப்படுகிறது...';

  @override
  String get step2BusinessDocuments => 'படி 2: வணிக ஆவணங்கள்';

  @override
  String get addDocumentTooltip => 'ஆவணம் சேர்';

  @override
  String get step2LockedDesc =>
      'படி 2 பூட்டப்பட்டுள்ளது: ஆவணப் பதிவேற்றத்தைத் திறக்க படி 1-இல் ₹149 சரிபார்ப்பு கட்டணத்தைச் செலுத்தவும்.';

  @override
  String get noDocumentsUploadedYet =>
      'இதுவரை ஆவணங்கள் எதுவும் பதிவேற்றப்படவில்லை.';

  @override
  String get step3VerificationVideo => 'படி 3: வளாக வீடியோ';

  @override
  String get verificationVideoUploaded => 'வளாக வீடியோ பதிவேற்றப்பட்டது';

  @override
  String get recordSelectShopVideo =>
      '15-30 வினாடி கடை வீடியோவைப் பதிவு/தேர்வு செய்';

  @override
  String get shopVideoInstructions =>
      'வீடியோவில் உங்கள் நேரடி கடையின் முன்புறம், கடை பெயர் பலகை மற்றும் உரிமையாளர்/வளாகத்தைத் தெளிவாகக் காட்டவும்.';

  @override
  String get step3LockedFeeDesc =>
      'படி 3 பூட்டப்பட்டுள்ளது: முதலில் படி 1-இல் ₹149 சரிபார்ப்பு கட்டணத்தைச் செலுத்தவும்.';

  @override
  String get step3LockedDocsDesc =>
      'படி 3 பூட்டப்பட்டுள்ளது: மேலே உள்ள படி 2-இல் தேவையான வணிக ஆவணங்களைப் பதிவேற்றி, வீடியோ சரிபார்ப்பைத் திறக்க நிர்வாக ஒப்புதலுக்காகக் காத்திருக்கவும்.';

  @override
  String get verificationCompleteApprovedDesc =>
      'சரிபார்ப்பு முடிந்தது & அங்கீகரிக்கப்பட்டது 🛡️ இனி கூடுதல் வீடியோ அல்லது ஆவணப் பதிவேற்றங்கள் தேவையில்லை.';

  @override
  String get videoSubmittedUnderReviewDesc =>
      'வீடியோ சமர்ப்பிக்கப்பட்டு நிர்வாக மதிப்பாய்வில் உள்ளது. சரிபார்க்கப்பட்டதும் உங்களுக்குத் தெரிவிக்கப்படும்.';

  @override
  String get rerecordLiveShopVideo =>
      'நேரலை கடை வீடியோவை மீண்டும் பதிவுசெய்து சமர்ப்பி';

  @override
  String get record15to30sShopVideo =>
      '🎥 15-30 வினாடி நேரலை கடை வீடியோவைப் பதிவு செய்';

  @override
  String get verifStatusApprovedDesc =>
      'வாழ்த்துக்கள்! உங்கள் வணிக அடையாளம் அதிகாரப்பூர்வமாக சரிபார்க்கப்பட்டது.';

  @override
  String get verifStatusRejectedDesc =>
      'உங்கள் சரிபார்ப்பு கோரிக்கை நிராகரிக்கப்பட்டது. கீழே உள்ள கருத்தைப் பார்க்கவும்.';

  @override
  String get videoReuploadRequired => 'வீடியோ மறு பதிவேற்றம் தேவை';

  @override
  String get videoReuploadRequiredDesc =>
      'மதிப்பாய்வாளர் புதிய வளாக சரிபார்ப்பு வீடியோவைக் கோரியுள்ளார்.';

  @override
  String get videoUnderAdminReview => 'வீடியோ நிர்வாக மதிப்பாய்வில் உள்ளது';

  @override
  String get videoUnderAdminReviewDesc =>
      'நீங்கள் சமர்ப்பித்த வீடியோ தற்போது நிர்வாகியால் சரிபார்க்கப்படுகிறது.';

  @override
  String get videoSubmitted => 'வீடியோ சமர்ப்பிக்கப்பட்டது';

  @override
  String get videoSubmittedDesc =>
      'வளாக வீடியோ வெற்றிகரமாகச் சமர்ப்பிக்கப்பட்டது. நிர்வாக மதிப்பாய்வுக்காகக் காத்திருக்கிறது.';

  @override
  String get uploadVerificationVideoTitle => 'சரிபார்ப்பு வீடியோவைப் பதிவேற்று';

  @override
  String get uploadVerificationVideoDesc =>
      'கீழே 15-30 வினாடி கடை வளாக வீடியோவைப் பதிவுசெய்து சமர்ப்பிக்கவும்.';

  @override
  String get verificationExpiredTitle => 'சரிபார்ப்பு காலாவதியானது';

  @override
  String get verificationExpiredDesc =>
      'உங்கள் சரிபார்ப்பு அமர்வு காலாவதியானது. மீண்டும் தொடங்க புதுப்பிக்கவும்.';

  @override
  String get verificationStarted => 'சரிபார்ப்பு தொடங்கியது';

  @override
  String get verificationStartedDesc =>
      'சரிபார்ப்பு தொடங்கியது. கீழே உங்கள் கடை வீடியோவைப் பதிவுசெய்து சமர்ப்பிக்கவும்.';

  @override
  String typePrefix(String type) {
    return 'வகை: $type';
  }

  @override
  String rejectionReasonPrefix(String reason) {
    return 'நிராகரிப்பு காரணம்: $reason';
  }

  @override
  String get paymentInitiated => 'கட்டணம் தொடங்கப்பட்டது';

  @override
  String get paymentCompleted => 'கட்டணம் முடிந்தது';

  @override
  String get documentUploadRequired => 'ஆவணம் பதிவேற்றம் தேவை';

  @override
  String get documentUploaded => 'ஆவணம் பதிவேற்றப்பட்டது';

  @override
  String get adminUnderReview => 'நிர்வாக மதிப்பாய்வில்';

  @override
  String get documentApproved => 'ஆவணம் அங்கீகரிக்கப்பட்டது';

  @override
  String get trackerStep1Title => '1. சரிபார்ப்பு தொடங்கியது';

  @override
  String get trackerStep1Sub => 'வணிக அடையாள செயல்முறை தொடங்கப்பட்டது.';

  @override
  String get trackerStep2Title =>
      '2. கட்டணம் செலுத்தப்பட்டது - ஆவணங்களைப் பதிவேற்று';

  @override
  String get trackerStep2Sub =>
      '₹149.00 கட்டணம் முடிந்தது. படி 2 (ஆவணங்கள்) திறக்கப்பட்டது.';

  @override
  String get trackerStep3Title => '3. ஆவணங்கள் சமர்ப்பிக்கப்பட்டன';

  @override
  String get trackerStep3Sub =>
      'ஆவணங்கள் பதிவேற்றப்பட்டன, நிர்வாக மதிப்பாய்வு மற்றும் ஒப்புதலுக்காகக் காத்திருக்கிறது.';

  @override
  String get trackerStep4Title => '4. ஆவணங்கள் அங்கீகரிக்கப்பட்டன';

  @override
  String get trackerStep4Sub =>
      'ஆவணங்கள் அங்கீகரிக்கப்பட்டன! படி 3 (வீடியோ) திறக்கப்பட்டது.';

  @override
  String get trackerStep5Title => '5. வீடியோ சமர்ப்பிக்கப்பட்டது';

  @override
  String get trackerStep5Sub =>
      'கடை வளாக வீடியோ சமர்ப்பிக்கப்பட்டது, இறுதி நிர்வாக மதிப்பாய்வில் உள்ளது.';

  @override
  String get trackerStep6Title => '6. வணிகம் சரிபார்க்கப்பட்டது';

  @override
  String get trackerStep6Sub =>
      'அதிகாரப்பூர்வ சரிபார்க்கப்பட்ட வணிகர் பேட்ஜ் செயலில் உள்ளது.';

  @override
  String get verificationProgress => 'சரிபார்ப்பு முன்னேற்றம்';

  @override
  String get rejectedFallbackDesc =>
      'நிர்வாக மதிப்பாய்வால் சரிபார்ப்பு நிராகரிக்கப்பட்டது. ஆதரவைத் தொடர்பு கொள்ளவும்.';

  @override
  String get reuploadFallbackDesc =>
      'மறு பதிவேற்றம் தேவை: புதிய வளாக வீடியோவைப் பதிவுசெய்து சமர்ப்பிக்கவும்.';

  @override
  String get expiredFallbackDesc =>
      'சரிபார்ப்பு அமர்வு காலாவதியானது. சரிபார்ப்பை மீண்டும் தொடங்க புதுப்பிக்கவும்.';

  @override
  String get youAreHere => 'நீங்கள் இங்கே இருக்கிறீர்கள்';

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
    return 'அறிவிப்பு: கண்டறியப்பட்ட மாவட்டம் \"$detectedDistrict\", ஆனால் நீங்கள் \"$enteredDistrict\" உள்ளிட்டுள்ளீர்கள். வரைபடத்தில் சரிபார்க்கவும்.';
  }

  @override
  String get manageSocialMediaLinks => 'சமூக ஊடக இணைப்புகளை நிர்வகிக்கவும்';

  @override
  String get refreshLiveLinks => 'லைவ் இணைப்புகளைப் புதுப்பிக்கவும்';

  @override
  String get pleaseAddAtLeastOneSocialLink =>
      'சேமிப்பதற்கு முன் குறைந்தது ஒரு சமூக ஊடக இணைப்பையாவது சேர்க்கவும்.';

  @override
  String pleaseEnterValidLinkForPlatform(String platform) {
    return '$platform க்கான சரியான இணைப்பை உள்ளிடவும். புலம் காலியாக இருக்கக்கூடாது.';
  }

  @override
  String get loginSessionExpired =>
      'உங்கள் உள்நுழைவு காலம் முடிவடைந்தது. மாற்றங்களைச் சேமிக்க மீண்டும் உள்நுழையவும்.';

  @override
  String get addSocialLinksBannerText =>
      '5 சமூக ஊடக அல்லது வலைத்தள இணைப்புகள் வரை சேர்க்கவும். உங்கள் கடைப் பக்கத்தின் அடிக்குறிப்பில் அதிகாரப்பூர்வ பிராண்ட் சின்னங்கள் காட்டப்படும்!';

  @override
  String get socialMediaLinksMax5 => 'சமூக ஊடக இணைப்புகள் (அதிகபட்சம் 5)';

  @override
  String socialLinksAddedCount(Object count) {
    return '$count/5 சேர்க்கப்பட்டது';
  }

  @override
  String get noSocialLinksAddedYet =>
      'இதுவரை சமூக ஊடக இணைப்புகள் எதுவும் சேர்க்கப்படவில்லை.\nதொடங்க கீழே உள்ள \"+ சமூக இணைப்பு சேர்\" என்பதைத் தட்டவும்!';

  @override
  String get addSocialLinkBtn => '+ சமூக இணைப்பு சேர்';

  @override
  String get savingChanges => 'மாற்றங்கள் சேமிக்கப்படுகின்றன...';

  @override
  String get saveSocialLinks => 'சமூக இணைப்புகளைச் சேமி';

  @override
  String get noBusinessRegisteredYet =>
      'இதுவரை வணிகம் எதுவும் பதிவு செய்யப்படவில்லை';

  @override
  String get storeStatus => 'கடையின் நிலை';

  @override
  String get currentlyOpenAcceptingOrders =>
      'தற்போது திறக்கப்பட்டுள்ளது & ஆர்டர்களை ஏற்கிறது';

  @override
  String get currentlyClosed => 'தற்போது மூடப்பட்டுள்ளது';

  @override
  String get shopQrCode => 'கடை QR குறியீடு';

  @override
  String get manageSubscriptionPlans => 'சந்தா திட்டங்களை நிர்வகிக்கவும்';

  @override
  String get paymentMethodsAndQr => 'கட்டண முறைகள் & QR';

  @override
  String get socialLinksSettings => 'சமூக இணைப்பு அமைப்புகள்';

  @override
  String get businessQrCode => 'வணிக QR குறியீடு';

  @override
  String failedToShareQr(String error) {
    return 'QR ஐப் பகிர்வதில் தோல்வி: $error';
  }

  @override
  String get scanToViewBusinessProfile =>
      'வணிக சுயவிவரம் மற்றும் பட்டியலைக் காண ஸ்கேன் செய்யவும்';

  @override
  String get poweredByDhondooTo => 'Powered by Dhondoo To';

  @override
  String get shareQrCode => 'QR குறியீட்டைப் பகிர்';

  @override
  String get editProfileName => 'சுயவிவரப் பெயரைத் திருத்து';

  @override
  String get deploymentAndSystemVersion => 'செயலாக்கம் மற்றும் கணினி പതിப்பு';

  @override
  String get updateAvailable => 'புதுப்பிப்பு கிடைக்கிறது 🚀';

  @override
  String get newDeploymentVersionReady =>
      'புதிய பதிப்பு தயார். சமீபத்திய அம்சங்களைப் பெற இப்போது புதுப்பிக்கவும்.';

  @override
  String get checkForDeploymentUpdates => 'புதுப்பிப்புகளைச் சரிபார்க்கவும்';

  @override
  String get runningOlderCommitBuild =>
      'நீங்கள் பழைய பதிப்பைப் பயன்படுத்துகிறீர்கள்.';

  @override
  String get appRunningLatestDeployedBuild =>
      'உங்கள் செயலி சமீபத்திய பதிப்பில் இயங்குகிறது.';

  @override
  String get helpSupportHub => 'உதவி மற்றும் ஆதரவு மையம்';

  @override
  String get howCanWeHelpYou => 'நாங்கள் உங்களுக்கு எவ்வாறு உதவ முடியும்?';

  @override
  String get helpHubSubtitle =>
      'எங்கள் ஆதரவு குழுவை தொடர்பு கொள்ளவும் அல்லது வீடியோ வழிகாட்டிகளைப் பார்க்கவும்.';

  @override
  String get directSupportChannels => 'நேரடி ஆதரவு சேனல்கள்';

  @override
  String get officialVideoGuidesAndSocials =>
      'அதிகாரப்பூர்வ வீடியோ வழிகாட்டிகள்';

  @override
  String get whatsAppSupport => 'WhatsApp ஆதரவு';

  @override
  String get whatsAppSupportSub =>
      'WhatsApp இல் நேரடியாக எங்களிடம் அரட்டையடிக்கவும்';

  @override
  String get emailSupport => 'மின்னஞ்சல் ஆதரவு';

  @override
  String get emailSupportSub =>
      'dhondooto@gmail.com க்கு விரிவான செய்தி அனுப்பவும்';

  @override
  String get youTubeChannelAndGuides => 'YouTube சேனல் மற்றும் வழிகாட்டிகள்';

  @override
  String get youTubeChannelSub =>
      'படிப்படியான வீடியோ டுடோரியல்களைப் பார்க்கவும்';

  @override
  String get instagramHandle => 'Instagram பக்கம்';

  @override
  String get instagramHandleSub =>
      'புதுப்பிப்புகளுக்கு Instagram இல் எங்களைப் பின்தொடரவும் (@whoami_amarjeet)';

  @override
  String get facebookPage => 'Facebook பக்கம்';

  @override
  String get facebookPageSub => 'எங்கள் Facebook சமூகத்துடன் இணையுங்கள்';

  @override
  String get merchantSubscriptions => 'வணிகர் சந்தாக்கள்';

  @override
  String get merchantFeatureOnly => 'வணிகர் அம்சம் மட்டும்';

  @override
  String get merchantFeatureOnlySub =>
      'வரம்பற்ற பொருட்கள், ரீல்ஸ் மற்றும் சேவைகளைப் பதிவிட வணிகர்களுக்கான பிரத்யேக திட்டங்கள்.';

  @override
  String get createBusinessRegisterShop =>
      'வணிகத்தை உருவாக்கு / கடையைப் பதிவு செய்';

  @override
  String get subscriptionActivatedTitle => 'சந்தா செயல்படுத்தப்பட்டது!';

  @override
  String get subscriptionActivatedContent =>
      'உங்கள் கட்டணம் வெற்றியடைந்தது, சந்தா இப்போது செயலில் உள்ளது.';

  @override
  String get paymentNotProcessed => 'கட்டணம் செயலாக்கப்படவில்லை';

  @override
  String get unlimitedSubscriptionPlans => 'வரம்பற்ற சந்தா திட்டங்கள்';

  @override
  String get unableToFetchPlanPrices =>
      'சேவையகத்திலிருந்து விலை விவரங்களைப் பெற முடியவில்லை. பின்னர் முயற்சிக்கவும்.';

  @override
  String get officialVerifiedAccountSubInfo =>
      'அதிகாரப்பூர்வ சரிபார்க்கப்பட்ட கணக்கு: சந்தா வரம்பற்ற பதிவேற்றங்களை வழங்குகிறது.';

  @override
  String get unverifiedAccountSubInfo =>
      'சரிபார்க்கப்படாத கணக்கு: வரம்புகளைத் தாண்ட கீழே சந்தாவைச் செயல்படுத்துவும்!';

  @override
  String get dailyPass24Hours => 'தினசரி பாஸ் • 24 மணிநேர வரம்பற்ற பயன்பாடு';

  @override
  String get dailyAccessPass => 'தினசரி பாஸ்';

  @override
  String get perDay => '/ நாள்';

  @override
  String get dailyPassFeature1 =>
      '24 மணிநேர வரம்பற்ற தயாரிப்பு, சேவை & ரீல்ஸ் பதிவேற்றம்';

  @override
  String get dailyPassFeature2 => 'உடனடியாக வரம்புகளைத் தாண்டி பதிவிடவும்';

  @override
  String get dailyPassFeature3 => 'நீண்ட கால ஒப்பந்தம் தேவையில்லை';

  @override
  String subscriptionActiveUntil(String date) {
    return 'சந்தா செயலில் உள்ளது ($date வரை)';
  }

  @override
  String payAndActivateDailyPass(String price) {
    return 'கட்டணம் செலுத்தி தினசரி பாஸைச் செயல்படுத்து (₹$price / நாள்)';
  }

  @override
  String get mostPopularBestValue => 'மிகவும் பிரபலம் • சிறந்த மதிப்பு';

  @override
  String get monthlySubscription => 'மாதாந்திர சந்தா';

  @override
  String get perMonth => '/ மாதம்';

  @override
  String get monthlyPassFeature1 =>
      '30 நாட்கள் வரம்பற்ற தயாரிப்பு, சேவை & ரீல்ஸ் பதிவேற்றம்';

  @override
  String get monthlyPassFeature2 => '30 நாட்களுக்கு வரம்பற்ற பதிவேற்றம்';

  @override
  String get monthlyPassFeature3 => 'முன்னுரிமை GPS தேடல் மற்றும் ஃபீட் காட்சி';

  @override
  String get monthlyPassFeature4 => 'நேரடி வாடிக்கையாளர் ஆர்டர் மேலாண்மை';

  @override
  String payAndSubscribeMonthly(String price) {
    return 'கட்டணம் செலுத்தி ₹$price / மாதத்தில் சந்தா பெறவும்';
  }

  @override
  String get unlimitedPlanBenefits => 'வரம்பற்ற திட்டத்தின் நன்மைகள்';

  @override
  String get unlimitedProductCreation => 'வரம்பற்ற தயாரிப்புகள் உருவாக்கம்';

  @override
  String get unlimitedProductCreationSub =>
      'உங்கள் கடையில் வரம்பற்ற தயாரிப்புகளைச் சேர்க்கவும்.';

  @override
  String get unlimitedServiceCreation => 'வரம்பற்ற சேவைகள் உருவாக்கம்';

  @override
  String get unlimitedServiceCreationSub =>
      'வாடிக்கையாளர்களுக்கு வரம்பற்ற சேவைகளை வழங்கவும்.';

  @override
  String get unlimitedReelPosting => 'வரம்பற்ற ரீல்ஸ் பதிவேற்றம்';

  @override
  String get unlimitedReelPostingSub =>
      'வாடிக்கையாளர்களை ஈர்க்க விளம்பர வீடியோ ரீல்ஸ்களைப் பதிவிடவும்.';

  @override
  String get unlimitedOrderCreation => 'வரம்பற்ற ஆர்டர் உருவாக்கம்';

  @override
  String get unlimitedOrderCreationSub =>
      'வாடிக்கையாளர் ஆர்டர்களை எளிதாக ஏற்கவும்.';

  @override
  String get unlimitedReceiptCreation => 'வரம்பற்ற ரசீது உருவாக்கம்';

  @override
  String get unlimitedReceiptCreationSub =>
      'வரம்பற்ற GST / டிஜிட்டல் விற்பனை ரசீதுகளை உருவாக்கவும்.';

  @override
  String get officialVerificationBadge => 'அதிகாரப்பூர்வ சரிபார்ப்பு';

  @override
  String get businessVerificationPlan => 'வணிக சரிபார்ப்பு திட்டம்';

  @override
  String get officialVerificationFeatures =>
      '• அதிகாரப்பூர்வ சரிபார்க்கப்பட்ட பேட்ஜ் ஆய்வு\n• முழு அடையாள, GST/ஆவண & வீடியோ சரிபார்ப்பு\n• ஒரு முறை சரிபார்ப்பு கட்டணம்';

  @override
  String get verifiedBusinessStatusSub =>
      'நிர்வாக ஒப்புதலுக்குப் பிறகு அதிகாரப்பூர்வ நிலையைப் பெறுங்கள்.';

  @override
  String get identityEvidenceValidation => 'அடையாள & சான்றுகள் சரிபார்ப்பு';

  @override
  String get identityEvidenceValidationSub =>
      'உங்கள் வணிகப் பதிவு மற்றும் கடை வீடியோவை உறுதிப்படுத்துகிறது.';

  @override
  String get trustCustomerConversion =>
      'நம்பிக்கை மற்றும் வாடிக்கையாளர் ஈர்ப்பு';

  @override
  String get trustCustomerConversionSub =>
      'GPS தேடலில் வாடிக்கையாளர்களிடம் வலுவான நம்பிக்கையை உருவாக்குங்கள்.';

  @override
  String get verificationProcessingPolicy => 'சரிபார்ப்பு செயலாக்கக் கொள்கை';

  @override
  String verificationPolicySub(String price) {
    return '₹$price சரிபார்ப்புக் கட்டணம் நிர்வாக மதிப்பாய்வை உள்ளடக்கியது. ஆவணங்களை மீண்டும் சமர்ப்பிக்க கூடுதல் கட்டணம் இல்லை.';
  }

  @override
  String get verificationProcessTitle => 'சரிபார்ப்பு செயல்முறை';

  @override
  String get verificationStep1 =>
      'வழிகாட்டுதல்களையும் விதிமுறைகளையும் படிக்கவும்.';

  @override
  String verificationStep2(String price) {
    return 'Razorpay மூலம் ₹$price சரிபார்ப்புக் கட்டணத்தைச் செலுத்தவும்.';
  }

  @override
  String get verificationStep3 =>
      'வணிக ஆவணங்களைச் சமர்ப்பிக்கவும் (GST/பதிவு சான்று).';

  @override
  String get verificationStep4 =>
      'ஆவணங்கள் ஒப்புதல் பெற்றதும், 15-30 வினாடி கடை வீடியோவைப் பதிவேற்றவும்.';

  @override
  String get verificationStep5 =>
      'நிர்வாக ஆய்வு & அதிகாரப்பூர்வ சரிபார்ப்பு பேட்ஜ்!';

  @override
  String get verificationGuidelinesAgreement =>
      'நான் வழிகாட்டுதல்களைப் படித்துப் புரிந்து கொண்டேன். தேவையான ஆவணங்களையும் வீடியோவையும் சமர்ப்பிக்க ஒப்புக்கொள்கிறேன்.';

  @override
  String payAndContinueVerification(String price) {
    return '₹$price செலுத்தித் தொடரவும்';
  }

  @override
  String get unverifiedBadge => 'சரிபார்க்கப்படவில்லை';

  @override
  String get upgradePlan => 'திட்டத்தைப் புதுப்பி ⚡';

  @override
  String get checkoutOrder => 'ஆர்டர் சரிபார்ப்பு';

  @override
  String get selfPickup => 'நேரடிப் பெறுகை 🏪';

  @override
  String get selfPickupSelectedSub =>
      'நேரடிப் பெறுகை தேர்ந்தெடுக்கப்பட்டது: உங்கள் ஆர்டரைப் பெற நேரடியாகக் கடைக்கு வரவும். விநியோகக் கட்டணம் இல்லை! 🏪';

  @override
  String get confirmAndPlaceOrder => 'உறுதிசெய்து ஆர்டர் செய் 🚗💨';

  @override
  String get placePickupOrder => 'பெறுகை ஆர்டர் செய் 🏪';

  @override
  String get createNewReceiptAndOrder => 'புதிய ரசீது மற்றும் ஆர்டரை உருவாக்கு';

  @override
  String get orderItems => 'ஆர்டர் பொருட்கள்';

  @override
  String get deliveryAddressLabel => 'விநியோக முகவரி:';

  @override
  String get maps => 'வரைபடம்';

  @override
  String get acceptOrder => 'ஆர்டரை ஏற்றுக்கொள் 🟢';

  @override
  String get rejectOrder => 'ஆர்டரை நிராகரி 🔴';

  @override
  String get confirmPayment => 'கட்டணத்தை உறுதிசெய் 🟢';

  @override
  String get cancelOrder => 'ஆர்டரை ரத்துசெய் 🔴';

  @override
  String get markReady => 'தயாராக உள்ளது என குறி 🟢';

  @override
  String get confirmParcelReceived =>
      'பொருள் கிடைத்ததை உறுதிசெய் / விநியோகிக்கப்பட்டது என குறி ✅';

  @override
  String get noQrCodeOrUpiUploaded =>
      'கடையால் இதுவரை QR குறியீடோ UPI ஐடியோ பதிவேற்றப்படவில்லை.\nநேரடியாக UPI ID அல்லது ரொக்கமாகச் செலுத்தவும்.';

  @override
  String get scanAndPayWithUpiApps =>
      'எந்த UPI செயலி மூலமும் (GPay, PhonePe, Paytm, BHIM) ஸ்கேன் செய்து செலுத்தவும்';

  @override
  String get amountQr => 'தொகை QR';

  @override
  String get pleaseUpdateUpiDetailsFirst =>
      'தொகை QR குறியீட்டை உருவாக்கும் முன் உங்கள் UPI ID விவரங்களைப் புதுப்பிக்கவும்.';

  @override
  String get updateUpi => 'UPI புதுப்பி';

  @override
  String get generateAmountQr => 'தொகை QR உருவாக்கு';

  @override
  String get enterCustomPayableAmount =>
      'செலுத்த வேண்டிய தொகையை (₹) உள்ளிடவும். இந்த QR ஐ ஸ்கேன் செய்தால் வாடிக்கையாளரின் செயலியில் தொகை தானாக நிரப்பப்படும்.';

  @override
  String get payableAmountRupees => 'செலுத்த வேண்டிய தொகை (₹)';

  @override
  String get generateQrCode => 'QR குறியீட்டை உருவாக்கு';

  @override
  String deleteSelectedMessagesConfirm(Object count) {
    return 'தேர்ந்தெடுக்கப்பட்ட $count செய்திகளை நிச்சயமாக நீக்க விரும்புகிறீர்களா?';
  }

  @override
  String deletedMessagesSuccess(Object count) {
    return '$count செய்திகள் வெற்றிகரமாக நீக்கப்பட்டன!';
  }

  @override
  String selectedCount(Object count) {
    return '$count தேர்ந்தெடுக்கப்பட்டது';
  }

  @override
  String get copySelectedMessages => 'தேர்ந்தெடுக்கப்பட்ட செய்திகளை நகலெடு';

  @override
  String get deleteSelectedMessages => 'தேர்ந்தெடுக்கப்பட்ட செய்திகளை நீக்கு';

  @override
  String get selectMessages => 'செய்திகளைத் தேர்ந்தெடு';

  @override
  String get statusUpdate => 'ஸ்டேட்டஸ் புதுப்பிப்பு';

  @override
  String customPaymentAmount(String amount) {
    return 'கஸ்டம் கட்டணம் • ₹$amount';
  }

  @override
  String get deleteShop => 'கடையை நீக்கு';

  @override
  String get subtotal => 'உப மொத்தம்';

  @override
  String get deliveryFee => 'டெலிவரி கட்டணம்';

  @override
  String get billedTo => 'பில் பெறப் பட்டவர்';

  @override
  String get priceHeader => 'விலை';

  @override
  String get totalHeader => 'மொத்தம்';

  @override
  String get qtyHeader => 'அளவு';

  @override
  String get receiptNo => 'ரசீது எண்:';

  @override
  String get fulfillmentLabel => 'நிறைవేற்றம்:';

  @override
  String get notesLabel => 'குறிப்புகள்:';

  @override
  String get dynamicGeneratedQrPreview =>
      'டைனமிக் முறையில் உருவாக்கப்பட்ட QR முன்னோட்டம்';

  @override
  String get pleaseEnterValidUpiFirst =>
      'தயவுசெய்து முதலில் செல்லுபடியாகும் UPI ஐடியை உள்ளிடவும்.';

  @override
  String get refreshQrCode => 'QR குறியீட்டை புதுப்பிக்கவும்';

  @override
  String get gotIt => 'புரிந்தது';

  @override
  String get openingTime => 'திறக்கும் நேரம்';

  @override
  String get closingTime => 'மூடும் நேரம்';

  @override
  String get acceptingCustomerOrders => 'வாடிக்கையாளர் ஆர்டர்களை ஏற்கிறது';

  @override
  String get turnOnAcceptOrdersSub =>
      'செயலி மூலம் ஆர்டர்களை ஏற்க ஆன் செய்யவும்.';

  @override
  String get autoOperationalStatus => 'தானியங்கி செயல்பாட்டு நிலை';

  @override
  String get openNow => 'இப்போது திறந்துள்ளது';

  @override
  String get visitStorefront => 'ஸ்டோர்ஃப்ரண்டைப் பார்வையிடவும்';

  @override
  String get removeLogo => 'லோகோவை அகற்று';

  @override
  String get stockAvailabilityStatus => 'ஸ்டாக் இருப்பு நிலை';

  @override
  String get qualityTier => 'தர நிலை';

  @override
  String get displayBadge => 'காட்சி பேட்ജ്';

  @override
  String get suggestionTag => 'பரிந்துரை டேக்';

  @override
  String get customDurationClock => 'கஸ்டம் கால அளவு கடிகாரம்';

  @override
  String get setDuration => 'கால அளவை அமை';

  @override
  String get setCustomTimeRequired =>
      'இந்த சேவைக்கு අවශ්‍ය நேரத்தை அமைக்கவும்:';

  @override
  String get deleteStatusTitle => 'ஸ்டேட்டஸை நீக்கவா?';

  @override
  String get deleteStatusConfirm =>
      'உங்கள் நேரலை ஸ்டேட்டஸை நிச்சயமாக நீக்க வேண்டுமா?';

  @override
  String get dailyStatusRemoved => 'தினசரி ஸ்டேட்டஸ் அகற்றப்பட்டது';

  @override
  String get applyTextToCanvas => 'கேன்வாஸில் உரையைப் பயன்படுத்து';

  @override
  String get fontStyle => 'எழுத்துரு நடை:';

  @override
  String get textColor => 'உரை வண்ணம்:';

  @override
  String get textBackgroundTag => 'உரை பின்னணி டேக்:';

  @override
  String get pleaseEnterStatusOrPhoto =>
      'தயவுசெய்து உரை அல்லது புகைப்படத்தைச் சேர்க்கவும்';

  @override
  String get dailyStatusPublished =>
      'தினசரி ஸ்டேட்டஸ் வெளியிடப்பட்டது! அனிமேஷன் வளையம் 활성화ಗೊಂಡது.';
}
