// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Marathi (`mr`).
class AppLocalizationsMr extends AppLocalizations {
  AppLocalizationsMr([String locale = 'mr']) : super(locale);

  @override
  String get otp => 'ओटीपी';

  @override
  String get today => 'आज';

  @override
  String get yesterday => 'काल';

  @override
  String get buyProduct => 'उत्पादन खरेदी करा';

  @override
  String get bookService => 'सेवा बुक करा';

  @override
  String get justNow => 'आत्ताच';

  @override
  String mAgo(int count) {
    return '$count मिनिटांपूर्वी';
  }

  @override
  String hAgo(int count) {
    return '$count तासांपूर्वी';
  }

  @override
  String get buyNow => 'आता खरेदी करा';

  @override
  String get watchNow => 'आता पहा';

  @override
  String get trackOrder => 'ऑर्डर ट्रॅक करा';

  @override
  String get dismiss => 'काढून टाका';

  @override
  String get login => 'लॉगिन';

  @override
  String get logout => 'लॉगआउट';

  @override
  String get save => 'जतन करा';

  @override
  String saveSomething(String name) {
    return '$name जतन करा';
  }

  @override
  String get search => 'शोधा';

  @override
  String get home => 'होम';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get notifications => 'सूचना';

  @override
  String get profile => 'प्रोफाइल';

  @override
  String get followers => 'फॉलोअर्स';

  @override
  String get following => 'फॉलोइंग';

  @override
  String get follow => 'फॉलो करा';

  @override
  String get viewShop => 'दुकान पहा';

  @override
  String get addProduct => 'उत्पादन जोडा';

  @override
  String get editProduct => 'उत्पादन संपादित करा';

  @override
  String get addReel => 'रील जोडा';

  @override
  String get editReel => 'रील संपादित करा';

  @override
  String get addService => 'सेवा जोडा';

  @override
  String get editService => 'सेवा संपादित करा';

  @override
  String get chat => 'चॅट';

  @override
  String get orders => 'ऑर्डर';

  @override
  String get dashboard => 'डॅशबोर्ड';

  @override
  String get reels => 'रील्स';

  @override
  String get services => 'सेवा';

  @override
  String get products => 'उत्पादने';

  @override
  String get shops => 'दुकाने';

  @override
  String get electronics => 'इलेक्ट्रॉनिक्स';

  @override
  String get groceries => 'किराणा';

  @override
  String get vegetables => 'भाज्या';

  @override
  String get fruits => 'फळे';

  @override
  String get dairy => 'डेअरी';

  @override
  String get bakery => 'बेकरी';

  @override
  String get medicines => 'औषधे';

  @override
  String get fashion => 'फॅशन';

  @override
  String get homeAppliances => 'घरगुती उपकरणे';

  @override
  String get repairs => 'दुरुस्ती';

  @override
  String get cancel => 'रद्द करा';

  @override
  String get delete => 'हटवा';

  @override
  String get copy => 'कॉपी करा';

  @override
  String get retry => 'पुन्हा प्रयत्न करा';

  @override
  String get loading => 'लोड होत आहे...';

  @override
  String get pleaseWait => 'कृपया प्रतीक्षा करा';

  @override
  String get fetchingData => 'डेटा मिळवत आहे...';

  @override
  String get processing => 'प्रक्रिया होत आहे...';

  @override
  String get uploading => 'अपलोड होत आहे...';

  @override
  String get downloading => 'डाउनलोड होत आहे...';

  @override
  String get searching => 'शोधत आहे...';

  @override
  String get creatingShop => 'दुकान तयार करत आहे...';

  @override
  String get creatingProduct => 'उत्पादन तयार करत आहे...';

  @override
  String get saving => 'जतन करत आहे...';

  @override
  String get updating => 'अपडेट करत आहे...';

  @override
  String get deleting => 'हटवत आहे...';

  @override
  String get noDataFound => 'कोणताही डेटा आढळला नाही';

  @override
  String get somethingWentWrong => 'काहीतरी चुकले आहे';

  @override
  String get successfullyUpdated => 'यशस्वीरित्या अपडेट झाले';

