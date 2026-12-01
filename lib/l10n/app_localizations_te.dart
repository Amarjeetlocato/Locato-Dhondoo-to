// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Telugu (`te`).
class AppLocalizationsTe extends AppLocalizations {
  AppLocalizationsTe([String locale = 'te']) : super(locale);

  @override
  String get otp => 'OTP';

  @override
  String get today => 'ఈరోజు';

  @override
  String get yesterday => 'నిన్న';

  @override
  String get buyProduct => 'ఉత్పత్తిని కొనుగోలు చేయి';

  @override
  String get bookService => 'సేవను బుక్ చేయి';

  @override
  String get justNow => 'ఇప్పుడే';

  @override
  String mAgo(int count) {
    return '$count నిమిషాల క్రితం';
  }

  @override
  String hAgo(int count) {
    return '$count గంటల క్రితం';
  }

  @override
  String get buyNow => 'ఇప్పుడే కొనండి';

  @override
  String get watchNow => 'ఇప్పుడే చూడండి';

  @override
  String get trackOrder => 'ఆర్డర్ ట్రాక్ చేయి';

  @override
  String get dismiss => 'తీసివేయి';

  @override
  String get login => 'లాగిన్';

  @override
  String get logout => 'లాగ్అవుట్';

  @override
  String get save => 'సేవ్ చేయి';

  @override
  String saveSomething(String name) {
    return '$name సేవ్ చేయి';
  }

  @override
  String get search => 'శోధించు';

  @override
  String get home => 'హోమ్';

  @override
  String get settings => 'సెట్టింగ్‌లు';

  @override
  String get notifications => 'నోటిఫికేషన్‌లు';

  @override
  String get profile => 'ప్రొఫైల్';

  @override
  String get followers => 'అనుచరులు';

  @override
  String get following => 'ఫాలో అవుతున్నారు';

  @override
  String get follow => 'ఫాలో అవ్వండి';

  @override
  String get viewShop => 'షాపు చూడండి';

  @override
  String get addProduct => 'ఉత్పత్తిని జోడించు';

  @override
  String get editProduct => 'ఉత్పత్తిని సవరించు';

  @override
  String get addReel => 'రీల్‌ను జోడించు';

  @override
  String get editReel => 'రీల్‌ను సవరించు';

  @override
  String get addService => 'సేవను జోడించు';

  @override
  String get editService => 'సేవను సవరించు';

  @override
  String get chat => 'చాట్';

  @override
  String get orders => 'ఆర్డర్లు';

  @override
  String get dashboard => 'డ్యాష్‌బోర్డ్';

  @override
  String get reels => 'రీల్స్';

  @override
  String get services => 'సేవలు';

  @override
  String get products => 'ఉత్పత్తులు';

  @override
  String get shops => 'షాపులు';

  @override
  String get electronics => 'ఎలక్ట్రానిక్స్';

  @override
  String get groceries => 'కిరాణా';

  @override
  String get vegetables => 'కూరగాయలు';

  @override
  String get fruits => 'పండ్లు';

  @override
  String get dairy => 'డైరీ';

  @override
  String get bakery => 'బేకరీ';

  @override
  String get medicines => 'మందులు';

  @override
  String get fashion => 'ఫ్యాషన్';

  @override
  String get homeAppliances => 'గృహోపకరణాలు';

  @override
  String get repairs => 'మరమ్మతులు';

  @override
  String get cancel => 'రద్దు చేయి';

  @override
  String get delete => 'తొలగించు';

  @override
  String get copy => 'కాపీ';

  @override
  String get retry => 'మళ్ళీ ప్రయత్నించు';

  @override
  String get loading => 'లోడ్ అవుతోంది...';

  @override
  String get pleaseWait => 'దయచేసి వేచి ఉండండి';

  @override
  String get fetchingData => 'డేటాను సేకరిస్తోంది...';

  @override
  String get processing => 'ప్రాసెస్ అవుతోంది...';

  @override
  String get uploading => 'అప్‌లోడ్ అవుతోంది...';

  @override
  String get downloading => 'డౌన్‌లోడ్ అవుతోంది...';

  @override
  String get searching => 'వెతుకుతోంది...';

  @override
  String get creatingShop => 'షాపును సృష్టిస్తోంది...';

  @override
  String get creatingProduct => 'ఉత్పత్తిని సృష్టిస్తోంది...';

  @override
  String get saving => 'సేవ్ అవుతోంది...';

  @override
  String get updating => 'అప్‌డేట్ అవుతోంది...';

  @override
  String get deleting => 'తొలగిస్తోంది...';

  @override
  String get noDataFound => 'డేటా ఏదీ కనుగొనబడలేదు';

  @override
  String get somethingWentWrong => 'ఏదో తప్పు జరిగింది';

  @override
  String get successfullyUpdated => 'విజయవంతంగా అప్‌డేట్ చేయబడింది';

