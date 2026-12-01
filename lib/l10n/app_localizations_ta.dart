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
  String get retry => 'மீண்டும் முயற்சி';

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
}
