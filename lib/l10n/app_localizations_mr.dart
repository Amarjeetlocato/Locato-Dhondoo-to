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
}