  @override
  String hello(String name) {
    return 'హలో $name';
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
      other: '$countString అనుచరులు',
      one: '1 అనుచరుడు',
      zero: 'అనుచరులు లేరు',
    );
    return '$_temp0';
  }

  @override
  String get productName => 'ఉత్పత్తి పేరు';

  @override
  String get quantity => 'పరిమాణం';

  @override
  String get unit => 'యూనిట్';

  @override
  String get username => 'యూజర్ పేరు';

  @override
  String get email => 'ఇమెయిల్';

  @override
  String get password => 'పాస్‌వర్డ్';

  @override
  String get confirmPassword => 'పాస్‌వర్డ్ నిర్ధారించండి';

  @override
  String get createAccount => 'ఖాతాను సృష్టించు';

  @override
  String get alreadyHaveAccount => 'ఇప్పటికే ఖాతా ఉందా? సైన్ ఇన్ చేయండి';

  @override
  String get verification => 'ధృవీకరణ';

  @override
  String get registration => 'నమోదు';

  @override
  String get otpSent => 'OTP ఇమెయిల్ పంపబడింది';

  @override
  String get verify => 'ధృవీకరించండి';

  @override
  String get editDetails => 'వివరాలను సవరించండి';

  @override
  String get forgotPassword => 'పాస్‌వర్డ్ మర్చిపోయారా?';

  @override
  String get sendResetCode => 'రీసెట్ కోడ్ పంపండి';

  @override
  String get otpCode => 'OTP కోడ్';

  @override
  String get selectLanguage => 'భాషను ఎంచుకోండి';

  @override
  String get shoppingCart => 'షాపింగ్ కార్ట్';

  @override
  String get startShopping => 'షాపింగ్ ప్రారంభించండి';

  @override
  String get totalAmount => 'మొత్తం సొమ్ము';

  @override
  String get deliveryAddress => 'డెలివరీ చిరునామా';

  @override
  String get placeOrder => 'ఆర్డర్ చేయండి';

  @override
  String get clearCart => 'కార్ట్ క్లియర్ చేయి';

  @override
  String get createShoppingList => 'షాపింగ్ జాబితాను సృష్టించండి';

  @override
  String get manualEntry => 'మాన్యువల్ ఎంట్రీ';

  @override
  String get qty => 'పరిమాణం';

  @override
  String get addItem => 'ఐటెమ్‌ను జోడించు';

  @override
  String get editItem => 'ఐటెమ్‌ను సవరించు';

  @override
  String get update => 'అప్‌డేట్';

  @override
  String get viewProfile => 'ప్రొఫైల్ చూడండి';

  @override
  String get blockUser => 'యూజర్‌ని బ్లాక్ చేయి';

  @override
  String get clearChat => 'చాట్ క్లియర్ చేయి';

  @override
  String get savedMessages => 'సేవ్ చేసిన మెసేజ్‌లు';

  @override
  String get galleryVideo => 'గ్యాలరీ వీడియో';

  @override
  String get galleryImageTest => 'గ్యాలరీ ఇమేజ్ టెస్ట్';

  @override
  String get cloudinaryUploadTest => 'Cloudinary అప్‌లోడ్ టెస్ట్';

  @override
  String get cropImage => 'చిత్రాన్ని క్రాప్ చేయి';

  @override
  String get sessionExpired => 'సెషన్ ముగిసింది';

  @override
  String get appRecovery => 'యాప్ రికవరీ';

  @override
  String get nearbyLocation => 'దగ్గరి ప్రదేశం';

  @override
  String get refreshFeed => 'ఫీడ్ రిఫ్రెష్ చేయి';

  @override
  String get retryNow => 'ఇప్పుడే మళ్ళీ ప్రయత్నించు';

  @override
  String get notificationOrder => 'ఆర్డర్';

  @override
  String get notificationChat => 'చాట్';

  @override
  String get notificationShop => 'షాపు';

  @override
  String get notificationProduct => 'ఉత్పత్తి';

  @override
  String get notificationReel => 'రీల్';

  @override
  String get notificationService => 'సేవ';

  @override
  String notificationFollow(String name) {
    return '$name మిమ్మల్ని ఫాలో అవ్వడం ప్రారంభించారు';
  }

  @override
  String get notificationAdmin => 'అడ్మిన్';

  @override
  String get notificationSystem => 'సిస్టమ్';

  @override
  String get notificationPromotion => 'ప్రమోషన్';

  @override
  String get notificationShopCreated => 'షాపు సృష్టించబడింది';

  @override
  String get notificationShopOpened => 'షాపు తెరవబడింది';

  @override
  String get notificationShopClosed => 'షాపు మూసివేయబడింది';

  @override
  String get notificationProductHidden => 'ఉత్పత్తి దాచబడింది';

  @override
  String get notificationProductOutOfStock => 'స్టాక్ లేదు';

  @override
  String get notificationProductBackInStock => 'తిరిగి స్టాక్‌లోకి వచ్చింది';

  @override
  String get notificationNewService => 'కొత్త సేవ';

  @override
  String get notificationServiceUnavailable => 'సేవ అందుబాటులో లేదు';

  @override
  String get notificationServiceAvailable => 'సేవ అందుబాటులో ఉంది';

  @override
  String get notificationNewReel => 'కొత్త రీల్';

  @override
  String get notificationReelFeatured => 'రీల్ ఫీచర్ చేయబడింది';

  @override
  String get notificationReelUpdated => 'రీల్ అప్‌డేట్ చేయబడింది';

  @override
  String get notificationChatMessage => 'కొత్త మెసేజ్';

  @override
  String get notificationChatSharedShop => 'షాపును షేర్ చేశారు';

  @override
  String get notificationChatSharedProduct => 'ఉత్పత్తిని షేర్ చేశారు';

  @override
  String get notificationChatSharedService => 'సేవను షేర్ చేశారు';

  @override
  String get notificationChatSharedReel => 'రీల్‌ను షేర్ చేశారు';

  @override
  String get notificationOrderCreated => 'ఆర్డర్ చేయబడింది';

  @override
  String get notificationOrderAccepted => 'ఆర్డర్ అంగీకరించబడింది';

  @override
  String get notificationOrderCompleted => 'ఆర్డర్ పూర్తయింది';

  @override
  String get notificationOrderCancelled => 'ఆర్డర్ రద్దు చేయబడింది';

  @override
  String notificationNewProductMessage(String productName, String price) {
    return '$productName @ ₹$price';
  }

  @override
  String get loginFailed => 'లాగిన్ విఫలమైంది';

  @override
  String get registrationFailed => 'నమోదు విఫలమైంది';

  @override
  String get required => 'అవసరం';

  @override
  String get invalid => 'చెల్లదు';

  @override
  String get min8Chars => 'కనీసం 8 అక్షరాలు';

  @override
  String get cartEmpty => 'మీ కార్ట్ ఖాళీగా ఉంది';

  @override
  String get shop => 'షాపు';

  @override
  String get addNote => 'గమనికను జోడించు (ఐచ్ఛికం)';

  @override
  String get orderPlacedSuccess => 'ఆర్డర్ విజయవంతంగా చేయబడింది!';

  @override
  String get orderFailed => 'ఆర్డర్ చేయడంలో విఫలమైంది';

  @override
  String get enterAddress => 'దయచేసి డెలివరీ చిరునామాను నమోదు చేయండి';

  @override
  String get changeLogo => 'లోగోను మార్చు';

  @override
  String get changeEmail => 'ఇమెయిల్ మార్చు';

  @override
  String get changePassword => 'పాస్‌వర్డ్ మార్చు';

  @override
  String get viewAnalytics => 'అనలిటిక్స్ చూడండి';

  @override
  String get manageShop => 'షాపును నిర్వహించండి';

  @override
  String get createShop => 'షాపును సృష్టించండి';

  @override
  String get yourReels => 'మీ రీల్స్';

  @override
  String get yourOrders => 'మీ ఆర్డర్లు';

  @override
  String get yourProducts => 'మీ ఉత్పత్తులు';

  @override
  String get yourServices => 'మీ సేవలు';

  @override
  String get language => 'భాష';

  @override
  String get developerTools => 'డెవలపర్ టూల్స్';

  @override
  String get deleteAccount => 'ఖాతాను తొలగించు';

  @override
  String get signOut => 'సైన్ అవుట్';

  @override
  String get cameraNotSupported => 'వెబ్‌లో కెమెరా సపోర్ట్ చేయదు';

  @override
  String get failedToSaveProduct => 'ఉత్పత్తిని సేవ్ చేయడం విఫలమైంది';

  @override
  String get priceWithCurrency => 'ధర (₹)';

  @override
  String priceDisplay(String price) {
    return '₹$price';
  }

  @override
  String get errorPickingImage => 'చిత్రాన్ని ఎంచుకోవడంలో లోపం';

  @override
  String get errorPickingVideo => 'వీడియోను ఎంచుకోవడంలో లోపం';

  @override
  String get pageNotFound => 'పేజీ కనుగొనబడలేదు';

  @override
  String get goHome => 'హోమ్‌కు వెళ్ళండి';

  @override
  String get noData => 'డేటా లేదు';

  @override
  String get ok => 'సరే';

  @override
  String get stayInApp => 'యాప్‌లోనే ఉండండి';

  @override
  String get openWebVersion => 'వెబ్ వెర్షన్‌ను తెరవండి';

  @override
  String get locationUpdated => 'ప్రదేశం విజయవంతంగా అప్‌డేట్ చేయబడింది';

  @override
  String get refreshingFeed => 'రిఫ్రెష్ అవుతోంది...';

  @override
  String get feedUpdated => 'ఫీడ్ అప్‌డేట్ చేయబడింది!';

  @override
  String addedToCart(String name) {
    return '$name కార్ట్‌కు జోడించబడింది';
  }

  @override
  String get passwordsDoNotMatch => 'పాస్‌వర్డ్‌లు సరిపోలలేదు';

  @override
  String get otpSentEmail => 'మీ ఇమెయిల్‌కు OTP పంపబడింది';

  @override
  String get otpExact6Digits => 'OTP సరిగ్గా 6 అంకెలు ఉండాలి';

  @override
  String get copiedToClipboard => 'క్లిప్‌బోర్డ్‌కు కాపీ చేయబడింది';

  @override
  String get contactInfo => 'సంప్రదింపు సమాచారం';

  @override
  String get direction => 'దిశ';

  @override
  String distanceKm(String distance) {
    return '$distance కి.మీ';
  }

  @override
  String get about => 'గురించి';

  @override
  String get markAllAsRead => 'అన్నీ చదివినట్లుగా గుర్తు చేయి';

  @override
  String get noNotifications => 'ఇంకా నోటిఫికేషన్‌లు లేవు';

  @override
  String get activityLog => 'కార్యకలాపాల లాగ్';

  @override
  String get noActivity => 'ఇంకా ఎలాంటి కార్యకలాపాలు లేవు';

  @override
  String get accept => 'అంగీకరించు';

  @override
  String get reject => 'తిరస్కరించు';

  @override
  String get startPreparing => 'తయారీ ప్రారంభించండి';

  @override
  String get readyForDelivery => 'డెలివరీకి సిద్ధం';

  @override
  String get markDelivered => 'డెలివరీ చేయబడింది';

  @override
  String get newReel => 'కొత్త రీల్';

  @override
  String get shopTimings => 'షాపు సమయాలు';

  @override
  String get opening => 'ప్రారంభం';

  @override
  String get closing => 'ముగింపు';

  @override
  String get fetchingLocation => 'ప్రదేశాన్ని సేకరిస్తోంది...';

  @override
  String get nearbyShops => 'దగ్గరి షాపులు';

  @override
  String get noShopsNearby => 'దగ్గరలో షాపులు లేవు';

  @override
  String get exploreMore => 'మరింత అన్వేషించండి';

  @override
  String get muteNotifications => 'నోటిఫికేషన్‌లను మ్యూట్ చేయి';

  @override
  String get mediaLinksDocs => 'మీడియా, లింకులు మరియు పత్రాలు';

  @override
  String get starredMessages => 'స్టార్ చేసిన మెసేజ్‌లు';

  @override
  String get reportUser => 'యూజర్‌ని రిపోర్ట్ చేయి';

  @override
  String get reportContent => 'కంటెంట్‌ను రిపోర్ట్ చేయి';

  @override
  String get whyReporting => 'మీరు దీన్ని ఎందుకు రిపోర్ట్ చేస్తున్నారు?';

  @override
  String get additionalDetailsOptional => 'అదనపు వివరాలు (ఐచ్ఛికం)';

  @override
  String get reportSubmittedSuccessfully =>
      'రిపోర్ట్ విజయవంతంగా సమర్పించబడింది';

  @override
  String get deleteChat => 'చాట్‌ను తొలగించు';

  @override
  String get successful => 'విజయం';

  @override
  String get replyingTo => 'స్పందిస్తున్నారు';

  @override
  String get explore => 'అన్వేషించండి';

  @override
  String get messages => 'మెసేజ్‌లు';

  @override
  String get unread => 'చదవనివి';

  @override
  String get favorites => 'ఇష్టమైనవి';

  @override
  String get all => 'అన్నీ';

  @override
  String get business => 'వ్యాపారం';

  @override
  String get noMessagesYet => 'ఇంకా మెసేజ్‌లు లేవు';

  @override
  String get startConversation =>
      'సంభాషణను ప్రారంభించడానికి షాపు లేదా యూజర్‌ను వెతకండి.';

  @override
  String get searchPeopleMessages => 'వ్యక్తులు లేదా మెసేజ్‌లను వెతకండి';

  @override
  String get typing => 'టైప్ చేస్తున్నారు...';

  @override
  String get online => 'ఆన్‌లైన్';

  @override
  String get failedToSaveService => 'సేవను సేవ్ చేయడం విఫలమైంది';

  @override
  String get promoVideo => 'ప్రోమో వీడియో';

  @override
  String get serviceName => 'సేవ పేరు';

  @override
  String get duration => 'వ్యవధి';

  @override
  String get suggestions => 'సూచనలు';

  @override
  String get badges => 'బ్యాడ్జ్‌లు';

  @override
  String get offline => 'ఆఫ్‌లైన్';

  @override
  String lastSeen(String time) {
    return 'చివరిసారి చూసింది $time';
  }

  @override
  String get seen => 'చూశారు';

  @override
  String get delivered => 'చేరింది';

  @override
  String get sending => 'పంపిస్తున్నారు...';

  @override
  String get reply => 'సమాధానం';

  @override
  String get forward => 'ఫార్వార్డ్';

  @override
  String get searchMessages => 'మెసేజ్‌లను వెతకండి';

  @override
  String get media => 'మీడియా';

  @override
  String get documents => 'పత్రాలు';

  @override
  String get camera => 'కెమెరా';

  @override
  String get gallery => 'గ్యాలరీ';

  @override
  String get validationRequired => 'ఫీల్డ్ అవసరం';

  @override
  String get validationInvalidEmail => 'చెల్లని ఇమెయిల్';

  @override
  String get validationInvalidPhone => 'చెల్లని ఫోన్';

  @override
  String get validationPasswordShort => 'పాస్‌వర్డ్ చాలా చిన్నది';

  @override
  String get validationNameRequired => 'పేరు అవసరం';

  @override
  String get validationSelectCategory => 'వర్గాన్ని ఎంచుకోండి';

  @override
  String get validationSelectLocation => 'ప్రదేశాన్ని ఎంచుకోండి';

  @override
  String get validationEnterQuantity => 'పరిమాణాన్ని నమోదు చేయండి';

  @override
  String get validationEnterPrice => 'ధరను నమోదు చేయండి';

  @override
  String get errorNetwork => 'నెట్‌వర్క్ లోపం';

  @override
  String get errorUnauthorized => 'అనధికారికం';

  @override
  String get errorServerOffline =>
      'సర్వర్ ఆఫ్‌లైన్‌లో ఉంది. మేము మళ్ళీ కనెక్ట్ చేయడానికి ప్రయత్నిస్తున్నాము...';

  @override
  String get errorTimeout => 'అభ్యర్థన గడువు ముగిసింది';

  @override
  String get errorConnection =>
      'ఇంటర్నెట్ కనెక్షన్ లేదు లేదా సర్వర్ అందుబాటులో లేదు';

  @override
  String get errorUserNotFound => 'యూజర్ కనుగొనబడలేదు';

  @override
  String get errorInvalidOtp => 'చెల్లని OTP';

  @override
  String get errorShopClosed => 'షాపు ప్రస్తుతం మూసివేయబడింది';

  @override
  String get errorOutOfStock => 'స్టాక్ లేదు';

  @override
  String get errorInvalidCredentials => 'చెల్లని ఇమెయిల్ లేదా పాస్‌వర్డ్';

  @override
  String get errorEmailExists => 'ఇమెయిల్ ఇప్పటికే ఉంది';

  @override
  String get errorWeakPassword => 'పాస్‌వర్డ్ చాలా బలహీనంగా ఉంది';

  @override
  String get errorPermissionDenied => 'అనుమతి నిరాకరించబడింది';

  @override
  String get errorNotFound => 'వనరు కనుగొనబడలేదు';

  @override
  String get errorInternal => 'అంతర్గత సర్వర్ లోపం';

  @override
  String notificationNewMessage(String name) {
    return '$name నుండి కొత్త మెసేజ్';
  }

  @override
  String notificationNewProduct(String shopName) {
    return 'కొత్త ఉత్పత్తి';
  }

  @override
  String get notificationOrderReceived => 'కొత్త ఆర్డర్ వచ్చింది!';

  @override
  String get notificationOrderConfirmed => 'మీ ఆర్డర్ నిర్ధారించబడింది';

  @override
  String get notificationPaymentSuccess => 'చెల్లింపు విజయవంతమైంది';

  @override
  String get cameraNotSupportedOnWeb =>
      'వెబ్‌లో CameraAwesome సపోర్ట్ చేయదు. దయచేసి ఫిజికల్ డివైజ్‌లో పరీక్షించండి.';

  @override
  String errorUsingCamera(String error) {
    return 'కెమెరా ఉపయోగించడంలో లోపం: $error';
  }

  @override
  String get scanner => 'స్కానర్';

  @override
  String get updateGpsLocation => 'GPS ప్రదేశాన్ని అప్‌డేట్ చేయి';

  @override
  String get nearby => 'దగ్గరలో';

  @override
  String updateFailed(String error) {
    return 'అప్‌డేట్ విఫలమైంది: $error';
  }

  @override
  String errorWithDetails(String error) {
    return 'లోపం: $error';
  }

  @override
  String get confirmClearCart =>
      'మీరు ఖచ్చితంగా అన్ని ఐటెమ్‌లను తొలగించాలనుకుంటున్నారా?';

  @override
  String addedToCartSuccess(String name) {
    return '$name కార్ట్‌కు విజయవంతంగా జోడించబడింది!';
  }

  @override
  String failedToAddToCart(String error) {
    return 'కార్ట్‌కు జోడించడం విఫలమైంది: $error';
  }

  @override
  String failedToUpdateQuantity(String error) {
    return 'పరిమాణాన్ని అప్‌డేట్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get downloadStarted => 'డౌన్‌లోడ్ ప్రారంభమైంది...';

  @override
  String sharedTo(String name) {
    return '$name కి షేర్ చేయబడింది';
  }

  @override
  String get shareToChat => 'చాట్‌కు షేర్ చేయి';

  @override
  String get send => 'పంపు';

  @override
  String get viewReel => 'రీల్ చూడండి';

  @override
  String get reportReel => 'రీల్‌ను రిపోర్ట్ చేయి';

  @override
  String get saveReel => 'రీల్‌ను సేవ్ చేయి';

  @override
  String get editReelPost => 'రీల్‌ను సవరించు';

  @override
  String get whoCanComment => 'మీ పోస్ట్‌పై ఎవరు కామెంట్ చేయవచ్చు?';

  @override
  String get editPrivacy => 'గోప్యతను సవరించు';

  @override
  String get moveToArchive => 'ఆర్కైవ్‌కు తరలించు';

  @override
  String get moveToTrash => 'ట్రాష్‌కు తరలించు';

  @override
  String get trashDeletionNotice =>
      'మీ ట్రాష్‌లోని ఐటెమ్‌లు 30 రోజుల తర్వాత తొలగించబడతాయి.';

  @override
  String get turnOffStars => 'ఈ పోస్ట్ కోసం స్టార్‌లను ఆఫ్ చేయి';

  @override
  String get turnOffNotifications => 'ఈ పోస్ట్ కోసం నోటిఫికేషన్‌లను ఆఫ్ చేయి';

  @override
  String get copyLink => 'లింక్ కాపీ చేయి';

  @override
  String get sharePartnershipCode => 'పార్టనర్‌షిప్ ప్రకటన కోడ్‌ను షేర్ చేయి';

  @override
  String get locatoCreator => 'Dhondoo To క్రియేటర్';

  @override
  String get viewProduct => 'ఉత్పత్తిని చూడండి';

  @override
  String get cameraTest => 'కెమెరా టెస్ట్';

  @override
  String get openCamera => 'కెమెరాను తెరువు';

  @override
  String get imagePreviewNotAvailable =>
      'వెబ్‌లో ఇమేజ్ ప్రివ్యూ అందుబాటులో లేదు';

  @override
  String get metadata => 'మెటాడేటా';

  @override
  String get retakePhoto => 'మళ్ళీ ఫోటో తీయండి';

  @override
  String get capturePhoto => 'ఫోటో తీయి';

  @override
  String get recordVideo => 'వీడియో రికార్డ్ చేయి';

  @override
  String get retake => 'మళ్ళీ తీయి';

  @override
  String get upload => 'అప్‌లోడ్';

  @override
  String get uploadingToCloudinary => 'Cloudinary కి అప్‌లోడ్ అవుతోంది...';

  @override
  String get uploadResult => 'అప్‌లోడ్ ఫలితం';

  @override
  String get startNewTest => 'కొత్త టెస్ట్ ప్రారంభించండి';

  @override
  String get mediaDiagnostics => 'మీడియా డయాగ్నోస్టిక్స్';

  @override
  String get permissionsStatus => 'అనుమతుల స్థితి';

  @override
  String get deviceInformation => 'పరికర సమాచారం';

  @override
  String get refreshDiagnostics => 'రిఫ్రెష్ చేయి';

  @override
  String get reset => 'రీసెట్';

  @override
  String get videoRecordingTest => 'వీడియో రికార్డింగ్ టెస్ట్';

  @override
  String get recordAgain => 'మళ్ళీ రికార్డ్ చేయి';

  @override
  String get notificationSettings => 'నోటిఫికేషన్ సెట్టింగ్‌లు';

  @override
  String get alerts => 'అలర్ట్‌లు';

  @override
  String get orderNotifications => 'ఆర్డర్ నోటిఫికేషన్‌లు';

  @override
  String get orderNotificationsSub => 'మీ ఆర్డర్ల గురించిన అప్‌డేట్‌లు';

  @override
  String get chatNotifications => 'చాట్ నోటిఫికేషన్‌లు';

  @override
  String get chatNotificationsSub =>
      'షాపులు మరియు యూజర్ల నుండి డైరెక్ట్ మెసేజ్‌లు';

  @override
  String get reelNotifications => 'రీల్ నోటిఫికేషన్‌లు';

  @override
  String get reelNotificationsSub =>
      'మీరు ఫాలో అవుతున్న ఛానెల్‌ల నుండి కొత్త రీల్స్';

  @override
  String get shopping => 'షాపింగ్';

  @override
  String get productUpdates => 'ఉత్పత్తి అప్‌డేట్‌లు';

  @override
  String get productUpdatesSub => 'ధర తగ్గింపులు మరియు కొత్త రాకలు';

  @override
  String get shopUpdates => 'షాపు అప్‌డేట్‌లు';

  @override
  String get shopUpdatesSub => 'షాపుల నుండి ప్రకటనలు';

  @override
  String get other => 'ఇతర';

  @override
  String get promotions => 'ప్రమోషన్లు';

  @override
  String get promotionsSub => 'ప్రత్యేక ఆఫర్లు మరియు తగ్గింపులు';

  @override
  String get followersNotification => 'అనుచరుల నోటిఫికేషన్‌లు';

  @override
  String get followersNotificationSub => 'ఎవరైనా మిమ్మల్ని ఫాలో అయినప్పుడు';

  @override
  String get adminMessages => 'అడ్మిన్ మెసేజ్‌లు';

  @override
  String get adminMessagesSub => 'Dhondoo To నుండి ముఖ్యమైన అప్‌డేట్‌లు';

  @override
  String get markAsRead => 'చదివినట్లుగా గుర్తు చేయి';

  @override
  String get total => 'మొత్తం';

  @override
  String get comments => 'కామెంట్స్';

  @override
  String get noCommentsYet => 'రీల్ కోసం కామెంట్స్ ఇక్కడ కనిపిస్తాయి';

  @override
  String get failedToPostReel => 'రీల్‌ను పోస్ట్ చేయడం విఫలమైంది';

  @override
  String get selectVideo => 'వీడియోను ఎంచుకోండి';

  @override
  String get thumbnail => 'థంబ్ నెయిల్';

  @override
  String get writeCaption => 'శీర్షిక రాయండి...';

  @override
  String get category => 'వర్గం';

  @override
  String get share => 'షేర్';

  @override
  String get noShareOptions => 'షేర్ ఆప్షన్లు ఇక్కడ కనిపిస్తాయి';

  @override
  String get reelLinkCopied => 'రీల్ లింక్ కాపీ చేయబడింది!';

  @override
  String get linkCopied => 'లింక్ కాపీ చేయబడింది!';

  @override
  String get logoUpdated => 'లోగో విజయవంతంగా అప్‌డేట్ చేయబడింది';

  @override
  String failedToUpdateLogo(String error) {
    return 'లోగోను అప్‌డేట్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get bannerUpdated => 'బ్యానర్ విజయవంతంగా అప్‌డేట్ చేయబడింది';

  @override
  String failedToUpdateBanner(String error) {
    return 'బ్యానర్‌ను అప్‌డేట్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get themeModeSystem => 'థీమ్ సిస్టమ్ సెట్టింగ్‌లను అనుసరిస్తుంది';

  @override
  String errorLoadingAccount(String error) {
    return 'ఖాతాను లోడ్ చేయడంలో లోపం: $error';
  }

  @override
  String failedToUpdateEmail(String error) {
    return 'ఇమెయిల్‌ను అప్‌డేట్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get confirmDeleteAccount =>
      'మీరు ఖచ్చితంగా మీ ఖాతాను తొలగించాలనుకుంటున్నారా? ఇది శాశ్వతం.';

  @override
  String get createShopFirst => 'ముందుగా మీరు మీ షాపును సృష్టించాలి';

  @override
  String get fillRequiredFields => 'అవసరమైన ఫీల్డ్‌లను నింపండి';

  @override
  String get productImages => 'ఉత్పత్తి చిత్రాలు';

  @override
  String get videoAndCaptionRequired => 'వీడియో మరియు శీర్షిక అవసరం';

  @override
  String get mediaAssets => 'మీడియా అసెట్స్';

  @override
  String get locationPermissionRequired =>
      'షాపు సృష్టించడానికి ప్రదేశం అనుమతి ఇవ్వండి';

  @override
  String get shopDetails => 'షాపు వివరాలు';

  @override
  String get addressInformation => 'చిరునామా సమాచారం';

  @override
  String get operationalSettings => 'నిర్వహణ సెట్టింగ్‌లు';

  @override
  String get open => 'తెరిచి ఉంది';

  @override
  String get closed => 'మూసివేసి ఉంది';

  @override
  String get autoTimeBased => 'ఆటో (సమయం ఆధారితం)';

  @override
  String get acceptingOrders => 'ఆర్డర్లను స్వీకరిస్తోంది';

  @override
  String get allowPlaceOrders => 'కస్టమర్లను ఆర్డర్లు చేయడానికి అనుమతించండి';

  @override
  String get autoMode => 'ఆటో మోడ్';

  @override
  String get autoModeDescription => 'సమయం ప్రకారం తెరవడం/మూసివేయడం';

  @override
  String get location => 'ప్రదేశం';

  @override
  String get moreFromThisShop => 'ఈ షాపు నుండి మరిన్ని';

  @override
  String get noOtherItems => 'వేరే ఐటెమ్‌లు లేవు.';

  @override
  String get storeClosedOrderingDisabled =>
      'ఆర్డర్ చేయడం నిలిపివేయబడింది. షాపు మూసివేయబడింది.';

  @override
  String get moreFromThisProvider => 'ఈ ప్రదాత నుండి మరిన్ని';

  @override
  String get noDescription => 'వివరణ ఏదీ లేదు.';

  @override
  String get description => 'వివరణ';

  @override
  String get myShopQr => 'నా షాపు QR';

  @override
  String get myOrdersBuying => 'నా ఆర్డర్లు (కొనుగోలు)';

  @override
  String get yourOrdersSelling => 'మీ ఆర్డర్లు (అమ్మకం)';

  @override
  String get noOrdersReceived => 'ఇంకా ఎలాంటి ఆర్డర్లు రాలేదు.';

  @override
  String get noOrdersYet => 'మీకు ఇంకా ఎలాంటి ఆర్డర్లు లేవు.';

  @override
  String get seller => 'విక్రేత';

  @override
  String get customer => 'కస్టమర్';

  @override
  String get orderRequested => 'అభ్యర్థించబడింది';

  @override
  String get orderAccepted => 'అంగీకరించబడింది';

  @override
  String get orderPreparing => 'తయారవుతోంది';

  @override
  String get orderReady => 'సిద్ధంగా ఉంది';

  @override
  String get orderDelivered => 'డెలివరీ చేయబడింది';

  @override
  String get orderCancelled => 'రద్దు చేయబడింది';

  @override
  String get orderRejected => 'తిరస్కరించబడింది';

  @override
  String qrCodeSaved(String path) {
    return 'QR కోడ్ $path లో సేవ్ చేయబడింది';
  }

  @override
  String get download => 'డౌన్‌లోడ్';

  @override
  String get createListManually => 'మాన్యువల్‌గా జాబితాను సృష్టించండి';

  @override
  String get productNameExample => 'ఉదా. పాలు';

  @override
  String get unitExample => 'ఉదా. కేజీ, పీస్, ప్యాకెట్';

  @override
  String get unitKg => 'కేజీ';

  @override
  String get unitGm => 'గ్రా';

  @override
  String get unitMl => 'మిల్లీ';

  @override
  String get unitLtr => 'లీ';

  @override
  String get unitPcs => 'పీస్';

  @override
  String get unitPkt => 'ప్యాకెట్';

  @override
  String get noItemsAddedYet => 'ఇంకా ఐటెమ్‌లు జోడించలేదు';

  @override
  String get confirmList => 'జాబితాను నిర్ధారించండి';

  @override
  String get reviewList => 'జాబితాను సమీక్షించండి';

  @override
  String get reviews => 'సమీక్షలు';

  @override
  String get noReviewsYet =>
      'ఇంకా సమీక్షలు లేవు. మీ అభిప్రాయాన్ని పంచుకునే మొదటి వ్యక్తి అవ్వండి!';

  @override
  String get writeReview => 'సమీక్ష రాయండి';

  @override
  String get shareExperience => 'మీ అనుభవాన్ని పంచుకోండి...';

  @override
  String get submitReview => 'సమీక్షను సమర్పించండి';

  @override
  String get submitReport => 'రిపోర్టును సమర్పించండి';

  @override
  String get testKey => 'టెస్ట్';

  @override
  String get reviewSubmitted => 'సమీక్ష సమర్పించబడింది!';

  @override
  String get anonymous => 'అజ్ఞాత';

  @override
  String get matchingProducts => 'సరిపోలే ఉత్పత్తులు';

  @override
  String get noItemsInList => 'మీ జాబితాలో ఐటెమ్‌లు లేవు';

  @override
  String get noMatchesFoundNearby => 'దగ్గరలో ఏమీ కనుగొనబడలేదు';

  @override
  String shareProductText(String title, String price) {
    return 'Dhondoo To లో ₹$price కి ఈ $title చూడండి!';
  }

  @override
  String get pleaseLoginToComment => 'కామెంట్ చేయడానికి దయచేసి లాగిన్ చేయండి';

  @override
  String get addComment => 'కామెంట్‌ను జోడించు...';

  @override
  String get noCommentsYetBeFirst =>
      'ఇంకా కామెంట్స్ లేవు. మొదటి కామెంట్ మీదే అవ్వనివ్వండి!';

  @override
  String get review => 'సమీక్ష';

  @override
  String get report => 'రిపోర్ట్';

  @override
  String get addToCart => 'కార్ట్‌కు జోడించు';

  @override
  String bookingDisabledStoreClosed(String status) {
    return 'ఆర్డర్ చేయడం నిలిపివేయబడింది. స్టోర్ ప్రస్తుతం $status లో ఉంది';
  }

  @override
  String get stockStatus => 'స్టాక్ స్థితి';

  @override
  String get visibility => 'దృశ్యమానత';

  @override
  String get orderType => 'ఆర్డర్ రకం';

  @override
  String get quality => 'నాణ్యత';

  @override
  String get available => 'అందుబాటులో ఉంది';

  @override
  String get lowStock => 'తక్కువ స్టాక్';

  @override
  String get outOfStock => 'స్టాక్ లేదు';

  @override
  String get public => 'పబ్లిక్';

  @override
  String get private => 'ప్రైవేట్';

  @override
  String get hidden => 'దాచబడింది';

  @override
  String get preOrder => 'ప్రీ-ఆర్డర్';

  @override
  String get standard => 'స్టాండర్డ్';

  @override
  String get premium => 'ప్రీమియం';

  @override
  String get luxury => 'లగ్జరీ';

  @override
  String get recommended => 'సిఫార్సు చేయబడింది';

  @override
  String get new_badge => 'కొత్త';

  @override
  String get low_stock => 'తక్కువ స్టాక్';

  @override
  String get thisWeek => 'ఈ వారం';

  @override
  String get older => 'పాతవి';

  @override
  String get messageDeleted => 'మెసేజ్ తొలగించబడింది';

  @override
  String get english => 'ఆంగ్లం';

  @override
  String get hindi => 'హిందీ';

  @override
  String get bengali => 'బెంగాలీ';

  @override
  String get marathi => 'మరాఠీ';

  @override
  String get tamil => 'తమిళం';

  @override
  String get telugu => 'తెలుగు';

  @override
  String get kannada => 'కన్నడ';

  @override
  String get malayalam => 'మలయాళం';

  @override
  String get gujarati => 'గుజరాతీ';

  @override
  String get punjabi => 'పంజాబీ';

  @override
  String get odia => 'ఒడియా';

  @override
  String get assamese => 'అస్సామీ';

  @override
  String get suspended => 'సస్పెండ్ చేయబడింది';

  @override
  String get underReview => 'సమీక్షలో ఉంది';

  @override
  String get toggleTheme => 'థీమ్ మార్చు';

  @override
  String deleteConfirmation(String type) {
    return 'మీరు ఖచ్చితంగా ఈ $type ని తొలగించాలనుకుంటున్నారా?';
  }

  @override
  String get village => 'గ్రామం';

  @override
  String get block => 'బ్లాక్';

  @override
  String get district => 'జిల్లా';

  @override
  String get state => 'రాష్ట్రం';

  @override
  String get country => 'దేశం';

  @override
  String get pincode => 'పిన్ కోడ్';

  @override
  String get mobileNumber => 'మొబైల్ నంబర్';

  @override
  String get businessEmail => 'వ్యాపార ఇమెయిల్';

  @override
  String get manualOverrideStatus => 'మాన్యువల్ ఓవర్‌రైడ్ స్థితి';

  @override
  String get updateShop => 'షాపును అప్‌డేట్ చేయి';

  @override
  String get shopUpdated => 'షాపు విజయవంతంగా అప్‌డేట్ చేయబడింది!';

  @override
  String get shopCreated => 'షాపు విజయవంతంగా సృష్టించబడింది!';

  @override
  String get locationNotDetected => 'ప్రదేశం కనుగొనబడలేదు';

  @override
  String coordinates(Object lat, Object lng) {
    return 'కోఆర్డినేట్లు: $lat, $lng';
  }

  @override
  String get you => 'మీరు';

  @override
  String get newUser => 'కొత్త యూజరా?';

  @override
  String get newToLocato => 'Dhondoo To కి కొత్తా?';

  @override
  String get like => 'లైక్';

  @override
  String get product => 'ఉత్పత్తి';

  @override
  String get service => 'సేవ';

  @override
  String get reasonSpam => 'స్పామ్';

  @override
  String get reasonFakeInfo => 'తప్పుడు సమాచారం';

  @override
  String get reasonHarassment => 'వేధింపులు';

  @override
  String get reasonAbuse => 'దుర్వినియోగం';

  @override
  String get reasonCopyright => 'కాపీరైట్';

  @override
  String get reasonAdultContent => 'వయోజన కంటెంట్';

  @override
  String get reasonViolence => 'హింస';

  @override
  String get reasonOther => 'ఇతర';

  @override
  String get ocrLanguage => 'OCR భాష';

  @override
  String get fromCamera => 'కెమెరా నుండి';

  @override
  String get fromGallery => 'గ్యాలరీ నుండి';

  @override
  String get testCameraCapture => 'CamerAwesome ఫోటో క్యాప్చర్ పరీక్షించండి';

  @override
  String get testVideoRecording =>
      'CamerAwesome వీడియో రికార్డింగ్ పరీక్షించండి';

  @override
  String get testImagePicking => 'గ్యాలరీ నుండి ఇమెజ్ పికింగ్ పరీక్షించండి';

  @override
  String get testVideoPicking => 'గ్యాలరీ నుండి వీడియో పికింగ్ పరీక్షించండి';

  @override
  String get testCloudinaryUpload =>
      'Cloudinary కి మీడియా అప్‌లోడ్ పరీక్షించండి';

  @override
  String get checkPermissionsInfo =>
      'అనుమతులు మరియు పరికర సమాచారాన్ని తనిఖీ చేయండి';

  @override
  String get books => 'పుస్తకాలు';

  @override
  String get toys => 'బొమ్మలు';

  @override
  String get stationery => 'స్టేషనరీ';

  @override
  String get hardware => 'హార్డ్‌వేర్';

  @override
  String get electricals => 'ఎలక్ట్రికల్స్';

  @override
  String get petSupplies => 'పెట్ సప్లైస్';

  @override
  String get sports => 'క్రీడలు';

  @override
  String get beauty => 'బ్యూటీ';

  @override
  String get health => 'ఆరోగ్యం';

  @override
  String get jewelry => 'జ్యువెలరీ';

  @override
  String get automotive => 'ఆటోమోటివ్';

  @override
  String get furniture => 'ఫర్నిచర్';

  @override
  String get mobilePhones => 'మొబైల్ ఫోన్లు';

  @override
  String get laptops => 'ల్యాప్‌టాప్‌లు';

  @override
  String get fileName => 'ఫైల్ పేరు';

  @override
  String get filePath => 'ఫైల్ పాత్';

  @override
  String get fileSize => 'ఫైల్ పరిమాణం';

  @override
  String get captureTime => 'క్యాప్చర్ సమయం';

  @override
  String get resolution => 'రిజల్యూషన్';

  @override
  String get unknown => 'తెలియదు';

  @override
  String get pickVideo => 'వీడియోను ఎంచుకోండి';

  @override
  String get pickImage => 'చిత్రాన్ని ఎంచుకోండి';

  @override
  String get sentImage => 'చిత్రాన్ని పంపారు';

  @override
  String get sentVideo => 'వీడియోను పంపారు';

  @override
  String get photo => 'ఫోటో';

  @override
  String get video => 'వీడియో';

  @override
  String get pleaseLoginToUpdateLocation =>
      'ప్రదేశాన్ని అప్‌డేట్ చేయడానికి దయచేసి లాగిన్ చేయండి';

  @override
  String get couldNotGetLocation => 'ప్రస్తుత ప్రదేశాన్ని పొందలేకపోయాము';

  @override
  String get pending => 'పెండింగ్‌లో ఉంది';

  @override
  String get active => 'యాక్టివ్‌లో ఉంది';

  @override
  String get inactive => 'నిష్క్రియంగా ఉంది';

  @override
  String get approved => 'ఆమోదించబడింది';

  @override
  String get rejected => 'తిరస్కరించబడింది';

  @override
  String get sessionExpiredMessage =>
      'మీ సెషన్ ముగిసింది. కొనసాగడానికి దయచేసి మళ్ళీ లాగిన్ చేయండి.';

  @override
  String get appRecoveredFromCrash => 'యాప్ ఊహించని లోపం నుండి కోలుకుంది.';

  @override
  String get call => 'కాల్';

  @override
  String shareLocationText(String url) {
    return 'ఈ ప్రదేశాన్ని చూడండి: $url';
  }

  @override
  String shareProfileText(String name, String id) {
    return 'Dhondoo To లో $name తో చాట్ చేయండి! ID: $id';
  }

  @override
  String get status => 'స్థితి';

  @override
  String get success => 'విజయం';

  @override
  String get failed => 'విఫలమైంది';

  @override
  String get seconds => 'సెకన్లు';

  @override
  String get account => 'ఖాతా';

  @override
  String get preferences => 'ప్రాధాన్యతలు';

  @override
  String get support => 'మద్దతు';

  @override
  String get helpSupport => 'సహాయం & మద్దతు';

  @override
  String get dangerZone => 'ప్రమాద ప్రాంతం';

  @override
  String get admin => 'అడ్మిన్';

  @override
  String get general => 'సాధారణం';

  @override
  String get beFirstInArea =>
      'మీ ప్రాంతంలో మీ షాపును ఆన్‌లైన్ తీసుకెళ్లిన మొదటి వ్యక్తి అవ్వండి!';

  @override
  String get promoteWithReels =>
      'కస్టమర్లను ఆకర్షించడానికి రీల్స్ చేయండి మరియు మీ షాపును ప్రచారం చేయండి!';

  @override
  String get addFirstProductHook =>
      'అమ్మకాలు ప్రారంభించడానికి మీ మొదటి ఉత్పత్తిని జోడించండి!';

  @override
  String get addFirstServiceHook =>
      'మీ సేవలను అందించడానికి మీ మొదటి సేవను జోడించండి!';

  @override
  String get watchGuide => 'మార్గదర్శిని చూడండి';

  @override
  String get createShopNow => 'ఇప్పుడే షాపు సృష్టించండి';

  @override
  String get analytics => 'విశ్లేషణలు';

  @override
  String get totalRevenue => 'మొత్తం ఆదాయం';

  @override
  String get totalOrders => 'మొత్తం ఆర్డర్లు';

  @override
  String get productsSold => 'అమ్మిన ఉత్పత్తులు';

  @override
  String get servicesBooked => 'బుక్ చేసిన సేవలు';

  @override
  String get last7Days => 'గత 7 రోజులు';

  @override
  String get last30Days => 'గత 30 రోజులు';

  @override
  String get thisMonth => 'ఈ నెల';

  @override
  String get lastMonth => 'గత నెల';

  @override
  String get noSalesFound => 'అమ్మకాలు కనుగొనబడలేదు';

  @override
  String get noSalesFoundDescription =>
      'కస్టమర్లు ఆర్డర్లు పెట్టిన తర్వాత అమ్మకాలు ఇక్కడ కనిపిస్తాయి.';

  @override
  String get createShopToAccessAnalytics =>
      'విశ్లేషణలను చూడటానికి షాపును సృష్టించండి.';

  @override
  String get filter => 'ఫిల్టర్';

  @override
  String get calculator => 'కాలిక్యులేటర్';

  @override
  String get fullName => 'పూర్తి పేరు';

  @override
  String get managePaymentMethods => 'చెల్లింపు పద్ధతులు & QR ను నిర్వహించండి';

  @override
  String get shopUpiId => 'షాపు UPI ఐడి / VPA';

  @override
  String get payViaUpiApp => 'GPay / PhonePe / Paytm ద్వారా చెల్లించండి ⚡';

  @override
  String get copyUpiId => 'కాపీ చేయండి';

  @override
  String upiIdCopied(String upi) {
    return 'UPI ఐడి కాపీ చేయబడింది: $upi! 📋';
  }

  @override
  String get scanShopQrCode => 'లేదా షాపు QR కోడ్ స్కాన్ చేయండి 📷';

  @override
  String get paymentNotesInstructions =>
      'కస్టమర్ల కోసం చెల్లింపు గమనికలు & సూచనలు';

  @override
  String get savePaymentDetails => 'చెల్లింపు వివరాలను సేవ్ చేయండి';

  @override
  String get bookCourierDispatch => 'పార్సెల్ బుక్ చేయండి / ఆర్డర్ పంపండి 🛵';

  @override
  String get openInGoogleMaps => 'Google Maps / Uber లో తెరవండి 🗺️';

  @override
  String get customerDeliveryLocation => 'కస్టమర్ డెలివరీ స్థానం';

  @override
  String get confirmDispatchNotifyCustomer =>
      'డిస్పాచ్‌ను నిర్ధారించి కస్టమర్‌కు తెలియజేయండి 🛵';

  @override
  String get payShopViaQrUpi => 'QR / UPI యాప్ ద్వారా షాపుకు చెల్లించండి ⚡';

  @override
  String get urdu => 'ఉర్దూ';

  @override
  String get autoDetectLanguage =>
      'స్థానం నుండి భాషను స్వయంచాలకంగా గుర్తించండి 🌐';

  @override
  String get autoDetectLanguageSub =>
      'మీ GPS స్థానాన్ని ఉపయోగించి ప్రాంతీయ భాషను స్వయంచాలకంగా ఎంచుకోండి';

  @override
  String get manageBusiness => 'వ్యాపారాన్ని నిర్వహించండి';

  @override
  String get createBusiness => 'వ్యాపారాన్ని సృష్టించండి';

  @override
  String get authRequired => 'లాగిన్ అవసరం';

  @override
  String get loginToViewOrders =>
      'మీ ఆర్డర్‌లను చూడటానికి మరియు కొనుగోలు చరిత్రను ట్రాక్ చేయడానికి దయచేసి లాగిన్ చేయండి.';

  @override
  String get loginToViewCart =>
      'మీ షాపింగ్ కార్ట్‌ను చూడటానికి, వస్తువులను జోడించడానికి మరియు ఆర్డర్ చేయడానికి దయచేసి లాగిన్ చేయండి.';

  @override
  String get loginRegisterBtn => 'లాగిన్ / రిజిస్టర్';

  @override
  String get termsOfService => 'సేవా నిబంధనలు';

  @override
  String get privacyPolicy => 'గోప్యతా విధానం';

  @override
  String get readPrivacyPolicy => 'గోప్యతా విధానాన్ని చదవండి';

  @override
  String get viewTermsOfService => 'సేవా నిబంధనలను చూడండి';

  @override
  String get acknowledgeAndClose => 'అంగీకరించి మూసివేయండి';

  @override
  String get iAgreeToThe => 'నేను అంగీకరిస్తున్నాను ';

  @override
  String get andWord => ' మరియు ';

  @override
  String get acceptTermsPrivacyError =>
      'కొనసాగడానికి దయచేసి సేవా నిబంధనలు మరియు గోప్యతా విధానాన్ని అంగీకరించండి.';

  @override
  String get governedUnderIndianLaw => 'భారత చట్టాల ప్రకారం నియంత్రించబడుతుంది';

  @override
  String get dpdpaCompliantBadge => 'DPDPA 2023 & IT నియమాలు 2021 అనుకూలం';

  @override
  String get effectiveDateLabel => 'అమలు తేదీ: నవంబర్ 2026';

  @override
  String get lastUpdatedLabel => 'చివరి నవీకరణ: నవంబర్ 30, 2026';

  @override
  String get jurisdictionLabel => 'న్యాయపరిధి: భారత గణతంత్రం';

  @override
  String get allRightsReservedFooter =>
      '© 2026 Dhondoo To. సర్వ హక్కులు ప్రత్యేకించబడినవి.';
}
