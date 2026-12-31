// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get otp => 'ओटीपी';

  @override
  String get today => 'आज';

  @override
  String get yesterday => 'कल';

  @override
  String get buyProduct => 'उत्पाद खरीदें';

  @override
  String get bookService => 'सेवा बुक करें';

  @override
  String get justNow => 'अभी-अभी';

  @override
  String mAgo(int count) {
    return '$count मिनट पहले';
  }

  @override
  String hAgo(int count) {
    return '$count घंटे पहले';
  }

  @override
  String get buyNow => 'अभी खरीदें';

  @override
  String get watchNow => 'अभी देखें';

  @override
  String get trackOrder => 'ऑर्डर ट्रैक करें';

  @override
  String get dismiss => 'खारिज करें';

  @override
  String get login => 'लॉगिन';

  @override
  String get logout => 'लॉगआउट';

  @override
  String get save => 'सहेजें';

  @override
  String saveSomething(String name) {
    return '$name सहेजें';
  }

  @override
  String get search => 'खोजें';

  @override
  String get home => 'होम';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get notifications => 'सूचनाएं';

  @override
  String get profile => 'प्रोफ़ाइल';

  @override
  String get followers => 'फ़ॉलोअर्स';

  @override
  String get following => 'फ़ॉलो कर रहे हैं';

  @override
  String get follow => 'फ़ॉलो करें';

  @override
  String get viewShop => 'दुकान देखें';

  @override
  String get addProduct => 'उत्पाद जोड़ें';

  @override
  String get editProduct => 'उत्पाद संपादित करें';

  @override
  String get addReel => 'रील जोड़ें';

  @override
  String get editReel => 'रील संपादित करें';

  @override
  String get addService => 'सेवा जोड़ें';

  @override
  String get editService => 'सेवा संपादित करें';

  @override
  String get chat => 'चैट';

  @override
  String get orders => 'ऑर्डर';

  @override
  String get dashboard => 'डैशबोर्ड';

  @override
  String get reels => 'रील्स';

  @override
  String get services => 'सेवाएं';

  @override
  String get products => 'उत्पाद';

  @override
  String get shops => 'दुकानें';

  @override
  String get electronics => 'इलेक्ट्रॉनिक्स';

  @override
  String get groceries => 'किराना';

  @override
  String get vegetables => 'सब्जियां';

  @override
  String get fruits => 'फल';

  @override
  String get dairy => 'डेयरी';

  @override
  String get bakery => 'बेकरी';

  @override
  String get medicines => 'दवाइयां';

  @override
  String get fashion => 'फैशन';

  @override
  String get homeAppliances => 'घरेलू उपकरण';

  @override
  String get repairs => 'मरम्मत';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get delete => 'हटाएं';

  @override
  String get copy => 'कॉपी करें';

  @override
  String get retry => 'पुनः प्रयास करें';

  @override
  String get loading => 'लोड हो रहा है...';

  @override
  String get pleaseWait => 'कृपया प्रतीक्षा करें';

  @override
  String get fetchingData => 'डेटा प्राप्त किया जा रहा है...';

  @override
  String get processing => 'प्रसंस्करण...';

  @override
  String get uploading => 'अपलोड हो रहा है...';

  @override
  String get downloading => 'डाउनलोड हो रहा है...';

  @override
  String get searching => 'खोजा जा रहा है...';

  @override
  String get creatingShop => 'दुकान बनाई जा रही है...';

  @override
  String get creatingProduct => 'उत्पाद बनाया जा रहा है...';

  @override
  String get saving => 'सहेजा जा रहा है...';

  @override
  String get updating => 'अपडेट किया जा रहा है...';

  @override
  String get deleting => 'हटाया जा रहा है...';

  @override
  String get noDataFound => 'कोई डेटा नहीं मिला';

  @override
  String get somethingWentWrong => 'कुछ गलत हो गया';

  @override
  String get successfullyUpdated => 'सफलतापूर्वक अपडेट किया गया';

  @override
  String hello(String name) {
    return 'नमस्ते $name';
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
      other: '$countString फ़ॉलोअर्स',
      one: '1 फ़ॉलोअर',
      zero: 'कोई फ़ॉलोअर नहीं',
    );
    return '$_temp0';
  }

  @override
  String get productName => 'उत्पाद का नाम';

  @override
  String get quantity => 'मात्रा';

  @override
  String get unit => 'इकाई';

  @override
  String get username => 'उपयोगकर्ता नाम';

  @override
  String get email => 'ईमेल';

  @override
  String get password => 'पासवर्ड';

  @override
  String get confirmPassword => 'पासवर्ड की पुष्टि करें';

  @override
  String get createAccount => 'खाता बनाएं';

  @override
  String get alreadyHaveAccount => 'पहले से ही एक खाता है? साइन इन करें';

  @override
  String get verification => 'सत्यापन';

  @override
  String get registration => 'पंजीकरण';

  @override
  String get otpSent => 'ओटीपी ईमेल पर भेजा गया';

  @override
  String get verify => 'सत्यापित करें';

  @override
  String get editDetails => 'विवरण संपादित करें';

  @override
  String get forgotPassword => 'पासवर्ड भूल गए';

  @override
  String get sendResetCode => 'रीसेट कोड भेजें';

  @override
  String get otpCode => 'ओटीपी कोड';

  @override
  String get selectLanguage => 'भाषा चुनें';

  @override
  String get shoppingCart => 'शॉपिंग कार्ट';

  @override
  String get startShopping => 'खरीदारी शुरू करें';

  @override
  String get totalAmount => 'कुल राशि';

  @override
  String get deliveryAddress => 'वितरण का पता';

  @override
  String get placeOrder => 'ऑर्डर दें';

  @override
  String get clearCart => 'कार्ट साफ करें';

  @override
  String get createShoppingList => 'शॉपिंग सूची बनाएं';

  @override
  String get manualEntry => 'मैन्युअल प्रविष्टि';

  @override
  String get qty => 'मात्रा';

  @override
  String get addItem => 'आइटम जोड़ें';

  @override
  String get editItem => 'आइटम संपादित करें';

  @override
  String get update => 'अपडेट करें';

  @override
  String get viewProfile => 'प्रोफ़ाइल देखें';

  @override
  String get blockUser => 'उपयोगकर्ता को ब्लॉक करें';

  @override
  String get clearChat => 'चैट साफ करें';

  @override
  String get savedMessages => 'सहेजे गए संदेश';

  @override
  String get galleryVideo => 'गैलरी वीडियो';

  @override
  String get galleryImageTest => 'गैलरी इमेज टेस्ट';

  @override
  String get cloudinaryUploadTest => 'Cloudinary अपलोड टेस्ट';

  @override
  String get cropImage => 'छवि क्रॉप करें';

  @override
  String get sessionExpired => 'सत्र समाप्त हो गया';

  @override
  String get appRecovery => 'ऐप रिकवरी';

  @override
  String get nearbyLocation => 'आस-पास का स्थान';

  @override
  String get refreshFeed => 'फ़ीड रीफ्रेश करें';

  @override
  String get retryNow => 'अभी पुनः प्रयास करें';

  @override
  String get notificationOrder => 'ऑर्डर';

  @override
  String get notificationChat => 'चैट';

  @override
  String get notificationShop => 'दुकान';

  @override
  String get notificationProduct => 'उत्पाद';

  @override
  String get notificationReel => 'रील';

  @override
  String get notificationService => 'सेवा';

  @override
  String notificationFollow(String name) {
    return '$name ने आपको फ़ॉलो करना शुरू कर दिया है';
  }

  @override
  String get notificationAdmin => 'एडमिन';

  @override
  String get notificationSystem => 'सिस्टम';

  @override
  String get notificationPromotion => 'प्रचार';

  @override
  String get notificationShopCreated => 'दुकान बनाई गई';

  @override
  String get notificationShopOpened => 'दुकान खुल गई';

  @override
  String get notificationShopClosed => 'दुकान बंद हो गई';

  @override
  String get notificationProductHidden => 'उत्पाद छिपाया गया';

  @override
  String get notificationProductOutOfStock => 'स्टॉक समाप्त';

  @override
  String get notificationProductBackInStock => 'स्टॉक में वापस आ गया';

  @override
  String get notificationNewService => 'नई सेवा';

  @override
  String get notificationServiceUnavailable => 'सेवा अनुपलब्ध';

  @override
  String get notificationServiceAvailable => 'सेवा उपलब्ध';

  @override
  String get notificationNewReel => 'नई रील';

  @override
  String get notificationReelFeatured => 'रील फीचर की गई';

  @override
  String get notificationReelUpdated => 'रील अपडेट की गई';

  @override
  String get notificationChatMessage => 'नया संदेश';

  @override
  String get notificationChatSharedShop => 'दुकान साझा की गई';

  @override
  String get notificationChatSharedProduct => 'उत्पाद साझा किया गया';

  @override
  String get notificationChatSharedService => 'सेवा साझा की गई';

  @override
  String get notificationChatSharedReel => 'रील साझा की गई';

  @override
  String get notificationOrderCreated => 'ऑर्डर दिया गया';

  @override
  String get notificationOrderAccepted => 'ऑर्डर स्वीकार किया गया';

  @override
  String get notificationOrderCompleted => 'ऑर्डर पूरा हुआ';

  @override
  String get notificationOrderCancelled => 'ऑर्डर रद्द कर दिया गया है';

  @override
  String notificationNewProductMessage(String productName, String price) {
    return '$productName @ ₹$price';
  }

  @override
  String get loginFailed => 'लॉगिन विफल रहा';

  @override
  String get registrationFailed => 'पंजीकरण विफल रहा';

  @override
  String get required => 'आवश्यक';

  @override
  String get invalid => 'अमान्य';

  @override
  String get min8Chars => 'न्यूनतम 8 वर्ण';

  @override
  String get cartEmpty => 'आपकी कार्ट खाली है';

  @override
  String get shop => 'दुकान';

  @override
  String get addNote => 'एक नोट जोड़ें (वैकल्पिक)';

  @override
  String get orderPlacedSuccess => 'ऑर्डर सफलतापूर्वक दिया गया!';

  @override
  String get orderFailed => 'ऑर्डर देने में विफल रहा';

  @override
  String get enterAddress => 'कृपया वितरण पता दर्ज करें';

  @override
  String get changeLogo => 'लोगो बदलें';

  @override
  String get changeEmail => 'ईमेल बदलें';

  @override
  String get changePassword => 'पासवर्ड बदलें';

  @override
  String get viewAnalytics => 'एनालिटिक्स देखें';

  @override
  String get manageShop => 'दुकान प्रबंधित करें';

  @override
  String get createShop => 'दुकान बनाएं';

  @override
  String get yourReels => 'आपकी रील्स';

  @override
  String get yourOrders => 'आपके ऑर्डर';

  @override
  String get yourProducts => 'आपके उत्पाद';

  @override
  String get yourServices => 'आपकी सेवाएं';

  @override
  String get language => 'भाषा';

  @override
  String get developerTools => 'डेवलपर टूल्स';

  @override
  String get deleteAccount => 'खाता हटाएं';

  @override
  String get signOut => 'साइन आउट';

  @override
  String get cameraNotSupported => 'वेब पर कैमरा समर्थित नहीं है';

  @override
  String get failedToSaveProduct => 'उत्पाद सहेजने में विफल';

  @override
  String get priceWithCurrency => 'कीमत (₹)';

  @override
  String priceDisplay(String price) {
    return '₹$price';
  }

  @override
  String get errorPickingImage => 'छवि चुनने में त्रुटि';

  @override
  String get errorPickingVideo => 'वीडियो चुनने में त्रुटि';

  @override
  String get pageNotFound => 'पृष्ठ नहीं मिला';

  @override
  String get goHome => 'होम पर जाएं';

  @override
  String get noData => 'कोई डेटा नहीं';

  @override
  String get ok => 'ठीक है';

  @override
  String get stayInApp => 'ऐप में रहें';

  @override
  String get openWebVersion => 'वेब संस्करण खोलें';

  @override
  String get locationUpdated => 'स्थान सफलतापूर्वक अपडेट किया गया';

  @override
  String get refreshingFeed => 'फ़ीड रीफ्रेश हो रही है...';

  @override
  String get feedUpdated => 'फ़ीड अपडेट हो गई!';

  @override
  String addedToCart(String name) {
    return '$name को कार्ट में जोड़ा गया';
  }

  @override
  String get passwordsDoNotMatch => 'पासवर्ड मेल नहीं खाते';

  @override
  String get otpSentEmail => 'ओटीपी आपके ईमेल पर भेजा गया';

  @override
  String get otpExact6Digits => 'ओटीपी बिल्कुल 6 अंकों का होना चाहिए';

  @override
  String get copiedToClipboard => 'क्लिपबोर्ड पर कॉपी किया गया';

  @override
  String get contactInfo => 'संपर्क जानकारी';

  @override
  String get direction => 'दिशा';

  @override
  String distanceKm(String distance) {
    return '$distance किमी';
  }

  @override
  String get about => 'के बारे में';

  @override
  String get markAllAsRead => 'सभी को पढ़ा हुआ मान लें';

  @override
  String get noNotifications => 'अभी तक कोई सूचना नहीं';

  @override
  String get activityLog => 'गतिविधि लॉग';

  @override
  String get noActivity => 'अभी तक कोई गतिविधि नहीं';

  @override
  String get accept => 'स्वीकार करें';

  @override
  String get reject => 'अस्वीकार करें';

  @override
  String get startPreparing => 'तैयारी शुरू करें';

  @override
  String get readyForDelivery => 'वितरण के लिए तैयार';

  @override
  String get markDelivered => 'डिलीवर किया गया';

  @override
  String get newReel => 'नई रील';

  @override
  String get shopTimings => 'दुकान का समय';

  @override
  String get opening => 'खुलने का समय';

  @override
  String get closing => 'बंद होने का समय';

  @override
  String get fetchingLocation => 'स्थान प्राप्त किया जा रहा है...';

  @override
  String get nearbyShops => 'आस-पास की दुकानें';

  @override
  String get noShopsNearby => 'आस-पास कोई दुकान नहीं मिली';

  @override
  String get exploreMore => 'और देखें';

  @override
  String get muteNotifications => 'सूचनाएं बंद करें';

  @override
  String get mediaLinksDocs => 'मीडिया, लिंक और दस्तावेज़';

  @override
  String get starredMessages => 'तारांकित संदेश';

  @override
  String get reportUser => 'उपयोगकर्ता की रिपोर्ट करें';

  @override
  String get reportContent => 'सामग्री की रिपोर्ट करें';

  @override
  String get whyReporting => 'आप इसकी रिपोर्ट क्यों कर रहे हैं?';

  @override
  String get additionalDetailsOptional => 'अतिरिक्त विवरण (वैकल्पिक)';

  @override
  String get reportSubmittedSuccessfully => 'रिपोर्ट सफलतापूर्वक सबमिट की गई';

  @override
  String get deleteChat => 'चैट हटाएं';

  @override
  String get successful => 'सफल';

  @override
  String get replyingTo => 'को जवाब दे रहे हैं';

  @override
  String get explore => 'एक्सप्लोर';

  @override
  String get messages => 'संदेश';

  @override
  String get unread => 'बिना पढ़े';

  @override
  String get favorites => 'पसंदीदा';

  @override
  String get all => 'सभी';

  @override
  String get business => 'व्यापार';

  @override
  String get noMessagesYet => 'अभी तक कोई संदेश नहीं';

  @override
  String get startConversation =>
      'बातचीत शुरू करने के लिए किसी दुकान या उपयोगकर्ता को खोजें।';

  @override
  String get searchPeopleMessages => 'लोगों या संदेशों को खोजें';

  @override
  String get typing => 'टाइप कर रहा है...';

  @override
  String get online => 'ऑनलाइन';

  @override
  String get failedToSaveService => 'सेवा सहेजने में विफल';

  @override
  String get promoVideo => 'प्रोमो वीडियो';

  @override
  String get serviceName => 'सेवा का नाम';

  @override
  String get duration => 'अवधि';

  @override
  String get suggestions => 'सुझाव';

  @override
  String get badges => 'बैज';

  @override
  String get offline => 'ऑफलाइन';

  @override
  String lastSeen(String time) {
    return 'पिछली बार देखा गया $time';
  }

  @override
  String get seen => 'देखा गया';

  @override
  String get delivered => 'डिलीवर किया गया';

  @override
  String get sending => 'भेजा जा रहा है...';

  @override
  String get reply => 'जवाब दें';

  @override
  String get forward => 'आगे भेजें';

  @override
  String get searchMessages => 'संदेश खोजें';

  @override
  String get media => 'मीडिया';

  @override
  String get documents => 'दस्तावेज़';

  @override
  String get camera => 'कैमरा';

  @override
  String get gallery => 'गैलरी';

  @override
  String get validationRequired => 'आवश्यक फ़ील्ड';

  @override
  String get validationInvalidEmail => 'अमान्य ईमेल';

  @override
  String get validationInvalidPhone => 'अमान्य फोन';

  @override
  String get validationPasswordShort => 'पासवर्ड बहुत छोटा है';

  @override
  String get validationNameRequired => 'नाम आवश्यक है';

  @override
  String get validationSelectCategory => 'श्रेणी चुनें';

  @override
  String get validationSelectLocation => 'स्थान चुनें';

  @override
  String get validationEnterQuantity => 'Enter quantity';

  @override
  String get validationEnterPrice => 'कीमत दर्ज करें';

  @override
  String get errorNetwork => 'नेटवर्क त्रुटि';

  @override
  String get errorUnauthorized => 'अनधिकृत';

  @override
  String get errorServerOffline =>
      'सर्वर ऑफलाइन है। हम फिर से जुड़ने की कोशिश कर रहे हैं...';

  @override
  String get errorTimeout => 'अनुरोध का समय समाप्त हो गया';

  @override
  String get errorConnection =>
      'कोई इंटरनेट कनेक्शन नहीं या सर्वर तक नहीं पहुँचा जा सकता';

  @override
  String get errorUserNotFound => 'उपयोगकर्ता नहीं मिला';

  @override
  String get errorInvalidOtp => 'अमान्य ओटीपी';

  @override
  String get errorShopClosed => 'दुकान वर्तमान में बंद है';

  @override
  String get errorOutOfStock => 'उत्पाद स्टॉक में नहीं है';

  @override
  String get errorInvalidCredentials => 'अमान्य ईमेल या पासवर्ड';

  @override
  String get errorEmailExists => 'ईमेल पहले से मौजूद है';

  @override
  String get errorWeakPassword => 'पासवर्ड बहुत कमजोर है';

  @override
  String get errorPermissionDenied => 'अनुमति अस्वीकार';

  @override
  String get errorNotFound => 'संसाधन नहीं मिला';

  @override
  String get errorInternal => 'आंतरिक सर्वर त्रुटि';

  @override
  String notificationNewMessage(String name) {
    return '$name का नया संदेश';
  }

  @override
  String notificationNewProduct(String shopName) {
    return '$shopName ने एक नया उत्पाद जोड़ा है';
  }

  @override
  String get notificationOrderReceived => 'नया ऑर्डर मिला!';

  @override
  String get notificationOrderConfirmed => 'आपका ऑर्डर पक्का हो गया है';

  @override
  String get notificationPaymentSuccess => 'भुगतान सफल रहा';

  @override
  String get cameraNotSupportedOnWeb =>
      'वेब पर कैमरा समर्थित नहीं है। कृपया भौतिक उपकरण पर परीक्षण करें।';

  @override
  String errorUsingCamera(String error) {
    return 'कैमरा उपयोग करने में त्रुटि: $error';
  }

  @override
  String get scanner => 'स्कैनर';

  @override
  String get updateGpsLocation => 'GPS स्थान अपडेट करें';

  @override
  String get nearby => 'पास में';

  @override
  String updateFailed(String error) {
    return 'अपडेट विफल रहा: $error';
  }

  @override
  String errorWithDetails(String error) {
    return 'त्रुटि: $error';
  }

  @override
  String get confirmClearCart => 'क्या आप वाकई सभी आइटम हटाना चाहते हैं?';

  @override
  String addedToCartSuccess(String name) {
    return '$name को कार्ट में जोड़ा गया!';
  }

  @override
  String failedToAddToCart(String error) {
    return 'कार्ट में जोड़ने में विफल: $error';
  }

  @override
  String failedToUpdateQuantity(String error) {
    return 'मात्रा अपडेट करने में विफल: $error';
  }

  @override
  String get downloadStarted => 'डाउनलोड शुरू हुआ...';

  @override
  String sharedTo(String name) {
    return '$name को साझा किया गया';
  }

  @override
  String get shareToChat => 'चैट पर साझा करें';

  @override
  String get send => 'भेजें';

  @override
  String get viewReel => 'रील देखें';

  @override
  String get reportReel => 'रील की रिपोर्ट करें';

  @override
  String get saveReel => 'रील सहेजें';

  @override
  String get editReelPost => 'रील संपादित करें';

  @override
  String get whoCanComment => 'आपकी पोस्ट पर कौन टिप्पणी कर सकता है?';

  @override
  String get editPrivacy => 'गोपनीयता संपादित करें';

  @override
  String get moveToArchive => 'संग्रह में ले जाएं';

  @override
  String get moveToTrash => 'ट्रैश में ले जाएं';

  @override
  String get trashDeletionNotice =>
      'आपके ट्रैश में मौजूद आइटम 30 दिनों के बाद हटा दिए जाते हैं।';

  @override
  String get turnOffStars => 'इस पोस्ट के लिए स्टार्स बंद करें';

  @override
  String get turnOffNotifications => 'इस पोस्ट के लिए सूचनाएं बंद करें';

  @override
  String get copyLink => 'लिंक कॉपी करें';

  @override
  String get sharePartnershipCode => 'साझेदारी विज्ञापन कोड साझा करें';

  @override
  String get locatoCreator => 'Dhondoo To क्रिएटर';

  @override
  String get viewProduct => 'उत्पाद देखें';

  @override
  String get cameraTest => 'कैमरा परीक्षण';

  @override
  String get openCamera => 'कैमरा खोलें';

  @override
  String get imagePreviewNotAvailable =>
      'वेब पर छवि पूर्वावलोकन उपलब्ध नहीं है';

  @override
  String get metadata => 'मेटाडेटा';

  @override
  String get retakePhoto => 'फिर से फोटो लें';

  @override
  String get capturePhoto => 'फोटो लें';

  @override
  String get recordVideo => 'वीडियो रिकॉर्ड करें';

  @override
  String get retake => 'फिर से लें';

  @override
  String get upload => 'अपलोड करें';

  @override
  String get uploadingToCloudinary => 'Cloudinary पर अपलोड हो रहा है...';

  @override
  String get uploadResult => 'अपलोड परिणाम';

  @override
  String get startNewTest => 'नया परीक्षण शुरू करें';

  @override
  String get mediaDiagnostics => 'मीडिया निदान';

  @override
  String get permissionsStatus => 'अनुमति स्थिति';

  @override
  String get deviceInformation => 'उपकरण की जानकारी';

  @override
  String get refreshDiagnostics => 'निदान रीफ्रेश करें';

  @override
  String get reset => 'रीसेट';

  @override
  String get videoRecordingTest => 'वीडियो रिकॉर्डिंग परीक्षण';

  @override
  String get recordAgain => 'फिर से रिकॉर्ड करें';

  @override
  String get notificationSettings => 'अधिसूचना सेटिंग्स';

  @override
  String get alerts => 'अलर्ट';

  @override
  String get orderNotifications => 'ऑर्डर सूचनाएं';

  @override
  String get orderNotificationsSub => 'आपके ऑर्डर के बारे में अपडेट';

  @override
  String get chatNotifications => 'चैट सूचनाएं';

  @override
  String get chatNotificationsSub => 'दुकानों और उपयोगकर्ताओं के सीधे संदेश';

  @override
  String get reelNotifications => 'रील सूचनाएं';

  @override
  String get reelNotificationsSub =>
      'आपके द्वारा फ़ॉलो किए जाने वाले चैनलों से नई रील्स';

  @override
  String get shopping => 'खरीदारी';

  @override
  String get productUpdates => 'उत्पाद अपडेट';

  @override
  String get productUpdatesSub => 'कीमतों में गिरावट और नए आगमन';

  @override
  String get shopUpdates => 'दुकान अपडेट';

  @override
  String get shopUpdatesSub => 'दुकानों से घोषणाएं';

  @override
  String get other => 'अन्य';

  @override
  String get promotions => 'प्रचार';

  @override
  String get promotionsSub => 'विशेष ऑफ़र और छूट';

  @override
  String get followersNotification => 'फ़ॉलोअर सूचनाएं';

  @override
  String get followersNotificationSub => 'जब कोई आपको फ़ॉलो करता है';

  @override
  String get adminMessages => 'एडमिन संदेश';

  @override
  String get adminMessagesSub => 'Dhondoo To से महत्वपूर्ण अपडेट';

  @override
  String get markAsRead => 'पढ़ा हुआ मान लें';

  @override
  String get total => 'कुल';

  @override
  String get comments => 'टिप्पणियाँ';

  @override
  String get noCommentsYet => 'रील के लिए टिप्पणियाँ यहाँ दिखाई देंगी';

  @override
  String get failedToPostReel => 'रील पोस्ट करने में विफल';

  @override
  String get selectVideo => 'वीडियो चुनें';

  @override
  String get thumbnail => 'थंबनेल';

  @override
  String get writeCaption => 'कैप्शन लिखें...';

  @override
  String get category => 'श्रेणी';

  @override
  String get share => 'साझा करें';

  @override
  String get noShareOptions => 'साझा करने के विकल्प यहाँ दिखाई देंगी';

  @override
  String get reelLinkCopied => 'रील लिंक क्लिपबोर्ड पर कॉपी किया गया!';

  @override
  String get linkCopied => 'लिंक कॉपी किया गया!';

  @override
  String get logoUpdated => 'लोगो सफलतापूर्वक अपडेट किया गया';

  @override
  String failedToUpdateLogo(String error) {
    return 'लोगो अपडेट करने में विफल: $error';
  }

  @override
  String get bannerUpdated => 'बैनर सफलतापूर्वक अपडेट किया गया';

  @override
  String failedToUpdateBanner(String error) {
    return 'बैनर अपडेट करने में विफल: $error';
  }

  @override
  String get themeModeSystem => 'थीम मोड सिस्टम सेटिंग्स का पालन करता है';

  @override
  String errorLoadingAccount(String error) {
    return 'खाता लोड करने में त्रुटि: $error';
  }

  @override
  String failedToUpdateEmail(String error) {
    return 'ईमेल अपडेट करने में विफल: $error';
  }

  @override
  String get confirmDeleteAccount =>
      'क्या आप वाकई अपना खाता हटाना चाहते हैं? यह कार्रवाई स्थायी है और इसे पूर्ववत नहीं किया जा सकता है।';

  @override
  String get createShopFirst => 'पहले आपको अपनी दुकान बनानी होगी';

  @override
  String get fillRequiredFields => 'आवश्यक फ़ील्ड भरें';

  @override
  String get productImages => 'उत्पाद छवियां';

  @override
  String get videoAndCaptionRequired => 'वीडियो और कैप्शन आवश्यक हैं';

  @override
  String get mediaAssets => 'मीडिया संपत्तियां';

  @override
  String get locationPermissionRequired =>
      'दुकान बनाने के लिए कृपया स्थान पहुंच की अनुमति दें';

  @override
  String get shopDetails => 'दुकान का विवरण';

  @override
  String get addressInformation => 'पते की जानकारी';

  @override
  String get operationalSettings => 'परिचालन सेटिंग्स';

  @override
  String get open => 'खुला';

  @override
  String get closed => 'बंद';

  @override
  String get autoTimeBased => 'ऑटो (समय आधारित)';

  @override
  String get acceptingOrders => 'ऑर्डर स्वीकार करना';

  @override
  String get allowPlaceOrders => 'ग्राहकों को ऑर्डर देने की अनुमति दें';

  @override
  String get autoMode => 'ऑटो मोड';

  @override
  String get autoModeDescription => 'समय के आधार पर खोलें/बंद करें';

  @override
  String get location => 'स्थान';

  @override
  String get moreFromThisShop => 'इस दुकान से और';

  @override
  String get noOtherItems => 'कोई अन्य आइटम नहीं।';

  @override
  String get storeClosedOrderingDisabled =>
      'ऑर्डर देना अक्षम है। दुकान बंद है।';

  @override
  String get moreFromThisProvider => 'इस प्रदाता से और';

  @override
  String get noDescription => 'कोई विवरण नहीं दिया गया।';

  @override
  String get description => 'विवरण';

  @override
  String get myShopQr => 'मेरी दुकान का QR';

  @override
  String get myOrdersBuying => 'मेरे ऑर्डर (खरीद)';

  @override
  String get yourOrdersSelling => 'आपके ऑर्डर (बिक्री)';

  @override
  String get noOrdersReceived => 'अभी तक कोई ऑर्डर नहीं मिला है।';

  @override
  String get noOrdersYet => 'आपका अभी तक कोई ऑर्डर नहीं है।';

  @override
  String get seller => 'विक्रेता';

  @override
  String get customer => 'ग्राहक';

  @override
  String get orderRequested => 'अनुरोधित';

  @override
  String get orderAccepted => 'स्वीकृत';

  @override
  String get orderPreparing => 'तैयार किया जा रहा है';

  @override
  String get orderReady => 'वितरण के लिए तैयार';

  @override
  String get orderDelivered => 'डिलीवर किया गया';

  @override
  String get orderCancelled => 'रद्द कर दिया गया';

  @override
  String get orderRejected => 'अस्वीकार कर दिया गया';

  @override
  String qrCodeSaved(String path) {
    return 'QR कोड $path में सहेजा गया';
  }

  @override
  String get download => 'डाउनलोड';

  @override
  String get createListManually => 'मैन्युअल रूप से सूची बनाएं';

  @override
  String get productNameExample => 'जैसे: दूध';

  @override
  String get unitExample => 'जैसे: किग्रा, पीसी, पैकेट';

  @override
  String get unitKg => 'किग्रा';

  @override
  String get unitGm => 'ग्राम';

  @override
  String get unitMl => 'मिली';

  @override
  String get unitLtr => 'लीटर';

  @override
  String get unitPcs => 'पीस';

  @override
  String get unitPkt => 'पैकेट';

  @override
  String get noItemsAddedYet => 'अभी तक कोई आइटम नहीं जोड़ा गया';

  @override
  String get confirmList => 'सूची की पुष्टि करें';

  @override
  String get reviewList => 'सूची की समीक्षा करें';

  @override
  String get reviews => 'समीक्षाएं';

  @override
  String get noReviewsYet =>
      'अभी तक कोई समीक्षा नहीं। अपने विचार साझा करने वाले पहले व्यक्ति बनें!';

  @override
  String get writeReview => 'समीक्षा लिखें';

  @override
  String get shareExperience => 'अपने अनुभव साझा करें...';

  @override
  String get submitReview => 'समीक्षा सबमिट करें';

  @override
  String get submitReport => 'रिपोर्ट सबमिट करें';

  @override
  String get testKey => 'परीक्षण';

  @override
  String get reviewSubmitted => 'समीक्षा सबमिट की गई!';

  @override
  String get anonymous => 'अनाम';

  @override
  String get matchingProducts => 'मिलान वाले उत्पाद';

  @override
  String get noItemsInList => 'आपकी सूची में कोई आइटम नहीं है';

  @override
  String get noMatchesFoundNearby => 'आस-पास कोई मिलान नहीं मिला';

  @override
  String shareProductText(String title, String price) {
    return 'Dhondoo To पर ₹$price में यह $title देखें!';
  }

  @override
  String get pleaseLoginToComment => 'कृपया टिप्पणी करने के लिए लॉगिन करें';

  @override
  String get addComment => 'एक टिप्पणी जोड़ें...';

  @override
  String get noCommentsYetBeFirst =>
      'अभी तक कोई टिप्पणी नहीं। टिप्पणी करने वाले पहले व्यक्ति बनें!';

  @override
  String get review => 'समीक्षा';

  @override
  String get report => 'रिपोर्ट';

  @override
  String get addToCart => 'कार्ट में जोड़ें';

  @override
  String bookingDisabledStoreClosed(String status) {
    return 'ऑर्डर देना अक्षम है। दुकान वर्तमान में $status है';
  }

  @override
  String get stockStatus => 'स्टॉक स्थिति';

  @override
  String get visibility => 'दृश्यता';

  @override
  String get orderType => 'ऑर्डर प्रकार';

  @override
  String get quality => 'गुणवत्ता';

  @override
  String get available => 'उपलब्ध';

  @override
  String get lowStock => 'कम स्टॉक';

  @override
  String get outOfStock => 'स्टॉक खत्म';

  @override
  String get public => 'सार्वजनिक';

  @override
  String get private => 'निजी';

  @override
  String get hidden => 'छिपा हुआ';

  @override
  String get preOrder => 'प्री-ऑर्डर';

  @override
  String get standard => 'मानक';

  @override
  String get premium => 'प्रीमियम';

  @override
  String get luxury => 'लक्जरी';

  @override
  String get recommended => 'अनुशंसित';

  @override
  String get new_badge => 'नया';

  @override
  String get low_stock => 'कम स्टॉक';

  @override
  String get thisWeek => 'इस सप्ताह';

  @override
  String get older => 'पुराने';

  @override
  String get messageDeleted => 'संदेश हटा दिया गया';

  @override
  String get english => 'अंग्रेजी';

  @override
  String get hindi => 'हिंदी';

  @override
  String get bengali => 'बंगाली';

  @override
  String get marathi => 'मराठी';

  @override
  String get tamil => 'तमिल';

  @override
  String get telugu => 'तेलुगु';

  @override
  String get kannada => 'कन्नड़';

  @override
  String get malayalam => 'मलयालम';

  @override
  String get gujarati => 'गुजराती';

  @override
  String get punjabi => 'पंजाबी';

  @override
  String get odia => 'ओडिया';

  @override
  String get assamese => 'असमिया';

  @override
  String get suspended => 'निलंबित';

  @override
  String get underReview => 'समीक्षाधीन';

  @override
  String get toggleTheme => 'थीम बदलें';

  @override
  String deleteConfirmation(String type) {
    return 'क्या आप वाकई इस $type को हटाना चाहते हैं?';
  }

  @override
  String get village => 'गाँव';

  @override
  String get block => 'ब्लॉक';

  @override
  String get district => 'जिला';

  @override
  String get state => 'राज्य';

  @override
  String get country => 'देश';

  @override
  String get pincode => 'पिनकोड';

  @override
  String get mobileNumber => 'मोबाइल नंबर';

  @override
  String get businessEmail => 'व्यापार ईमेल';

  @override
  String get manualOverrideStatus => 'मैन्युअल ओवरराइड स्थिति';

  @override
  String get updateShop => 'दुकान अपडेट करें';

  @override
  String get shopUpdated => 'दुकान सफलतापूर्वक अपडेट की गई!';

  @override
  String get shopCreated => 'दुकान सफलतापूर्वक बनाई गई!';

  @override
  String get locationNotDetected => 'स्थान का पता नहीं चला';

  @override
  String coordinates(Object lat, Object lng) {
    return 'निर्देशांक: $lat, $lng';
  }

  @override
  String get you => 'आप';

  @override
  String get newUser => 'नए उपयोगकर्ता?';

  @override
  String get newToLocato => 'Dhondoo To में नए हैं?';

  @override
  String get like => 'पसंद करें';

  @override
  String get product => 'उत्पाद';

  @override
  String get service => 'सेवा';

  @override
  String get reasonSpam => 'स्पैम';

  @override
  String get reasonFakeInfo => 'गलत जानकारी';

  @override
  String get reasonHarassment => 'उत्पीड़न';

  @override
  String get reasonAbuse => 'गाली-गलौज';

  @override
  String get reasonCopyright => 'कॉपीराइट';

  @override
  String get reasonAdultContent => 'वयस्क सामग्री';

  @override
  String get reasonViolence => 'हिंसा';

  @override
  String get reasonOther => 'अन्य';

  @override
  String get ocrLanguage => 'OCR भाषा';

  @override
  String get fromCamera => 'कैमरे से';

  @override
  String get fromGallery => 'गैलरी से';

  @override
  String get testCameraCapture => 'CamerAwesome फोटो कैप्चर का परीक्षण करें';

  @override
  String get testVideoRecording =>
      'CamerAwesome वीडियो रिकॉर्डिंग का परीक्षण करें';

  @override
  String get testImagePicking => 'गैलरी से छवि चुनने का परीक्षण करें';

  @override
  String get testVideoPicking => 'गैलरी से वीडियो चुनने का परीक्षण करें';

  @override
  String get testCloudinaryUpload =>
      'Cloudinary पर मीडिया अपलोड का परीक्षण करें';

  @override
  String get checkPermissionsInfo => 'अनुमतियाँ और उपकरण जानकारी जांचें';

  @override
  String get books => 'पुस्तकें';

  @override
  String get toys => 'खिलौने';

  @override
  String get stationery => 'स्टेशनरी';

  @override
  String get hardware => 'हार्डवेयर';

  @override
  String get electricals => 'इलेक्ट्रिकल्स';

  @override
  String get petSupplies => 'पालतू जानवरों की आपूर्ति';

  @override
  String get sports => 'खेल';

  @override
  String get beauty => 'सौंदर्य';

  @override
  String get health => 'स्वास्थ्य';

  @override
  String get jewelry => 'आभूषण';

  @override
  String get automotive => 'ऑटोमोटिव';

  @override
  String get furniture => 'फर्नीचर';

  @override
  String get mobilePhones => 'मोबाइल फोन';

  @override
  String get laptops => 'लैपटॉप';

  @override
  String get fileName => 'फ़ाइल का नाम';

  @override
  String get filePath => 'फ़ाइल पथ';

  @override
  String get fileSize => 'फ़ाइल का आकार';

  @override
  String get captureTime => 'कैप्चर का समय';

  @override
  String get resolution => 'रिजॉल्यूशन';

  @override
  String get unknown => 'अज्ञात';

  @override
  String get pickVideo => 'वीडियो चुनें';

  @override
  String get pickImage => 'छवि चुनें';

  @override
  String get sentImage => 'एक छवि भेजी गई';

  @override
  String get sentVideo => 'एक वीडियो भेजा गया';

  @override
  String get photo => 'फोटो';

  @override
  String get video => 'वीडियो';

  @override
  String get pleaseLoginToUpdateLocation =>
      'स्थान अपडेट करने के लिए कृपया लॉगिन करें';

  @override
  String get couldNotGetLocation => 'वर्तमान स्थान प्राप्त नहीं किया जा सका';

  @override
  String get pending => 'लंबित';

  @override
  String get active => 'सक्रिय';

  @override
  String get inactive => 'निष्क्रिय';

  @override
  String get approved => 'अनुमोदित';

  @override
  String get rejected => 'अस्वीकृत';

  @override
  String get sessionExpiredMessage =>
      'आपका सत्र समाप्त हो गया है। कृपया जारी रखने के लिए फिर से लॉग इन करें।';

  @override
  String get appRecoveredFromCrash => 'ऐप एक अप्रत्याशित त्रुटि से उबर गया है।';

  @override
  String get call => 'कॉल करें';

  @override
  String shareLocationText(String url) {
    return 'यह स्थान देखें: $url';
  }

  @override
  String shareProfileText(String name, String id) {
    return 'Dhondoo To पर $name के साथ चैट करें! आईडी: $id';
  }

  @override
  String get status => 'स्थिति';

  @override
  String get success => 'सफल';

  @override
  String get failed => 'विफल';

  @override
  String get seconds => 'सेकंड';

  @override
  String get account => 'खाता';

  @override
  String get preferences => 'प्राथमिकताएं';

  @override
  String get support => 'सहायता';

  @override
  String get helpSupport => 'मदद और सहायता';

  @override
  String get dangerZone => 'खतरा क्षेत्र';

  @override
  String get admin => 'एडमिन';

  @override
  String get general => 'सामान्य';

  @override
  String get beFirstInArea =>
      'अपने इलाके में अपनी दुकान ऑनलाइन ले जाने वाले पहले व्यक्ति बनें!';

  @override
  String get promoteWithReels =>
      'ग्राहक आकर्षित करने के लिए रील्स बनाएं और अपनी दुकान का प्रचार करें!';

  @override
  String get addFirstProductHook =>
      'बिक्री शुरू करने के लिए अपना पहला उत्पाद जोड़ें!';

  @override
  String get addFirstServiceHook =>
      'अपनी सेवाएं प्रदान करने के लिए अपनी पहली सेवा जोड़ें!';

  @override
  String get watchGuide => 'गाइड देखें';

  @override
  String get createShopNow => 'अभी दुकान बनाएं';

  @override
  String get analytics => 'एनालिटिक्स';

  @override
  String get totalRevenue => 'कुल राजस्व';

  @override
  String get totalOrders => 'कुल ऑर्डर';

  @override
  String get productsSold => 'बेचे गए उत्पाद';

  @override
  String get servicesBooked => 'बुक की गई सेवाएं';

  @override
  String get last7Days => 'पिछले 7 दिन';

  @override
  String get last30Days => 'पिछले 30 दिन';

  @override
  String get thisMonth => 'इस महीने';

  @override
  String get lastMonth => 'पिछले महीने';

  @override
  String get noSalesFound => 'कोई बिक्री नहीं मिली';

  @override
  String get noSalesFoundDescription =>
      'ग्राहकों द्वारा ऑर्डर देने के बाद बिक्री यहाँ दिखाई देगी।';

  @override
  String get createShopToAccessAnalytics =>
      'एनालिटिक्स देखने के लिए एक दुकान बनाएं।';

  @override
  String get filter => 'फ़िल्टर';

  @override
  String get calculator => 'कैलकुलेटर';

  @override
  String get fullName => 'पूरा नाम';

  @override
  String get managePaymentMethods => 'भुगतान के तरीके और QR प्रबंधित करें';

  @override
  String get shopUpiId => 'दुकान UPI आईडी / VPA';

  @override
  String get payViaUpiApp => 'GPay / PhonePe / Paytm से भुगतान करें ⚡';

  @override
  String get copyUpiId => 'कॉपी करें';

  @override
  String upiIdCopied(String upi) {
    return 'UPI आईडी कॉपी की गई: $upi! 📋';
  }

  @override
  String get scanShopQrCode => 'या दुकान का QR कोड स्कैन करें 📷';

  @override
  String get paymentNotesInstructions =>
      'ग्राहकों के लिए भुगतान नोट और निर्देश';

  @override
  String get savePaymentDetails => 'भुगतान विवरण सहेजें';

  @override
  String get bookCourierDispatch => 'पार्सल बुक करें / ऑर्डर भेजें 🛵';

  @override
  String get openInGoogleMaps => 'Google Maps / Uber में खोलें 🗺️';

  @override
  String get customerDeliveryLocation => 'ग्राहक का डिलीवरी स्थान';

  @override
  String get confirmDispatchNotifyCustomer =>
      'डिस्पैच की पुष्टि करें और ग्राहक को सूचित करें 🛵';

  @override
  String get payShopViaQrUpi => 'QR / UPI ऐप से दुकान को भुगतान करें ⚡';

  @override
  String get urdu => 'उर्दू';

  @override
  String get autoDetectLanguage => 'स्थान से भाषा स्वतः पहचानें 🌐';

  @override
  String get autoDetectLanguageSub =>
      'अपने GPS स्थान का उपयोग करके क्षेत्रीय भाषा स्वतः चुनें';

  @override
  String get manageBusiness => 'व्यापार प्रबंधित करें';

  @override
  String get createBusiness => 'व्यापार बनाएं';

  @override
  String get authRequired => 'लॉगिन आवश्यक है';

  @override
  String get loginToViewOrders =>
      'अपने ऑर्डर देखने और खरीदारी का इतिहास ट्रैक करने के लिए कृपया लॉगिन करें।';

  @override
  String get loginToViewCart =>
      'अपना शॉपिंग कार्ट देखने, आइटम जोड़ने और ऑर्डर देने के लिए कृपया लॉगिन करें।';

  @override
  String get loginRegisterBtn => 'लॉगिन / रजिस्टर करें';

  @override
  String get termsOfService => 'सेवा की शर्तें';

  @override
  String get privacyPolicy => 'गोपनीयता नीति';

  @override
  String get readPrivacyPolicy => 'गोपनीयता नीति पढ़ें';

  @override
  String get viewTermsOfService => 'सेवा की शर्तें देखें';

  @override
  String get acknowledgeAndClose => 'स्वीकार करें और बंद करें';

  @override
  String get iAgreeToThe => 'मैं सहमत हूँ ';

  @override
  String get andWord => ' और ';

  @override
  String get acceptTermsPrivacyError =>
      'आगे बढ़ने के लिए कृपया सेवा की शर्तें और गोपनीयता नीति स्वीकार करें।';

  @override
  String get governedUnderIndianLaw => 'भारत के कानूनों के अधीन';

  @override
  String get dpdpaCompliantBadge => 'DPDPA 2023 और IT नियम 2021 के अनुरूप';

  @override
  String get effectiveDateLabel => 'प्रभावी तिथि: नवंबर 2026';

  @override
  String get lastUpdatedLabel => 'अंतिम अपडेट: 30 नवंबर 2026';

  @override
  String get jurisdictionLabel => 'अधिकार क्षेत्र: भारत गणराज्य';

  @override
  String get allRightsReservedFooter =>
      '© 2026 Dhondoo To। सर्वाधिकार सुरक्षित।';

  @override
  String get channelChatName => 'चैट संदेश';

  @override
  String get channelChatDesc => 'रीयल-टाइम डायरेक्ट चैट संदेश';

  @override
  String get channelOrdersName => 'ऑर्डर';

  @override
  String get channelOrdersDesc => 'ऑर्डर की स्थिति और अपडेट';

  @override
  String get channelShopUpdatesName => 'दुकान अपडेट';

  @override
  String get channelShopUpdatesDesc => 'दुकान की स्थिति और घोषणाएं';

  @override
  String get channelProductUpdatesName => 'उत्पाद अपडेट';

  @override
  String get channelProductUpdatesDesc => 'नए उत्पाद, स्टॉक अपडेट और ऑफर';

  @override
  String get channelServiceUpdatesName => 'सेवा अपडेट';

  @override
  String get channelServiceUpdatesDesc => 'नई सेवाएं और उपलब्धता अपडेट';

  @override
  String get channelReelUpdatesName => 'रील अपडेट';

  @override
  String get channelReelUpdatesDesc => 'नई रील्स और फ़ीचर्ड वीडियो अपडेट';

  @override
  String get channelFollowUpdatesName => 'फ़ॉलो अपडेट';

  @override
  String get channelFollowUpdatesDesc => 'नए फ़ॉलोअर्स और सोशल गतिविधि';

  @override
  String get channelGeneralUpdatesName => 'सामान्य अपडेट';

  @override
  String get channelGeneralUpdatesDesc => 'ऐप सूचनाएं और घोषणाएं';

  @override
  String brandBulletTime(String time) {
    return 'Dhondoo To • $time';
  }

  @override
  String get userNotLoggedIn => 'उपयोगकर्ता लॉग इन नहीं है';

  @override
  String get shopIdRequiredUpdateOrder =>
      'ऑर्डर की स्थिति अपडेट करने के लिए दुकान ID आवश्यक है';

  @override
  String get invalidResponseFormat => 'अमान्य प्रतिक्रिया प्रारूप';

  @override
  String get otpVerificationFailed => 'OTP सत्यापन विफल';

  @override
  String get failedToSendOtp => 'OTP भेजने में विफल';

  @override
  String get passwordResetFailed => 'पासवर्ड रीसेट विफल';

  @override
  String get googleUserDetailsFailed =>
      'Google से उपयोगकर्ता विवरण प्राप्त करने में विफल';

  @override
  String get firebaseIdTokenFailed => 'Firebase ID टोकन प्राप्त करने में विफल';

  @override
  String get googleAuthFailed => 'Google प्रमाणीकरण विफल';

  @override
  String get failedToChangeEmail => 'ईमेल बदलने में विफल';

  @override
  String get failedToDeleteAccount => 'खाता हटाने में विफल';

  @override
  String get startupCheckingInternet => 'इंटरनेट जांच रहा है...';

  @override
  String get startupNoInternet => 'कोई इंटरनेट कनेक्शन नहीं';

  @override
  String get startupAuthenticating => 'प्रमाणीकरण हो रहा है...';

  @override
  String get startupCheckingPermissions => 'अनुमतियाँ जांच रहा है...';

  @override
  String get startupLoadingSystem => 'सिस्टम डेटा लोड हो रहा है...';

  @override
  String get startupPreparingMarketplace => 'बाज़ार तैयार हो रहा है...';

  @override
  String get startupLoadingProfile => 'प्रोफ़ाइल लोड हो रही है...';

  @override
  String get startupAlmostReady => 'लगभग तैयार है...';

  @override
  String get installPwaTitle => 'Dhondoo To वेब ऐप इंस्टॉल करें';

  @override
  String get installPwaSubtitle =>
      'तेज़, फ़ुलस्क्रीन एक्सेस के लिए होम स्क्रीन पर जोड़ें';

  @override
  String get installBtn => 'इंस्टॉल करें';

  @override
  String get serverUnreachableRetrying =>
      'सर्वर अभी उपलब्ध नहीं है। पुनः प्रयास कर रहा है...';

  @override
  String get newWebsiteDeploymentTitle => 'नया वेबसाइट अपडेट उपलब्ध है!';

  @override
  String deploymentCommitsCompare(String current, String latest) {
    return 'वर्तमान: $current → नवीनतम: $latest';
  }

  @override
  String get moveToLatestDeployment => 'नवीनतम संस्करण पर जाएँ';

  @override
  String get selectLocation => 'स्थान चुनें';

  @override
  String get confirmLocation => 'स्थान की पुष्टि करें';

  @override
  String pincodeLabel(String pincode) {
    return 'पिनकोड $pincode';
  }

  @override
  String get currentGpsLocation => 'वर्तमान GPS स्थान';

  @override
  String get changeBtn => 'बदलें';

  @override
  String get pinpointExactLocation => 'सटीक स्थान चुनें';

  @override
  String get confirmExactPin => 'सटीक पिन की पुष्टि करें';

  @override
  String get gpsSignalUnavailable => 'GPS सिग्नल उपलब्ध नहीं है';

  @override
  String get gpsHardwareDisabledMsg =>
      'डिवाइस का GPS बंद या ब्लॉक है। कृपया सेटिंग्स में लोकेशन सेवाएं चालू करें, या ऊपर खोज बार में अपना पिनकोड / शहर टाइप करें।';

  @override
  String get searchAreaExample => 'जैसे 110001 या जयपुर';

  @override
  String get searchArea => 'क्षेत्र खोजें';

  @override
  String get closeLocationMap => 'स्थान मानचित्र बंद करें';

  @override
  String get satelliteOn => 'सैटेलाइट चालू';

  @override
  String get satellite => 'सैटेलाइट';

  @override
  String get moveMapToPlacePin => 'पिन रखने के लिए मैप को घुमाएं';

  @override
  String get exactShopAreaPin => 'दुकान / क्षेत्र का सटीक पिन';

  @override
  String get searchLocationHint =>
      '6 अंकों का पिनकोड, शहर या लैंडमार्क टाइप करें...';

  @override
  String get liveGpsChip => '📍 लाइव GPS';

  @override
  String get enterPincodeChip => '📮 पिनकोड दर्ज करें';

  @override
  String get cityDelhiNcr => 'दिल्ली NCR';

  @override
  String get cityMumbai => 'मुंबई';

  @override
  String get cityBengaluru => 'बेंगलुरु';

  @override
  String get cityKolkata => 'कोलकाता';

  @override
  String get cityChennai => 'चेन्नई';

  @override
  String get cityHyderabad => 'हैदराबाद';

  @override
  String get cityPune => 'पुणे';

  @override
  String get cityJaipur => 'जयपुर';

  @override
  String get mapDragGuidance =>
      'अपने क्षेत्र या दुकान पर लाल पिन लगाने के लिए मैप को खींचें। इमारतों को पहचानने के लिए सैटेलाइट व्यू का उपयोग करें।';

  @override
  String get mapTileSlowWarning =>
      'नेटवर्क धीमा है — सैटेलाइट मानचित्र लोड हो रहा है। आप पिन को स्वतंत्र रूप से घुमा सकते हैं!';

  @override
  String get zoomIn => 'ज़ूम इन';

  @override
  String get zoomOut => 'ज़ूम आउट';

  @override
  String get recenterToLiveGps => 'लाइव GPS पर केंद्रित करें';

  @override
  String get useAutoGps => 'ऑटो GPS का उपयोग करें';

  @override
  String get detectingExactAddress => 'सटीक पता खोजा जा रहा है...';

  @override
  String get pinnedMapLocation => 'पिन किया गया मानचित्र स्थान';

  @override
  String get dragMapOrSearchHint => 'ऊपर अपना क्षेत्र खोजें या मैप खींचें';

  @override
  String get adjustImage => 'छवि समायोजित करें';

  @override
  String get adjustImageSub =>
      'फ़्रेम के भीतर छवि को समायोजित करें। जो दिख रहा है वही स्पष्टता के साथ क्रॉप होगा।';

  @override
  String get adjustLogoCircle => 'गोले में लोगो समायोजित करें';

  @override
  String get adjustLogoCircleSub =>
      'गोले के अंदर लोगो रखें। आपकी दुकान प्रोफ़ाइल के लिए गोल हिस्सा साफ़ काटा जाएगा।';

  @override
  String get adjustShopBanner => 'दुकान बैनर समायोजित करें (16:9)';

  @override
  String get adjustShopBannerSub =>
      'सभी स्क्रीन पर स्पष्ट दिखने के लिए 16:9 फ़्रेम में अपना बैनर रखें।';

  @override
  String get adjustReelCover => 'रील कवर समायोजित करें (9:16)';

  @override
  String get adjustReelCoverSub =>
      'रील पूर्वावलोकन के लिए 9:16 फ़्रेम में वर्टिकल कवर रखें।';

  @override
  String get adjustSquare => 'वर्ग में समायोजित करें (1:1)';

  @override
  String get adjustSquareSub =>
      'चौकोर बॉक्स में छवि रखें। जो आप देखते हैं वही कटकर अपलोड होगा।';

  @override
  String get croppingProgress => 'क्रॉप हो रहा है...';

  @override
  String get cropAndConfirm => 'क्रॉप और पुष्टि करें';

  @override
  String get selectDiscoveryLocation => 'खोज स्थान चुनें';

  @override
  String get searchAroundThisPin => 'इस पिन के आस-पास खोजें';

  @override
  String get pinAreaPincodeOnMap => 'मैप पर क्षेत्र / पिनकोड पिन करें';

  @override
  String get close => 'बंद करें';

  @override
  String get pleaseLoginToContinue => 'जारी रखने के लिए कृपया लॉगिन करें';

  @override
  String get cameraNotAccessible => 'कैमरा डिवाइस उपलब्ध नहीं है';

  @override
  String get cameraPermissionDeniedBrowser =>
      'कैमरा अनुमति अस्वीकार कर दी गई थी। कृपया ब्राउज़र सेटिंग्स में कैमरा एक्सेस की अनुमति दें।';

  @override
  String couldNotConnectCamera(String error) {
    return 'कैमरे से कनेक्ट नहीं हो सका: $error';
  }

  @override
  String get tryAgain => 'पुनः प्रयास करें';

  @override
  String get orDivider => 'या';

  @override
  String get continueWithGoogle => 'Google के साथ जारी रखें';

  @override
  String get accountVerifiedSuccess =>
      'खाता सफलतापूर्वक सत्यापित हो गया! कृपया लॉगिन करें।';

  @override
  String get deploymentSystemVersion => 'डिप्लॉयमेंट और सिस्टम संस्करण';

  @override
  String get checkForUpdates => 'अपडेट जांचें';

  @override
  String get developerOptions => 'डेवलपर विकल्प';

  @override
  String get updateAvailableTitle => 'अपडेट उपलब्ध है 🚀';

  @override
  String get updateAvailableBody =>
      'नया संस्करण तैयार है। नवीनतम सुविधाओं और सुधारों के लिए अभी अपडेट करें।';

  @override
  String get later => 'बाद में';

  @override
  String get updateNow => 'अभी अपडेट करें';

  @override
  String get runningLatestVersion => 'आप नवीनतम संस्करण चला रहे हैं!';

  @override
  String get newDeploymentAvailable => 'नया अपडेट उपलब्ध है';

  @override
  String get latestDeploymentActive => 'नवीनतम संस्करण सक्रिय है';

  @override
  String runningCommitLabel(String commit) {
    return 'वर्तमान कमिट: $commit';
  }

  @override
  String get checkDeploymentUpdatesTooltip => 'डिप्लॉयमेंट अपडेट जांचें';

  @override
  String get olderCommitBuildNotice => 'आप एक पुराना बिल्ड चला रहे हैं।';

  @override
  String commitComparisonLines(String current, String latest) {
    return 'वर्तमान कमिट: $current\nनवीनतम कमिट: $latest';
  }

  @override
  String get latestCommitActiveDesc =>
      'आपका ऐप/वेबसाइट नवीनतम संस्करण पर चल रहा है।';

  @override
  String versionBuildLabel(String version, String build) {
    return 'संस्करण $version ($build)';
  }

  @override
  String commitHashLabel(String commit) {
    return 'कमिट: $commit';
  }

  @override
  String latestServerCommitLabel(String commit) {
    return 'नवीनतम सर्वर कमिट: $commit';
  }

  @override
  String buildDateLabel(String date) {
    return 'बिल्ड दिनांक: $date';
  }

  @override
  String environmentLabel(String env) {
    return 'वातावरण: $env';
  }

  @override
  String get detectingGpsLanguage =>
      'GPS स्थान खोजा जा रहा है और क्षेत्रीय भाषा अपडेट की जा रही है... 🌐';

  @override
  String exactDeliveryGpsCaptured(int accuracy) {
    return 'सटीक डिलीवरी GPS कैप्चर हो गया (±${accuracy}m) 📍';
  }

  @override
  String get gpsWeakTapPin =>
      'GPS कमजोर/बंद है। अपना सटीक डिलीवरी स्थान चुनने के लिए मैप पिन आइकन पर टैप करें।';

  @override
  String get backToExplore => 'एक्सप्लोर पर वापस जाएँ';

  @override
  String get shopSubtotal => 'दुकान उप-योग:';

  @override
  String get homeDeliveryChip => 'होम डिलीवरी 🚗💨';

  @override
  String get selfPickupChip => 'सेल्फ़-पिकअप 🏪';

  @override
  String get itemsSubtotalLabel => 'आइटम उप-योग:';

  @override
  String get deliveryChargeLabel => 'डिलीवरी शुल्क';

  @override
  String get addedByShopkeeper => 'दुकानदार द्वारा जोड़ा गया';

  @override
  String get deliveryChargeConfirmNotice =>
      'डिलीवरी शुल्क दुकानदार द्वारा जोड़ा जाएगा। भुगतान से पहले कृपया पुष्टि करें।';

  @override
  String get itemsTotal => 'कुल आइटम';

  @override
  String get pinDeliveryLocationOnMap => 'मानचित्र पर डिलीवरी स्थान पिन करें';

  @override
  String get useCurrentGpsLocation => 'वर्तमान GPS स्थान का उपयोग करें';

  @override
  String get selfPickupSelectedNotice =>
      'सेल्फ़-पिकअप चुना गया: ऑर्डर लेने के लिए सीधे दुकान पर जाएं। कोई डिलीवरी शुल्क नहीं! 🏪';

  @override
  String get confirmAndPlaceOrderBtn => 'पुष्टि करें और ऑर्डर दें 🚗💨';

  @override
  String get placePickupOrderBtn => 'पिकअप ऑर्डर दें 🏪';

  @override
  String gpsPrefixCoords(String lat, String lng) {
    return 'GPS: $lat, $lng';
  }

  @override
  String get removeAttachment => 'अटैचमेंट हटाएँ';

  @override
  String unblockedUser(String name) {
    return '$name को अनब्लॉक किया गया';
  }

  @override
  String blockedUser(String name) {
    return '$name को ब्लॉक किया गया';
  }

  @override
  String blockUserQuestion(String name) {
    return '$name को ब्लॉक करें?';
  }

  @override
  String get blockedContactsNotice =>
      'ब्लॉक किए गए संपर्क अब आपको कॉल या संदेश नहीं भेज पाएंगे।';

  @override
  String get clearChatConfirm =>
      'क्या आप वाकई इस बातचीत के सभी संदेश साफ़ करना चाहते हैं?';

  @override
  String unblockUser(String name) {
    return '$name को अनब्लॉक करें';
  }

  @override
  String copiedPhoneClipboard(String phone) {
    return '$phone क्लिपबोर्ड पर कॉपी हो गया';
  }

  @override
  String get copyPhone => 'फ़ोन कॉपी करें';

  @override
  String muteNotificationsOn(String label) {
    return 'सूचनाएँ म्यूट करें (चालू)';
  }

  @override
  String muteNotificationsEnabled(String label) {
    return 'सूचना म्यूट करना सक्षम किया गया';
  }

  @override
  String muteNotificationsDisabled(String label) {
    return 'सूचना म्यूट करना अक्षम किया गया';
  }

  @override
  String get deleteChatConfirm =>
      'क्या आप वाकई इस बातचीत को हटाना चाहते हैं? आपकी चैट सूची से संदेश हट जाएंगे।';

  @override
  String get analyticsBetaNotice =>
      'एनालिटिक्स वर्तमान में बीटा संस्करण में है 🚀';

  @override
  String get createReceipt => 'रसीद बनाएं';

  @override
  String get feedSubtitleTagline => 'स्थानीय खरीदारी और रील्स खोज';

  @override
  String get updateGpsLocationTooltip => 'GPS स्थान अपडेट करें';

  @override
  String get yourLocation => 'आपका स्थान';

  @override
  String nearbyWithArea(String area) {
    return 'आस-पास ($area)';
  }

  @override
  String noShopsNearbyRadius(int radius) {
    return 'आपके स्थान के ${radius}km के भीतर कोई दुकान नहीं मिली';
  }

  @override
  String get expandSearchRadiusHint =>
      'खोज बढ़ाने के लिए ऊपर दूरी फ़िल्टर बढ़ाने का प्रयास करें।';

  @override
  String get checkBackLaterHint =>
      'बाद में जांचें या किसी अन्य क्षेत्र को खोजें।';

  @override
  String get noItemsFound => 'कोई आइटम नहीं मिला';

  @override
  String get tryAdjustingSearchOrCategory =>
      'अपनी खोज या श्रेणी बदलने का प्रयास करें';

  @override
  String get verifyYourBusiness => 'अपना व्यापार सत्यापित करें';

  @override
  String get loadingApplicationStatus => 'आवेदन की स्थिति लोड हो रही है...';

  @override
  String get getVerifiedBadgeDesc =>
      'Dhondoo To पर सत्यापित बैज, वीडियो प्रमाण और विश्वास प्राप्त करें';

  @override
  String get applicationSubmitted => 'आवेदन जमा हुआ';

  @override
  String get applicationSubmittedDesc =>
      'आगे बढ़ने के लिए व्यापार पंजीकरण या पहचान दस्तावेज़ अपलोड करें';

  @override
  String get documentsUnderReview => 'दस्तावेज़ समीक्षाधीन हैं';

  @override
  String get documentsUnderReviewDesc =>
      'हमारी टीम आपके दस्तावेज़ों की समीक्षा कर रही है (1–2 घंटे)';

  @override
  String get recordPremisesVideo => 'परिसर का वीडियो रिकॉर्ड करें';

  @override
  String get recordPremisesVideoDesc =>
      'दस्तावेज़ स्वीकृत! अंतिम स्वीकृति के लिए 30 सेकंड का दुकान/कार्यस्थल वीडियो रिकॉर्ड करें';

  @override
  String get videoUnderFinalReview => 'वीडियो अंतिम समीक्षाधीन';

  @override
  String get videoUnderFinalReviewDesc =>
      'हमारी टीम आपके परिसर के वीडियो की जांच कर रही है';

  @override
  String get verifiedBusinessStatus => 'सत्यापित व्यावसायिक स्थिति';

  @override
  String get verifiedBusinessStatusDesc =>
      'आधिकारिक Dhondoo To सत्यापन बैज और वीडियो प्रमाण सक्रिय!';

  @override
  String get reuploadRequired => 'पुनः अपलोड आवश्यक';

  @override
  String get reuploadRequiredDesc =>
      'कार्रवाई आवश्यक: कृपया अनुरोधित दस्तावेज़ या वीडियो पुनः अपलोड करें';

  @override
  String get verificationRejected => 'सत्यापन अस्वीकृत';

  @override
  String get verificationRejectedDesc =>
      'प्रतिक्रिया की समीक्षा करें और व्यापार सत्यापन के लिए पुनः आवेदन करें';

  @override
  String get subscriptionExpired => 'सदस्यता समाप्त';

  @override
  String get subscriptionExpiredDesc =>
      'अपना सत्यापन बैज पुनः सक्रिय करने के लिए योजना का नवीनीकरण करें';

  @override
  String get resumePrefix => 'जारी रखें: ';

  @override
  String get verificationLabel => 'सत्यापन';

  @override
  String get reuploadBadge => 'पुनः अपलोड';

  @override
  String get uploadDocsBadge => 'दस्तावेज़ अपलोड';

  @override
  String get recordVideoBadge => 'वीडियो रिकॉर्ड';

  @override
  String get inReviewBadge => 'समीक्षाधीन';

  @override
  String get viewStatusBadge => 'स्थिति देखें';

  @override
  String get verifyNowBadge => 'अभी सत्यापित करें';

  @override
  String businessStatusUpdated(String status) {
    return 'व्यापार स्थिति $status पर अपडेट की गई';
  }

  @override
  String failedToUpdateStatus(String error) {
    return 'स्थिति अपडेट करने में विफल: $error';
  }

  @override
  String errorWithColon(String error) {
    return 'त्रुटि: $error';
  }

  @override
  String get editBusinessInfo => 'व्यापार जानकारी संपादित करें';

  @override
  String get switchOrAddBusiness => 'व्यापार बदलें या जोड़ें';

  @override
  String get noBusinessRegistered => 'कोई व्यापार पंजीकृत नहीं';

  @override
  String get createShopPrompt =>
      'Dhondoo To पर बिक्री शुरू करने के लिए दुकान या सेवा प्रोफ़ाइल बनाएं';

  @override
  String get createBusinessNow => 'अभी व्यापार बनाएं';

  @override
  String get shopOperatingStatus => 'दुकान संचालन स्थिति';

  @override
  String get autoBasedOnTimings => 'ऑटो (समय के आधार पर)';

  @override
  String get openManuallyOpened => 'खुला (मैन्युअल रूप से खोला गया)';

  @override
  String get closedManuallyClosed => 'बंद (मैन्युअल रूप से बंद किया गया)';

  @override
  String get manualOverrideLabel => 'मैन्युअल ओवरराइड';

  @override
  String get openLabel => 'खुला';

  @override
  String get closedLabel => 'बंद';

  @override
  String get autoScheduleLabel => 'ऑटो शेड्यूल';

  @override
  String acceptingOrdersStatus(String status) {
    return 'ऑर्डर स्वीकार कर रहा है ($status)';
  }

  @override
  String autoTimingsValue(String open, String close) {
    return 'ऑटो ($open - $close)';
  }

  @override
  String get noPaymentQrNoteAdded => 'कोई भुगतान QR या नोट नहीं जोड़ा गया';

  @override
  String get socialMediaLinks => 'सोशल मीडिया लिंक';

  @override
  String socialLinksCount(int count) {
    return '$count लिंक जोड़े गए';
  }

  @override
  String get noSocialLinksAdded => 'कोई सोशल लिंक नहीं जोड़ा गया';

  @override
  String get createBillingReceipt => 'बिलिंग और रसीद बनाएं';

  @override
  String get createReceiptSubtitle =>
      'आधिकारिक बिल बनाएं, कुल गणना करें और ऑर्डर ट्रैक करें';

  @override
  String get viewDashboardAndOrders => 'डैशबोर्ड और ऑर्डर देखें';

  @override
  String get manageProductsAndServices =>
      'उत्पाद, सेवाएं और ऑर्डर प्रबंधित करें';

  @override
  String get businessInfoSaved => 'व्यापार जानकारी';

  @override
  String get businessNameLabel => 'व्यापार का नाम';

  @override
  String get typeLabel => 'प्रकार';

  @override
  String get slugLabel => 'स्लग';

  @override
  String get statusLabel => 'स्थिति:';

  @override
  String get changeProfileLogo => 'प्रोफ़ाइल लोगो बदलें';

  @override
  String get changeShopBanner => 'दुकान का बैनर बदलें (16:9)';

  @override
  String get deleteBusiness => 'व्यापार हटाएं';

  @override
  String get areYouSure => 'क्या आप सुनिश्चित हैं?';

  @override
  String deleteBusinessWarning(String name) {
    return 'यह \"$name\" और उससे जुड़े सभी उत्पादों, सेवाओं और रील्स को स्थायी रूप से हटा देगा। इसे पूर्ववत नहीं किया जा सकता।';
  }

  @override
  String get businessDeletedSuccess => 'व्यापार सफलतापूर्वक हटाया गया';

  @override
  String failedToDelete(String error) {
    return 'हटाने में विफल: $error';
  }

  @override
  String get primaryUpiRequiredForLink =>
      'लिंक से QR कोड बनाने के लिए कृपया पहले अपना प्राथमिक UPI ID दर्ज करें।';

  @override
  String get qrGeneratedFromUpi =>
      'आपकी UPI ID से QR कोड बन गया! अपलोड करने के लिए सहेजें पर टैप करें।';

  @override
  String failedToGenerateQr(String error) {
    return 'QR बनाने में विफल: $error';
  }

  @override
  String get qr1Uploaded => 'QR 1 सफलतापूर्वक अपलोड हो गया!';

  @override
  String get qr2Uploaded => 'QR 2 सफलतापूर्वक अपलोड हो गया!';

  @override
  String failedToUploadQr(String error) {
    return 'QR अपलोड करने में विफल: $error';
  }

  @override
  String get paymentDetailsSaved => 'भुगतान विवरण सफलतापूर्वक सहेजा गया! 💰';

  @override
  String failedToSavePayment(String error) {
    return 'भुगतान विवरण सहेजने में विफल: $error';
  }

  @override
  String get primaryQrLabel => 'प्राथमिक QR कोड';

  @override
  String get primaryQrTitle => 'प्राथमिक भुगतान QR समायोजित करें';

  @override
  String get secondaryQrTitle => 'द्वितीयक भुगतान QR समायोजित करें';

  @override
  String get upiIdInvalidAt =>
      'कृपया \"@\" वाली मान्य UPI ID दर्ज करें (जैसे name@okaxis)';

  @override
  String get paymentSetupHeaderDesc =>
      'ऑर्डर का भुगतान करते समय ग्राहक आपके अपलोड किए गए QR कोड और UPI ID देखेंगे।';

  @override
  String get primaryUpiRequiredHint => 'जैसे myshop@okicici या 9876543210@ybl';

  @override
  String get secondaryUpiOptionalLabel => 'द्वितीयक UPI ID (वैकल्पिक)';

  @override
  String get secondaryUpiHint => 'जैसे backup@paytm';

  @override
  String get qrCodesSectionTitle => 'भुगतान QR कोड (अधिकतम 2)';

  @override
  String get qr1Label => 'QR कोड 1 (प्राथमिक)';

  @override
  String get qr2Label => 'QR कोड 2 (बैकअप / वैकल्पिक)';

  @override
  String get generateFromUpiBtn => 'UPI से बनाएं';

  @override
  String get uploadQrBtn => 'QR अपलोड करें';

  @override
  String get paymentInstructionsHint =>
      'जैसे भुगतान के बाद चैट पर स्क्रीनशॉट भेजें, या कैश ऑन डिलीवरी के लिए कॉल करें।';

  @override
  String get socialLinksUpdated => 'सोशल लिंक अपडेट किए गए!';

  @override
  String failedToSaveSocialLinks(String error) {
    return 'सोशल मीडिया लिंक सहेजने में विफल: $error';
  }

  @override
  String get manageSocialLinks => 'सोशल लिंक प्रबंधित करें';

  @override
  String get socialLinksHeaderDesc =>
      'अपने दुकान पेज के नीचे सीधे लिंक दिखाने के लिए अपने सोशल प्रोफ़ाइल जोड़ें।';

  @override
  String get instagramProfileUrl => 'Instagram प्रोफ़ाइल URL';

  @override
  String get facebookPageUrl => 'Facebook पेज URL';

  @override
  String get youtubeChannelUrl => 'YouTube चैनल URL';

  @override
  String get whatsappNumberOrLink => 'WhatsApp नंबर / लिंक';

  @override
  String get whatsappHint => '10 अंकों का नंबर या https://wa.me/...';

  @override
  String get snapchatProfileUrl => 'Snapchat प्रोफ़ाइल URL';

  @override
  String get linkedinProfileUrl => 'LinkedIn प्रोफ़ाइल URL';

  @override
  String get emailAddress => 'ईमेल पता';

  @override
  String get emailHint => 'contact@yourshop.com';

  @override
  String get saveSocialLinksBtn => 'सोशल लिंक सहेजें';

  @override
  String get savingDots => 'सहेज रहा है...';

  @override
  String get qrCodeDownloaded => 'QR कोड डाउनलोड हो गया!';

  @override
  String failedToSaveQr(String error) {
    return 'QR सहेजने में विफल: $error';
  }

  @override
  String shareShopQrText(String name, String url) {
    return 'Dhondoo To पर $name को देखने के लिए स्कैन करें!\n$url';
  }

  @override
  String copiedProfileUrl(String url) {
    return '$url कॉपी हो गया';
  }

  @override
  String get verifiedMerchant => 'सत्यापित व्यापारी';

  @override
  String get scanQrToOpenShop => 'दुकान सीधे खोलने के लिए QR स्कैन करें';

  @override
  String get shareLink => 'लिंक साझा करें';

  @override
  String get saveQr => 'QR सहेजें';

  @override
  String get openShopUrl => 'दुकान URL खोलें';

  @override
  String get selectYourRole => 'अपनी भूमिका चुनें';

  @override
  String get roleCustomerTitle => 'ग्राहक';

  @override
  String get roleCustomerSubtitle => 'आस-पास की दुकानें देखें और सामान खरीदें';

  @override
  String get roleShopkeeperTitle => 'दुकानदार / व्यापार';

  @override
  String get roleShopkeeperSubtitle =>
      'अपनी डिजिटल दुकान बनाएं और प्रबंधित करें';

  @override
  String get businessTypeRetail => 'रिटेल स्टोर';

  @override
  String get businessTypeGrocery => 'किराना / ग्रोसरी';

  @override
  String get businessTypeRestaurant => 'रेस्टोरेंट / कैफ़े';

  @override
  String get businessTypePharmacy => 'फ़ार्मेसी / मेडिकल';

  @override
  String get businessTypeService => 'सेवा प्रदाता';

  @override
  String get businessTypeB2b => 'B2B आपूर्तिकर्ता / थोक';

  @override
  String get businessTypeOther => 'अन्य';

  @override
  String failedToPickBanner(String error) {
    return 'बैनर चुनने में विफल: $error';
  }

  @override
  String gpsAcquiredHighAccuracy(int accuracy) {
    return 'लाइव GPS प्राप्त हुआ (सटीकता: ±${accuracy}m)';
  }

  @override
  String get gpsWeakIndoorNotice =>
      'GPS कमजोर/इनडोर है। सैटेलाइट मैप पर सटीक स्थान चुनने के लिए \"मैप पर दुकान पिन करें\" पर टैप करें।';

  @override
  String failedToGetGps(String error) {
    return 'GPS स्थान प्राप्त करने में विफल: $error';
  }

  @override
  String failedToUploadBanner(String error) {
    return 'बैनर अपलोड करने में विफल: $error';
  }

  @override
  String get uploadShopBannerRequired =>
      'कृपया दुकान का बैनर अपलोड करें (16:9 लैंडस्केप)';

  @override
  String get selectLocationRequired =>
      'कृपया मैप पर अपनी दुकान का स्थान चुनें या लाइव GPS का उपयोग करें';

  @override
  String get shopUpdateRequestSubmitted =>
      'एडमिन समीक्षा के लिए दुकान अपडेट अनुरोध भेजा गया!';

  @override
  String failedToSaveShop(String error) {
    return 'दुकान सहेजने में विफल: $error';
  }

  @override
  String get locationAddressMismatch => 'स्थान और पते में असमानता';

  @override
  String get locationMismatchDesc =>
      'आपके द्वारा टाइप किया गया पता आपके चुने गए मैप पिन/GPS निर्देशांकों से मेल नहीं खाता।';

  @override
  String get editAddress => 'पता संपादित करें';

  @override
  String get movePinToAddress => 'पिन को पते पर ले जाएं';

  @override
  String get autoFillFromGps => 'GPS से स्वतः भरें';

  @override
  String get noticeTitle => 'सूचना';

  @override
  String get reviewBtn => 'समीक्षा करें';

  @override
  String get proceedBtn => 'आगे बढ़ें';

  @override
  String mismatchState(String expected, String entered) {
    return 'राज्य में अंतर: मैप पिन $expected में है, $entered में नहीं।';
  }

  @override
  String mismatchPincode(String expected, String entered) {
    return 'पिनकोड में अंतर: पिन स्थान PIN $expected है, $entered नहीं।';
  }

  @override
  String mismatchManualPinDrift(String expected, String entered) {
    return 'पिन स्थान ($expected) आपके टाइप किए गए पते ($entered) से मेल नहीं खाता। \"पिन को पते पर ले जाएं\" पर टैप करें या मैप पर पिन समायोजित करें।';
  }

  @override
  String mismatchDistanceCritical(String distance) {
    return 'पता आपके वर्तमान GPS स्थान से $distance km दूर है।';
  }

  @override
  String mismatchDistanceMinor(String distance) {
    return 'टाइप किया गया पता GPS पिन से ~$distance km दूर है। मैन्युअल पिन के साथ आगे बढ़ रहे हैं।';
  }

  @override
  String mismatchDistrict(String expected, String entered) {
    return 'जिला में अंतर: पिन $expected जिले में है, $entered में नहीं।';
  }

  @override
  String get uploadStorefrontBanner => 'दुकान बैनर अपलोड करें *';

  @override
  String get required16by9 => 'आवश्यक (16:9 लैंडस्केप)';

  @override
  String get shopBanner16by9 => 'दुकान बैनर (16:9) *';

  @override
  String get shopNameMin3 => 'दुकान का नाम कम से कम 3 अक्षरों का होना चाहिए';

  @override
  String get valid10DigitMobile => 'मान्य 10 अंकों का मोबाइल नंबर दर्ज करें';

  @override
  String get businessTypeRequired => 'व्यापार प्रकार *';

  @override
  String get shopLocationAndAddress => 'दुकान का स्थान और पता';

  @override
  String get autoDetectingAddress => 'पता स्वतः खोजा जा रहा है...';

  @override
  String get pincode6DigitsRequired => '6 अंकों का पिनकोड आवश्यक है';

  @override
  String get hideProductsWhenClosed => 'बंद होने पर उत्पाद छुपाएं';

  @override
  String get hideProductsWhenClosedSub =>
      'स्टोर की स्थिति CLOSED होने पर कैटलॉग छुपाएं।';

  @override
  String get exactMapPin => 'सटीक मैप पिन';

  @override
  String get gpsReady => 'GPS तैयार';

  @override
  String get refreshLiveGps => 'लाइव GPS रीफ़्रेश करें';

  @override
  String get indoorGpsWarning =>
      'इनडोर GPS थोड़ा खिसक सकता है। नीचे सैटेलाइट मैप पर अपनी दुकान का सटीक निशान जांचें।';

  @override
  String get pinpointShopOnMap => 'मैप पर दुकान पिन करें (सैटेलाइट)';

  @override
  String get adjustExactPinOnMap => 'मैप पर सटीक पिन समायोजित करें (सैटेलाइट)';

  @override
  String get verifyingLocation => 'स्थान सत्यापित हो रहा है...';

  @override
  String get savingShop => 'दुकान सहेजी जा रही है...';

  @override
  String get editModeReviewNotice =>
      'विवरण अपडेट करने से एडमिन को समीक्षा अनुरोध भेजा जाता है।';

  @override
  String get uploadAtLeastOneProductImage =>
      'कृपया कम से कम एक उत्पाद छवि अपलोड करें';

  @override
  String get businessIdMissingCreateFirst =>
      'व्यापार ID गुम है। कृपया पहले एक व्यापार बनाएं।';

  @override
  String get productUpdatedSuccess => 'उत्पाद सफलतापूर्वक अपडेट हुआ';

  @override
  String get productAddedSuccess => 'उत्पाद सफलतापूर्वक जोड़ा गया';

  @override
  String get photos1To4Required => 'फ़ोटो (1–4) *';

  @override
  String get addPhoto => 'फ़ोटो जोड़ें';

  @override
  String get productNameRequired => 'उत्पाद का नाम *';

  @override
  String get productNameMin2 =>
      'उत्पाद का नाम कम से कम 2 अक्षरों का होना चाहिए';

  @override
  String get priceRupeesRequired => 'कीमत (₹) *';

  @override
  String get validPriceRequired => 'मान्य कीमत आवश्यक है';

  @override
  String get validQuantityRequired => 'मान्य मात्रा आवश्यक है';

  @override
  String get categoryRequiredStar => 'श्रेणी *';

  @override
  String get categoryRequired => 'श्रेणी आवश्यक है';

  @override
  String get visibilityRequired => 'दृश्यता *';

  @override
  String get qualityRequired => 'गुणवत्ता *';

  @override
  String get orderTypeRequired => 'ऑर्डर प्रकार *';

  @override
  String get badgeRequired => 'बैज *';

  @override
  String get descriptionRequiredStar => 'विवरण *';

  @override
  String get descriptionRequired => 'विवरण आवश्यक है';

  @override
  String get updateProductBtn => 'उत्पाद अपडेट करें';

  @override
  String get uploadServiceThumbnailRequired =>
      'कृपया सेवा थंबनेल फ़ोटो अपलोड करें';

  @override
  String get serviceUpdatedSuccess => 'सेवा सफलतापूर्वक अपडेट हुई';

  @override
  String get serviceAddedSuccess => 'सेवा सफलतापूर्वक जोड़ी गई';

  @override
  String get serviceThumbnailPhotoRequired => 'सेवा थंबनेल (फ़ोटो) *';

  @override
  String get uploadServicePhoto => 'सेवा फ़ोटो अपलोड करें';

  @override
  String get servicePromoVideoOptional => 'सेवा प्रोमो वीडियो (वैकल्पिक)';

  @override
  String get videoUploaded => 'वीडियो अपलोड हो गया';

  @override
  String get addShortVideo => 'छोटा वीडियो जोड़ें';

  @override
  String get serviceNameRequired => 'सेवा का नाम *';

  @override
  String get serviceNameMin2 => 'सेवा का नाम कम से कम 2 अक्षरों का होना चाहिए';

  @override
  String get startingPriceRupeesRequired => 'शुरुआती कीमत (₹) *';

  @override
  String get durationExampleRequired => 'अवधि * (जैसे 1 घंटा)';

  @override
  String get durationRequired => 'अवधि आवश्यक है';

  @override
  String get suggestionRequired => 'सुझाव *';

  @override
  String get serviceDescriptionRequired => 'सेवा विवरण *';

  @override
  String get updateServiceBtn => 'सेवा अपडेट करें';

  @override
  String get uploadReelVideoRequired => 'कृपया रील के लिए वीडियो अपलोड करें';

  @override
  String get uploadReelCoverRequired =>
      'कृपया रील के लिए कवर थंबनेल (9:16) अपलोड करें';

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
  String get verifiedOnPlatform => 'Dhondoo To प्लेटफ़ॉर्म पर सत्यापित';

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
    return 'सबमिशन विफल: $error';
  }

  @override
  String get selectFileAndUpload => 'फ़ाइल चुनें और अपलोड करें';

  @override
  String get uploadDocumentBtn => 'दस्तावेज़ अपलोड करें';

  @override
  String get reelUpdatedSuccess => 'रील सफलतापूर्वक अपडेट हुई';

  @override
  String get reelPublishedSuccess => 'रील सफलतापूर्वक प्रकाशित हुई';

  @override
  String failedToSaveReel(String error) {
    return 'रील सहेजने में विफल: $error';
  }

  @override
  String get reelVideoRequired => 'रील वीडियो *';

  @override
  String get videoReady => 'वीडियो तैयार है';

  @override
  String get uploadVideoRequired => 'वीडियो अपलोड करें *';

  @override
  String get cover9by16Required => 'कवर (9:16) *';

  @override
  String get uploadCoverRequired => 'कवर अपलोड करें *';

  @override
  String get reelTitleRequired => 'रील शीर्षक *';

  @override
  String get reelTitleMin2 => 'रील शीर्षक कम से कम 2 अक्षरों का होना चाहिए';

  @override
  String get descriptionCaptionRequired => 'विवरण / कैप्शन *';

  @override
  String get updateReelBtn => 'रील अपडेट करें';

  @override
  String get publishReelBtn => 'रील प्रकाशित करें';

  @override
  String get enumRefurbished => 'रीफर्बिश्ड';

  @override
  String get enumUsed => 'प्रयुक्त (सेकंड-हैंड)';

  @override
  String get enumEconomy => 'इकोनॉमी';

  @override
  String get enumCustom => 'कस्टम';

  @override
  String get enumBulk => 'थोक';

  @override
  String get enumRegular => 'नियमित';

  @override
  String get enumFeatured => 'फ़ीचर्ड';

  @override
  String get enumBestseller => 'बेस्टसेलर';

  @override
  String get enumNewArrival => 'नया आगमन';

  @override
  String get enumDiscount => 'छूट';

  @override
  String get enumBooking => 'बुकिंग';

  @override
  String get enumOnSite => 'ऑन-साइट';

  @override
  String get enumRemote => 'रिमोट';

  @override
  String get enumDefault => 'डिफ़ॉल्ट';

  @override
  String get enumPopular => 'लोकप्रिय';

  @override
  String get enumBestValue => 'बेस्ट वैल्यू';

  @override
  String get enumTopRated => 'टॉप रेटेड';

  @override
  String get scanQrShort => 'QR स्कैन';

  @override
  String get yourBusiness => 'आपका व्यापार';

  @override
  String get businessAlreadyVerified => 'यह व्यापार पहले से ही सत्यापित है!';

  @override
  String get switchBusinessAccount => 'व्यापार खाता बदलें';

  @override
  String get addBusiness => 'व्यापार जोड़ें';

  @override
  String switchedActiveBusiness(String name) {
    return 'सक्रिय व्यापार को $name पर बदला गया';
  }

  @override
  String errorLoadingBusinesses(String error) {
    return 'व्यापार लोड करने में त्रुटि: $error';
  }

  @override
  String get addAnotherBusiness => 'एक और व्यापार जोड़ें';

  @override
  String get businessDocuments => 'व्यापार दस्तावेज़';

  @override
  String get businessDocsSubtitle => 'व्यापार पंजीकरण और पता प्रमाण';

  @override
  String get manageYourAccount => 'अपना खाता प्रबंधित करें';

  @override
  String get updateInfo => 'जानकारी अपडेट करें';

  @override
  String get deleteAcc => 'खाता हटाएं';

  @override
  String get verifyYourBusinessBeta => 'अपना व्यापार सत्यापित करें (बीटा)';

  @override
  String get viewSubscriptionBeta => 'सदस्यता देखें (बीटा)';

  @override
  String get viewYourDocument => 'अपना दस्तावेज़ देखें';

  @override
  String get radiusLabel => 'दायरा:';

  @override
  String get radiusMax => '100km (अधिकतम)';

  @override
  String get previewLabel => 'पूर्वावलोकन';

  @override
  String get closeShop => 'दुकान बंद करें';

  @override
  String get openShop => 'दुकान खोलें';

  @override
  String couldNotOpenLink(String error, Object url) {
    return 'लिंक नहीं खोला जा सका: $error';
  }

  @override
  String connectWithName(String name) {
    return '$name से जुड़ें';
  }

  @override
  String get connectWithUs => 'हमसे जुड़ें';

  @override
  String get officialVerifiedMerchant => 'आधिकारिक सत्यापित व्यापारी ✓';

  @override
  String get unavailableLabel => 'अनुपलब्ध';

  @override
  String get businessVerificationPending => 'व्यापार सत्यापन लंबित';

  @override
  String get officialPremisesVerificationVideo =>
      'आधिकारिक परिसर सत्यापन वीडियो';

  @override
  String get failedToPlayVerificationVideo => 'सत्यापन वीडियो चलाने में विफल';

  @override
  String get verifiedPremisesIdentity =>
      'सत्यापित भौतिक परिसर और व्यापारी पहचान';

  @override
  String get createNewReceiptOrder => 'नई रसीद और ऑर्डर बनाएं';

  @override
  String itemsCount(int count) {
    return '$count आइटम';
  }

  @override
  String get deliverToCustomer => 'ग्राहक को डिलीवरी:';

  @override
  String get deliveryAddressColon => 'डिलीवरी पता:';

  @override
  String get mapsShort => 'मैप';

  @override
  String get acceptOrderAction => 'ऑर्डर स्वीकार करें 🟢';

  @override
  String get rejectOrderAction => 'ऑर्डर अस्वीकार करें 🔴';

  @override
  String get confirmPaymentAction => 'भुगतान की पुष्टि करें 🟢';

  @override
  String get cancelOrderAction => 'ऑर्डर रद्द करें 🔴';

  @override
  String get markReadyAction => 'तैयार चिह्नित करें 🟢';

  @override
  String get handedOverAction => 'सौंप दिया गया 🟢';

  @override
  String get dispatchCourierAction => 'कूरियर / डिस्पैच करें 🟢';

  @override
  String get trackOrderAction => 'ऑर्डर ट्रैक करें 🛵';

  @override
  String get cancelCourierAction => 'कूरियर रद्द करें 🔴';

  @override
  String get bookingCourierProgress =>
      'कूरियर बुक हो रहा है / स्थिति अपडेट हो रही है... ⏳';

  @override
  String get bookingCourierLabel => 'कूरियर बुक हो रहा है... ⏳';

  @override
  String get markDeliveredAction => 'डिलीवर चिह्नित करें 🟢';

  @override
  String get createEditReceiptAction => 'रसीद बनाएं / संपादित करें 📄';

  @override
  String get payShopViaUpiAction =>
      'UPI (GPay/PhonePe/Paytm) से दुकान को भुगतान करें ⚡';

  @override
  String get viewDownloadReceiptAction => 'रसीद देखें / डाउनलोड करें 📄';

  @override
  String get liveTrackDeliveryAction => 'डिलीवरी लाइव ट्रैक करें 🛵';

  @override
  String get confirmParcelReceivedAction =>
      'पार्सल प्राप्त होने की पुष्टि करें / डिलीवर चिह्नित करें ✅';

  @override
  String get cancelCourierTitle => 'कूरियर रद्द करें?';

  @override
  String get cancelCourierConfirmBody =>
      'क्या आप वाकई इस कूरियर बुकिंग को रद्द करना चाहते हैं? इससे ग्राहक को सूचना मिलेगी और ऑर्डर फिर से तैयार स्थिति में आ जाएगा।';

  @override
  String get noKeepBooking => 'नहीं, बुकिंग रखें';

  @override
  String get courierBookingCancelled => 'कूरियर बुकिंग रद्द हो गई ❌';

  @override
  String failedToCancelCourier(String error) {
    return 'कूरियर रद्द करने में विफल: $error';
  }

  @override
  String get yesCancelCourier => 'हाँ, कूरियर रद्द करें';

  @override
  String couldNotOpenTrackingUrl(String url) {
    return 'ट्रैकिंग URL नहीं खुल सका: $url';
  }

  @override
  String get liveTrackingUnavailable =>
      'लाइव ट्रैकिंग लिंक अभी उपलब्ध नहीं है। विक्रेता से संपर्क करें या कूरियर पिकअप की प्रतीक्षा करें।';

  @override
  String get statusPaymentConfirmed => 'भुगतान की पुष्टि हुई';

  @override
  String get statusDispatched => 'डिस्पैच हो गया';

  @override
  String get statusOutForDelivery => 'डिलीवरी के लिए निकला';

  @override
  String get statusOrderCancelled => 'ऑर्डर रद्द हुआ';

  @override
  String get statusOrderRejectedByShop => 'दुकान द्वारा ऑर्डर अस्वीकृत';

  @override
  String get stepPlaced => 'दिया गया';

  @override
  String get stepAccepted => 'स्वीकृत';

  @override
  String get stepPreparing => 'तैयार हो रहा';

  @override
  String get stepOnWay => 'रास्ते में';

  @override
  String get stepDelivered => 'डिलीवर';

  @override
  String get catalogEmptyNotice =>
      'आपकी दुकान के कैटलॉग में अभी कोई उत्पाद नहीं है।';

  @override
  String get pickProductFromShop => 'अपनी दुकान से उत्पाद चुनें';

  @override
  String couldNotLoadShopProducts(String error) {
    return 'दुकान के उत्पाद लोड नहीं हो सके: $error';
  }

  @override
  String enterItemNameIndex(int index) {
    return 'कृपया आइटम #$index का नाम दर्ज करें';
  }

  @override
  String enterItemPricePositive(String name) {
    return 'कृपया \"$name\" के लिए कीमत (> 0) दर्ज करें';
  }

  @override
  String failedToCreateReceiptOrder(String error) {
    return 'रसीद और ऑर्डर बनाने में विफल: $error';
  }

  @override
  String get noShopToCreateReceipt =>
      'रसीद बनाने के लिए आपको पहले एक दुकान बनानी होगी।';

  @override
  String get createReceiptAndOrder => 'रसीद और ऑर्डर बनाएं';

  @override
  String get customerDetails => 'ग्राहक विवरण';

  @override
  String get customerNameRequired => 'ग्राहक का नाम *';

  @override
  String get enterCustomerName => 'ग्राहक का नाम दर्ज करें';

  @override
  String get customerPhoneRequired => 'ग्राहक फ़ोन नंबर *';

  @override
  String get enterValidPhone => 'मान्य फ़ोन नंबर दर्ज करें';

  @override
  String get counterPickup => 'काउंटर / पिकअप';

  @override
  String get homeDelivery => 'होम डिलीवरी 🚗💨';

  @override
  String get deliveryAddressRequired => 'डिलीवरी पता *';

  @override
  String get deliveryChargeOptional => 'डिलीवरी शुल्क (₹) (वैकल्पिक)';

  @override
  String get orderPaymentStatus => 'ऑर्डर / भुगतान स्थिति';

  @override
  String get deliveredPaid => 'डिलीवर / भुगतान पूर्ण';

  @override
  String get acceptedPending => 'स्वीकृत / लंबित';

  @override
  String get noteOptional => 'नोट (वैकल्पिक)';

  @override
  String get itemsParticulars => 'आइटम / विवरण';

  @override
  String get catalogBtn => 'कैटलॉग';

  @override
  String itemIndexNameRequired(int index) {
    return 'आइटम #$index नाम *';
  }

  @override
  String get unitPriceRequired => 'इकाई कीमत (₹) *';

  @override
  String subtotalItemsCount(int count) {
    return 'उप-योग ($count आइटम)';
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
  String get grandTotal => 'कुल योग';

  @override
  String get creatingOrderAndReceipt => 'ऑर्डर और रसीद बन रही है...';

  @override
  String get createOrderAndGenerateReceipt => 'ऑर्डर बनाएं और रसीद जनरेट करें';

  @override
  String get orderReceiptUpdated => 'ऑर्डर और रसीद सफलतापूर्वक अपडेट हो गई!';

  @override
  String failedToUpdateReceipt(String error) {
    return 'रसीद अपडेट करने में विफल: $error';
  }

  @override
  String shareOrderReceiptFromShop(String id, String shop) {
    return '$shop से ऑर्डर रसीद #$id';
  }

  @override
  String shareOrderReceiptId(String id) {
    return 'ऑर्डर रसीद #$id';
  }

  @override
  String couldNotShareReceipt(String error) {
    return 'रसीद साझा नहीं हो सकी: $error';
  }

  @override
  String get editOrderAndReceipt => 'ऑर्डर और रसीद संपादित करें';

  @override
  String get orderReceiptPreview => 'ऑर्डर रसीद पूर्वावलोकन';

  @override
  String get orderReceipt => 'ऑर्डर रसीद';

  @override
  String get editItemsDetailsTooltip => 'आइटम / विवरण संपादित करें';

  @override
  String get shareDownloadReceiptTooltip => 'रसीद साझा / डाउनलोड करें';

  @override
  String get shareDownloadReceiptBtn => 'रसीद साझा / डाउनलोड करें';

  @override
  String get editOrderReceiptDetails => 'ऑर्डर और रसीद विवरण संपादित करें';

  @override
  String get deliveryAddressOptional => 'डिलीवरी पता (वैकल्पिक)';

  @override
  String get saveAndUpdateReceipt => 'सहेजें और रसीद अपडेट करें';

  @override
  String get officialOrderReceipt => 'आधिकारिक ऑर्डर रसीद';

  @override
  String get phonePrefix => 'फ़ोन: ';

  @override
  String get shopQr => 'दुकान QR';

  @override
  String get orderIdPrefix => 'ऑर्डर ID: ';

  @override
  String get counterPickupUpper => 'काउंटर / पिकअप';

  @override
  String get homeDeliveryUpper => 'होम डिलीवरी';

  @override
  String get customerNameUpper => 'ग्राहक का नाम';

  @override
  String get customerPhoneUpper => 'ग्राहक फ़ोन';

  @override
  String get addressUpper => 'पता';

  @override
  String get particularsUpper => 'विवरण';

  @override
  String get qtyUpper => 'मात्रा';

  @override
  String get rateUpper => 'दर';

  @override
  String get amountUpper => 'राशि';

  @override
  String get totalUpper => 'कुल';

  @override
  String get rupeesInWordsPrefix => 'शब्दों में रुपये: ';

  @override
  String get notePrefix => 'नोट: ';

  @override
  String forShopUpper(String shop) {
    return 'वास्ते $shop';
  }

  @override
  String get authorizedSignature => 'अधिकृत हस्ताक्षर';

  @override
  String get orderPaymentTitle => 'ऑर्डर भुगतान';

  @override
  String orderShopSubtitle(String id, String shop) {
    return 'ऑर्डर #$id • $shop';
  }

  @override
  String get shareQr => 'QR साझा करें';

  @override
  String get downloadQr => 'QR डाउनलोड करें';

  @override
  String get totalPayableUpper => 'कुल देय राशि';

  @override
  String get noQrUploadedNotice =>
      'इस दुकानदार द्वारा अभी कोई QR कोड अपलोड नहीं किया गया है।\nआप नीचे दी गई उनकी UPI ID से भुगतान कर सकते हैं।';

  @override
  String get scanAndPayAnyUpi =>
      'किसी भी UPI ऐप (GPay, PhonePe, Paytm, BHIM) से स्कैन कर भुगतान करें';

  @override
  String get payViaUpiAppTitle =>
      'UPI ऐप (GPay / PhonePe / Paytm) से भुगतान करें';

  @override
  String payViaSecondaryUpiWithId(String upi) {
    return 'द्वितीयक UPI ($upi) से भुगतान करें';
  }

  @override
  String get payViaSecondaryUpi => 'द्वितीयक UPI से भुगतान करें';

  @override
  String get primaryUpiId => 'प्राथमिक UPI ID';

  @override
  String get secondaryUpiId => 'द्वितीयक UPI ID';

  @override
  String get shopPaymentNote => 'दुकान भुगतान नोट';

  @override
  String get copied => 'कॉपी किया गया';

  @override
  String copiedPasteUpi(String label) {
    return '$label कॉपी हो गया! आप अपने UPI ऐप में पेस्ट कर सकते हैं।';
  }

  @override
  String get couldNotOpenPaymentApp =>
      'भुगतान ऐप स्वतः नहीं खुल सका। QR कोड का उपयोग करें या UPI ID कॉपी करें।';

  @override
  String get mainScannerQr => 'मुख्य स्कैनर QR';

  @override
  String get scannerQr1TapFlip => 'स्कैनर QR 1 (पलटने के लिए टैप करें 🔄)';

  @override
  String get scannerQr2TapFlip => 'स्कैनर QR 2 (पलटने के लिए टैप करें 🔄)';

  @override
  String get noAddressStringProvided => 'कोई पता नहीं दिया गया';

  @override
  String gpsCoordinatesValue(String coords) {
    return 'GPS निर्देशांक: $coords';
  }

  @override
  String get customTrackingLinkOptional =>
      'कस्टम ट्रैकिंग लिंक / URL (वैकल्पिक)';

  @override
  String get customTrackingHint => 'जैसे Uber/Porter/Dunzo ट्रैकिंग लिंक...';

  @override
  String get driverPartnerName => 'ड्राइवर / पार्टनर का नाम';

  @override
  String get driverNameExample => 'जैसे रमेश';

  @override
  String get driverPhoneNumber => 'ड्राइवर का फोन नंबर';

  @override
  String get statusMessageDeliveryNote => 'स्थिति संदेश / डिलीवरी नोट';

  @override
  String get statusMessageExample =>
      'जैसे रास्ते में है! अनुमानित डिलीवरी 20 मिनट।';

  @override
  String get updatingStatusDots => 'स्थिति अपडेट हो रही है...';

  @override
  String get liveDeliveryTrackingTitle => 'लाइव डिलीवरी ट्रैकिंग 🛵';

  @override
  String orderPartnerSubtitle(String id, String partner) {
    return 'ऑर्डर: #$id • पार्टनर: $partner';
  }

  @override
  String statusWithColon(String status) {
    return 'स्थिति: $status';
  }

  @override
  String trackingIdEtaSubtitle(String id, String eta) {
    return 'ट्रैकिंग ID: $id • अनुमानित समय: $eta';
  }

  @override
  String get storePickupLocation => 'स्टोर पिकअप स्थान';

  @override
  String get customerDropoffDestination => 'ग्राहक ड्रॉप-ऑफ गंतव्य';

  @override
  String get callAgent => 'एजेंट को कॉल करें';

  @override
  String get liveGpsMapSimulationActive => 'लाइव GPS मैप सिमुलेशन सक्रिय 📍';

  @override
  String get riderPositionBroadcast => 'राइडर स्थिति: लाइव GPS प्रसारण सक्रिय';

  @override
  String get openExternalTrackingWebsite =>
      'बाहरी डिलीवरी पार्टनर ट्रैकिंग वेबसाइट खोलें 🌐';

  @override
  String get defaultPartnerSelf => 'दुकान / स्व-डिलीवरी';

  @override
  String get defaultRiderAgent => 'डिलीवरी एजेंट';

  @override
  String get defaultDeliveryNote =>
      'ऑर्डर डिस्पैच हो गया और डिलीवरी के लिए निकल चुका है! 🛵';

  @override
  String get guidelinesRequiredError =>
      'आगे बढ़ने से पहले कृपया सत्यापन दिशानिर्देश स्वीकार करें';

  @override
  String get paymentFailedCancelledError =>
      'भुगतान विफल हुआ या रद्द कर दिया गया';

  @override
  String get paymentInitFailedError => 'भुगतान प्रारंभ करने में विफल';

  @override
  String get documentUploadFailedError => 'दस्तावेज़ अपलोड विफल';

  @override
  String get videoSubmissionFailedError => 'वीडियो सबमिशन विफल';

  @override
  String get tomorrowAt2Pm => 'कल दोपहर 2:00 बजे';

  @override
  String get requestEnterpriseAppointment =>
      'एंटरप्राइज़ अपॉइंटमेंट का अनुरोध करें';

  @override
  String get contactPersonNameRequired => 'संपर्क व्यक्ति का नाम *';

  @override
  String get mobilePhoneRequired => 'मोबाइल / फ़ोन नंबर *';

  @override
  String get preferredMeetingDateTime => 'पसंदीदा मीटिंग दिनांक और समय';

  @override
  String get businessSizeSpecialReq => 'व्यापार का आकार और विशेष आवश्यकताएं';

  @override
  String get enterpriseRequirementsHint => 'जैसे 5 स्टोर चेन एकीकरण, ERP सेटअप';

  @override
  String get fillNameAndPhoneError => 'कृपया नाम और फ़ोन नंबर भरें।';

  @override
  String get appointmentRequestedTitle => 'अपॉइंटमेंट का अनुरोध किया गया!';

  @override
  String get appointmentRequestedBody =>
      'आपका एंटरप्राइज़ अपॉइंटमेंट अनुरोध सफलतापूर्वक जमा हो गया है। हमारी एंटरप्राइज़ टीम जल्द ही आपसे संपर्क करेगी।';

  @override
  String get submittingRequest => 'अनुरोध जमा हो रहा है...';

  @override
  String get submitAppointmentRequest => 'अपॉइंटमेंट अनुरोध जमा करें';

  @override
  String get subscriptionPlans => 'सदस्यता योजनाएं';

  @override
  String get businessVerificationRequired => 'व्यापार सत्यापन आवश्यक 🛡️';

  @override
  String get verificationRequiredForSubDesc =>
      'सदस्यता योजना खरीदने या सक्रिय करने से पहले आपकी व्यापार पहचान आधिकारिक रूप से सत्यापित होनी चाहिए।';

  @override
  String get goToBusinessVerification => 'व्यापार सत्यापन पर जाएं';

  @override
  String get mostPopular => 'सबसे लोकप्रिय';

  @override
  String get premiumPlan => 'प्रीमियम प्लान';

  @override
  String get perMonthSuffix => '/ माह';

  @override
  String get planFeatureUnlimitedListings =>
      'असीमित उत्पाद, सेवा और रील लिस्टिंग';

  @override
  String get planFeaturePriorityGps =>
      'प्राथमिकता GPS खोज और सत्यापित व्यापारी बैज';

  @override
  String get planFeatureAnalyticsOrders =>
      'उन्नत एनालिटिक्स और सीधे ग्राहक ऑर्डर';

  @override
  String get planFeaturePrioritySupport => '24/7 प्राथमिकता सहायता';

  @override
  String get subscribePremiumBtn => '₹299.00 / माह के लिए सब्सक्राइब करें';

  @override
  String get enterpriseUpper => 'एंटरप्राइज़';

  @override
  String get enterprisePlan => 'एंटरप्राइज़ प्लान';

  @override
  String get customMultiStorePricing => 'कस्टम मल्टी-स्टोर मूल्य निर्धारण';

  @override
  String get enterpriseFeatureMultiStore =>
      'मल्टी-स्टोर और चेन व्यापार प्रबंधन';

  @override
  String get enterpriseFeatureAccountManager =>
      'समर्पित खाता प्रबंधक और कस्टम ऑनबोर्डिंग';

  @override
  String get enterpriseFeatureApiErp =>
      'कस्टम API, ERP और बिलिंग सिस्टम एकीकरण';

  @override
  String get enterpriseFeatureMarketing =>
      'अनुकूलित मार्केटिंग और स्थानीय अभियान';

  @override
  String get businessVerificationTitle => 'व्यापार सत्यापन';

  @override
  String businessIdPrefix(String id) {
    return 'व्यापार ID: $id';
  }

  @override
  String get unverifiedLabel => 'असत्यापित';

  @override
  String get selectVerificationPlan => 'सत्यापन योजना चुनें';

  @override
  String get recommendedSave49 => 'अनुशंसित • ₹49 बचाएं';

  @override
  String get verificationComboTitle => 'सत्यापन + 1-माह सदस्यता कॉम्बो';

  @override
  String get verificationComboBullets =>
      '• आधिकारिक सत्यापन बैज समीक्षा\n• 1 माह पूर्ण पहुंच: असीमित उत्पाद, रील्स और डिलीवरी\n• रिफंड नीति: रद्द करने पर ₹250.00 वापस (₹149 सत्यापन शुल्क रखा जाएगा)';

  @override
  String get verificationOnly => 'केवल सत्यापन';

  @override
  String get verificationOnlyBullets =>
      '• एकमुश्त सत्यापन प्रोसेसिंग शुल्क\n• सत्यापित बैज के लिए एडमिन समीक्षा\n• पूर्णतः गैर-वापसी योग्य';

  @override
  String get benefitsOfVerification => 'सत्यापन के लाभ';

  @override
  String get benefitVerifiedStatusDesc =>
      'सफल एडमिन स्वीकृति के बाद आधिकारिक सत्यापित व्यापारी का दर्जा प्राप्त करें।';

  @override
  String get benefitIdentityValidationTitle => 'पहचान और प्रमाण सत्यापन';

  @override
  String get benefitIdentityValidationDesc =>
      'आपके व्यापार पंजीकरण, पता प्रमाण और दुकान के वीडियो को प्रमाणित करता है।';

  @override
  String get benefitSubscriptionGrowthTitle => 'सदस्यता और विकास';

  @override
  String get benefitSubscriptionGrowthDesc =>
      'असीमित उत्पाद, रील्स और डिलीवरी सुविधाओं का लाभ उठाएं।';

  @override
  String get comboRefundPolicyTitle => 'कॉम्बो ऑफर रिफंड नीति';

  @override
  String get nonRefundablePolicyTitle => 'गैर-वापसी योग्य नीति';

  @override
  String get comboRefundPolicyDesc =>
      'यदि आप सदस्यता योजना रद्द करते हैं, तो आपके भुगतान माध्यम पर ₹250.00 वापस कर दिए जाएंगे। ₹149 सत्यापन प्रोसेसिंग शुल्क गैर-वापसी योग्य है और रोक लिया जाएगा।';

  @override
  String get nonRefundablePolicyDesc =>
      '₹149 सत्यापन शुल्क गैर-वापसी योग्य है, भले ही आपका सत्यापन आवेदन अस्वीकार कर दिया जाए। यदि एडमिन सही प्रमाण मांगता है, तो आप बिना अतिरिक्त शुल्क के पुनः जमा कर सकते हैं।';

  @override
  String get verificationProcess => 'सत्यापन प्रक्रिया';

  @override
  String get verifStep1 => 'दिशानिर्देश पढ़ें और अपनी योजना चुनें।';

  @override
  String get verifStep2Combo =>
      'Razorpay के माध्यम से ₹399.00 (सत्यापन + 1 माह सदस्यता) का भुगतान करें।';

  @override
  String get verifStep2Standard =>
      'Razorpay के माध्यम से ₹149.00 सत्यापन शुल्क का भुगतान करें।';

  @override
  String get verifStep3 =>
      'व्यापार दस्तावेज़ (GST/पंजीकरण/पहचान प्रमाण) जमा करें।';

  @override
  String get verifStep4 =>
      'दस्तावेज़ स्वीकृत होने पर, 15-30 सेकंड का दुकान वीडियो अपलोड करें।';

  @override
  String get verifStep5 => 'एडमिन समीक्षा और आधिकारिक व्यापार सत्यापन बैज!';

  @override
  String get guidelinesCheckboxCombo =>
      'मैंने दिशानिर्देश पढ़ लिए हैं और उनसे सहमत हूं। मैं समझता हूं कि ₹399 में से सदस्यता रद्द करने पर ₹250 वापसी योग्य हैं, जबकि ₹149 सत्यापन शुल्क गैर-वापसी योग्य है।';

  @override
  String get guidelinesCheckboxStandard =>
      'मैंने सत्यापन दिशानिर्देश पढ़ और समझ लिए हैं। मैं समझता हूं कि ₹149 सत्यापन शुल्क गैर-वापसी योग्य है, भले ही मेरा आवेदन स्वीकृत न हो।';

  @override
  String get processingBillingTransaction =>
      'बिलिंग लेनदेन संसाधित हो रहा है...';

  @override
  String get pay399Continue => '₹399.00 भुगतान करें और आगे बढ़ें';

  @override
  String get pay149Continue => '₹149.00 भुगतान करें और आगे बढ़ें';

  @override
  String get paymentInitiationVerified => 'भुगतान शुरुआत सत्यापित';

  @override
  String transactionIdLabel(String id) {
    return 'लेनदेन ID: $id';
  }

  @override
  String get createdStatus => 'निर्मित';

  @override
  String gatewayOrderIdLabel(String id) {
    return 'गेटवे ऑर्डर ID: $id';
  }

  @override
  String paymentInitiatedNextPhaseDesc(String amount) {
    return '₹$amount भुगतान प्रारंभ हुआ। अगले सत्यापन चरण में, आप एडमिन समीक्षा के लिए अपने व्यापार दस्तावेज़ और वीडियो प्रमाण जमा करेंगे।';
  }

  @override
  String get continueToVerificationDashboard => 'सत्यापन डैशबोर्ड पर जारी रखें';

  @override
  String get backToBusinessManagement => 'व्यवसाय प्रबंधन पर वापस जाएँ';

  @override
  String get docTypeBusinessReg => 'व्यापार पंजीकरण / लाइसेंस';

  @override
  String get docTypeTaxCert => 'कर / GST प्रमाणपत्र';

  @override
  String get docTypeIdentityProof => 'सरकारी पहचान प्रमाण';

  @override
  String get docTypeAddressProof => 'व्यापार पता प्रमाण';

  @override
  String get docTypeTradeLicense => 'ट्रेड / FSSAI लाइसेंस';

  @override
  String get docTypeOther => 'अन्य सहायक दस्तावेज़';

  @override
  String get addBusinessDocument => 'व्यापार दस्तावेज़ जोड़ें';

  @override
  String get selectDocumentType => 'दस्तावेज़ प्रकार चुनें:';

  @override
  String get documentNameOptional => 'दस्तावेज़ का नाम (वैकल्पिक)';

  @override
  String get documentNumberOptional => 'दस्तावेज़ संख्या / ID (वैकल्पिक)';

  @override
  String get verificationDashboard => 'सत्यापन डैशबोर्ड';

  @override
  String get refreshStatusTooltip => 'स्थिति रीफ़्रेश करें';

  @override
  String appIdPrefix(String id) {
    return 'आवेदन ID: $id';
  }

  @override
  String get step1VerificationFee => 'चरण 1: सत्यापन शुल्क';

  @override
  String get oneTimeFee149 => '₹149.00 एकमुश्त शुल्क';

  @override
  String get pay149UnlockDesc =>
      'व्यापार दस्तावेज़ अपलोड और वीडियो सत्यापन अनलॉक करने के लिए ₹149 प्रोसेसिंग शुल्क का भुगतान करें।';

  @override
  String get pay149ViaRazorpay => 'Razorpay से ₹149.00 भुगतान करें';

  @override
  String get reviewerFeedback => 'समीक्षक प्रतिक्रिया';

  @override
  String get uploadingVerificationVideo => 'सत्यापन वीडियो अपलोड हो रहा है...';

  @override
  String get uploadingDocumentFile => 'दस्तावेज़ फ़ाइल अपलोड हो रही है...';

  @override
  String get step2BusinessDocuments => 'चरण 2: व्यापार दस्तावेज़';

  @override
  String get addDocumentTooltip => 'दस्तावेज़ जोड़ें';

  @override
  String get step2LockedDesc =>
      'चरण 2 लॉक है: दस्तावेज़ अपलोड अनलॉक करने के लिए चरण 1 में ₹149 सत्यापन शुल्क का भुगतान करें।';

  @override
  String get noDocumentsUploadedYet =>
      'अभी तक कोई दस्तावेज़ अपलोड नहीं किया गया है।';

  @override
  String get step3VerificationVideo => 'चरण 3: सत्यापन वीडियो';

  @override
  String get verificationVideoUploaded => 'सत्यापन वीडियो अपलोड हो गया';

  @override
  String get recordSelectShopVideo =>
      '15-30 सेकंड का दुकान वीडियो रिकॉर्ड/चुनें';

  @override
  String get shopVideoInstructions =>
      'वीडियो में अपनी वास्तविक दुकान के सामने का हिस्सा, दुकान नाम का बैनर और मालिक/परिसर दिखाएं।';

  @override
  String get step3LockedFeeDesc =>
      'चरण 3 लॉक है: पहले चरण 1 में ₹149 सत्यापन शुल्क का भुगतान करें।';

  @override
  String get step3LockedDocsDesc =>
      'चरण 3 लॉक है: ऊपर चरण 2 में आवश्यक व्यापार दस्तावेज़ अपलोड करें और वीडियो सत्यापन अनलॉक करने के लिए एडमिन स्वीकृति की प्रतीक्षा करें।';

  @override
  String get verificationCompleteApprovedDesc =>
      'सत्यापन पूर्ण और स्वीकृत 🛡️ अब किसी अतिरिक्त वीडियो या दस्तावेज़ अपलोड की आवश्यकता नहीं है।';

  @override
  String get videoSubmittedUnderReviewDesc =>
      'वीडियो जमा हो गया है और एडमिन की समीक्षा में है। सत्यापित होने पर आपको सूचित किया जाएगा।';

  @override
  String get rerecordLiveShopVideo =>
      'लाइव दुकान वीडियो फिर से रिकॉर्ड करें और जमा करें';

  @override
  String get record15to30sShopVideo =>
      '🎥 15-30 सेकंड का लाइव दुकान वीडियो रिकॉर्ड करें';

  @override
  String get verifStatusApprovedDesc =>
      'बधाई हो! आपकी व्यापार पहचान आधिकारिक रूप से सत्यापित हो गई है।';

  @override
  String get verifStatusRejectedDesc =>
      'आपका सत्यापन अनुरोध अस्वीकार कर दिया गया। कृपया नीचे प्रतिक्रिया देखें।';

  @override
  String get videoReuploadRequired => 'वीडियो पुनः अपलोड आवश्यक';

  @override
  String get videoReuploadRequiredDesc =>
      'समीक्षक ने नया सत्यापन वीडियो मांगा है।';

  @override
  String get videoUnderAdminReview => 'वीडियो एडमिन समीक्षाधीन';

  @override
  String get videoUnderAdminReviewDesc =>
      'आपका जमा किया गया वीडियो वर्तमान में एडमिन द्वारा जांचा जा रहा है।';

  @override
  String get videoSubmitted => 'वीडियो जमा हुआ';

  @override
  String get videoSubmittedDesc =>
      'सत्यापन वीडियो सफलतापूर्वक जमा हुआ। एडमिन समीक्षा की प्रतीक्षा है।';

  @override
  String get uploadVerificationVideoTitle => 'सत्यापन वीडियो अपलोड करें';

  @override
  String get uploadVerificationVideoDesc =>
      'कृपया नीचे 15-30 सेकंड का दुकान वीडियो रिकॉर्ड करके जमा करें।';

  @override
  String get verificationExpiredTitle => 'सत्यापन समाप्त';

  @override
  String get verificationExpiredDesc =>
      'आपका सत्यापन सत्र समाप्त हो गया। पुनः शुरू करने के लिए कृपया रीफ़्रेश करें।';

  @override
  String get verificationStarted => 'सत्यापन शुरू हुआ';

  @override
  String get verificationStartedDesc =>
      'सत्यापन शुरू हो गया। नीचे अपना दुकान वीडियो रिकॉर्ड करें और जमा करें।';

  @override
  String typePrefix(String type) {
    return 'प्रकार: $type';
  }

  @override
  String rejectionReasonPrefix(String reason) {
    return 'अस्वीकृति कारण: $reason';
  }

  @override
  String get paymentInitiated => 'भुगतान प्रारंभ';

  @override
  String get paymentCompleted => 'भुगतान पूर्ण';

  @override
  String get documentUploadRequired => 'दस्तावेज़ अपलोड आवश्यक';

  @override
  String get documentUploaded => 'दस्तावेज़ अपलोड हुआ';

  @override
  String get adminUnderReview => 'एडमिन समीक्षाधीन';

  @override
  String get documentApproved => 'दस्तावेज़ स्वीकृत';

  @override
  String get trackerStep1Title => '1. सत्यापन प्रारंभ';

  @override
  String get trackerStep1Sub => 'व्यापार पहचान प्रक्रिया शुरू हुई।';

  @override
  String get trackerStep2Title => '2. शुल्क भुगतान - दस्तावेज़ अपलोड करें';

  @override
  String get trackerStep2Sub =>
      '₹149.00 भुगतान पूर्ण। चरण 2 (दस्तावेज़) अनलॉक।';

  @override
  String get trackerStep3Title => '3. दस्तावेज़ जमा किए गए';

  @override
  String get trackerStep3Sub =>
      'दस्तावेज़ अपलोड किए गए, एडमिन समीक्षा और स्वीकृति की प्रतीक्षा।';

  @override
  String get trackerStep4Title => '4. दस्तावेज़ स्वीकृत';

  @override
  String get trackerStep4Sub => 'दस्तावेज़ स्वीकृत! चरण 3 (वीडियो) अनलॉक।';

  @override
  String get trackerStep5Title => '5. वीडियो जमा किया गया';

  @override
  String get trackerStep5Sub =>
      'दुकान वीडियो जमा हुआ, अंतिम एडमिन समीक्षा में।';

  @override
  String get trackerStep6Title => '6. व्यापार सत्यापित';

  @override
  String get trackerStep6Sub => 'आधिकारिक सत्यापित व्यापारी बैज सक्रिय।';

  @override
  String get verificationProgress => 'सत्यापन प्रगति';

  @override
  String get rejectedFallbackDesc =>
      'एडमिन समीक्षा द्वारा सत्यापन अस्वीकृत। कृपया सहायता से संपर्क करें।';

  @override
  String get reuploadFallbackDesc =>
      'पुनः अपलोड आवश्यक: कृपया नया सत्यापन वीडियो रिकॉर्ड करके जमा करें।';

  @override
  String get expiredFallbackDesc =>
      'सत्यापन सत्र समाप्त हो गया। सत्यापन पुनः शुरू करने के लिए कृपया रीफ़्रेश करें।';

  @override
  String get youAreHere => 'आप यहाँ हैं';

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
    return 'सूचना: पता लगाया गया ज़िला \"$detectedDistrict\" है, लेकिन आपने \"$enteredDistrict\" दर्ज किया है। कृपया नक्शे पर जांच करें।';
  }

  @override
  String get manageSocialMediaLinks => 'सोशल मीडिया लिंक प्रबंधित करें';

  @override
  String get refreshLiveLinks => 'लाइव लिंक रीफ्रेश करें';

  @override
  String get pleaseAddAtLeastOneSocialLink =>
      'कृपया सहेजने से पहले कम से कम एक सोशल मीडिया लिंक जोड़ें।';

  @override
  String pleaseEnterValidLinkForPlatform(String platform) {
    return 'कृपया $platform के लिए एक वैध लिंक दर्ज करें। फ़ील्ड खाली नहीं हो सकता।';
  }

  @override
  String get loginSessionExpired =>
      'आपका लॉगिन सत्र समाप्त हो गया है। कृपया परिवर्तन सहेजने के लिए पुनः लॉगिन करें।';

  @override
  String get addSocialLinksBannerText =>
      'अधिकतम 5 सोशल मीडिया या वेबसाइट लिंक जोड़ें। आधिकारिक ब्रांड लोगो आपके सार्वजनिक दुकान पृष्ठ के फ़ुटर में प्रदर्शित होंगे!';

  @override
  String get socialMediaLinksMax5 => 'सोशल मीडिया लिंक (अधिकतम 5)';

  @override
  String socialLinksAddedCount(Object count) {
    return '$count/5 जोड़े गए';
  }

  @override
  String get noSocialLinksAddedYet =>
      'अभी तक कोई सोशल मीडिया लिंक नहीं जोड़ा गया है।\nशुरू करने के लिए नीचे \"+ सोशल लिंक जोड़ें\" पर टैप करें!';

  @override
  String get addSocialLinkBtn => '+ सोशल लिंक जोड़ें';

  @override
  String get savingChanges => 'बदलाव सहेजे जा रहे हैं...';

  @override
  String get saveSocialLinks => 'सोशल लिंक सहेजें';

  @override
  String get noBusinessRegisteredYet => 'अभी तक कोई व्यवसाय पंजीकृत नहीं है';

  @override
  String get storeStatus => 'स्टोर की स्थिति';

  @override
  String get currentlyOpenAcceptingOrders =>
      'वर्तमान में खुला है और ऑर्डर स्वीकार कर रहा है';

  @override
  String get currentlyClosed => 'वर्तमान में बंद है';

  @override
  String get shopQrCode => 'दुकान QR कोड';

  @override
  String get manageSubscriptionPlans => 'सब्सक्रिप्शन प्लान प्रबंधित करें';

  @override
  String get paymentMethodsAndQr => 'भुगतान के तरीके और QR';

  @override
  String get socialLinksSettings => 'सोशल लिंक सेटिंग्स';

  @override
  String get businessQrCode => 'बिजनेस QR कोड';

  @override
  String failedToShareQr(String error) {
    return 'QR साझा करने में विफल: $error';
  }

  @override
  String get scanToViewBusinessProfile =>
      'व्यावसायिक प्रोफ़ाइल और कैटलॉग देखने के लिए स्कैन करें';

  @override
  String get poweredByDhondooTo => 'Powered by Dhondoo To';

  @override
  String get shareQrCode => 'QR कोड साझा करें';

  @override
  String get editProfileName => 'प्रोफ़ाइल नाम संपादित करें';

  @override
  String get deploymentAndSystemVersion => 'तैनाती और सिस्टम संस्करण';

  @override
  String get updateAvailable => 'अपडेट उपलब्ध है 🚀';

  @override
  String get newDeploymentVersionReady =>
      'एक नया परिनियोजन संस्करण तैयार है। नवीनतम सुविधाओं और सुधारों तक पहुँचने के लिए अभी अपडेट करें।';

  @override
  String get checkForDeploymentUpdates => 'अपडेट की जांच करें';

  @override
  String get runningOlderCommitBuild => 'आप एक पुराना कमिट बिल्ड चला रहे हैं।';

  @override
  String get appRunningLatestDeployedBuild =>
      'आपका ऐप/वेबसाइट नवीनतम परिनियोजित बिल्ड चला रहा है।';

  @override
  String get helpSupportHub => 'सहायता और सहायता केंद्र';

  @override
  String get howCanWeHelpYou => 'हम आपकी क्या सहायता कर सकते हैं?';

  @override
  String get helpHubSubtitle =>
      'हमारी सहायता टीम से जुड़ें या वीडियो गाइड और सोशल चैनलों का अन्वेषण करें।';

  @override
  String get directSupportChannels => 'प्रत्यक्ष सहायता चैनल';

  @override
  String get officialVideoGuidesAndSocials => 'आधिकारिक वीडियो गाइड और सोशल';

  @override
  String get whatsAppSupport => 'WhatsApp सहायता';

  @override
  String get whatsAppSupportSub =>
      'WhatsApp पर सीधे हमारी सहायता टीम से चैट करें';

  @override
  String get emailSupport => 'ईमेल सहायता';

  @override
  String get emailSupportSub =>
      'हमें dhondooto@gmail.com पर विस्तृत संदेश भेजें';

  @override
  String get youTubeChannelAndGuides => 'YouTube चैनल और गाइड्स';

  @override
  String get youTubeChannelSub =>
      'चरण-दर-चरण वीडियो ट्यूटोरियल और ऐप वॉकथ्रू देखें';

  @override
  String get instagramHandle => 'Instagram हैंडल';

  @override
  String get instagramHandleSub =>
      'ऑफ़र और अपडेट के लिए Instagram पर हमें फ़ॉलो करें (@whoami_amarjeet)';

  @override
  String get facebookPage => 'Facebook पेज';

  @override
  String get facebookPageSub => 'हमारे Facebook समुदाय और घोषणाओं से जुड़ें';

  @override
  String get merchantSubscriptions => 'व्यापारी सदस्यताएँ';

  @override
  String get merchantFeatureOnly => 'केवल व्यापारी सुविधा';

  @override
  String get merchantFeatureOnlySub =>
      'सब्सक्रिप्शन प्लान दुकानदारों और व्यवसाय स्वामियों के लिए असीमित उत्पाद, रील और सेवाएं पोस्ट करने के लिए डिज़ाइन किए गए हैं।';

  @override
  String get createBusinessRegisterShop => 'व्यवसाय बनाएँ / दुकान पंजीकृत करें';

  @override
  String get subscriptionActivatedTitle => 'सब्सक्रिप्शन सक्रिय हो गया!';

  @override
  String get subscriptionActivatedContent =>
      'आपका भुगतान सफल रहा और आपका सब्सक्रिप्शन अब सक्रिय है।';

  @override
  String get paymentNotProcessed => 'भुगतान संसाधित नहीं हुआ';

  @override
  String get unlimitedSubscriptionPlans => 'असीमित सब्सक्रिप्शन प्लान';

  @override
  String get unableToFetchPlanPrices =>
      'हम सर्वर से प्लान की कीमतें प्राप्त करने में असमर्थ हैं। कृपया बाद में पुनः प्रयास करें।';

  @override
  String get officialVerifiedAccountSubInfo =>
      'आधिकारिक सत्यापित खाता: सब्सक्रिप्शन असीमित निर्माण को अनलॉक करता है।';

  @override
  String get unverifiedAccountSubInfo =>
      'सत्यापित रहित खाता: मुफ़्त सीमाओं से परे पोस्ट करने के लिए नीचे सब्सक्रिप्शन सक्रिय करें!';

  @override
  String get dailyPass24Hours => 'डेली पास • 24 घंटे असीमित';

  @override
  String get dailyAccessPass => 'डेली एक्सेस पास';

  @override
  String get perDay => '/ दिन';

  @override
  String get dailyPassFeature1 => '24 घंटे असीमित उत्पाद, सेवा और रील पोस्टिंग';

  @override
  String get dailyPassFeature2 =>
      'मुफ़्त स्तर की सीमाओं से तुरंत आगे पोस्ट करें';

  @override
  String get dailyPassFeature3 =>
      'किसी दीर्घकालिक प्रतिबद्धता की आवश्यकता नहीं';

  @override
  String subscriptionActiveUntil(String date) {
    return 'सब्सक्रिप्शन सक्रिय ($date तक)';
  }

  @override
  String payAndActivateDailyPass(String price) {
    return 'भुगतान करें और डेली पास सक्रिय करें (₹$price / दिन)';
  }

  @override
  String get mostPopularBestValue => 'सबसे लोकप्रिय • सर्वोत्तम मूल्य';

  @override
  String get monthlySubscription => 'मासिक सब्सक्रिप्शन';

  @override
  String get perMonth => '/ महीना';

  @override
  String get monthlyPassFeature1 =>
      '30 दिन असीमित उत्पाद, सेवा और रील पोस्टिंग';

  @override
  String get monthlyPassFeature2 =>
      'पूरे 30 दिनों के लिए मुफ़्त सीमाओं से परे बनाएँ';

  @override
  String get monthlyPassFeature3 => 'प्राथमिकता GPS खोज और फ़ीड प्लेसमेंट';

  @override
  String get monthlyPassFeature4 => 'प्रत्यक्ष ग्राहक आदेश प्रबंधन';

  @override
  String payAndSubscribeMonthly(String price) {
    return 'भुगतान करें और ₹$price / महीने में सदस्यता लें';
  }

  @override
  String get unlimitedPlanBenefits => 'असीमित प्लान के लाभ';

  @override
  String get unlimitedProductCreation => 'असीमित उत्पाद निर्माण';

  @override
  String get unlimitedProductCreationSub =>
      'अपनी दुकान पर बिना किसी सीमा के असीमित उत्पाद जोड़ें और प्रदर्शित करें।';

  @override
  String get unlimitedServiceCreation => 'असीमित सेवा निर्माण';

  @override
  String get unlimitedServiceCreationSub =>
      'स्थानीय ग्राहकों को असीमित व्यावसायिक सेवाएँ बनाएँ और प्रदान करें।';

  @override
  String get unlimitedReelPosting => 'असीमित रील पोस्टिंग';

  @override
  String get unlimitedReelPostingSub =>
      'ग्राहकों को आकर्षित करने के लिए असीमित प्रचार वीडियो रील पोस्ट करें।';

  @override
  String get unlimitedOrderCreation => 'असीमित ऑर्डर निर्माण';

  @override
  String get unlimitedOrderCreationSub =>
      'असीमित ग्राहक ऑर्डर आसानी से स्वीकार और प्रबंधित करें।';

  @override
  String get unlimitedReceiptCreation => 'असीमित रसीद निर्माण';

  @override
  String get unlimitedReceiptCreationSub =>
      'असीमित जीएसटी / डिजिटल बिक्री रसीदें जनरेट और साझा करें।';

  @override
  String get officialVerificationBadge => 'आधिकारिक सत्यापन';

  @override
  String get businessVerificationPlan => 'व्यवसाय सत्यापन योजना';

  @override
  String get officialVerificationFeatures =>
      '• आधिकारिक सत्यापित चेकमार्क बैज समीक्षा\n• पूर्ण पहचान, जीएसटी/दस्तावेज़ और वीडियो सत्यापन\n• एकमुश्त सत्यापन प्रसंस्करण शुल्क';

  @override
  String get verifiedBusinessStatusSub =>
      'सफल व्यवस्थापक अनुमोदन के बाद आधिकारिक सत्यापित व्यापारी स्थिति प्राप्त करें।';

  @override
  String get identityEvidenceValidation => 'पहचान और साक्ष्य सत्यापन';

  @override
  String get identityEvidenceValidationSub =>
      'आपके व्यवसाय पंजीकरण, पते के प्रमाण और दुकान के वीडियो को प्रमाणित करता है।';

  @override
  String get trustCustomerConversion => 'विश्वास और ग्राहक रूपांतरण';

  @override
  String get trustCustomerConversionSub =>
      'GPS खोज और दुकान प्रोफ़ाइल पर आस-पास के ग्राहकों के साथ मजबूत विश्वास बनाएँ।';

  @override
  String get verificationProcessingPolicy => 'सत्यापन प्रसंस्करण नीति';

  @override
  String verificationPolicySub(String price) {
    return '₹$price का सत्यापन शुल्क प्रशासनिक समीक्षा और सत्यापन को कवर करता है। यदि व्यवस्थापक संशोधित साक्ष्य का अनुरोध करता है, तो आप बिना अतिरिक्त शुल्क के दस्तावेज़ पुनः जमा कर सकते हैं।';
  }

  @override
  String get verificationProcessTitle => 'सत्यापन प्रक्रिया';

  @override
  String get verificationStep1 => 'दिशानिर्देशों और शर्तों की समीक्षा करें।';

  @override
  String verificationStep2(String price) {
    return 'Razorpay के माध्यम से ₹$price सत्यापन प्रसंस्करण शुल्क का भुगतान करें।';
  }

  @override
  String get verificationStep3 =>
      'व्यावसायिक दस्तावेज़ (जीएसटी/पंजीकरण/आईडी प्रमाण) जमा करें।';

  @override
  String get verificationStep4 =>
      'एक बार दस्तावेज़ स्वीकृत हो जाने पर, 15-30 सेकंड का दुकान वीडियो अपलोड करें।';

  @override
  String get verificationStep5 =>
      'व्यवस्थापक समीक्षा और आधिकारिक व्यवसाय सत्यापन बैज!';

  @override
  String get verificationGuidelinesAgreement =>
      'मैंने सत्यापन दिशानिर्देशों को पढ़ और समझ लिया है। मैं व्यवस्थापक समीक्षा के लिए आवश्यक व्यावसायिक दस्तावेज़ और दुकान का वीडियो जमा करने के लिए सहमत हूँ।';

  @override
  String payAndContinueVerification(String price) {
    return '₹$price का भुगतान करें और जारी रखें';
  }

  @override
  String get unverifiedBadge => 'असत्यापित';

  @override
  String get upgradePlan => 'अपग्रेड प्लान ⚡';

  @override
  String get checkoutOrder => 'चेकआउट ऑर्डर';

  @override
  String get selfPickup => 'सेल्फ़-पिकअप 🏪';

  @override
  String get selfPickupSelectedSub =>
      'सेल्फ़-पिकअप चुना गया: अपना ऑर्डर लेने के लिए सीधे दुकान पर जाएँ। कोई डिलीवरी शुल्क नहीं! 🏪';

  @override
  String get confirmAndPlaceOrder => 'पुष्टि करें और ऑर्डर दें 🚗💨';

  @override
  String get placePickupOrder => 'पिकअप ऑर्डर दें 🏪';

  @override
  String get createNewReceiptAndOrder => 'नई रसीद और ऑर्डर बनाएँ';

  @override
  String get orderItems => 'ऑर्डर आइटम';

  @override
  String get deliveryAddressLabel => 'डिलीवरी पता:';

  @override
  String get maps => 'मैप्स';

  @override
  String get acceptOrder => 'ऑर्डर स्वीकार करें 🟢';

  @override
  String get rejectOrder => 'ऑर्डर अस्वीकार करें 🔴';

  @override
  String get confirmPayment => 'भुगतान की पुष्टि करें 🟢';

  @override
  String get cancelOrder => 'ऑर्डर रद्द करें 🔴';

  @override
  String get markReady => 'तैयार के रूप में चिह्नित करें 🟢';

  @override
  String get confirmParcelReceived =>
      'पार्सल प्राप्ति की पुष्टि करें / डिलीवरी चिह्नित करें ✅';

  @override
  String get noQrCodeOrUpiUploaded =>
      'दुकान द्वारा अभी तक कोई QR कोड या UPI आईडी अपलोड नहीं किया गया है।\nकृपया सीधे UPI आईडी या व्यक्तिगत रूप से भुगतान करें।';

  @override
  String get scanAndPayWithUpiApps =>
      'किसी भी UPI ऐप (GPay, PhonePe, Paytm, BHIM) से स्कैन करके भुगतान करें';

  @override
  String get amountQr => 'राशि QR';

  @override
  String get pleaseUpdateUpiDetailsFirst =>
      'कस्टम राशि QR कोड जनरेट करने से पहले कृपया अपनी UPI ID भुगतान विवरण अपडेट करें।';

  @override
  String get updateUpi => 'UPI अपडेट करें';

  @override
  String get generateAmountQr => 'राशि QR जनरेट करें';

  @override
  String get enterCustomPayableAmount =>
      'कस्टम देय राशि (₹) दर्ज करें। इस QR को स्कैन करने पर ग्राहक के UPI ऐप में सटीक राशि अपने आप भर जाएगी।';

  @override
  String get payableAmountRupees => 'देय राशि (₹)';

  @override
  String get generateQrCode => 'QR कोड जनरेट करें';

  @override
  String deleteSelectedMessagesConfirm(Object count) {
    return 'क्या आप निश्चित रूप से $count चयनित संदेश हटाना चाहते हैं?';
  }

  @override
  String deletedMessagesSuccess(Object count) {
    return '$count संदेश सफलतापूर्वक हटा दिए गए!';
  }

  @override
  String selectedCount(Object count) {
    return '$count चयनित';
  }

  @override
  String get copySelectedMessages => 'चयनित संदेश कॉपी करें';

  @override
  String get deleteSelectedMessages => 'चयनित संदेश हटाएँ';

  @override
  String get selectMessages => 'संदेश चुनें';

  @override
  String get statusUpdate => 'स्टेटस अपडेट';

  @override
  String customPaymentAmount(String amount) {
    return 'कस्टम भुगतान • ₹$amount';
  }

  @override
  String get deleteShop => 'दुकान हटाएं';

  @override
  String get subtotal => 'उप-योग';

  @override
  String get deliveryFee => 'डिलीवरी शुल्क';

  @override
  String get billedTo => 'बिल धारक';

  @override
  String get priceHeader => 'मूल्य';

  @override
  String get totalHeader => 'कुल';

  @override
  String get qtyHeader => 'मात्रा';

  @override
  String get receiptNo => 'रसीद संख्या:';

  @override
  String get fulfillmentLabel => 'पूर्ति:';

  @override
  String get notesLabel => 'नोट्स:';

  @override
  String get dynamicGeneratedQrPreview =>
      'डायनामिक रूप से उत्पन्न QR पूर्वावलोकन';

  @override
  String get pleaseEnterValidUpiFirst => 'कृपया पहले एक वैध UPI ID दर्ज करें।';

  @override
  String get refreshQrCode => 'QR कोड रिफ्रेश करें';

  @override
  String get gotIt => 'समझ गया';

  @override
  String get openingTime => 'खुलने का समय';

  @override
  String get closingTime => 'बंद होने का समय';

  @override
  String get acceptingCustomerOrders => 'ग्राहक ऑर्डर स्वीकार किए जा रहे हैं';

  @override
  String get turnOnAcceptOrdersSub =>
      'ऐप के जरिए ग्राहक ऑर्डर स्वीकार करने के लिए चालू करें।';

  @override
  String get autoOperationalStatus => 'स्वचालित परिचालन स्थिति';

  @override
  String get openNow => 'अभी खुला है';

  @override
  String get visitStorefront => 'स्टोरफ्रंट देखें';

  @override
  String get removeLogo => 'लोगो हटाएं';

  @override
  String get stockAvailabilityStatus => 'स्टॉक उपलब्धता स्थिति';

  @override
  String get qualityTier => 'गुणवत्ता स्तर';

  @override
  String get displayBadge => 'प्रदर्शन बैज';

  @override
  String get suggestionTag => 'सुझाव टैग';

  @override
  String get customDurationClock => 'कस्टम अवधि घड़ी';

  @override
  String get setDuration => 'अवधि निर्धारित करें';

  @override
  String get setCustomTimeRequired =>
      'इस सेवा के लिए आवश्यक कस्टम समय निर्धारित करें:';

  @override
  String get deleteStatusTitle => 'स्टेटस हटाएं?';

  @override
  String get deleteStatusConfirm =>
      'क्या आप निश्चित रूप से अपना लाइव स्टेटस हटाना चाहते हैं?';

  @override
  String get dailyStatusRemoved => 'दैनिक स्टेटस हटा दिया गया';

  @override
  String get applyTextToCanvas => 'कैनवास पर टेक्स्ट लागू करें';

  @override
  String get fontStyle => 'फॉन्ट शैली:';

  @override
  String get textColor => 'टेक्स्ट का रंग:';

  @override
  String get textBackgroundTag => 'टेक्स्ट पृष्ठभूमि टैग:';

  @override
  String get pleaseEnterStatusOrPhoto =>
      'कृपया स्टेटस टेक्स्ट दर्ज करें या फोटो संलग्न करें';

  @override
  String get dailyStatusPublished =>
      'दैनिक स्टेटस प्रकाशित! एनिमेटेड रिंग सक्रिय की गई।';
}