  @override
  String hello(String name) {
    return 'नमस्कार $name';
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
      other: '$countString फॉलोअर्स',
      one: '१ फॉलोअर',
      zero: 'फॉलोअर्स नाहीत',
    );
    return '$_temp0';
  }

  @override
  String get productName => 'उत्पादनाचे नाव';

  @override
  String get quantity => 'प्रमाण';

  @override
  String get unit => 'एकक';

  @override
  String get username => 'वापरकर्ता नाव';

  @override
  String get email => 'ईमेल';

  @override
  String get password => 'पासवर्ड';

  @override
  String get confirmPassword => 'पासवर्डची पुष्टी करा';

  @override
  String get createAccount => 'खाते तयार करा';

  @override
  String get alreadyHaveAccount => 'आधीच खाते आहे? साइन इन करा';

  @override
  String get verification => 'सत्यापन';

  @override
  String get registration => 'नोंदणी';

  @override
  String get otpSent => 'ओटीपी ईमेलवर पाठवला आहे';

  @override
  String get verify => 'सत्यापित करा';

  @override
  String get editDetails => 'तपशील संपादित करा';

  @override
  String get forgotPassword => 'पासवर्ड विसरलात?';

  @override
  String get sendResetCode => 'रिसेट कोड पाठवा';

  @override
  String get otpCode => 'ओटीपी कोड';

  @override
  String get selectLanguage => 'भाषा निवडा';

  @override
  String get shoppingCart => 'शॉपिंग कार्ट';

  @override
  String get startShopping => 'खरेदी सुरू करा';

  @override
  String get totalAmount => 'एकूण रक्कम';

  @override
  String get deliveryAddress => 'डिलिव्हरीचा पत्ता';

  @override
  String get placeOrder => 'ऑर्डर द्या';

  @override
  String get clearCart => 'कार्ट साफ करा';

  @override
  String get createShoppingList => 'खरेदी सूची तयार करा';

  @override
  String get manualEntry => 'मॅन्युअल एन्ट्री';

  @override
  String get qty => 'प्रमाण';

  @override
  String get addItem => 'आयटम जोडा';

  @override
  String get editItem => 'आयटम संपादित करा';

  @override
  String get update => 'अपडेट करा';

  @override
  String get viewProfile => 'प्रोफाइल पहा';

  @override
  String get blockUser => 'वापरकर्त्याला ब्लॉक करा';

  @override
  String get clearChat => 'चॅट साफ करा';

  @override
  String get savedMessages => 'जतन केलेले संदेश';

  @override
  String get galleryVideo => 'गॅलरी व्हिडिओ';

  @override
  String get galleryImageTest => 'गॅलरी इमेज टेस्ट';

  @override
  String get cloudinaryUploadTest => 'Cloudinary अपलोड टेस्ट';

  @override
  String get cropImage => 'प्रतिमा क्रॉप करा';

  @override
  String get sessionExpired => 'सत्र संपले आहे';

  @override
  String get appRecovery => 'अॅप रिकव्हरी';

  @override
  String get nearbyLocation => 'जवळपासचे स्थान';

  @override
  String get refreshFeed => 'फीड रिफ्रेश करा';

  @override
  String get retryNow => 'आता पुन्हा प्रयत्न करा';

  @override
  String get notificationOrder => 'ऑर्डर';

  @override
  String get notificationChat => 'चॅट';

  @override
  String get notificationShop => 'दुकान';

  @override
  String get notificationProduct => 'उत्पादन';

  @override
  String get notificationReel => 'रील';

  @override
  String get notificationService => 'सेवा';

  @override
  String notificationFollow(String name) {
    return '$name ने तुम्हाला फॉलो करण्यास सुरुवात केली';
  }

  @override
  String get notificationAdmin => 'अॅडमिन';

  @override
  String get notificationSystem => 'सिस्टम';

  @override
  String get notificationPromotion => 'प्रमोशन';

  @override
  String get notificationShopCreated => 'दुकान तयार झाले';

  @override
  String get notificationShopOpened => 'दुकान उघडले';

  @override
  String get notificationShopClosed => 'दुकान बंद झाले';

  @override
  String get notificationProductHidden => 'उत्पादन लपवले';

  @override
  String get notificationProductOutOfStock => 'स्टॉक संपला';

  @override
  String get notificationProductBackInStock => 'स्टॉक पुन्हा उपलब्ध';

  @override
  String get notificationNewService => 'नवीन सेवा';

  @override
  String get notificationServiceUnavailable => 'सेवा अनुपलब्ध';

  @override
  String get notificationServiceAvailable => 'सेवा उपलब्ध';

  @override
  String get notificationNewReel => 'नवीन रील';

  @override
  String get notificationReelFeatured => 'रील फीचर झाले';

  @override
  String get notificationReelUpdated => 'रील अपडेट झाले';

  @override
  String get notificationChatMessage => 'नवीन संदेश';

  @override
  String get notificationChatSharedShop => 'शेअर केलेले दुकान';

  @override
  String get notificationChatSharedProduct => 'शेअर केलेले उत्पादन';

  @override
  String get notificationChatSharedService => 'शेअर केलेली सेवा';

  @override
  String get notificationChatSharedReel => 'शेअर केलेले रील';

  @override
  String get notificationOrderCreated => 'ऑर्डर दिली';

  @override
  String get notificationOrderAccepted => 'ऑर्डर स्वीकारली';

  @override
  String get notificationOrderCompleted => 'ऑर्डर पूर्ण झाली';

  @override
  String get notificationOrderCancelled => 'ऑर्डर रद्द झाली आहे';

  @override
  String notificationNewProductMessage(String productName, String price) {
    return '$productName @ ₹$price';
  }

  @override
  String get loginFailed => 'लॉगिन अयशस्वी';

  @override
  String get registrationFailed => 'नोंदणी अयशस्वी';

  @override
  String get required => 'आवश्यक';

  @override
  String get invalid => 'अवैध';

  @override
  String get min8Chars => 'किमान ८ अक्षरे';

  @override
  String get cartEmpty => 'तुमची कार्ट रिकामी आहे';

  @override
  String get shop => 'दुकान';

  @override
  String get addNote => 'टीप जोडा (पर्यायी)';

  @override
  String get orderPlacedSuccess => 'ऑर्डर यशस्वीरित्या दिली गेली!';

  @override
  String get orderFailed => 'ऑर्डर देण्यास अपयश';

  @override
  String get enterAddress => 'कृपया डिलिव्हरीचा पत्ता प्रविष्ट करा';

  @override
  String get changeLogo => 'लोगो बदला';

  @override
  String get changeEmail => 'ईमेल बदला';

  @override
  String get changePassword => 'पासवर्ड बदला';

  @override
  String get viewAnalytics => 'अॅनालिटिक्स पहा';

  @override
  String get manageShop => 'दुकान व्यवस्थापित करा';

  @override
  String get createShop => 'दुकान तयार करा';

  @override
  String get yourReels => 'तुमचे रील्स';

  @override
  String get yourOrders => 'तुमच्या ऑर्डर';

  @override
  String get yourProducts => 'तुमची उत्पादने';

  @override
  String get yourServices => 'तुमच्या सेवा';

  @override
  String get language => 'भाषा';

  @override
  String get developerTools => 'डेव्हलपर टूल्स';

  @override
  String get deleteAccount => 'खाते हटवा';

  @override
  String get signOut => 'साइन आउट';

  @override
  String get cameraNotSupported => 'वेबवर कॅमेरा सपोर्ट करत नाही';

  @override
  String get failedToSaveProduct => 'उत्पादन जतन करण्यात अपयश';

  @override
  String get priceWithCurrency => 'किंमत (₹)';

  @override
  String priceDisplay(String price) {
    return '₹$price';
  }

  @override
  String get errorPickingImage => 'प्रतिमा निवडताना त्रुटी';

  @override
  String get errorPickingVideo => 'व्हिडिओ निवडताना त्रुटी';

  @override
  String get pageNotFound => 'पृष्ठ आढळले नाही';

  @override
  String get goHome => 'होमवर जा';

  @override
  String get noData => 'डेटा नाही';

  @override
  String get ok => 'ठिक आहे';

  @override
  String get stayInApp => 'अॅपमध्ये रहा';

  @override
  String get openWebVersion => 'वेब आवृत्ती उघडा';

  @override
  String get locationUpdated => 'स्थान यशस्वीरित्या अपडेट झाले';

  @override
  String get refreshingFeed => 'फीड रिफ्रेश होत आहे...';

  @override
  String get feedUpdated => 'फीड अपडेट झाले!';

  @override
  String addedToCart(String name) {
    return '$name कार्टमध्ये जोडले';
  }

  @override
  String get passwordsDoNotMatch => 'पासवर्ड जुळत नाहीत';

  @override
  String get otpSentEmail => 'तुमच्या ईमेलवर ओटीपी पाठवला आहे';

  @override
  String get otpExact6Digits => 'ओटीपी बरोबर ६ अंकी असावा';

  @override
  String get copiedToClipboard => 'क्लिपबोर्डवर कॉपी केले';

  @override
  String get contactInfo => 'संपर्क माहिती';

  @override
  String get direction => 'दिशा';

  @override
  String distanceKm(String distance) {
    return '$distance किमी';
  }

  @override
  String get about => 'बद्दल';

  @override
  String get markAllAsRead => 'सर्व वाचलेले म्हणून चिन्हांकित करा';

  @override
  String get noNotifications => 'अद्याप कोणतीही सूचना नाही';

  @override
  String get activityLog => 'क्रियाकलाप लॉग';

  @override
  String get noActivity => 'अद्याप कोणतीही हालचाल नाही';

  @override
  String get accept => 'स्वीकारा';

  @override
  String get reject => 'नाकारा';

  @override
  String get startPreparing => 'तयारी सुरू करा';

  @override
  String get readyForDelivery => 'डिलिव्हरीसाठी तयार';

  @override
  String get markDelivered => 'डिलिव्हर केले';

  @override
  String get newReel => 'नवीन रील';

  @override
  String get shopTimings => 'दुकणाची वेळ';

  @override
  String get opening => 'उघडण्याची वेळ';

  @override
  String get closing => 'बंद होण्याची वेळ';

  @override
  String get fetchingLocation => 'स्थान मिळवत आहे...';

  @override
  String get nearbyShops => 'जवळपासची दुकाने';

  @override
  String get noShopsNearby => 'जवळपास कोणतेही दुकान आढळले नाही';

  @override
  String get exploreMore => 'आणखी पहा';

  @override
  String get muteNotifications => 'सूचना बंद करा';

  @override
  String get mediaLinksDocs => 'मीडिया, लिंक्स आणि कागदपत्रे';

  @override
  String get starredMessages => 'तारांकित संदेश';

  @override
  String get reportUser => 'वापरकर्त्याची तक्रार करा';

  @override
  String get reportContent => 'सामग्रीची तक्रार करा';

  @override
  String get whyReporting => 'तुम्ही याची तक्रार का करत आहात?';

  @override
  String get additionalDetailsOptional => 'अतिरिक्त तपशील (पर्यायी)';

  @override
  String get reportSubmittedSuccessfully => 'तक्रार यशस्वीरित्या सादर केली';

  @override
  String get deleteChat => 'चॅट हटवा';

  @override
  String get successful => 'यशस्वी';

  @override
  String get replyingTo => 'उत्तर देत आहे';

  @override
  String get explore => 'एक्सप्लोर करा';

  @override
  String get messages => 'संदेश';

  @override
  String get unread => 'न वाचलेले';

  @override
  String get favorites => 'आवडते';

  @override
  String get all => 'सर्व';

  @override
  String get business => 'व्यवसाय';

  @override
  String get noMessagesYet => 'अद्याप कोणतेही संदेश नाहीत';

  @override
  String get startConversation =>
      'संभाषण सुरू करण्यासाठी दुकान किंवा वापरकर्ता शोधा.';

  @override
  String get searchPeopleMessages => 'लोक किंवा संदेश शोधा';

  @override
  String get typing => 'टाइप करत आहे...';

  @override
  String get online => 'ऑनलाइन';

  @override
  String get failedToSaveService => 'सेवा जतन करण्यात अपयश';

  @override
  String get promoVideo => 'प्रोमो व्हिडिओ';

  @override
  String get serviceName => 'सेवेचे नाव';

  @override
  String get duration => 'कालावधी';

  @override
  String get suggestions => 'सुचवलेले';

  @override
  String get badges => 'बॅजेस';

  @override
  String get offline => 'ऑफलाइन';

  @override
  String lastSeen(String time) {
    return 'शेवटचे पाहिले $time';
  }

  @override
  String get seen => 'पाहिले';

  @override
  String get delivered => 'पोहोचवले';

  @override
  String get sending => 'पाठवत आहे...';

  @override
  String get reply => 'उत्तर द्या';

  @override
  String get forward => 'फॉरवर्ड करा';

  @override
  String get searchMessages => 'संदेश शोधा';

  @override
  String get media => 'मीडिया';

  @override
  String get documents => 'कागदपत्रे';

  @override
  String get camera => 'कॅमेरा';

  @override
  String get gallery => 'गॅलरी';

  @override
  String get validationRequired => 'क्षेत्र आवश्यक आहे';

  @override
  String get validationInvalidEmail => 'अवैध ईमेल';

  @override
  String get validationInvalidPhone => 'अवैध फोन';

  @override
  String get validationPasswordShort => 'पासवर्ड खूप लहान आहे';

  @override
  String get validationNameRequired => 'नाव आवश्यक आहे';

  @override
  String get validationSelectCategory => 'श्रेणी निवडा';

  @override
  String get validationSelectLocation => 'स्थान निवडा';

  @override
  String get validationEnterQuantity => 'प्रमाण प्रविष्ट करा';

  @override
  String get validationEnterPrice => 'किंमत प्रविष्ट करा';

  @override
  String get errorNetwork => 'नेटवर्क त्रुटी';

  @override
  String get errorUnauthorized => 'अनधिकृत';

  @override
  String get errorServerOffline =>
      'सर्व्हर ऑफलाइन आहे. आम्ही पुन्हा जोडण्याचा प्रयत्न करत आहोत...';

  @override
  String get errorTimeout => 'विनंतीची वेळ संपली';

  @override
  String get errorConnection =>
      'इंटरनेट कनेक्शन नाही किंवा सर्व्हरपर्यंत पोहोचता येत नाही';

  @override
  String get errorUserNotFound => 'वापरकर्ता आढळला नाही';

  @override
  String get errorInvalidOtp => 'अवैध ओटीपी';

  @override
  String get errorShopClosed => 'दुकान सध्या बंद आहे';

  @override
  String get errorOutOfStock => 'स्टॉक संपला आहे';

  @override
  String get errorInvalidCredentials => 'अवैध ईमेल किंवा पासवर्ड';

  @override
  String get errorEmailExists => 'ईमेल आधीच अस्तित्वात आहे';

  @override
  String get errorWeakPassword => 'पासवर्ड खूप कमकुवत आहे';

  @override
  String get errorPermissionDenied => 'परवानगी नाकारली';

  @override
  String get errorNotFound => 'स्त्रोत सापडला नाही';

  @override
  String get errorInternal => 'अंतर्गत सर्व्हर त्रुटी';

  @override
  String notificationNewMessage(String name) {
    return '$name कडून नवीन संदेश';
  }

  @override
  String notificationNewProduct(String shopName) {
    return '$shopName ने नवीन उत्पादन जोडले';
  }

  @override
  String get notificationOrderReceived => 'नवीन ऑर्डर प्राप्त झाली!';

  @override
  String get notificationOrderConfirmed => 'तुमची ऑर्डर निश्चित झाली आहे';

  @override
  String get notificationPaymentSuccess => 'पेमेंट यशस्वी झाले';

  @override
  String get cameraNotSupportedOnWeb =>
      'वेबवर CameraAwesome सपोर्ट करत नाही. कृपया प्रत्यक्ष डिव्हाइसवर चाचणी करा.';

  @override
  String errorUsingCamera(String error) {
    return 'कॅमेरा वापरताना त्रुटी: $error';
  }

  @override
  String get scanner => 'स्कॅनर';

  @override
  String get updateGpsLocation => 'GPS स्थान अपडेट करा';

  @override
  String get nearby => 'जवळपास';

  @override
  String updateFailed(String error) {
    return 'अपडेट अयशस्वी: $error';
  }

  @override
  String errorWithDetails(String error) {
    return 'त्रुटी: $error';
  }

  @override
  String get confirmClearCart => 'तुम्ही खात्रीने सर्व आयटम हटवू इच्छिता का?';

  @override
  String addedToCartSuccess(String name) {
    return '$name कार्टमध्ये जोडले!';
  }

  @override
  String failedToAddToCart(String error) {
    return 'कार्टमध्ये जोडण्यास अपयश: $error';
  }

  @override
  String failedToUpdateQuantity(String error) {
    return 'प्रमाण अपडेट करण्यास अपयश: $error';
  }

  @override
  String get downloadStarted => 'डाउनलोड सुरू झाले...';

  @override
  String sharedTo(String name) {
    return '$name ला शेअर केले';
  }

  @override
  String get shareToChat => 'चॅटवर शेअर करा';

  @override
  String get send => 'पाठवा';

  @override
  String get viewReel => 'रील पहा';

  @override
  String get reportReel => 'रील की तक्रार करा';

  @override
  String get saveReel => 'रील जतन करा';

  @override
  String get editReelPost => 'रील संपादित करा';

  @override
  String get whoCanComment => 'तुमच्या पोस्टवर कोण कमेंट करू शकते?';

  @override
  String get editPrivacy => 'गोपनीयता संपादित करा';

  @override
  String get moveToArchive => 'अर्काइव्हमध्ये हलवा';

  @override
  String get moveToTrash => 'ट्रॅशमध्ये हलवा';

  @override
  String get trashDeletionNotice =>
      'तुमच्या ट्रॅशमधील आयटम ३० दिवसांनंतर हटवले जातात.';

  @override
  String get turnOffStars => 'या पोस्टसाठी स्टार्स बंद करा';

  @override
  String get turnOffNotifications => 'या पोस्टसाठी सूचना बंद करा';

  @override
  String get copyLink => 'लिंक कॉपी करा';

  @override
  String get sharePartnershipCode => 'भागीदारी जाहिरात कोड शेअर करा';

  @override
  String get locatoCreator => 'Dhondoo To क्रिएटर';

  @override
  String get viewProduct => 'उत्पादन पहा';

  @override
  String get cameraTest => 'कॅमेरा चाचणी';

  @override
  String get openCamera => 'कॅमेरा उघडा';

  @override
  String get imagePreviewNotAvailable =>
      'वेबवर प्रतिमा पूर्वावलोकन उपलब्ध नाही';

  @override
  String get metadata => 'मेटाडेटा';

  @override
  String get retakePhoto => 'पुन्हा फोटो घ्या';

  @override
  String get capturePhoto => 'फोटो घ्या';

  @override
  String get recordVideo => 'व्हिडिओ रेकॉर्ड करा';

  @override
  String get retake => 'पुन्हा घ्या';

  @override
  String get upload => 'अपलोड करा';

  @override
  String get uploadingToCloudinary => 'Cloudinary वर अपलोड होत आहे...';

  @override
  String get uploadResult => 'अपलोड निकाल';

  @override
  String get startNewTest => 'नवीन चाचणी सुरू करा';

  @override
  String get mediaDiagnostics => 'मीडिया डायग्नोस्टिक्स';

  @override
  String get permissionsStatus => 'परवानगी स्थिती';

  @override
  String get deviceInformation => 'डिव्हाइस माहिती';

  @override
  String get refreshDiagnostics => 'रिफ्रेश करा';

  @override
  String get reset => 'रिसेट';

  @override
  String get videoRecordingTest => 'व्हिडिओ रेकॉर्डिंग चाचणी';

  @override
  String get recordAgain => 'पुन्हा रेकॉर्ड करा';

  @override
  String get notificationSettings => 'सूचना सेटिंग्ज';

  @override
  String get alerts => 'अलर्ट्स';

  @override
  String get orderNotifications => 'ऑर्डर सूचना';

  @override
  String get orderNotificationsSub => 'तुमच्या ऑर्डर्सबद्दल अपडेट्स';

  @override
  String get chatNotifications => 'चॅट सूचना';

  @override
  String get chatNotificationsSub => 'दुकाने आणि वापरकर्त्यांकडून थेट संदेश';

  @override
  String get reelNotifications => 'रील सूचना';

  @override
  String get reelNotificationsSub =>
      'तुम्ही फॉलो करत असलेल्या चॅनेलचे नवीन रील्स';

  @override
  String get shopping => 'खरेदी';

  @override
  String get productUpdates => 'उत्पादन अपडेट्स';

  @override
  String get productUpdatesSub => 'किंमत कमी होणे आणि नवीन आवक';

  @override
  String get shopUpdates => 'दुकान अपडेट्स';

  @override
  String get shopUpdatesSub => 'दुकानातील घोषणा';

  @override
  String get other => 'इतर';

  @override
  String get promotions => 'प्रमोशन';

  @override
  String get promotionsSub => 'विशेष ऑफर आणि सवलती';

  @override
  String get followersNotification => 'फॉलोअर सूचना';

  @override
  String get followersNotificationSub => 'जेव्हा कोणी तुम्हाला फॉलो करते';

  @override
  String get adminMessages => 'अॅडमिन संदेश';

  @override
  String get adminMessagesSub => 'Dhondoo To कडून महत्त्वाचे अपडेट्स';

  @override
  String get markAsRead => 'वाचलेले म्हणून चिन्हांकित करा';

  @override
  String get total => 'एकूण';

  @override
  String get comments => 'टिप्पण्या';

  @override
  String get noCommentsYet => 'रीलच्या टिप्पण्या येथे दिसतील';

  @override
  String get failedToPostReel => 'रील पोस्ट करण्यात अपयश';

  @override
  String get selectVideo => 'व्हिडिओ निवडा';

  @override
  String get thumbnail => 'थंबनेल';

  @override
  String get writeCaption => 'कॅप्शन लिहा...';

  @override
  String get category => 'श्रेणी';

  @override
  String get share => 'शेअर करा';

  @override
  String get noShareOptions => 'शेअरिंग पर्याय येथे दिसतील';

  @override
  String get reelLinkCopied => 'रील लिंक क्लिपबोर्डवर कॉपी केली!';

  @override
  String get linkCopied => 'लिंक कॉपी केली!';

  @override
  String get logoUpdated => 'लोगो यशस्वीरित्या अपडेट झाला';

  @override
  String failedToUpdateLogo(String error) {
    return 'लोगो अपडेट करण्यात अपयश: $error';
  }

  @override
  String get bannerUpdated => 'बॅनर यशस्वीरित्या अपडेट झाला';

  @override
  String failedToUpdateBanner(String error) {
    return 'बॅनर अपडेट करण्यात अपयश: $error';
  }

  @override
  String get themeModeSystem => 'थीम मोड सिस्टम सेटिंग्जनुसार';

  @override
  String errorLoadingAccount(String error) {
    return 'खाते लोड करण्यात त्रुटी: $error';
  }

  @override
  String failedToUpdateEmail(String error) {
    return 'ईमेल अपडेट करण्यात अपयश: $error';
  }

  @override
  String get confirmDeleteAccount =>
      'तुम्हाला तुमचे खाते नक्की हटवायचे आहे का? ही क्रिया कायमस्वरूपी आहे.';

  @override
  String get createShopFirst => 'आधी तुम्हाला तुमचे दुकान तयार करावे लागेल';

  @override
  String get fillRequiredFields => 'आवश्यक फील्ड भरा';

  @override
  String get productImages => 'उत्पादनांच्या प्रतिमा';

  @override
  String get videoAndCaptionRequired => 'व्हिडिओ आणि कॅप्शन आवश्यक आहेत';

  @override
  String get mediaAssets => 'मीडिया मालमत्ता';

  @override
  String get locationPermissionRequired =>
      'दुकान तयार करण्यासाठी स्थान परवानगी द्या';

  @override
  String get shopDetails => 'दुकान तपशील';

  @override
  String get addressInformation => 'पत्त्याची माहिती';

  @override
  String get operationalSettings => 'ऑपरेशनल सेटिंग्ज';

  @override
  String get open => 'उघडे';

  @override
  String get closed => 'बंद';

  @override
  String get autoTimeBased => 'ऑटो (वेळेवर आधारित)';

  @override
  String get acceptingOrders => 'ऑर्डर स्वीकारत आहे';

  @override
  String get allowPlaceOrders => 'ग्राहकांना ऑर्डर देण्याची परवानगी द्या';

  @override
  String get autoMode => 'ऑटो मोड';

  @override
  String get autoModeDescription => 'वेळेनुसार उघडा/बंद करा';

  @override
  String get location => 'स्थान';

  @override
  String get moreFromThisShop => 'या दुकानातून आणखी';

  @override
  String get noOtherItems => 'इतर कोणतीही वस्तू नाही.';

  @override
  String get storeClosedOrderingDisabled =>
      'ऑर्डर देणे अक्षम आहे. दुकान बंद आहे.';

  @override
  String get moreFromThisProvider => 'या प्रदात्याकडून आणखी';

  @override
  String get noDescription => 'कोणतेही वर्णन दिले नाही.';

  @override
  String get description => 'वर्णन';

  @override
  String get myShopQr => 'माझ्या दुकानाचा QR';

  @override
  String get myOrdersBuying => 'माझ्या ऑर्डर्स (खरेदी)';

  @override
  String get yourOrdersSelling => 'तुमच्या ऑर्डर्स (विक्री)';

  @override
  String get noOrdersReceived => 'अद्याप कोणतीही ऑर्डर प्राप्त झाली नाही.';

  @override
  String get noOrdersYet => 'तुमच्याकडे अद्याप कोणतीही ऑर्डर नाही.';

  @override
  String get seller => 'विक्रेता';

  @override
  String get customer => 'ग्राहक';

  @override
  String get orderRequested => 'विनंती केली';

  @override
  String get orderAccepted => 'स्वीकारली';

  @override
  String get orderPreparing => 'तयार होत आहे';

  @override
  String get orderReady => 'तयार';

  @override
  String get orderDelivered => 'पोहोचवली';

  @override
  String get orderCancelled => 'रद्द';

  @override
  String get orderRejected => 'नाकारली';

  @override
  String qrCodeSaved(String path) {
    return 'QR कोड $path वर जतन केला';
  }

  @override
  String get download => 'डाउनलोड';

  @override
  String get createListManually => 'मॅन्युअली यादी तयार करा';

  @override
  String get productNameExample => 'उदा. दूध';

  @override
  String get unitExample => 'उदा. किलो, नग, पाकीट';

  @override
  String get unitKg => 'किलो';

  @override
  String get unitGm => 'ग्रॅम';

  @override
  String get unitMl => 'मि.ली.';

  @override
  String get unitLtr => 'लिटर';

  @override
  String get unitPcs => 'नग';

  @override
  String get unitPkt => 'पाकीट';

  @override
  String get noItemsAddedYet => 'अद्याप कोणतीही वस्तू जोडली नाही';

  @override
  String get confirmList => 'यादीची पुष्टी करा';

  @override
  String get reviewList => 'यादीचे पुनरावलोकन करा';

  @override
  String get reviews => 'पुनरावलोकने';

  @override
  String get noReviewsYet =>
      'अद्याप कोणतीही पुनरावलोकने नाहीत. तुमचे विचार शेअर करणारे पहिले व्हा!';

  @override
  String get writeReview => 'पुनरावलोकन लिहा';

  @override
  String get shareExperience => 'तुमचा अनुभव शेअर करा...';

  @override
  String get submitReview => 'पुनरावलोकन सादर करा';

  @override
  String get submitReport => 'तक्रार सादर करा';

  @override
  String get testKey => 'चाचणी';

  @override
  String get reviewSubmitted => 'पुनरावलोकन सादर केले!';

  @override
  String get anonymous => 'अनामिक';

  @override
  String get matchingProducts => 'जुळणारी उत्पादने';

  @override
  String get noItemsInList => 'तुमच्या यादीत कोणत्याही वस्तू नाहीत';

  @override
  String get noMatchesFoundNearby => 'जवळपास काहीही आढळले नाही';

  @override
  String shareProductText(String title, String price) {
    return 'Dhondoo To वर ₹$price मध्ये हे $title पहा!';
  }

  @override
  String get pleaseLoginToComment => 'कृपया कमेंट करण्यासाठी लॉगिन करा';

  @override
  String get addComment => 'कमेंट जोडा...';

  @override
  String get noCommentsYetBeFirst =>
      'अद्याप कोणतीही कमेंट नाही. पहिली कमेंट करा!';

  @override
  String get review => 'पुनरावलोकन';

  @override
  String get report => 'तक्रार';

  @override
  String get addToCart => 'कार्टमध्ये जोडा';

  @override
  String bookingDisabledStoreClosed(String status) {
    return 'ऑर्डर देणे अक्षम आहे. दुकान सध्या $status आहे';
  }

  @override
  String get stockStatus => 'स्टॉक स्थिती';

  @override
  String get visibility => 'दृश्यमानता';

  @override
  String get orderType => 'ऑर्डर प्रकार';

  @override
  String get quality => 'गुणवत्ता';

  @override
  String get available => 'उपलब्ध';

  @override
  String get lowStock => 'कमी स्टॉक';

  @override
  String get outOfStock => 'स्टॉक संपला';

  @override
  String get public => 'सार्वजनिक';

  @override
  String get private => 'खाजगी';

  @override
  String get hidden => 'लपवलेले';

  @override
  String get preOrder => 'प्री-ऑर्डर';

  @override
  String get standard => 'स्टँडर्ड';

  @override
  String get premium => 'प्रीमियम';

  @override
  String get luxury => 'लक्झरी';

  @override
  String get recommended => 'शिफारस केलेले';

  @override
  String get new_badge => 'नवीन';

  @override
  String get low_stock => 'कमी स्टॉक';

  @override
  String get thisWeek => 'या आठवड्यात';

  @override
  String get older => 'जुने';

  @override
  String get messageDeleted => 'संदेश हटवला';

  @override
  String get english => 'इंग्रजी';

  @override
  String get hindi => 'हिंदी';

  @override
  String get bengali => 'बंगाली';

  @override
  String get marathi => 'मराठी';

  @override
  String get tamil => 'तमिळ';

  @override
  String get telugu => 'तेलगू';

  @override
  String get kannada => 'कन्नड';

  @override
  String get malayalam => 'मल्याळम';

  @override
  String get gujarati => 'गुजराती';

  @override
  String get punjabi => 'पंजाबी';

  @override
  String get odia => 'ओडिया';

  @override
  String get assamese => 'आसामी';

  @override
  String get suspended => 'निलंबित';

  @override
  String get underReview => 'पुनरावलोकनाधीन';

  @override
  String get toggleTheme => 'थीम बदला';

  @override
  String deleteConfirmation(String type) {
    return 'तुम्ही खात्रीने हे $type हटवू इच्छिता का?';
  }

  @override
  String get village => 'गाव';

  @override
  String get block => 'ब्लॉक';

  @override
  String get district => 'जिल्हा';

  @override
  String get state => 'राज्य';

  @override
  String get country => 'देश';

  @override
  String get pincode => 'पिनकोड';

  @override
  String get mobileNumber => 'मोबाईल नंबर';

  @override
  String get businessEmail => 'व्यावसायिक ईमेल';

  @override
  String get manualOverrideStatus => 'मॅन्युअल ओव्हरराइड स्थिती';

  @override
  String get updateShop => 'दुकान अपडेट करा';

  @override
  String get shopUpdated => 'दुकान यशस्वीरित्या अपडेट झाले!';

  @override
  String get shopCreated => 'दुकान यशस्वीरित्या तयार झाले!';

  @override
  String get locationNotDetected => 'स्थान आढळले नाही';

  @override
  String coordinates(Object lat, Object lng) {
    return 'कोऑर्डिनेट्स: $lat, $lng';
  }

  @override
  String get you => 'तुम्ही';

  @override
  String get newUser => 'नवीन वापरकर्ता?';

  @override
  String get newToLocato => 'Dhondoo To वर नवीन आहात?';

  @override
  String get like => 'आवडले';

  @override
  String get product => 'उत्पादन';

  @override
  String get service => 'सेवा';

  @override
  String get reasonSpam => 'स्पॅम';

  @override
  String get reasonFakeInfo => 'चुकीची माहिती';

  @override
  String get reasonHarassment => 'छळ';

  @override
  String get reasonAbuse => 'गैरवापर';

  @override
  String get reasonCopyright => 'कॉपीराइट';

  @override
  String get reasonAdultContent => 'प्रौढ सामग्री';

  @override
  String get reasonViolence => 'हिंसा';

  @override
  String get reasonOther => 'इतर';

  @override
  String get ocrLanguage => 'OCR भाषा';

  @override
  String get fromCamera => 'कॅमेरा मधून';

  @override
  String get fromGallery => 'गॅलरी मधून';

  @override
  String get testCameraCapture => 'कॅमेरा फोटो कॅप्चर चाचणी';

  @override
  String get testVideoRecording => 'कॅमेरा व्हिडिओ रेकॉर्डिंग चाचणी';

  @override
  String get testImagePicking => 'गॅलरीतून प्रतिमा निवडण्याची चाचणी';

  @override
  String get testVideoPicking => 'गॅलरीतून व्हिडिओ निवडण्याची चाचणी';

  @override
  String get testCloudinaryUpload => 'Cloudinary वर मीडिया अपलोड चाचणी';

  @override
  String get checkPermissionsInfo => 'परवानग्या आणि डिव्हाइस माहिती तपासा';

  @override
  String get books => 'पुस्तके';

  @override
  String get toys => 'खेळणी';

  @override
  String get stationery => 'स्टेशनरी';

  @override
  String get hardware => 'हार्डवेअर';

  @override
  String get electricals => 'इलेक्ट्रिकल्स';

  @override
  String get petSupplies => 'पाळीव प्राण्यांचे साहित्य';

  @override
  String get sports => 'खेळ';

  @override
  String get beauty => 'सौंदर्य';

  @override
  String get health => 'आरोग्य';

  @override
  String get jewelry => 'दागिने';

  @override
  String get automotive => 'ऑटोमोटिव्ह';

  @override
  String get furniture => 'फर्निचर';

  @override
  String get mobilePhones => 'मोबाईल फोन्स';

  @override
  String get laptops => 'लॅपटॉप्स';

  @override
  String get fileName => 'फाईलचे नाव';

  @override
  String get filePath => 'फाईलचा मार्ग';

  @override
  String get fileSize => 'फाईलचा आकार';

  @override
  String get captureTime => 'कॅप्चर करण्याची वेळ';

  @override
  String get resolution => 'रिझोल्यूशन';

  @override
  String get unknown => 'अज्ञात';

  @override
  String get pickVideo => 'व्हिडिओ निवडा';

  @override
  String get pickImage => 'प्रतिमा निवडा';

  @override
  String get sentImage => 'प्रतिमा पाठवली';

  @override
  String get sentVideo => 'व्हिडिओ पाठवला';

  @override
  String get photo => 'फोटो';

  @override
  String get video => 'व्हिडिओ';

  @override
  String get pleaseLoginToUpdateLocation =>
      'स्थान अपडेट करण्यासाठी कृपया लॉगिन करा';

  @override
  String get couldNotGetLocation => 'सध्याचे स्थान मिळू शकले नाही';

  @override
  String get pending => 'प्रलंबित';

  @override
  String get active => 'सक्रिय';

  @override
  String get inactive => 'निष्क्रिय';

  @override
  String get approved => 'मंजूर';

  @override
  String get rejected => 'नाकारले';

  @override
  String get sessionExpiredMessage =>
      'तुमचे सत्र संपले आहे. कृपया सुरू ठेवण्यासाठी पुन्हा लॉगिन करा.';

  @override
  String get appRecoveredFromCrash => 'अॅप अनपेक्षित त्रुटीतून सावरले आहे.';

  @override
  String get call => 'कॉल करा';

  @override
  String shareLocationText(String url) {
    return 'हे स्थान पहा: $url';
  }

  @override
  String shareProfileText(String name, String id) {
    return '$name सोबत Dhondoo To वर चॅट करा! ID: $id';
  }

  @override
  String get status => 'स्थिती';

  @override
  String get success => 'यश';

  @override
  String get failed => 'अयशस्वी';

  @override
  String get seconds => 'सेकंद';

  @override
  String get account => 'खाते';

  @override
  String get preferences => 'प्राधान्ये';

  @override
  String get support => 'सपोर्ट';

  @override
  String get helpSupport => 'मदत आणि सपोर्ट';

  @override
  String get dangerZone => 'धोकादायक विभाग';

  @override
  String get admin => 'अॅडमिन';

  @override
  String get general => 'सामान्य';

  @override
  String get beFirstInArea =>
      'तुमच्या परिसरात तुमचे दुकान ऑनलाइन आणणारे पहिले व्हा!';

  @override
  String get promoteWithReels =>
      'ग्राहकांना आकर्षित करण्यासाठी रील्स बनवा आणि तुमच्या दुकानाचा प्रचार करा!';

  @override
  String get addFirstProductHook =>
      'विक्री सुरू करण्यासाठी तुमचे पहिले उत्पादन जोडा!';

  @override
  String get addFirstServiceHook =>
      'तुमच्या सेवा देण्यासाठी तुमची पहिली सेवा जोडा!';

  @override
  String get watchGuide => 'मार्गदर्शक पहा';

  @override
  String get createShopNow => 'आताच दुकान तयार करा';

  @override
  String get analytics => 'अॅनालिटिक्स';

  @override
  String get totalRevenue => 'एकूण महसूल';

  @override
  String get totalOrders => 'एकूण ऑर्डर';

  @override
  String get productsSold => 'विकलेली उत्पादने';

  @override
  String get servicesBooked => 'बुक केलेल्या सेवा';

  @override
  String get last7Days => 'मागील ७ दिवस';

  @override
  String get last30Days => 'मागील ३० दिवस';

  @override
  String get thisMonth => 'हा महिना';

  @override
  String get lastMonth => 'मागील महिना';

  @override
  String get noSalesFound => 'कोणतीही विक्री आढळली नाही';

  @override
  String get noSalesFoundDescription =>
      'ग्राहकांनी ऑर्डर दिल्यावर विक्री येथे दिसेल.';

  @override
  String get createShopToAccessAnalytics =>
      'अॅनालिटिक्स पाहण्यासाठी दुकान तयार करा.';

  @override
  String get filter => 'फिल्टर';

  @override
  String get calculator => 'कॅल्क्युलेटर';

  @override
  String get fullName => 'पूर्ण नाव';

  @override
  String get managePaymentMethods => 'पेमेंट पद्धती आणि QR व्यवस्थापित करा';

  @override
  String get shopUpiId => 'दुकानाचा UPI आयडी / VPA';

  @override
  String get payViaUpiApp => 'GPay / PhonePe / Paytm द्वारे पैसे द्या ⚡';

  @override
  String get copyUpiId => 'कॉपी करा';

  @override
  String upiIdCopied(String upi) {
    return 'UPI आयडी कॉपी झाला: $upi! 📋';
  }

  @override
  String get scanShopQrCode => 'किंवा दुकानाचा QR कोड स्कॅन करा 📷';

  @override
  String get paymentNotesInstructions => 'ग्राहकांसाठी पेमेंट नोट्स आणि सूचना';

  @override
  String get savePaymentDetails => 'पेमेंट तपशील जतन करा';

  @override
  String get bookCourierDispatch => 'पार्सल बुक करा / ऑर्डर पाठवा 🛵';

  @override
  String get openInGoogleMaps => 'Google Maps / Uber मध्ये उघडा 🗺️';

  @override
  String get customerDeliveryLocation => 'ग्राहकाचे डिलिव्हरी ठिकाण';

  @override
  String get confirmDispatchNotifyCustomer =>
      'डिस्पॅचची पुष्टी करा आणि ग्राहकाला कळवा 🛵';

  @override
  String get payShopViaQrUpi => 'QR / UPI अॅपद्वारे दुकानाला पैसे द्या ⚡';

  @override
  String get urdu => 'उर्दू';

  @override
  String get autoDetectLanguage => 'स्थानावरून भाषा आपोआप ओळखा 🌐';

  @override
  String get autoDetectLanguageSub =>
      'तुमच्या GPS स्थानाचा वापर करून प्रादेशिक भाषा आपोआप निवडा';

  @override
  String get manageBusiness => 'व्यवसाय व्यवस्थापित करा';

  @override
  String get createBusiness => 'व्यवसाय तयार करा';

  @override
  String get authRequired => 'लॉगिन आवश्यक आहे';

  @override
  String get loginToViewOrders =>
      'तुमच्या ऑर्डर पाहण्यासाठी आणि खरेदीचा इतिहास पाहण्यासाठी कृपया लॉगिन करा.';

  @override
  String get loginToViewCart =>
      'तुमची शॉपिंग कार्ट पाहण्यासाठी, आयटम जोडण्यासाठी आणि ऑर्डर देण्यासाठी कृपया लॉगिन करा.';

  @override
  String get loginRegisterBtn => 'लॉगिन / नोंदणी करा';

  @override
  String get termsOfService => 'सेवा अटी';

  @override
  String get privacyPolicy => 'गोपनीयता धोरण';

  @override
  String get readPrivacyPolicy => 'गोपनीयता धोरण वाचा';

  @override
  String get viewTermsOfService => 'सेवा अटी पहा';

  @override
  String get acknowledgeAndClose => 'मान्य करा आणि बंद करा';

  @override
  String get iAgreeToThe => 'मी सहमत आहे ';

  @override
  String get andWord => ' आणि ';

  @override
  String get acceptTermsPrivacyError =>
      'पुढे जाण्यासाठी कृपया सेवा अटी आणि गोपनीयता धोरण स्वीकारा.';

  @override
  String get governedUnderIndianLaw => 'भारतीय कायद्यांच्या अधीन';

  @override
  String get dpdpaCompliantBadge => 'DPDPA 2023 आणि IT नियम 2021 सुसंगत';

  @override
  String get effectiveDateLabel => 'प्रभावी तारीख: नोव्हेंबर २०२६';

  @override
  String get lastUpdatedLabel => 'शेवटचे अद्यतन: ३० नोव्हेंबर २०२६';

  @override
  String get jurisdictionLabel => 'अधिकार क्षेत्र: भारतीय प्रजासत्ताक';

  @override
  String get allRightsReservedFooter => '© २०२६ Dhondoo To. सर्व हक्क राखीव.';

  @override
  String get channelChatName => 'चॅट संदेश';

  @override
  String get channelChatDesc => 'रिअल-टाइम डायरेक्ट चॅट संदेश';

  @override
  String get channelOrdersName => 'ऑर्डर्स';

  @override
  String get channelOrdersDesc => 'ऑर्डर स्थिती आणि अपडेट्स';

  @override
  String get channelShopUpdatesName => 'दुकान अपडेट्स';

  @override
  String get channelShopUpdatesDesc => 'दुकानाची स्थिती आणि घोषणा';

  @override
  String get channelProductUpdatesName => 'उत्पादन अपडेट्स';

  @override
  String get channelProductUpdatesDesc =>
      'नवीन उत्पादने, स्टॉक अपडेट्स आणि ऑफर्स';

  @override
  String get channelServiceUpdatesName => 'सेवा अपडेट्स';

  @override
  String get channelServiceUpdatesDesc => 'नवीन सेवा आणि उपलब्धता अपडेट्स';

  @override
  String get channelReelUpdatesName => 'रील अपडेट्स';

  @override
  String get channelReelUpdatesDesc =>
      'नवीन रील्स आणि वैशिष्ट्यीकृत व्हिडिओ अपडेट्स';

  @override
  String get channelFollowUpdatesName => 'फॉलो अपडेट्स';

  @override
  String get channelFollowUpdatesDesc => 'नवीन फॉलोअर्स आणि सोशल क्रियाकलाप';

  @override
  String get channelGeneralUpdatesName => 'सामान्य अपडेट्स';

  @override
  String get channelGeneralUpdatesDesc => 'अॅप सूचना आणि घोषणा';

  @override
  String brandBulletTime(String time) {
    return 'Dhondoo To • $time';
  }

  @override
  String get userNotLoggedIn => 'वापरकर्ता लॉग इन केलेला नाही';

  @override
  String get shopIdRequiredUpdateOrder =>
      'ऑर्डर स्थिती अपडेट करण्यासाठी दुकान ID आवश्यक आहे';

  @override
  String get invalidResponseFormat => 'अवैध प्रतिसाद स्वरूप';

  @override
  String get otpVerificationFailed => 'OTP पडताळणी अयशस्वी';

  @override
  String get failedToSendOtp => 'OTP पाठवणे अयशस्वी';

  @override
  String get passwordResetFailed => 'पासवर्ड रीसेट अयशस्वी';

  @override
  String get googleUserDetailsFailed =>
      'Google कडून वापरकर्ता तपशील मिळवणे अयशस्वी';

  @override
  String get firebaseIdTokenFailed => 'Firebase ID टोकन मिळवणे अयशस्वी';

  @override
  String get googleAuthFailed => 'Google प्रमाणीकरण अयशस्वी';

  @override
  String get failedToChangeEmail => 'ईमेल बदलणे अयशस्वी';

  @override
  String get failedToDeleteAccount => 'खाते हटवणे अयशस्वी';

  @override
  String get startupCheckingInternet => 'इंटरनेट तपासत आहे...';

  @override
  String get startupNoInternet => 'इंटरनेट कनेक्शन नाही';

  @override
  String get startupAuthenticating => 'प्रमाणीकरण होत आहे...';

  @override
  String get startupCheckingPermissions => 'परवानग्या तपासत आहे...';

  @override
  String get startupLoadingSystem => 'सिस्टम डेटा लोड होत आहे...';

  @override
  String get startupPreparingMarketplace => 'बाजारपेठ तयार होत आहे...';

  @override
  String get startupLoadingProfile => 'प्रोफाइल लोड होत आहे...';

  @override
  String get startupAlmostReady => 'जवळजवळ तयार...';

  @override
  String get installPwaTitle => 'Dhondoo To वेब अॅप इंस्टॉल करा';

  @override
  String get installPwaSubtitle =>
      'जलद, पूर्ण-स्क्रीन प्रवेशासाठी होम स्क्रीनवर जोडा';

  @override
  String get installBtn => 'इंस्टॉल करा';

  @override
  String get serverUnreachableRetrying =>
      'सर्व्हर सध्या उपलब्ध नाही. पुन्हा प्रयत्न करत आहे...';

  @override
  String get newWebsiteDeploymentTitle => 'नवीन वेबसाइट अपडेट उपलब्ध आहे!';

  @override
  String deploymentCommitsCompare(String current, String latest) {
    return 'सध्याचे: $current → नवीनतम: $latest';
  }

  @override
  String get moveToLatestDeployment => 'नवीनतम डिप्लॉयमेंटवर जा';

  @override
  String get selectLocation => 'स्थान निवडा';

  @override
  String get confirmLocation => 'स्थानाची पुष्टी करा';

  @override
  String pincodeLabel(String pincode) {
    return 'पिनकोड $pincode';
  }

  @override
  String get currentGpsLocation => 'सध्याचे GPS स्थान';

  @override
  String get changeBtn => 'बदला';

  @override
  String get pinpointExactLocation => 'अचूक स्थान निवडा';

  @override
  String get confirmExactPin => 'अचूक पिनची पुष्टी करा';

  @override
  String get gpsSignalUnavailable => 'GPS सिग्नल उपलब्ध नाही';

  @override
  String get gpsHardwareDisabledMsg =>
      'डिव्हाइसचा GPS बंद किंवा अवरोधित आहे. कृपया सेटिंग्जमध्ये लोकेशन सेवा चालू करा, किंवा वरील शोध पट्टीत तुमचा पिनकोड / शहर टाइप करा.';

  @override
  String get searchAreaExample => 'उदा. 411001 किंवा पुणे';

  @override
  String get searchArea => 'परिसर शोधा';

  @override
  String get closeLocationMap => 'स्थान नकाशा बंद करा';

  @override
  String get satelliteOn => 'सॅटेलाइट चालू';

  @override
  String get satellite => 'सॅटेलाइट';

  @override
  String get moveMapToPlacePin => 'पिन ठेवण्यासाठी नकाशा हलवा';

  @override
  String get exactShopAreaPin => 'दुकानाचा / परिसराचा अचूक पिन';

  @override
  String get searchLocationHint =>
      '६ अंकी पिनकोड, शहर किंवा महत्त्वाचे ठिकाण टाइप करा...';

  @override
  String get liveGpsChip => '📍 थेट GPS';

  @override
  String get enterPincodeChip => '📮 पिनकोड टाका';

  @override
  String get cityDelhiNcr => 'दिल्ली NCR';

  @override
  String get cityMumbai => 'मुंबई';

  @override
  String get cityBengaluru => 'बेंगळुरू';

  @override
  String get cityKolkata => 'कोलकाता';

  @override
  String get cityChennai => 'चेन्नई';

  @override
  String get cityHyderabad => 'हैदराबाद';

  @override
  String get cityPune => 'पुणे';

  @override
  String get cityJaipur => 'जयपूर';

  @override
  String get mapDragGuidance =>
      'तुमच्या परिसरावर किंवा दुकानावर लाल पिन ठेवण्यासाठी नकाशा ड्रॅग करा. इमारती ओळखण्यासाठी सॅटेलाइट दृश्य वापरा.';

  @override
  String get mapTileSlowWarning =>
      'नेटवर्क धीमे आहे — सॅटेलाइट नकाशा लोड होत आहे. तुम्ही पिन मुक्तपणे हलवू शकता!';

  @override
  String get zoomIn => 'झूम इन';

  @override
  String get zoomOut => 'झूम आउट';

  @override
  String get recenterToLiveGps => 'थेट GPS वर केंद्रित करा';

  @override
  String get useAutoGps => 'ऑटो GPS वापरा';

  @override
  String get detectingExactAddress => 'अचूक पत्ता शोधत आहे...';

  @override
  String get pinnedMapLocation => 'पिन केलेले नकाशा स्थान';

  @override
  String get dragMapOrSearchHint => 'वर तुमचा परिसर शोधा किंवा नकाशा ड्रॅग करा';

  @override
  String get adjustImage => 'प्रतिमा समायोजित करा';

  @override
  String get adjustImageSub =>
      'फ्रेममध्ये प्रतिमा समायोजित करा. जे दिसते तेच अचूकतेने क्रॉप होईल.';

  @override
  String get adjustLogoCircle => 'वर्तुळात लोगो समायोजित करा';

  @override
  String get adjustLogoCircleSub =>
      'वर्तुळाच्या आत लोगो ठेवा. तुमच्या दुकानाच्या प्रोफाइलसाठी वर्तुळ स्पष्टपणे कापले जाईल.';

  @override
  String get adjustShopBanner => 'दुकानाचा बॅनर समायोजित करा (16:9)';

  @override
  String get adjustShopBannerSub =>
      'सर्व स्क्रीनवर स्पष्ट दिसण्यासाठी तुमचा बॅनर 16:9 फ्रेममध्ये ठेवा.';

  @override
  String get adjustReelCover => 'रील कव्हर समायोजित करा (9:16)';

  @override
  String get adjustReelCoverSub =>
      'रील पूर्वावलोकनासाठी उभे कव्हर 9:16 फ्रेममध्ये ठेवा.';

  @override
  String get adjustSquare => 'चौरसात समायोजित करा (1:1)';

  @override
  String get adjustSquareSub =>
      'चौरस चौकटीत प्रतिमा ठेवा. जे तुम्ही पाहता तेच कट होऊन अपलोड होईल.';

  @override
  String get croppingProgress => 'क्रॉप होत आहे...';

  @override
  String get cropAndConfirm => 'क्रॉप आणि पुष्टी करा';

  @override
  String get selectDiscoveryLocation => 'शोध स्थान निवडा';

  @override
  String get searchAroundThisPin => 'या पिनच्या आसपास शोधा';

  @override
  String get pinAreaPincodeOnMap => 'नकाशावर परिसर / पिनकोड पिन करा';

  @override
  String get close => 'बंद करा';

  @override
  String get pleaseLoginToContinue => 'सुरू ठेवण्यासाठी कृपया लॉगिन करा';

  @override
  String get cameraNotAccessible => 'कॅमेरा डिव्हाइस उपलब्ध नाही';

  @override
  String get cameraPermissionDeniedBrowser =>
      'कॅमेरा परवानगी नाकारली गेली. कृपया ब्राउझर सेटिंग्जमध्ये कॅमेरा प्रवेशास अनुमती द्या.';

  @override
  String couldNotConnectCamera(String error) {
    return 'कॅमेऱ्याशी कनेक्ट होऊ शकले नाही: $error';
  }

  @override
  String get tryAgain => 'पुन्हा प्रयत्न करा';

  @override
  String get orDivider => 'किंवा';

  @override
  String get continueWithGoogle => 'Google सह सुरू ठेवा';

  @override
  String get accountVerifiedSuccess =>
      'खाते यशस्वीरित्या सत्यापित झाले! कृपया लॉगिन करा.';

  @override
  String get deploymentSystemVersion => 'डिप्लॉयमेंट आणि सिस्टम आवृत्ती';

  @override
  String get checkForUpdates => 'अपडेट्स तपासा';

  @override
  String get developerOptions => 'डेव्हलपर पर्याय';

  @override
  String get updateAvailableTitle => 'अपडेट उपलब्ध आहे 🚀';

  @override
  String get updateAvailableBody =>
      'नवीन आवृत्ती तयार आहे. नवीनतम वैशिष्ट्ये आणि सुधारणांसाठी आत्ताच अपडेट करा.';

  @override
  String get later => 'नंतर';

  @override
  String get updateNow => 'आत्ताच अपडेट करा';

  @override
  String get runningLatestVersion => 'तुम्ही नवीनतम आवृत्ती वापरत आहात!';

  @override
  String get newDeploymentAvailable => 'नवीन डिप्लॉयमेंट उपलब्ध';

  @override
  String get latestDeploymentActive => 'नवीनतम डिप्लॉयमेंट सक्रिय आहे';

  @override
  String runningCommitLabel(String commit) {
    return 'सध्याचे कमिट: $commit';
  }

  @override
  String get checkDeploymentUpdatesTooltip => 'डिप्लॉयमेंट अपडेट्स तपासा';

  @override
  String get olderCommitBuildNotice => 'तुम्ही जुनी बिल्ड आवृत्ती वापरत आहात.';

  @override
  String commitComparisonLines(String current, String latest) {
    return 'सध्याचे कमिट: $current\nनवीनतम कमिट: $latest';
  }

  @override
  String get latestCommitActiveDesc =>
      'तुमचे अॅप/वेबसाइट नवीनतम आवृत्तीवर चालत आहे.';

  @override
  String versionBuildLabel(String version, String build) {
    return 'आवृत्ती $version ($build)';
  }

  @override
  String commitHashLabel(String commit) {
    return 'कमिट: $commit';
  }

  @override
  String latestServerCommitLabel(String commit) {
    return 'नवीनतम सर्व्हर कमिट: $commit';
  }

  @override
  String buildDateLabel(String date) {
    return 'बिल्ड तारीख: $date';
  }

  @override
  String environmentLabel(String env) {
    return 'वातावरण: $env';
  }

  @override
  String get detectingGpsLanguage =>
      'GPS स्थान शोधत आहे आणि प्रादेशिक भाषा अपडेट करत आहे... 🌐';

  @override
  String exactDeliveryGpsCaptured(int accuracy) {
    return 'अचूक डिलिव्हरी GPS कॅप्चर झाले (±${accuracy}m) 📍';
  }

  @override
  String get gpsWeakTapPin =>
      'GPS कमकुवत/बंद आहे. तुमचे अचूक डिलिव्हरी स्थान निवडण्यासाठी नकाशा पिन चिन्हावर टॅप करा.';

  @override
  String get backToExplore => 'एक्सप्लोरवर परत जा';

  @override
  String get shopSubtotal => 'दुकान उप-एकूण:';

  @override
  String get homeDeliveryChip => 'होम डिलिव्हरी 🚗💨';

  @override
  String get selfPickupChip => 'सेल्फ-पिकअप 🏪';

  @override
  String get itemsSubtotalLabel => 'आयटम उप-एकूण:';

  @override
  String get deliveryChargeLabel => 'डिलिव्हरी शुल्क';

  @override
  String get addedByShopkeeper => 'दुकानदाराने जोडलेले';

  @override
  String get deliveryChargeConfirmNotice =>
      'डिलिव्हरी शुल्क दुकानदाराद्वारे जोडले जाईल. पैसे देण्यापूर्वी कृपया खात्री करा.';

  @override
  String get itemsTotal => 'एकूण वस्तू';

  @override
  String get pinDeliveryLocationOnMap => 'नकाशावर डिलिव्हरीचे ठिकाण पिन करा';

  @override
  String get useCurrentGpsLocation => 'सध्याच्या GPS ठिकाणाचा वापर करा';

  @override
  String get selfPickupSelectedNotice =>
      'सेल्फ-पिकअप निवडले: ऑर्डर घेण्यासाठी थेट दुकानात या. कोणतेही डिलिव्हरी शुल्क नाही! 🏪';

  @override
  String get confirmAndPlaceOrderBtn => 'पुष्टी करा आणि ऑर्डर द्या 🚗💨';

  @override
  String get placePickupOrderBtn => 'पिकअप ऑर्डर द्या 🏪';

  @override
  String gpsPrefixCoords(String lat, String lng) {
    return 'GPS: $lat, $lng';
  }

  @override
  String get removeAttachment => 'अॅटॅचमेंट काढून टाका';

  @override
  String unblockedUser(String name) {
    return '$name ला अनब्लॉक केले';
  }

  @override
  String blockedUser(String name) {
    return '$name ला ब्लॉक केले';
  }

  @override
  String blockUserQuestion(String name) {
    return '$name ला ब्लॉक करायचे?';
  }

  @override
  String get blockedContactsNotice =>
      'ब्लॉक केलेले संपर्क तुम्हाला यापुढे कॉल किंवा संदेश पाठवू शकणार नाहीत.';

  @override
  String get clearChatConfirm =>
      'तुम्हाला खात्री आहे की तुम्ही या संभाषणातील सर्व संदेश साफ करू इच्छिता?';

  @override
  String unblockUser(String name) {
    return '$name ला अनब्लॉक करा';
  }

  @override
  String copiedPhoneClipboard(String phone) {
    return '$phone क्लिपबोर्डवर कॉपी केले';
  }

  @override
  String get copyPhone => 'फोन कॉपी करा';

  @override
  String muteNotificationsOn(String label) {
    return 'सूचना म्यूट करा (चालू)';
  }

  @override
  String muteNotificationsEnabled(String label) {
    return 'सूचना म्यूट करणे सक्षम केले';
  }

  @override
  String muteNotificationsDisabled(String label) {
    return 'सूचना म्यूट करणे अक्षम केले';
  }

  @override
  String get deleteChatConfirm =>
      'तुम्हाला खात्री आहे की तुम्ही हे संभाषण हटवू इच्छिता? तुमच्या चॅट सूचीतून संदेश हटवले जातील.';

  @override
  String get analyticsBetaNotice => 'अॅनालिटिक्स सध्या बीटा आवृत्तीत आहे 🚀';

  @override
  String get createReceipt => 'पावती तयार करा';

  @override
  String get feedSubtitleTagline => 'स्थानिक खरेदी आणि रील्स शोध';

  @override
  String get updateGpsLocationTooltip => 'GPS स्थान अपडेट करा';

  @override
  String get yourLocation => 'तुमचे स्थान';

  @override
  String nearbyWithArea(String area) {
    return 'जवळपास ($area)';
  }

  @override
  String noShopsNearbyRadius(int radius) {
    return 'तुमच्या स्थानापासून ${radius}km च्या आत कोणतीही दुकाने आढळली नाहीत';
  }

  @override
  String get expandSearchRadiusHint =>
      'शोध वाढवण्यासाठी वरील अंतर फिल्टर वाढवण्याचा प्रयत्न करा.';

  @override
  String get checkBackLaterHint => 'नंतर तपासा किंवा दुसऱ्या परिसरात शोधा.';

  @override
  String get noItemsFound => 'कोणतीही उत्पादने आढळली नाहीत';

  @override
  String get tryAdjustingSearchOrCategory => 'तुमचा शोध किंवा श्रेणी बदलून पहा';

  @override
  String get verifyYourBusiness => 'तुमचा व्यवसाय सत्यापित करा';

  @override
  String get loadingApplicationStatus => 'अर्जाची स्थिती लोड होत आहे...';

  @override
  String get getVerifiedBadgeDesc =>
      'Dhondoo To वर सत्यापित बॅज, व्हिडिओ पुरावा आणि विश्वास मिळवा';

  @override
  String get applicationSubmitted => 'अर्ज सादर केला';

  @override
  String get applicationSubmittedDesc =>
      'पुढे जाण्यासाठी व्यवसाय नोंदणी किंवा ओळख कागदपत्रे अपलोड करा';

  @override
  String get documentsUnderReview => 'कागदपत्रे पुनरावलोकनाधीन आहेत';

  @override
  String get documentsUnderReviewDesc =>
      'आमची टीम तुमच्या कागदपत्रांचे पुनरावलोकन करत आहे (१–२ तास)';

  @override
  String get recordPremisesVideo => 'परिसराचा व्हिडिओ रेकॉर्ड करा';

  @override
  String get recordPremisesVideoDesc =>
      'कागदपत्रे मंजूर! अंतिम मंजुरीसाठी ३० सेकंदांचा दुकान/कार्यस्थळ व्हिडिओ रेकॉर्ड करा';

  @override
  String get videoUnderFinalReview => 'व्हिडिओ अंतिम पुनरावलोकनाधीन';

  @override
  String get videoUnderFinalReviewDesc =>
      'आमची टीम तुमच्या परिसराचा व्हिडिओ तपासत आहे';

  @override
  String get verifiedBusinessStatus => 'सत्यापित व्यावसायिक स्थिती';

  @override
  String get verifiedBusinessStatusDesc =>
      'अधिकृत Dhondoo To सत्यापन बॅज आणि व्हिडिओ पुरावा सक्रिय!';

  @override
  String get reuploadRequired => 'पुन्हा अपलोड आवश्यक';

  @override
  String get reuploadRequiredDesc =>
      'कृती आवश्यक: कृपया विनंती केलेले दस्तऐवज किंवा व्हिडिओ पुन्हा अपलोड करा';

  @override
  String get verificationRejected => 'सत्यापन नाकारले';

  @override
  String get verificationRejectedDesc =>
      'अभिप्राय पहा आणि व्यवसाय सत्यापनासाठी पुन्हा अर्ज करा';

  @override
  String get subscriptionExpired => 'सदस्यता कालबाह्य झाली';

  @override
  String get subscriptionExpiredDesc =>
      'तुमचा सत्यापन बॅज पुन्हा सक्रिय करण्यासाठी योजनेचे नूतनीकरण करा';

  @override
  String get resumePrefix => 'पुढे सुरू ठेवा: ';

  @override
  String get verificationLabel => 'सत्यापन';

  @override
  String get reuploadBadge => 'पुन्हा अपलोड';

  @override
  String get uploadDocsBadge => 'कागदपत्रे अपलोड';

  @override
  String get recordVideoBadge => 'व्हिडिओ रेकॉर्ड';

  @override
  String get inReviewBadge => 'पुनरावलोकनाधीन';

  @override
  String get viewStatusBadge => 'स्थिती पहा';

  @override
  String get verifyNowBadge => 'आत्ता सत्यापित करा';

  @override
  String businessStatusUpdated(String status) {
    return 'व्यवसाय स्थिती $status वर अपडेट केली';
  }

  @override
  String failedToUpdateStatus(String error) {
    return 'स्थिती अपडेट करणे अयशस्वी: $error';
  }

  @override
  String errorWithColon(String error) {
    return 'त्रुटी: $error';
  }

  @override
  String get editBusinessInfo => 'व्यवसाय माहिती संपादित करा';

  @override
  String get switchOrAddBusiness => 'व्यवसाय बदला किंवा जोडा';

  @override
  String get noBusinessRegistered => 'कोणताही व्यवसाय नोंदणीकृत नाही';

  @override
  String get createShopPrompt =>
      'Dhondoo To वर विक्री सुरू करण्यासाठी दुकान किंवा सेवा प्रोफाइल तयार करा';

  @override
  String get createBusinessNow => 'आत्ता व्यवसाय तयार करा';

  @override
  String get shopOperatingStatus => 'दुकान कामकाज स्थिती';

  @override
  String get autoBasedOnTimings => 'ऑटो (वेळेनुसार)';

  @override
  String get openManuallyOpened => 'उघडे (मॅन्युअली उघडलेले)';

  @override
  String get closedManuallyClosed => 'बंद (मॅन्युअली बंद केलेले)';

  @override
  String get manualOverrideLabel => 'मॅन्युअल ओव्हरराइड';

  @override
  String get openLabel => 'उघडे';

  @override
  String get closedLabel => 'बंद';

  @override
  String get autoScheduleLabel => 'ऑटो वेळापत्रक';

  @override
  String acceptingOrdersStatus(String status) {
    return 'ऑर्डर्स स्वीकारत आहे ($status)';
  }

  @override
  String autoTimingsValue(String open, String close) {
    return 'ऑटो ($open - $close)';
  }

  @override
  String get noPaymentQrNoteAdded => 'पेमेंट QR किंवा टीप जोडलेली नाही';

  @override
  String get socialMediaLinks => 'सोशल मीडिया लिंक्स';

  @override
  String socialLinksCount(int count) {
    return '$count लिंक्स जोडल्या';
  }

  @override
  String get noSocialLinksAdded => 'कोणत्याही सोशल लिंक्स जोडलेल्या नाहीत';

  @override
  String get createBillingReceipt => 'बिलिंग आणि पावती तयार करा';

  @override
  String get createReceiptSubtitle =>
      'अधिकृत बिले तयार करा, एकूण बेरीज करा आणि ऑर्डर्स ट्रॅक करा';

  @override
  String get viewDashboardAndOrders => 'डॅशबोर्ड आणि ऑर्डर्स पहा';

  @override
  String get manageProductsAndServices =>
      'उत्पादने, सेवा आणि ऑर्डर्स व्यवस्थापित करा';

  @override
  String get businessInfoSaved => 'व्यवसाय माहिती';

  @override
  String get businessNameLabel => 'व्यवसायाचे नाव';

  @override
  String get typeLabel => 'प्रकार';

  @override
  String get slugLabel => 'स्लग';

  @override
  String get statusLabel => 'स्थिती:';

  @override
  String get changeProfileLogo => 'प्रोफाइल लोगो बदला';

  @override
  String get changeShopBanner => 'दुकानाचा बॅनर बदला (16:9)';

  @override
  String get deleteBusiness => 'व्यवसाय हटवा';

  @override
  String get areYouSure => 'तुम्हाला खात्री आहे का?';

  @override
  String deleteBusinessWarning(String name) {
    return 'हे \"$name\" आणि संबंधित सर्व उत्पादने, सेवा आणि रील्स कायमचे हटवेल. हे पूर्ववत करता येणार नाही.';
  }

  @override
  String get businessDeletedSuccess => 'व्यवसाय यशस्वीरित्या हटवला';

  @override
  String failedToDelete(String error) {
    return 'हटवणे अयशस्वी: $error';
  }

  @override
  String get primaryUpiRequiredForLink =>
      'लिंकवरून QR कोड तयार करण्यासाठी कृपया प्रथम तुमची प्राथमिक UPI ID टाका.';

  @override
  String get qrGeneratedFromUpi =>
      'तुमच्या UPI ID वरून QR कोड तयार झाला! अपलोड करण्यासाठी जतन करा वर टॅप करा.';

  @override
  String failedToGenerateQr(String error) {
    return 'QR तयार करणे अयशस्वी: $error';
  }

  @override
  String get qr1Uploaded => 'QR 1 यशस्वीरित्या अपलोड झाला!';

  @override
  String get qr2Uploaded => 'QR 2 यशस्वीरित्या अपलोड झाला!';

  @override
  String failedToUploadQr(String error) {
    return 'QR अपलोड करणे अयशस्वी: $error';
  }

  @override
  String get paymentDetailsSaved => 'पेमेंट तपशील यशस्वीरित्या जतन केले! 💰';

  @override
  String failedToSavePayment(String error) {
    return 'पेमेंट तपशील जतन करणे अयशस्वी: $error';
  }

  @override
  String get primaryQrLabel => 'प्राथमिक QR कोड';

  @override
  String get primaryQrTitle => 'प्राथमिक पेमेंट QR समायोजित करा';

  @override
  String get secondaryQrTitle => 'दुय्यम पेमेंट QR समायोजित करा';

  @override
  String get upiIdInvalidAt =>
      'कृपया \"@\" असलेली वैध UPI ID टाका (उदा. name@okaxis)';

  @override
  String get paymentSetupHeaderDesc =>
      'ऑर्डरसाठी पैसे देताना ग्राहक तुमचे अपलोड केलेले QR कोड आणि UPI ID पाहतील.';

  @override
  String get primaryUpiRequiredHint =>
      'उदा. myshop@okicici किंवा 9876543210@ybl';

  @override
  String get secondaryUpiOptionalLabel => 'दुय्यम UPI ID (पर्यायी)';

  @override
  String get secondaryUpiHint => 'उदा. backup@paytm';

  @override
  String get qrCodesSectionTitle => 'पेमेंट QR कोड (कमाल २)';

  @override
  String get qr1Label => 'QR कोड 1 (प्राथमिक)';

  @override
  String get qr2Label => 'QR कोड 2 (बॅकअप / पर्यायी)';

  @override
  String get generateFromUpiBtn => 'UPI वरून तयार करा';

  @override
  String get uploadQrBtn => 'QR अपलोड करा';

  @override
  String get paymentInstructionsHint =>
      'उदा. पेमेंट केल्यानंतर चॅटवर स्क्रीनशॉट पाठवा, किंवा कॅश ऑन डिलीव्हरीसाठी कॉल करा.';

  @override
  String get socialLinksUpdated => 'सोशल लिंक्स अपडेट केल्या!';

  @override
  String failedToSaveSocialLinks(String error) {
    return 'सोशल मीडिया लिंक्स सेव्ह करण्यात अपयशी: $error';
  }

  @override
  String get manageSocialLinks => 'सोशल लिंक्स व्यवस्थापित करा';

  @override
  String get socialLinksHeaderDesc =>
      'तुमच्या दुकानाच्या पानाच्या तळाशी थेट लिंक्स दाखवण्यासाठी तुमचे सोशल प्रोफाइल जोडा.';

  @override
  String get instagramProfileUrl => 'Instagram प्रोफाइल URL';

  @override
  String get facebookPageUrl => 'Facebook पेज URL';

  @override
  String get youtubeChannelUrl => 'YouTube चॅनेल URL';

  @override
  String get whatsappNumberOrLink => 'WhatsApp क्रमांक / लिंक';

  @override
  String get whatsappHint => '१० अंकी क्रमांक किंवा https://wa.me/...';

  @override
  String get snapchatProfileUrl => 'Snapchat प्रोफाइल URL';

  @override
  String get linkedinProfileUrl => 'LinkedIn प्रोफाइल URL';

  @override
  String get emailAddress => 'ईमेल पत्ता';

  @override
  String get emailHint => 'contact@yourshop.com';

  @override
  String get saveSocialLinksBtn => 'सोशल लिंक्स जतन करा';

  @override
  String get savingDots => 'जतन करत आहे...';

  @override
  String get qrCodeDownloaded => 'QR कोड डाउनलोड झाला!';

  @override
  String failedToSaveQr(String error) {
    return 'QR जतन करणे अयशस्वी: $error';
  }

  @override
  String shareShopQrText(String name, String url) {
    return 'Dhondoo To वर $name पाहण्यासाठी स्कॅन करा!\n$url';
  }

  @override
  String copiedProfileUrl(String url) {
    return '$url कॉपी केले';
  }

  @override
  String get verifiedMerchant => 'सत्यापित व्यापारी';

  @override
  String get scanQrToOpenShop => 'दुकान थेट उघडण्यासाठी QR स्कॅन करा';

  @override
  String get shareLink => 'लिंक शेअर करा';

  @override
  String get saveQr => 'QR जतन करा';

  @override
  String get openShopUrl => 'दुकान URL उघडा';

  @override
  String get selectYourRole => 'तुमची भूमिका निवडा';

  @override
  String get roleCustomerTitle => 'ग्राहक';

  @override
  String get roleCustomerSubtitle => 'जवळपासची दुकाने पहा आणि वस्तू खरेदी करा';

  @override
  String get roleShopkeeperTitle => 'दुकानदार / व्यवसाय';

  @override
  String get roleShopkeeperSubtitle =>
      'तुमचे डिजिटल दुकान तयार करा आणि व्यवस्थापित करा';

  @override
  String get businessTypeRetail => 'किरकोळ दुकान';

  @override
  String get businessTypeGrocery => 'किराणा / ग्रोसरी';

  @override
  String get businessTypeRestaurant => 'रेस्टॉरंट / कॅफे';

  @override
  String get businessTypePharmacy => 'फार्मसी / मेडिकल';

  @override
  String get businessTypeService => 'सेवा प्रदाता';

  @override
  String get businessTypeB2b => 'B2B पुरवठादार / घाऊक';

  @override
  String get businessTypeOther => 'इतर';

  @override
  String failedToPickBanner(String error) {
    return 'बॅनर निवडणे अयशस्वी: $error';
  }

  @override
  String gpsAcquiredHighAccuracy(int accuracy) {
    return 'थेट GPS मिळाले (अचूकता: ±${accuracy}m)';
  }

  @override
  String get gpsWeakIndoorNotice =>
      'GPS कमकुवत/इनडोअर आहे. सॅटेलाइट नकाशावर अचूक स्थान निवडण्यासाठी \"नकाशावर दुकान पिन करा\" वर टॅप करा.';

  @override
  String failedToGetGps(String error) {
    return 'GPS स्थान मिळवणे अयशस्वी: $error';
  }

  @override
  String failedToUploadBanner(String error) {
    return 'बॅनर अपलोड करणे अयशस्वी: $error';
  }

  @override
  String get uploadShopBannerRequired =>
      'कृपया दुकानाचा बॅनर अपलोड करा (16:9 लँडस्केप)';

  @override
  String get selectLocationRequired =>
      'कृपया नकाशावर तुमच्या दुकानाचे स्थान निवडा किंवा थेट GPS वापरा';

  @override
  String get shopUpdateRequestSubmitted =>
      'अॅडमिन पुनरावलोकनासाठी दुकान अपडेट विनंती सादर केली!';

  @override
  String failedToSaveShop(String error) {
    return 'दुकान जतन करणे अयशस्वी: $error';
  }

  @override
  String get locationAddressMismatch => 'स्थान आणि पत्त्यात विसंगती';

  @override
  String get locationMismatchDesc =>
      'तुम्ही टाइप केलेला पत्ता तुमच्या निवडलेल्या नकाशा पिन/GPS निर्देशांकांशी जुळत नाही.';

  @override
  String get editAddress => 'पत्ता संपादित करा';

  @override
  String get movePinToAddress => 'पिन पत्त्यावर हलवा';

  @override
  String get autoFillFromGps => 'GPS मधून आपोआप भरा';

  @override
  String get noticeTitle => 'सूचना';

  @override
  String get reviewBtn => 'पुनरावलोकन करा';

  @override
  String get proceedBtn => 'पुढे जा';

  @override
  String mismatchState(String expected, String entered) {
    return 'राज्यात विसंगती: नकाशा पिन $expected मध्ये आहे, $entered मध्ये नाही.';
  }

  @override
  String mismatchPincode(String expected, String entered) {
    return 'पिनकोड विसंगती: पिन स्थान PIN $expected आहे, $entered नाही.';
  }

  @override
  String mismatchManualPinDrift(String expected, String entered) {
    return 'पिन स्थान ($expected) तुमच्या टाइप केलेल्या पत्त्याशी ($entered) जुळत नाही. \"पिन पत्त्यावर हलवा\" वर टॅप करा किंवा नकाशावर पिन समायोजित करा.';
  }

  @override
  String mismatchDistanceCritical(String distance) {
    return 'पत्ता तुमच्या सध्याच्या GPS स्थानापासून $distance km दूर आहे.';
  }

  @override
  String mismatchDistanceMinor(String distance) {
    return 'टाइप केलेला पत्ता GPS पिनपासून ~$distance km दूर आहे. मॅन्युअल पिनसह पुढे जात आहे.';
  }

  @override
  String mismatchDistrict(String expected, String entered) {
    return 'जिल्हा विसंगती: पिन $expected जिल्ह्यात आहे, $entered मध्ये नाही.';
  }

  @override
  String get uploadStorefrontBanner => 'दुकानाचा बॅनर अपलोड करा *';

  @override
  String get required16by9 => 'आवश्यक (16:9 लँडस्केप)';

  @override
  String get shopBanner16by9 => 'दुकानाचा बॅनर (16:9) *';

  @override
  String get shopNameMin3 => 'दुकानाचे नाव किमान ३ अक्षरांचे असावे';

  @override
  String get valid10DigitMobile => 'वैध १० अंकी मोबाईल क्रमांक टाका';

  @override
  String get businessTypeRequired => 'व्यवसायाचा प्रकार *';

  @override
  String get shopLocationAndAddress => 'दुकानाचे स्थान आणि पत्ता';

  @override
  String get autoDetectingAddress => 'पत्ता आपोआप शोधत आहे...';

  @override
  String get pincode6DigitsRequired => '६ अंकी पिनकोड आवश्यक आहे';

  @override
  String get hideProductsWhenClosed => 'बंद असताना उत्पादने लपवा';

  @override
  String get hideProductsWhenClosedSub => 'स्टोअर CLOSED असताना कॅटलॉग लपवा.';

  @override
  String get exactMapPin => 'अचूक नकाशा पिन';

  @override
  String get gpsReady => 'GPS तयार';

  @override
  String get refreshLiveGps => 'थेट GPS रिफ्रेश करा';

  @override
  String get indoorGpsWarning =>
      'इनडोअर GPS किंचित सरकू शकते. खालील सॅटेलाइट नकाशावर तुमच्या दुकानाचा अचूक पिन तपासा.';

  @override
  String get pinpointShopOnMap => 'नकाशावर दुकान पिन करा (सॅटेलाइट)';

  @override
  String get adjustExactPinOnMap => 'नकाशावर अचूक पिन समायोजित करा (सॅटेलाइट)';

  @override
  String get verifyingLocation => 'स्थान पडताळत आहे...';

  @override
  String get savingShop => 'दुकान जतन करत आहे...';

  @override
  String get editModeReviewNotice =>
      'तपशील अपडेट केल्याने अॅडमिनकडे पुनरावलोकन विनंती पाठवली जाते.';

  @override
  String get uploadAtLeastOneProductImage =>
      'कृपया किमान एक उत्पादन प्रतिमा अपलोड करा';

  @override
  String get businessIdMissingCreateFirst =>
      'व्यवसाय ID गहाळ आहे. कृपया प्रथम व्यवसाय तयार करा.';

  @override
  String get productUpdatedSuccess => 'उत्पादन यशस्वीरित्या अपडेट झाले';

  @override
  String get productAddedSuccess => 'उत्पादन यशस्वीरित्या जोडले गेले';

  @override
  String get photos1To4Required => 'फोटो (१–४) *';

  @override
  String get addPhoto => 'फोटो जोडा';

  @override
  String get productNameRequired => 'उत्पादनाचे नाव *';

  @override
  String get productNameMin2 => 'उत्पादनाचे नाव किमान २ अक्षरांचे असावे';

  @override
  String get priceRupeesRequired => 'किंमत (₹) *';

  @override
  String get validPriceRequired => 'वैध किंमत आवश्यक आहे';

  @override
  String get validQuantityRequired => 'वैध प्रमाण आवश्यक आहे';

  @override
  String get categoryRequiredStar => 'श्रेणी *';

  @override
  String get categoryRequired => 'श्रेणी आवश्यक आहे';

  @override
  String get visibilityRequired => 'दृश्यता *';

  @override
  String get qualityRequired => 'गुणवत्ता *';

  @override
  String get orderTypeRequired => 'ऑर्डर प्रकार *';

  @override
  String get badgeRequired => 'बॅज *';

  @override
  String get descriptionRequiredStar => 'वर्णन *';

  @override
  String get descriptionRequired => 'वर्णन आवश्यक आहे';

  @override
  String get updateProductBtn => 'उत्पादन अपडेट करा';

  @override
  String get uploadServiceThumbnailRequired =>
      'कृपया सेवा थंबनेल फोटो अपलोड करा';

  @override
  String get serviceUpdatedSuccess => 'सेवा यशस्वीरित्या अपडेट झाली';

  @override
  String get serviceAddedSuccess => 'सेवा यशस्वीरित्या जोडली गेली';

  @override
  String get serviceThumbnailPhotoRequired => 'सेवा थंबनेल (फोटो) *';

  @override
  String get uploadServicePhoto => 'सेवा फोटो अपलोड करा';

  @override
  String get servicePromoVideoOptional => 'सेवा प्रोमो व्हिडिओ (पर्यायी)';

  @override
  String get videoUploaded => 'व्हिडिओ अपलोड झाला';

  @override
  String get addShortVideo => 'लहान व्हिडिओ जोडा';

  @override
  String get serviceNameRequired => 'सेवेचे नाव *';

  @override
  String get serviceNameMin2 => 'सेवेचे नाव किमान २ अक्षरांचे असावे';

  @override
  String get startingPriceRupeesRequired => 'प्रारंभिक किंमत (₹) *';

  @override
  String get durationExampleRequired => 'कालावधी * (उदा. १ तास)';

  @override
  String get durationRequired => 'कालावधी आवश्यक आहे';

  @override
  String get suggestionRequired => 'सूचना *';

  @override
  String get serviceDescriptionRequired => 'सेवेचे वर्णन *';

  @override
  String get updateServiceBtn => 'सेवा अपडेट करा';

  @override
  String get uploadReelVideoRequired => 'कृपया रीलसाठी व्हिडिओ अपलोड करा';

  @override
  String get uploadReelCoverRequired =>
      'कृपया रीलसाठी कव्हर थंबनेल (9:16) अपलोड करा';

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
  String get verifiedOnPlatform => 'Dhondoo To प्लॅटफॉर्मवर सत्यापित';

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
    return 'सबमिशन अयशस्वी: $error';
  }

  @override
  String get selectFileAndUpload => 'फाइल निवडा आणि अपलोड करा';

  @override
  String get uploadDocumentBtn => 'दस्तऐवज अपलोड करा';

  @override
  String get reelUpdatedSuccess => 'रील यशस्वीरित्या अपडेट झाले';

  @override
  String get reelPublishedSuccess => 'रील यशस्वीरित्या प्रकाशित झाले';

  @override
  String failedToSaveReel(String error) {
    return 'रील जतन करणे अयशस्वी: $error';
  }

  @override
  String get reelVideoRequired => 'रील व्हिडिओ *';

  @override
  String get videoReady => 'व्हिडिओ तयार आहे';

  @override
  String get uploadVideoRequired => 'व्हिडिओ अपलोड करा *';

  @override
  String get cover9by16Required => 'कव्हर (9:16) *';

  @override
  String get uploadCoverRequired => 'कव्हर अपलोड करा *';

  @override
  String get reelTitleRequired => 'रील शीर्षक *';

  @override
  String get reelTitleMin2 => 'रील शीर्षक किमान २ अक्षरांचे असावे';

  @override
  String get descriptionCaptionRequired => 'वर्णन / कॅप्शन *';

  @override
  String get updateReelBtn => 'रील अपडेट करा';

  @override
  String get publishReelBtn => 'रील प्रकाशित करा';

  @override
  String get enumRefurbished => 'रीफर्बिश्ड';

  @override
  String get enumUsed => 'वापरलेले';

  @override
  String get enumEconomy => 'इकॉनॉमी';

  @override
  String get enumCustom => 'कस्टम';

  @override
  String get enumBulk => 'घाऊक';

  @override
  String get enumRegular => 'नियमित';

  @override
  String get enumFeatured => 'वैशिष्ट्यीकृत';

  @override
  String get enumBestseller => 'बेस्टसेलर';

  @override
  String get enumNewArrival => 'नवीन आगमन';

  @override
  String get enumDiscount => 'सवलत';

  @override
  String get enumBooking => 'बुकिंग';

  @override
  String get enumOnSite => 'ऑन-साइट';

  @override
  String get enumRemote => 'रिमोट';

  @override
  String get enumDefault => 'डीफॉल्ट';

  @override
  String get enumPopular => 'लोकप्रिय';

  @override
  String get enumBestValue => 'बेस्ट व्हॅल्यू';

  @override
  String get enumTopRated => 'टॉप रेटेड';

  @override
  String get scanQrShort => 'QR स्कॅन';

  @override
  String get yourBusiness => 'तुमचा व्यवसाय';

  @override
  String get businessAlreadyVerified => 'हा व्यवसाय आधीच सत्यापित आहे!';

  @override
  String get switchBusinessAccount => 'व्यवसाय खाते बदला';

  @override
  String get addBusiness => 'व्यवसाय जोडा';

  @override
  String switchedActiveBusiness(String name) {
    return 'सक्रिय व्यवसाय $name वर बदलला';
  }

  @override
  String errorLoadingBusinesses(String error) {
    return 'व्यवसाय लोड करण्यात त्रुटी: $error';
  }

  @override
  String get addAnotherBusiness => 'आणखी एक व्यवसाय जोडा';

  @override
  String get businessDocuments => 'व्यवसाय कागदपत्रे';

  @override
  String get businessDocsSubtitle => 'व्यवसाय नोंदणी आणि पत्ता पुरावा';

  @override
  String get manageYourAccount => 'तुमचे खाते व्यवस्थापित करा';

  @override
  String get updateInfo => 'माहिती अपडेट करा';

  @override
  String get deleteAcc => 'खाते हटवा';

  @override
  String get verifyYourBusinessBeta => 'तुमचा व्यवसाय सत्यापित करा (बीटा)';

  @override
  String get viewSubscriptionBeta => 'सदस्यता पहा (बीटा)';

  @override
  String get viewYourDocument => 'तुमचे दस्तऐवज पहा';

  @override
  String get radiusLabel => 'त्रिज्या:';

  @override
  String get radiusMax => '100km (कमाल)';

  @override
  String get previewLabel => 'पूर्वावलोकन';

  @override
  String get closeShop => 'दुकान बंद करा';

  @override
  String get openShop => 'दुकान उघडा';

  @override
  String couldNotOpenLink(String error, Object url) {
    return 'लिंक उघडता आली नाही: $error';
  }

  @override
  String connectWithName(String name) {
    return '$name शी संपर्क साधा';
  }

  @override
  String get connectWithUs => 'आमच्याशी संपर्क साधा';

  @override
  String get officialVerifiedMerchant => 'अधिकृत सत्यापित व्यापारी ✓';

  @override
  String get unavailableLabel => 'अनुपलब्ध';

  @override
  String get businessVerificationPending => 'व्यवसाय सत्यापन प्रलंबित';

  @override
  String get officialPremisesVerificationVideo =>
      'अधिकृत परिसर सत्यापन व्हिडिओ';

  @override
  String get failedToPlayVerificationVideo =>
      'सत्यापन व्हिडिओ प्ले करणे अयशस्वी';

  @override
  String get verifiedPremisesIdentity =>
      'सत्यापित प्रत्यक्ष परिसर आणि व्यापारी ओळख';

  @override
  String get createNewReceiptOrder => 'नवीन पावती आणि ऑर्डर तयार करा';

  @override
  String itemsCount(int count) {
    return '$count आयटम्स';
  }

  @override
  String get deliverToCustomer => 'ग्राहकाला डिलिव्हरी:';

  @override
  String get deliveryAddressColon => 'डिलिव्हरी पत्ता:';

  @override
  String get mapsShort => 'नकाशा';

  @override
  String get acceptOrderAction => 'ऑर्डर स्वीकारा 🟢';

  @override
  String get rejectOrderAction => 'ऑर्डर नाकारा 🔴';

  @override
  String get confirmPaymentAction => 'पेमेंटची पुष्टी करा 🟢';

  @override
  String get cancelOrderAction => 'ऑर्डर रद्द करा 🔴';

  @override
  String get markReadyAction => 'तयार चिन्हांकित करा 🟢';

  @override
  String get handedOverAction => 'सुपूर्द केले 🟢';

  @override
  String get dispatchCourierAction => 'कुरियर / डिस्पॅच करा 🟢';

  @override
  String get trackOrderAction => 'ऑर्डर ट्रॅक करा 🛵';

  @override
  String get cancelCourierAction => 'कुरियर रद्द करा 🔴';

  @override
  String get bookingCourierProgress =>
      'कुरियर बुक होत आहे / स्थिती अपडेट होत आहे... ⏳';

  @override
  String get bookingCourierLabel => 'कुरियर बुक होत आहे... ⏳';

  @override
  String get markDeliveredAction => 'डिलिव्हर चिन्हांकित करा 🟢';

  @override
  String get createEditReceiptAction => 'पावती तयार / संपादित करा 📄';

  @override
  String get payShopViaUpiAction =>
      'UPI (GPay/PhonePe/Paytm) द्वारे दुकानाला पैसे द्या ⚡';

  @override
  String get viewDownloadReceiptAction => 'पावती पहा / डाउनलोड करा 📄';

  @override
  String get liveTrackDeliveryAction => 'डिलिव्हरी थेट ट्रॅक करा 🛵';

  @override
  String get confirmParcelReceivedAction =>
      'पार्सल मिळाल्याची पुष्टी करा / डिलिव्हर चिन्हांकित करा ✅';

  @override
  String get cancelCourierTitle => 'कुरियर रद्द करायचे?';

  @override
  String get cancelCourierConfirmBody =>
      'तुम्हाला खात्री आहे की तुम्ही ही कुरियर बुकिंग रद्द करू इच्छिता? यामुळे ग्राहकाला सूचित केले जाईल आणि ऑर्डर पुन्हा तयार स्थितीत येईल.';

  @override
  String get noKeepBooking => 'नाही, बुकिंग ठेवा';

  @override
  String get courierBookingCancelled => 'कुरियर बुकिंग रद्द झाली ❌';

  @override
  String failedToCancelCourier(String error) {
    return 'कुरियर रद्द करणे अयशस्वी: $error';
  }

  @override
  String get yesCancelCourier => 'होय, कुरियर रद्द करा';

  @override
  String couldNotOpenTrackingUrl(String url) {
    return 'ट्रॅकिंग URL उघडता आली नाही: $url';
  }

  @override
  String get liveTrackingUnavailable =>
      'थेट ट्रॅकिंग लिंक अद्याप उपलब्ध नाही. विक्रेत्याशी संपर्क साधा किंवा कुरियर पिकअपची प्रतीक्षा करा.';

  @override
  String get statusPaymentConfirmed => 'पेमेंट पुष्टी झाली';

  @override
  String get statusDispatched => 'डिस्पॅच झाले';

  @override
  String get statusOutForDelivery => 'डिलिव्हरीसाठी निघाले';

  @override
  String get statusOrderCancelled => 'ऑर्डर रद्द झाली';

  @override
  String get statusOrderRejectedByShop => 'दुकानाने ऑर्डर नाकारली';

  @override
  String get stepPlaced => 'दिली';

  @override
  String get stepAccepted => 'स्वीकारली';

  @override
  String get stepPreparing => 'तयार होत आहे';

  @override
  String get stepOnWay => 'मार्गावर';

  @override
  String get stepDelivered => 'डिलिव्हर';

  @override
  String get catalogEmptyNotice =>
      'तुमच्या दुकानाच्या कॅटलॉगमध्ये अद्याप कोणतीही उत्पादने नाहीत.';

  @override
  String get pickProductFromShop => 'तुमच्या दुकानातून उत्पादन निवडा';

  @override
  String couldNotLoadShopProducts(String error) {
    return 'दुकानाची उत्पादने लोड होऊ शकली नाहीत: $error';
  }

  @override
  String enterItemNameIndex(int index) {
    return 'कृपया आयटम #$index चे नाव टाका';
  }

  @override
  String enterItemPricePositive(String name) {
    return 'कृपया \"$name\" साठी किंमत (> 0) टाका';
  }

  @override
  String failedToCreateReceiptOrder(String error) {
    return 'पावती आणि ऑर्डर तयार करणे अयशस्वी: $error';
  }

  @override
  String get noShopToCreateReceipt =>
      'पावती तयार करण्यासाठी तुमच्याकडे प्रथम एक दुकान असणे आवश्यक आहे.';

  @override
  String get createReceiptAndOrder => 'पावती आणि ऑर्डर तयार करा';

  @override
  String get customerDetails => 'ग्राहक तपशील';

  @override
  String get customerNameRequired => 'ग्राहकाचे नाव *';

  @override
  String get enterCustomerName => 'ग्राहकाचे नाव टाका';

  @override
  String get customerPhoneRequired => 'ग्राहक फोन क्रमांक *';

  @override
  String get enterValidPhone => 'वैध फोन क्रमांक टाका';

  @override
  String get counterPickup => 'काउंटर / पिकअप';

  @override
  String get homeDelivery => 'होम डिलिव्हरी 🚗💨';

  @override
  String get deliveryAddressRequired => 'डिलिव्हरी पत्ता *';

  @override
  String get deliveryChargeOptional => 'डिलिव्हरी शुल्क (₹) (पर्यायी)';

  @override
  String get orderPaymentStatus => 'ऑर्डर / पेमेंट स्थिती';

  @override
  String get deliveredPaid => 'डिलिव्हर / पैसे पूर्ण';

  @override
  String get acceptedPending => 'स्वीकृत / प्रलंबित';

  @override
  String get noteOptional => 'टीप (पर्यायी)';

  @override
  String get itemsParticulars => 'आयटम्स / तपशील';

  @override
  String get catalogBtn => 'कॅटलॉग';

  @override
  String itemIndexNameRequired(int index) {
    return 'आयटम #$index नाव *';
  }

  @override
  String get unitPriceRequired => 'युनिट किंमत (₹) *';

  @override
  String subtotalItemsCount(int count) {
    return 'उप-एकूण ($count आयटम्स)';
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
  String get grandTotal => 'एकूण रक्कम';

  @override
  String get creatingOrderAndReceipt => 'ऑर्डर आणि पावती तयार होत आहे...';

  @override
  String get createOrderAndGenerateReceipt =>
      'ऑर्डर तयार करा आणि पावती जनरेट करा';

  @override
  String get orderReceiptUpdated => 'ऑर्डर आणि पावती यशस्वीरित्या अपडेट झाली!';

  @override
  String failedToUpdateReceipt(String error) {
    return 'पावती अपडेट करणे अयशस्वी: $error';
  }

  @override
  String shareOrderReceiptFromShop(String id, String shop) {
    return '$shop कडून ऑर्डर पावती #$id';
  }

  @override
  String shareOrderReceiptId(String id) {
    return 'ऑर्डर पावती #$id';
  }

  @override
  String couldNotShareReceipt(String error) {
    return 'पावती शेअर करता आली नाही: $error';
  }

  @override
  String get editOrderAndReceipt => 'ऑर्डर आणि पावती संपादित करा';

  @override
  String get orderReceiptPreview => 'ऑर्डर पावती पूर्वावलोकन';

  @override
  String get orderReceipt => 'ऑर्डर पावती';

  @override
  String get editItemsDetailsTooltip => 'आयटम्स / तपशील संपादित करा';

  @override
  String get shareDownloadReceiptTooltip => 'पावती शेअर / डाउनलोड करा';

  @override
  String get shareDownloadReceiptBtn => 'पावती शेअर / डाउनलोड करा';

  @override
  String get editOrderReceiptDetails => 'ऑर्डर आणि पावती तपशील संपादित करा';

  @override
  String get deliveryAddressOptional => 'डिलिव्हरी पत्ता (पर्यायी)';

  @override
  String get saveAndUpdateReceipt => 'जतन करा आणि पावती अपडेट करा';

  @override
  String get officialOrderReceipt => 'अधिकृत ऑर्डर पावती';

  @override
  String get phonePrefix => 'फोन: ';

  @override
  String get shopQr => 'दुकान QR';

  @override
  String get orderIdPrefix => 'ऑर्डर ID: ';

  @override
  String get counterPickupUpper => 'काउंटर / पिकअप';

  @override
  String get homeDeliveryUpper => 'होम डिलिव्हरी';

  @override
  String get customerNameUpper => 'ग्राहकाचे नाव';

  @override
  String get customerPhoneUpper => 'ग्राहक फोन';

  @override
  String get addressUpper => 'पत्ता';

  @override
  String get particularsUpper => 'तपशील';

  @override
  String get qtyUpper => 'प्रमाण';

  @override
  String get rateUpper => 'दर';

  @override
  String get amountUpper => 'रक्कम';

  @override
  String get totalUpper => 'एकूण';

  @override
  String get rupeesInWordsPrefix => 'अक्षरी रुपये: ';

  @override
  String get notePrefix => 'टीप: ';

  @override
  String forShopUpper(String shop) {
    return 'करिता $shop';
  }

  @override
  String get authorizedSignature => 'अधिकृत स्वाक्षरी';

  @override
  String get orderPaymentTitle => 'ऑर्डर पेमेंट';

  @override
  String orderShopSubtitle(String id, String shop) {
    return 'ऑर्डर #$id • $shop';
  }

  @override
  String get shareQr => 'QR शेअर करा';

  @override
  String get downloadQr => 'QR डाउनलोड करा';

  @override
  String get totalPayableUpper => 'एकूण देय रक्कम';

  @override
  String get noQrUploadedNotice =>
      'या दुकानदाराने अद्याप कोणताही QR कोड अपलोड केलेला नाही.\nतुम्ही खालील त्यांच्या UPI ID द्वारे पैसे देऊ शकता.';

  @override
  String get scanAndPayAnyUpi =>
      'कोणत्याही UPI अॅपने (GPay, PhonePe, Paytm, BHIM) स्कॅन करून पैसे द्या';

  @override
  String get payViaUpiAppTitle =>
      'UPI अॅपने (GPay / PhonePe / Paytm) पैसे द्या';

  @override
  String payViaSecondaryUpiWithId(String upi) {
    return 'दुय्यम UPI ($upi) द्वारे पैसे द्या';
  }

  @override
  String get payViaSecondaryUpi => 'दुय्यम UPI द्वारे पैसे द्या';

  @override
  String get primaryUpiId => 'प्राथमिक UPI ID';

  @override
  String get secondaryUpiId => 'दुय्यम UPI ID';

  @override
  String get shopPaymentNote => 'दुकान पेमेंट टीप';

  @override
  String get copied => 'कॉपी केले';

  @override
  String copiedPasteUpi(String label) {
    return '$label कॉपी झाले! तुम्ही तुमच्या UPI अॅपमध्ये पेस्ट करू शकता.';
  }

  @override
  String get couldNotOpenPaymentApp =>
      'पेमेंट अॅप आपोआप उघडता आले नाही. QR कोड वापरा किंवा UPI ID कॉपी करा.';

  @override
  String get mainScannerQr => 'मुख्य स्कॅनर QR';

  @override
  String get scannerQr1TapFlip => 'स्कैनर QR 1 (पलटण्यासाठी टॅप करा 🔄)';

  @override
  String get scannerQr2TapFlip => 'स्कॅनर QR 2 (पलटण्यासाठी टॅप करा 🔄)';

  @override
  String get noAddressStringProvided => 'कोणताही पत्ता दिलेला नाही';

  @override
  String gpsCoordinatesValue(String coords) {
    return 'GPS निर्देशांक: $coords';
  }

  @override
  String get customTrackingLinkOptional =>
      'कस्टम ट्रॅकिंग लिंक / URL (पर्यायी)';

  @override
  String get customTrackingHint => 'उदा. Uber/Porter/Dunzo ट्रॅकिंग लिंक...';

  @override
  String get driverPartnerName => 'ड्रायव्हर / पार्टनरचे नाव';

  @override
  String get driverNameExample => 'उदा. रमेश';

  @override
  String get driverPhoneNumber => 'ड्रायव्हरचा फोन नंबर';

  @override
  String get statusMessageDeliveryNote => 'स्थिती संदेश / डिलिव्हरी टीप';

  @override
  String get statusMessageExample =>
      'उदा. मार्गावर आहे! अंदाजे डिलिव्हरी २० मिनिटे.';

  @override
  String get updatingStatusDots => 'स्थिती अपडेट होत आहे...';

  @override
  String get liveDeliveryTrackingTitle => 'थेट डिलिव्हरी ट्रॅकिंग 🛵';

  @override
  String orderPartnerSubtitle(String id, String partner) {
    return 'ऑर्डर: #$id • पार्टनर: $partner';
  }

  @override
  String statusWithColon(String status) {
    return 'स्थिती: $status';
  }

  @override
  String trackingIdEtaSubtitle(String id, String eta) {
    return 'ट्रॅकिंग ID: $id • अंदाजे वेळ: $eta';
  }

  @override
  String get storePickupLocation => 'स्टोअर पिकअप ठिकाण';

  @override
  String get customerDropoffDestination => 'ग्राहक ड्रॉप-ऑफ ठिकाण';

  @override
  String get callAgent => 'एजंटला कॉल करा';

  @override
  String get liveGpsMapSimulationActive => 'थेट GPS नकाशा सिम्युलेशन सक्रिय 📍';

  @override
  String get riderPositionBroadcast => 'रायडर स्थान: थेट GPS प्रसारण सक्रिय';

  @override
  String get openExternalTrackingWebsite =>
      'बाह्य डिलिव्हरी पार्टनर ट्रॅकिंग वेबसाइट उघडा 🌐';

  @override
  String get defaultPartnerSelf => 'दुकान / स्व-डिलिव्हरी';

  @override
  String get defaultRiderAgent => 'डिलिव्हरी एजंट';

  @override
  String get defaultDeliveryNote =>
      'ऑर्डर डिस्पॅच झाली आहे आणि डिलिव्हरीसाठी निघाली आहे! 🛵';

  @override
  String get guidelinesRequiredError =>
      'पुढे जाण्यापूर्वी कृपया सत्यापन मार्गदर्शक तत्त्वे स्वीकारा';

  @override
  String get paymentFailedCancelledError =>
      'पेमेंट अयशस्वी झाले किंवा रद्द केले गेले';

  @override
  String get paymentInitFailedError => 'पेमेंट सुरू करणे अयशस्वी';

  @override
  String get documentUploadFailedError => 'दस्तऐवज अपलोड अयशस्वी';

  @override
  String get videoSubmissionFailedError => 'व्हिडिओ सबमिशन अयशस्वी';

  @override
  String get tomorrowAt2Pm => 'उद्या दुपारी २:०० वाजता';

  @override
  String get requestEnterpriseAppointment =>
      'एंटरप्राइझ अपॉइंटमेंटची विनंती करा';

  @override
  String get contactPersonNameRequired => 'संपर्क व्यक्तीचे नाव *';

  @override
  String get mobilePhoneRequired => 'मोबाईल / फोन क्रमांक *';

  @override
  String get preferredMeetingDateTime => 'पसंतीची मीटिंग तारीख आणि वेळ';

  @override
  String get businessSizeSpecialReq => 'व्यवसायाचा आकार आणि विशेष आवश्यकता';

  @override
  String get enterpriseRequirementsHint =>
      'उदा. ५ स्टोअर चेन एकत्रीकरण, ERP सेटअप';

  @override
  String get fillNameAndPhoneError => 'कृपया नाव आणि फोन क्रमांक भरा.';

  @override
  String get appointmentRequestedTitle => 'अपॉइंटमेंटची विनंती केली!';

  @override
  String get appointmentRequestedBody =>
      'तुमची एंटरप्राइझ अपॉइंटमेंट विनंती यशस्वीरित्या सादर झाली आहे. आमची एंटरप्राइझ टीम लवकरच तुमच्याशी संपर्क साधेल.';

  @override
  String get submittingRequest => 'विनंती सादर करत आहे...';

  @override
  String get submitAppointmentRequest => 'अपॉइंटमेंट विनंती सादर करा';

  @override
  String get subscriptionPlans => 'सदस्यता योजना';

  @override
  String get businessVerificationRequired => 'व्यवसाय सत्यापन आवश्यक 🛡️';

  @override
  String get verificationRequiredForSubDesc =>
      'सदस्यता योजना खरेदी किंवा सक्रिय करण्यापूर्वी तुमची व्यवसाय ओळख अधिकृतपणे सत्यापित असणे आवश्यक आहे.';

  @override
  String get goToBusinessVerification => 'व्यवसाय सत्यापनावर जा';

  @override
  String get mostPopular => 'सर्वाधिक लोकप्रिय';

  @override
  String get premiumPlan => 'प्रीमियम प्लॅन';

  @override
  String get perMonthSuffix => '/ महिना';

  @override
  String get planFeatureUnlimitedListings =>
      'अमर्यादित उत्पादन, सेवा आणि रील लिस्टिंग';

  @override
  String get planFeaturePriorityGps =>
      'प्राधान्य GPS शोध आणि सत्यापित व्यापारी बॅज';

  @override
  String get planFeatureAnalyticsOrders =>
      'प्रगत अॅनालिटिक्स आणि थेट ग्राहक ऑर्डर्स';

  @override
  String get planFeaturePrioritySupport => '२४/७ प्राधान्य सहाय्य';

  @override
  String get subscribePremiumBtn => '₹299.00 / महिन्यासाठी सदस्यता घ्या';

  @override
  String get enterpriseUpper => 'एंटरप्राइझ';

  @override
  String get enterprisePlan => 'एंटरप्राइझ प्लॅन';

  @override
  String get customMultiStorePricing => 'कस्टम मल्टी-स्टोअर किंमत';

  @override
  String get enterpriseFeatureMultiStore =>
      'मल्टी-स्टोअर आणि चेन व्यवसाय व्यवस्थापन';

  @override
  String get enterpriseFeatureAccountManager =>
      'समर्पित खाते व्यवस्थापक आणि कस्टम ऑनबोर्डिंग';

  @override
  String get enterpriseFeatureApiErp =>
      'कस्टम API, ERP आणि बिलिंग सिस्टम एकत्रीकरण';

  @override
  String get enterpriseFeatureMarketing =>
      'सानुकूलित मार्केटिंग आणि स्थानिक मोहिमा';

  @override
  String get businessVerificationTitle => 'व्यवसाय सत्यापन';

  @override
  String businessIdPrefix(String id) {
    return 'व्यवसाय ID: $id';
  }

  @override
  String get unverifiedLabel => 'असत्यापित';

  @override
  String get selectVerificationPlan => 'सत्यापन योजना निवडा';

  @override
  String get recommendedSave49 => 'शिफारस केलेले • ₹49 वाचवा';

  @override
  String get verificationComboTitle => 'सत्यापन + १-महिना सदस्यता कॉम्बो';

  @override
  String get verificationComboBullets =>
      '• अधिकृत सत्यापन बॅज पुनरावलोकन\n• १ महिना पूर्ण प्रवेश: अमर्यादित उत्पादने, रील्स आणि डिलिव्हरी\n• परतावा धोरण: रद्द केल्यास ₹250.00 परत (₹149 सत्यापन शुल्क ठेवले जाईल)';

  @override
  String get verificationOnly => 'फक्त सत्यापन';

  @override
  String get verificationOnlyBullets =>
      '• एकवेळ सत्यापन प्रक्रिया शुल्क\n• सत्यापित बॅजसाठी अॅडमिन पुनरावलोकन\n• पूर्णपणे नॉन-रिफंडेबल';

  @override
  String get benefitsOfVerification => 'पडताळणीचे फायदे';

  @override
  String get benefitVerifiedStatusDesc =>
      'यशस्वी अॅडमिन मंजुरीनंतर अधिकृत सत्यापित व्यापारी दर्जा मिळवा.';

  @override
  String get benefitIdentityValidationTitle => 'ओळख आणि पुरावा पडताळणी';

  @override
  String get benefitIdentityValidationDesc =>
      'तुमची व्यवसाय नोंदणी, पत्ता पुरावा आणि दुकानाचा व्हिडिओ प्रमाणित करते.';

  @override
  String get benefitSubscriptionGrowthTitle => 'सदस्यता आणि वाढ';

  @override
  String get benefitSubscriptionGrowthDesc =>
      'अमर्यादित उत्पादने, रील्स आणि डिलिव्हरी वैशिष्ट्ये अनलॉक करा.';

  @override
  String get comboRefundPolicyTitle => 'कॉम्बो ऑफर परतावा धोरण';

  @override
  String get nonRefundablePolicyTitle => 'नॉन-रिफंडेबल धोरण';

  @override
  String get comboRefundPolicyDesc =>
      'जर तुम्ही सदस्यता योजना रद्द केली, तर तुमच्या पेमेंट पद्धतीवर ₹250.00 परत केले जातील. ₹149 सत्यापन प्रक्रिया शुल्क नॉन-रिफंडेबल आहे आणि ठेवले जाईल.';

  @override
  String get nonRefundablePolicyDesc =>
      'तुमचा सत्यापन अर्ज नाकारला गेला तरीही ₹149 सत्यापन शुल्क नॉन-रिफंडेबल आहे. अॅडमिनने दुरुस्त केलेले पुरावे मागितल्यास, तुम्ही अतिरिक्त शुल्काशिवाय पुन्हा सादर करू शकता.';

  @override
  String get verificationProcess => 'सत्यापन प्रक्रिया';

  @override
  String get verifStep1 => 'मार्गदर्शक तत्त्वे वाचा आणि तुमची योजना निवडा.';

  @override
  String get verifStep2Combo =>
      'Razorpay द्वारे ₹399.00 (सत्यापन + १ महिना सदस्यता) भरा.';

  @override
  String get verifStep2Standard => 'Razorpay द्वारे ₹149.00 सत्यापन शुल्क भरा.';

  @override
  String get verifStep3 =>
      'व्यवसाय कागदपत्रे (GST/नोंदणी/ओळख पुरावा) सादर करा.';

  @override
  String get verifStep4 =>
      'कागदपत्रे मंजूर झाल्यावर, १५-३० सेकंदांचा दुकान व्हिडिओ अपलोड करा.';

  @override
  String get verifStep5 => 'अॅडमिन पुनरावलोकन आणि अधिकृत व्यवसाय सत्यापन बॅज!';

  @override
  String get guidelinesCheckboxCombo =>
      'मी मार्गदर्शक तत्त्वे वाचली आहेत आणि सहमत आहे. मला समजते की ₹399 पैकी सदस्यता रद्द केल्यास ₹250 परत मिळतात, तर ₹149 सत्यापन शुल्क नॉन-रिफंडेबल आहे.';

  @override
  String get guidelinesCheckboxStandard =>
      'मी सत्यापन मार्गदर्शक तत्त्वे वाचली आणि समजून घेतली आहेत. मला समजते की माझा अर्ज मंजूर न झाल्यासही ₹149 सत्यापन शुल्क नॉन-रिफंडेबल आहे.';

  @override
  String get processingBillingTransaction => 'बिलिंग व्यवहार प्रक्रियेत आहे...';

  @override
  String get pay399Continue => '₹399.00 भरा आणि पुढे जा';

  @override
  String get pay149Continue => '₹149.00 भरा आणि पुढे जा';

  @override
  String get paymentInitiationVerified => 'पेमेंट सुरुवात सत्यापित';

  @override
  String transactionIdLabel(String id) {
    return 'व्यवहार ID: $id';
  }

  @override
  String get createdStatus => 'तयार झाले';

  @override
  String gatewayOrderIdLabel(String id) {
    return 'गेटवे ऑर्डर ID: $id';
  }

  @override
  String paymentInitiatedNextPhaseDesc(String amount) {
    return '₹$amount पेमेंट सुरू झाले. पुढील सत्यापन टप्प्यात, तुम्ही अॅडमिन पुनरावलोकनासाठी तुमची व्यवसाय कागदपत्रे आणि व्हिडिओ पुरावा सादर कराल.';
  }

  @override
  String get continueToVerificationDashboard => 'पडताळणी डॅशबोर्डवर सुरू ठेवा';

  @override
  String get backToBusinessManagement => 'व्यवसाय व्यवस्थापनाकडे परत जा';

  @override
  String get docTypeBusinessReg => 'व्यवसाय नोंदणी / परवाना';

  @override
  String get docTypeTaxCert => 'कर / GST प्रमाणपत्र';

  @override
  String get docTypeIdentityProof => 'सरकारी ओळख पुरावा';

  @override
  String get docTypeAddressProof => 'व्यवसाय पत्ता पुरावा';

  @override
  String get docTypeTradeLicense => 'ट्रेड / FSSAI परवाना';

  @override
  String get docTypeOther => 'इतर सहाय्यक दस्तऐवज';

  @override
  String get addBusinessDocument => 'व्यवसाय दस्तऐवज जोडा';

  @override
  String get selectDocumentType => 'दस्तऐवज प्रकार निवडा:';

  @override
  String get documentNameOptional => 'दस्तऐवजाचे नाव (पर्यायी)';

  @override
  String get documentNumberOptional => 'दस्तऐवज क्रमांक / ID (पर्यायी)';

  @override
  String get verificationDashboard => 'सत्यापन डॅशबोर्ड';

  @override
  String get refreshStatusTooltip => 'स्थिती रिफ्रेश करा';

  @override
  String appIdPrefix(String id) {
    return 'अर्ज ID: $id';
  }

  @override
  String get step1VerificationFee => 'टप्पा १: सत्यापन शुल्क';

  @override
  String get oneTimeFee149 => '₹149.00 एकवेळ शुल्क';

  @override
  String get pay149UnlockDesc =>
      'व्यवसाय दस्तऐवज अपलोड आणि व्हिडिओ सत्यापन अनलॉक करण्यासाठी ₹149 प्रक्रिया शुल्क भरा.';

  @override
  String get pay149ViaRazorpay => 'Razorpay द्वारे ₹149.00 भरा';

  @override
  String get reviewerFeedback => 'पुनरावलोकनकर्ता अभिप्राय';

  @override
  String get uploadingVerificationVideo => 'सत्यापन व्हिडिओ अपलोड होत आहे...';

  @override
  String get uploadingDocumentFile => 'दस्तऐवज फाइल अपलोड होत आहे...';

  @override
  String get step2BusinessDocuments => 'टप्पा २: व्यवसाय कागदपत्रे';

  @override
  String get addDocumentTooltip => 'दस्तऐवज जोडा';

  @override
  String get step2LockedDesc =>
      'टप्पा २ लॉक आहे: दस्तऐवज अपलोड अनलॉक करण्यासाठी टप्पा १ मध्ये ₹149 सत्यापन शुल्क भरा.';

  @override
  String get noDocumentsUploadedYet =>
      'अद्याप कोणतेही दस्तऐवज अपलोड केलेले नाहीत.';

  @override
  String get step3VerificationVideo => 'टप्पा ३: सत्यापन व्हिडिओ';

  @override
  String get verificationVideoUploaded => 'सत्यापन व्हिडिओ अपलोड झाला';

  @override
  String get recordSelectShopVideo =>
      '१५-३० सेकंदांचा दुकान व्हिडिओ रेकॉर्ड/निवडा';

  @override
  String get shopVideoInstructions =>
      'व्हिडिओमध्ये तुमच्या प्रत्यक्ष दुकानाचा दर्शनी भाग, दुकानाच्या नावाचा फलक आणि मालक/परिसर दाखवा.';

  @override
  String get step3LockedFeeDesc =>
      'टप्पा ३ लॉक आहे: प्रथम टप्पा १ मध्ये ₹149 सत्यापन शुल्क भरा.';

  @override
  String get step3LockedDocsDesc =>
      'टप्पा ३ लॉक आहे: वरील टप्पा २ मध्ये आवश्यक व्यवसाय कागदपत्रे अपलोड करा आणि व्हिडिओ सत्यापन अनलॉक करण्यासाठी अॅडमिन मंजुरीची प्रतीक्षा करा.';

  @override
  String get verificationCompleteApprovedDesc =>
      'सत्यापन पूर्ण आणि मंजूर 🛡️ यापुढे कोणतेही व्हिडिओ किंवा दस्तऐवज अपलोड करण्याची आवश्यकता नाही.';

  @override
  String get videoSubmittedUnderReviewDesc =>
      'व्हिडिओ सादर केला आहे आणि अॅडमिनच्या पुनरावलोकनाधीन आहे. सत्यापित झाल्यावर तुम्हाला सूचित केले जाईल.';

  @override
  String get rerecordLiveShopVideo =>
      'थेट दुकान व्हिडिओ पुन्हा रेकॉर्ड करा आणि सादर करा';

  @override
  String get record15to30sShopVideo =>
      '🎥 १५-३० सेकंदांचा थेट दुकान व्हिडिओ रेकॉर्ड करा';

  @override
  String get verifStatusApprovedDesc =>
      'अभिनंदन! तुमची व्यवसाय ओळख अधिकृतपणे सत्यापित झाली आहे.';

  @override
  String get verifStatusRejectedDesc =>
      'तुमची सत्यापन विनंती नाकारली गेली. कृपया खाली अभिप्राय पहा.';

  @override
  String get videoReuploadRequired => 'व्हिडिओ पुन्हा अपलोड आवश्यक';

  @override
  String get videoReuploadRequiredDesc =>
      'पुनरावलोकनकर्त्याने नवीन सत्यापन व्हिडिओची विनंती केली आहे.';

  @override
  String get videoUnderAdminReview => 'व्हिडिओ अॅडमिन पुनरावलोकनाधीन';

  @override
  String get videoUnderAdminReviewDesc =>
      'तुमचा सादर केलेला व्हिडिओ सध्या अॅडमिनद्वारे तपासला जात आहे.';

  @override
  String get videoSubmitted => 'व्हिडिओ सादर केला';

  @override
  String get videoSubmittedDesc =>
      'सत्यापन व्हिडिओ यशस्वीरित्या सादर झाला. अॅडमिन पुनरावलोकनाची प्रतीक्षा आहे.';

  @override
  String get uploadVerificationVideoTitle => 'सत्यापन व्हिडिओ अपलोड करा';

  @override
  String get uploadVerificationVideoDesc =>
      'कृपया खाली १५-३० सेकंदांचा दुकान व्हिडिओ रेकॉर्ड करून सादर करा.';

  @override
  String get verificationExpiredTitle => 'सत्यापन कालबाह्य';

  @override
  String get verificationExpiredDesc =>
      'तुमचे सत्यापन सत्र कालबाह्य झाले. पुन्हा सुरू करण्यासाठी कृपया रिफ्रेश करा.';

  @override
  String get verificationStarted => 'सत्यापन सुरू झाले';

  @override
  String get verificationStartedDesc =>
      'सत्यापन सुरू झाले. खाली तुमचा दुकान व्हिडिओ रेकॉर्ड करून सादर करा.';

  @override
  String typePrefix(String type) {
    return 'प्रकार: $type';
  }

  @override
  String rejectionReasonPrefix(String reason) {
    return 'नाकारण्याचे कारण: $reason';
  }

  @override
  String get paymentInitiated => 'पेमेंट सुरू झाले';

  @override
  String get paymentCompleted => 'पेमेंट पूर्ण झाले';

  @override
  String get documentUploadRequired => 'दस्तऐवज अपलोड आवश्यक';

  @override
  String get documentUploaded => 'दस्तऐवज अपलोड झाले';

  @override
  String get adminUnderReview => 'अॅडमिन पुनरावलोकनाधीन';

  @override
  String get documentApproved => 'दस्तऐवज मंजूर';

  @override
  String get trackerStep1Title => '१. सत्यापन सुरू झाले';

  @override
  String get trackerStep1Sub => 'व्यवसाय ओळख प्रक्रिया सुरू झाली.';

  @override
  String get trackerStep2Title => '२. शुल्क भरले - कागदपत्रे अपलोड करा';

  @override
  String get trackerStep2Sub =>
      '₹149.00 पेमेंट पूर्ण. टप्पा २ (कागदपत्रे) अनलॉक.';

  @override
  String get trackerStep3Title => '३. कागदपत्रे सादर केली';

  @override
  String get trackerStep3Sub =>
      'कागदपत्रे अपलोड झाली, अॅडमिन पुनरावलोकन आणि मंजुरीची प्रतीक्षा.';

  @override
  String get trackerStep4Title => '४. कागदपत्रे मंजूर';

  @override
  String get trackerStep4Sub => 'कागदपत्रे मंजूर! टप्पा ३ (व्हिडिओ) अनलॉक.';

  @override
  String get trackerStep5Title => '५. व्हिडिओ सादर केला';

  @override
  String get trackerStep5Sub =>
      'दुकान व्हिडिओ सादर झाला, अंतिम अॅडमिन पुनरावलोकनात.';

  @override
  String get trackerStep6Title => '६. व्यवसाय सत्यापित';

  @override
  String get trackerStep6Sub => 'अधिकृत सत्यापित व्यापारी बॅज सक्रिय.';

  @override
  String get verificationProgress => 'सत्यापन प्रगती';

  @override
  String get rejectedFallbackDesc =>
      'अॅडमिन पुनरावलोकनाद्वारे सत्यापन नाकारले. कृपया सहाय्याशी संपर्क साधा.';

  @override
  String get reuploadFallbackDesc =>
      'पुन्हा अपलोड आवश्यक: कृपया नवीन सत्यापन व्हिडिओ रेकॉर्ड करून सादर करा.';

  @override
  String get expiredFallbackDesc =>
      'सत्यापन सत्र कालबाह्य झाले. सत्यापन पुन्हा सुरू करण्यासाठी कृपया रिफ्रेश करा.';

  @override
  String get youAreHere => 'तुम्ही येथे आहात';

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
    return 'सूचना: ओळखलेला जिल्हा \"$detectedDistrict\" आहे, पण तुम्ही \"$enteredDistrict\" प्रविष्ट केला आहे. कृपया नकाशावर तपासा.';
  }

  @override
  String get manageSocialMediaLinks => 'सोशल मीडिया लिंक्स व्यवस्थापित करा';

  @override
  String get refreshLiveLinks => 'लाइव्ह लिंक्स रिफ्रेश करा';

  @override
  String get pleaseAddAtLeastOneSocialLink =>
      'कृपया सेव्ह करण्यापूर्वी किमान एक सोशल मीडिया लिंक जोडा.';

  @override
  String pleaseEnterValidLinkForPlatform(String platform) {
    return 'कृपया $platform साठी वैध लिंक प्रविष्ट करा. फील्ड रिकामे असू शकत नाही.';
  }

  @override
  String get loginSessionExpired =>
      'तुमचे लॉगिन सत्र संपले आहे. बदल सेव्ह करण्यासाठी कृपया पुन्हा लॉगिन करा.';

  @override
  String get addSocialLinksBannerText =>
      'जास्तीत जास्त 5 सोशल मीडिया किंवा वेबसाइट लिंक्स जोडा. अधिकृत ब्रँड लोगो तुमच्या सार्वजनिक दुकान पृष्ठाच्या फुटरमध्ये प्रदर्शित केले जातील!';

  @override
  String get socialMediaLinksMax5 => 'सोशल मीडिया लिंक्स (कमाल 5)';

  @override
  String socialLinksAddedCount(Object count) {
    return '$count/5 जोडल्या';
  }

  @override
  String get noSocialLinksAddedYet =>
      'अद्याप कोणतीही सोशल मीडिया लिंक जोडलेली नाही.\nसुरू करण्यासाठी खाली \"+ सोशल लिंक जोडा\" वर टॅप करा!';

  @override
  String get addSocialLinkBtn => '+ सोशल लिंक जोडा';

  @override
  String get savingChanges => 'बदल सेव्ह होत आहेत...';

  @override
  String get saveSocialLinks => 'सोशल लिंक्स सेव्ह करा';

  @override
  String get noBusinessRegisteredYet => 'अद्याप कोणताही व्यवसाय नोंदणीकृत नाही';

  @override
  String get storeStatus => 'स्टोअरची स्थिती';

  @override
  String get currentlyOpenAcceptingOrders =>
      'सध्या उघडे आहे आणि ऑर्डर्स स्वीकारत आहे';

  @override
  String get currentlyClosed => 'सध्या बंद आहे';

  @override
  String get shopQrCode => 'दुकानाचे QR कोड';

  @override
  String get manageSubscriptionPlans => 'सबस्क्रिप्शन प्लॅन्स व्यवस्थापित करा';

  @override
  String get paymentMethodsAndQr => 'पेमेंट पद्धती आणि QR';

  @override
  String get socialLinksSettings => 'सोशल लिंक्स सेटिंग्ज';

  @override
  String get businessQrCode => 'बिझनेस QR कोड';

  @override
  String failedToShareQr(String error) {
    return 'QR शेअर करण्यात अपयशी: $error';
  }

  @override
  String get scanToViewBusinessProfile =>
      'व्यवसाय प्रोफाइल आणि कॅटलॉग पाहण्यासाठी स्कॅन करा';

  @override
  String get poweredByDhondooTo => 'Powered by Dhondoo To';

  @override
  String get shareQrCode => 'QR कोड शेअर करा';

  @override
  String get editProfileName => 'प्रोफाइल नाव संपादित करा';

  @override
  String get deploymentAndSystemVersion => 'डिप्लॉयमेंट आणि सिस्टम व्हर्जन';

  @override
  String get updateAvailable => 'अपडेट उपलब्ध आहे 🚀';

  @override
  String get newDeploymentVersionReady =>
      'नवीन डिप्लॉयमेंट व्हर्जन तयार आहे. नवीनतम वैशिष्ट्ये आणि सुधारणा मिळवण्यासाठी आताच अपडेट करा.';

  @override
  String get checkForDeploymentUpdates => 'अपडेट्ससाठी तपासा';

  @override
  String get runningOlderCommitBuild => 'तुम्ही जुने कमिट बिल्ड वापरत आहात.';

  @override
  String get appRunningLatestDeployedBuild =>
      'तुमचे ॲप/वेबसाइट नवीनतम बिल्ड वापरत आहे.';

  @override
  String get helpSupportHub => 'मदत आणि सपोर्ट केंद्र';

  @override
  String get howCanWeHelpYou => 'आम्ही तुम्हाला कशी मदत करू शकतो?';

  @override
  String get helpHubSubtitle =>
      'आमच्या सपोर्ट टीमशी कनेक्ट व्हा किंवा व्हिडिओ मार्गदर्शक आणि सोशल चॅनेल पहा.';

  @override
  String get directSupportChannels => 'थेट सपोर्ट चॅनेल्स';

  @override
  String get officialVideoGuidesAndSocials =>
      'अधिकृत व्हिडिओ मार्गदर्शक आणि सोशल';

  @override
  String get whatsAppSupport => 'WhatsApp सपोर्ट';

  @override
  String get whatsAppSupportSub =>
      'WhatsApp वर आमच्या सपोर्ट टीमशी थेट चॅट करा';

  @override
  String get emailSupport => 'ईमेल सपोर्ट';

  @override
  String get emailSupportSub =>
      'आम्हाला dhondooto@gmail.com वर सविस्तर संदेश पाठवा';

  @override
  String get youTubeChannelAndGuides => 'YouTube चॅनेल आणि मार्गदर्शक';

  @override
  String get youTubeChannelSub => 'ट्यूटोरियल व्हिडिओ आणि ॲप मार्गदर्शक पहा';

  @override
  String get instagramHandle => 'Instagram हँडल';

  @override
  String get instagramHandleSub =>
      'ऑफर्स आणि अपडेट्ससाठी Instagram वर फॉलो करा (@whoami_amarjeet)';

  @override
  String get facebookPage => 'Facebook पेज';

  @override
  String get facebookPageSub =>
      'आमच्या Facebook समुदायाशी आणि घोषणांशी जोडले जा';

  @override
  String get merchantSubscriptions => 'व्यापारी सबस्क्रिप्शन';

  @override
  String get merchantFeatureOnly => 'केवळ व्यापाऱ्यांसाठी वैशिष्ट्य';

  @override
  String get merchantFeatureOnlySub =>
      'अमर्यादित उत्पादने, रील्स आणि सेवा पोस्ट करण्यासाठी दुकानदारांसाठी हे प्लॅन्स डिझाइन केले आहेत.';

  @override
  String get createBusinessRegisterShop =>
      'व्यवसाय तयार करा / दुकान नोंदणी करा';

  @override
  String get subscriptionActivatedTitle => 'सबस्क्रिप्शन सक्रिय झाले!';

  @override
  String get subscriptionActivatedContent =>
      'तुमचे पेमेंट यशस्वी झाले असून तुमचे सबस्क्रिप्शन आता सक्रिय आहे.';

  @override
  String get paymentNotProcessed => 'पेमेंट प्रक्रियेत अयशस्वी';

  @override
  String get unlimitedSubscriptionPlans => 'अमर्यादित सबस्क्रिप्शन प्लॅन्स';

  @override
  String get unableToFetchPlanPrices =>
      'सर्व्हरवरून प्लॅनच्या किमती मिळवता आल्या नाहीत. कृपया नंतर पुन्हा प्रयत्न करा.';

  @override
  String get officialVerifiedAccountSubInfo =>
      'अधिकृत सत्यापित खाते: सबस्क्रिप्शन अमर्यादित निर्मिती अनलॉक करते.';

  @override
  String get unverifiedAccountSubInfo =>
      'असत्यापित खाते: मोफत मर्यादेच्या पलीकडे पोस्ट करण्यासाठी खाली सबस्क्रिप्शन सक्रिय करा!';

  @override
  String get dailyPass24Hours => 'डेली पास • 24 तास अमर्यादित';

  @override
  String get dailyAccessPass => 'डेली ॲक्सेस पास';

  @override
  String get perDay => '/ दिवस';

  @override
  String get dailyPassFeature1 =>
      '24 तास अमर्यादित उत्पादन, सेवा आणि रील पोस्टिंग';

  @override
  String get dailyPassFeature2 => 'मोफत मर्यादेच्या पलीकडे त्वरित पोस्ट करा';

  @override
  String get dailyPassFeature3 =>
      'कोणत्याही दीर्घकालीन कमिटमेंटची आवश्यकता नाही';

  @override
  String subscriptionActiveUntil(String date) {
    return 'सबस्क्रिप्शन सक्रिय ($date पर्यंत)';
  }

  @override
  String payAndActivateDailyPass(String price) {
    return 'पेमेंट करा आणि डेली पास सक्रिय करा (₹$price / दिवस)';
  }

  @override
  String get mostPopularBestValue => 'सर्वात लोकप्रिय • सर्वोत्तम मूल्य';

  @override
  String get monthlySubscription => 'मासिक सबस्क्रिप्शन';

  @override
  String get perMonth => '/ महिना';

  @override
  String get monthlyPassFeature1 =>
      '30 दिवस अमर्यादित उत्पादन, सेवा आणि रील पोस्टिंग';

  @override
  String get monthlyPassFeature2 => 'संपूर्ण 30 दिवसांसाठी अमर्यादित तयार करा';

  @override
  String get monthlyPassFeature3 => 'प्राधान्य GPS शोध आणि फीड स्थान';

  @override
  String get monthlyPassFeature4 => 'थेट ग्राहक ऑर्डर व्यवस्थापन';

  @override
  String payAndSubscribeMonthly(String price) {
    return 'पेमेंट करा आणि ₹$price / महिन्यात सबस्क्राईब करा';
  }

  @override
  String get unlimitedPlanBenefits => 'अमर्यादित प्लॅनचे फायदे';

  @override
  String get unlimitedProductCreation => 'अमर्यादित उत्पादन निर्मिती';

  @override
  String get unlimitedProductCreationSub =>
      'तुमच्या दुकानात कोणत्याही मर्यादेशीवाय अमर्यादित उत्पादने जोडा.';

  @override
  String get unlimitedServiceCreation => 'अमर्यादित सेवा निर्मिती';

  @override
  String get unlimitedServiceCreationSub =>
      'स्थानिक ग्राहकांना अमर्यादित व्यवसाय सेवा तयार करा आणि द्या.';

  @override
  String get unlimitedReelPosting => 'अमर्यादित रील पोस्टिंग';

  @override
  String get unlimitedReelPostingSub =>
      'ग्राहकांना आकर्षित करण्यासाठी अमर्यादित व्हिडिओ रील्स पोस्ट करा.';

  @override
  String get unlimitedOrderCreation => 'अमर्यादित ऑर्डर निर्मिती';

  @override
  String get unlimitedOrderCreationSub =>
      'अमर्यादित ग्राहक ऑर्डर्स सहज स्वीकारा आणि व्यवस्थापित करा.';

  @override
  String get unlimitedReceiptCreation => 'अमर्यादित पावती निर्मिती';

  @override
  String get unlimitedReceiptCreationSub =>
      'अमर्यादित जीएसटी / डिजिटल विक्री पावत्या तयार करा आणि शेअर करा.';

  @override
  String get officialVerificationBadge => 'अधिकृत पडताळणी';

  @override
  String get businessVerificationPlan => 'व्यवसाय पडताळणी प्लॅन';

  @override
  String get officialVerificationFeatures =>
      '• अधिकृत सत्यापित चेकपॉइंट बॅज पुनरावलोकन\n• पूर्ण ओळख, जीएसटी/कागदपत्र आणि व्हिडिओ पडताळणी\n• एकवेळ पडताळणी प्रक्रिया शुल्क';

  @override
  String get verifiedBusinessStatusSub =>
      'यशस्वी ॲडमिन मंजुरीनंतर अधिकृत सत्यापित व्यापारी स्थिती मिळवा.';

  @override
  String get identityEvidenceValidation => 'ओळख आणि पुरावा पडताळणी';

  @override
  String get identityEvidenceValidationSub =>
      'तुमचा व्यवसाय नोंदणी, पत्ता पुरावा आणि दुकानाची व्हिडिओ पडताळणी करते.';

  @override
  String get trustCustomerConversion => 'विश्वास आणि ग्राहक रूपांतरण';

  @override
  String get trustCustomerConversionSub =>
      'GPS शोध आणि प्रोफाइलवर जवळील ग्राहकांसह मजबूत विश्वास निर्माण करा.';

  @override
  String get verificationProcessingPolicy => 'पडताळणी प्रक्रिया धोरण';

  @override
  String verificationPolicySub(String price) {
    return '₹$price पडताळणी शुल्क प्रशासकीय पुनरावलोकन समाविष्ट करते. अतिरिक्त शुल्काशिवाय कागदपत्रे पुन्हा सबमिट करता येतील.';
  }

  @override
  String get verificationProcessTitle => 'पडताळणी प्रक्रिया';

  @override
  String get verificationStep1 =>
      'मार्गदर्शक तत्त्वे आणि अटींचे पुनरावलोकन करा.';

  @override
  String verificationStep2(String price) {
    return 'Razorpay द्वारे ₹$price पडताळणी शुल्क भरा.';
  }

  @override
  String get verificationStep3 =>
      'व्यवसाय कागदपत्रे (जीएसटी/नोंदणी/आयडी पुरावा) सबमिट करा.';

  @override
  String get verificationStep4 =>
      'कागदपत्रे मंजूर झाल्यावर, 15-30 सेकंदांचा दुकान व्हिडिओ अपलोड करा.';

  @override
  String get verificationStep5 =>
      'ॲडमिन पुनरावलोकन आणि अधिकृत व्यवसाय पडताळणी बॅज!';

  @override
  String get verificationGuidelinesAgreement =>
      'मी पडताळणी मार्गदर्शक तत्त्वे वाचली आणि समजून घेतली आहेत. आवश्यक कागदपत्रे सबमिट करण्यास मी सहमती देतो.';

  @override
  String payAndContinueVerification(String price) {
    return '₹$price भरा आणि सुरू ठेवा';
  }

  @override
  String get unverifiedBadge => 'असत्यापित';

  @override
  String get upgradePlan => 'प्लॅन अपग्रेड करा ⚡';

  @override
  String get checkoutOrder => 'चेकआउट ऑर्डर';

  @override
  String get selfPickup => 'सेल्फ-पिकअप 🏪';

  @override
  String get selfPickupSelectedSub =>
      'सेल्फ-पिकअप निवडले: तुमची ऑर्डर गोळा करण्यासाठी थेट दुकानाला भेट द्या. कोणतेही डिलिव्हरी शुल्क नाही! 🏪';

  @override
  String get confirmAndPlaceOrder => 'पुष्टी करा आणि ऑर्डर द्या 🚗💨';

  @override
  String get placePickupOrder => 'पिकअप ऑर्डर द्या 🏪';

  @override
  String get createNewReceiptAndOrder => 'नवीन पावती आणि ऑर्डर तयार करा';

  @override
  String get orderItems => 'ऑर्डर वस्तू';

  @override
  String get deliveryAddressLabel => 'डिलिव्हरी पत्ता:';

  @override
  String get maps => 'मॅप्स';

  @override
  String get acceptOrder => 'ऑर्डर स्वीकारा 🟢';

  @override
  String get rejectOrder => 'ऑर्डर नाकारा 🔴';

  @override
  String get confirmPayment => 'पेमेंटची पुष्टी करा 🟢';

  @override
  String get cancelOrder => 'ऑर्डर रद्द करा 🔴';

  @override
  String get markReady => 'तयार म्हणून चिन्हांकित करा 🟢';

  @override
  String get confirmParcelReceived =>
      'पार्सल मिळाल्याची पुष्टी करा / डिलिव्हरी चिन्हांकित करा ✅';

  @override
  String get noQrCodeOrUpiUploaded =>
      'दुकानाद्वारे अद्याप कोणताही QR कोड किंवा UPI आयडी अपलोड केलेला नाही.\nकृपया थेट UPI ID वापरून किंवा प्रत्यक्ष पेमेंट करा.';

  @override
  String get scanAndPayWithUpiApps =>
      'कोणत्याही UPI ॲपवरून (GPay, PhonePe, Paytm, BHIM) स्कॅन करून पेमेंट करा';

  @override
  String get amountQr => 'रक्कम QR';

  @override
  String get pleaseUpdateUpiDetailsFirst =>
      'रक्कम QR कोड तयार करण्यापूर्वी कृपया तुमचे UPI ID पेमेंट तपशील अपडेट करा.';

  @override
  String get updateUpi => 'UPI अपडेट करा';

  @override
  String get generateAmountQr => 'रक्कम QR तयार करा';

  @override
  String get enterCustomPayableAmount =>
      'देय रक्कम (₹) प्रविष्ट करा. हा QR स्कॅन केल्यावर ग्राहकाच्या UPI ॲपमध्ये अचूक रक्कम आपोआप भरली जाईल.';

  @override
  String get payableAmountRupees => 'देय रक्कम (₹)';

  @override
  String get generateQrCode => 'QR कोड तयार करा';

  @override
  String deleteSelectedMessagesConfirm(Object count) {
    return 'तुम्हाला नक्की $count निवडलेले संदेश हटवायचे आहेत का?';
  }

  @override
  String deletedMessagesSuccess(Object count) {
    return '$count संदेश यशस्वीरीत्या हटवले गेले!';
  }

  @override
  String selectedCount(Object count) {
    return '$count निवडले';
  }

  @override
  String get copySelectedMessages => 'निवडलेले संदेश कॉपी करा';

  @override
  String get deleteSelectedMessages => 'निवडलेले संदेश हटवा';

  @override
  String get selectMessages => 'संदेश निवडा';

  @override
  String get statusUpdate => 'स्टेटस अपडेट';

  @override
  String customPaymentAmount(String amount) {
    return 'कस्टम पेमेंट • ₹$amount';
  }

  @override
  String get deleteShop => 'दुकान हटवा';

  @override
  String get subtotal => 'उप-एकूण';

  @override
  String get deliveryFee => 'डिलिव्हरी शुल्क';

  @override
  String get billedTo => 'बिल धारक';

  @override
  String get priceHeader => 'किंमत';

  @override
  String get totalHeader => 'एकूण';

  @override
  String get qtyHeader => 'प्रमाण';

  @override
  String get receiptNo => 'पावती क्र:';

  @override
  String get fulfillmentLabel => 'पूर्तता:';

  @override
  String get notesLabel => 'टीपा:';

  @override
  String get dynamicGeneratedQrPreview =>
      'डायनॅमिकली जनरेट केलेले QR पूर्वावलोकन';

  @override
  String get pleaseEnterValidUpiFirst => 'कृपया प्रथम वैध UPI ID प्रविष्ट करा.';

  @override
  String get refreshQrCode => 'QR कोड रिफ्रेश करा';

  @override
  String get gotIt => 'समजले';

  @override
  String get openingTime => 'उघडण्याची वेळ';

  @override
  String get closingTime => 'बंद होण्याची वेळ';

  @override
  String get acceptingCustomerOrders => 'ग्राहकांचे ऑर्डर स्वीकारत आहे';

  @override
  String get turnOnAcceptOrdersSub =>
      'अॅपद्वारे ग्राहक ऑर्डर स्वीकारण्यासाठी चालू करा.';

  @override
  String get autoOperationalStatus => 'स्वयंचलित कार्यप्रणाली स्थिती';

  @override
  String get openNow => 'आता उघडे आहे';

  @override
  String get visitStorefront => 'स्टोअरफ्रंटला भेट द्या';

  @override
  String get removeLogo => 'लोगो हटवा';

  @override
  String get stockAvailabilityStatus => 'स्टॉक उपलब्धता स्थिती';

  @override
  String get qualityTier => 'गुणवत्ता स्तर';

  @override
  String get displayBadge => 'डिस्प्ले बॅज';

  @override
  String get suggestionTag => 'सुचवलेले टॅग';

  @override
  String get customDurationClock => 'कस्टम कालावधी घड्याळ';

  @override
  String get setDuration => 'कालावधी ठरवा';

  @override
  String get setCustomTimeRequired => 'या सेवेसाठी आवश्यक वेळ ठरवा:';

  @override
  String get deleteStatusTitle => 'स्टेटस हटवायचे?';

  @override
  String get deleteStatusConfirm =>
      'तुम्हाला खात्री आहे की तुम्ही तुमचे लाईव्ह स्टेटस हटवू इच्छिता?';

  @override
  String get dailyStatusRemoved => 'दैनिक स्टेटस हटवले';

  @override
  String get applyTextToCanvas => 'कॅनव्हासवर मजकूर लागू करा';

  @override
  String get fontStyle => 'फॉन्ट शैली:';

  @override
  String get textColor => 'मजकुराचा रंग:';

  @override
  String get textBackgroundTag => 'मजकूर पार्श्वभूमी टॅग:';

  @override
  String get pleaseEnterStatusOrPhoto =>
      'कृपया स्टेटस मजकूर टाका किंवा फोटो जोडा';

  @override
  String get dailyStatusPublished =>
      'दैनिक स्टेटस प्रकाशित! ॲनिमेटेड रिंग सक्रिय झाली.';
}
