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
  String get customerDeliveryLocation => 'ग्राहक डिलीवरी स्थान';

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
      '© 2026 ढूंढो तो (Dhondoo To)। सर्वाधिकार सुरक्षित।';
}
