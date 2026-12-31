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

  @override
  String get channelChatName => 'చాట్ సందేశాలు';

  @override
  String get channelChatDesc => 'రియల్-టైమ్ డైరెక్ట్ చాట్ సందేశాలు';

  @override
  String get channelOrdersName => 'ఆర్డర్లు';

  @override
  String get channelOrdersDesc => 'ఆర్డర్ స్థితి మరియు అప్‌డేట్‌లు';

  @override
  String get channelShopUpdatesName => 'దుకాణం అప్‌డేట్‌లు';

  @override
  String get channelShopUpdatesDesc => 'దుకాణం స్థితి మరియు ప్రకటనలు';

  @override
  String get channelProductUpdatesName => 'ఉత్పత్తి అప్‌డేట్‌లు';

  @override
  String get channelProductUpdatesDesc =>
      'కొత్త ఉత్పత్తులు, స్టాక్ అప్‌డేట్‌లు మరియు ఆఫర్లు';

  @override
  String get channelServiceUpdatesName => 'సేవ అప్‌డేట్‌లు';

  @override
  String get channelServiceUpdatesDesc => 'కొత్త సేవలు మరియు లభ్యత అప్‌డేట్‌లు';

  @override
  String get channelReelUpdatesName => 'రీల్ అప్‌డేట్‌లు';

  @override
  String get channelReelUpdatesDesc =>
      'కొత్త రీల్స్ మరియు ఫీచర్డ్ వీడియో అప్‌డేట్‌లు';

  @override
  String get channelFollowUpdatesName => 'ఫాలో అప్‌డేట్‌లు';

  @override
  String get channelFollowUpdatesDesc =>
      'కొత్త ఫాలోవర్లు మరియు సోషల్ యాక్టివిటీ';

  @override
  String get channelGeneralUpdatesName => 'సాధారణ అప్‌డేట్‌లు';

  @override
  String get channelGeneralUpdatesDesc => 'యాప్ నోటిఫికేషన్లు మరియు ప్రకటనలు';

  @override
  String brandBulletTime(String time) {
    return 'Dhondoo To • $time';
  }

  @override
  String get userNotLoggedIn => 'వినియోగదారు లాగిన్ కాలేదు';

  @override
  String get shopIdRequiredUpdateOrder =>
      'ఆర్డర్ స్థితిని అప్‌డేట్ చేయడానికి దుకాణం ID అవసరం';

  @override
  String get invalidResponseFormat => 'చెల్లని ప్రతిస్పందన ఫార్మాట్';

  @override
  String get otpVerificationFailed => 'OTP ధృవీకరణ విఫలమైంది';

  @override
  String get failedToSendOtp => 'OTP పంపడం విఫలమైంది';

  @override
  String get passwordResetFailed => 'పాస్‌వర్డ్ రీసెట్ విఫలమైంది';

  @override
  String get googleUserDetailsFailed =>
      'Google నుండి వినియోగదారు వివరాలను పొందడంలో విఫలమైంది';

  @override
  String get firebaseIdTokenFailed => 'Firebase ID టోకెన్ పొందడంలో విఫలమైంది';

  @override
  String get googleAuthFailed => 'Google ప్రమాణీకరణ విఫలమైంది';

  @override
  String get failedToChangeEmail => 'ఇమెయిల్ మార్చడం విఫలమైంది';

  @override
  String get failedToDeleteAccount => 'ఖాతా తొలగించడం విఫలమైంది';

  @override
  String get startupCheckingInternet => 'ఇంటర్నెట్ తనిఖీ చేస్తోంది...';

  @override
  String get startupNoInternet => 'ఇంటర్నెట్ కనెక్షన్ లేదు';

  @override
  String get startupAuthenticating => 'ప్రమాణీకరిస్తోంది...';

  @override
  String get startupCheckingPermissions => 'అనుమతులు తనిఖీ చేస్తోంది...';

  @override
  String get startupLoadingSystem => 'సిస్టమ్ డేటా లోడ్ అవుతోంది...';

  @override
  String get startupPreparingMarketplace => 'మార్కెట్‌ప్లేస్ సిద్ధమవుతోంది...';

  @override
  String get startupLoadingProfile => 'ప్రొఫైల్ లోడ్ అవుతోంది...';

  @override
  String get startupAlmostReady => 'దాదాపు సిద్ధమైంది...';

  @override
  String get installPwaTitle => 'Dhondoo To వెబ్ యాప్‌ను ఇన్‌స్టాల్ చేయండి';

  @override
  String get installPwaSubtitle =>
      'వేగవంతమైన, ఫుల్‌స్క్రీన్ యాక్సెస్ కోసం హోమ్ స్క్రీన్‌కు జోడించండి';

  @override
  String get installBtn => 'ఇన్‌స్టాల్';

  @override
  String get serverUnreachableRetrying =>
      'సర్వర్ ప్రస్తుతం అందుబాటులో లేదు. మళ్లీ ప్రయత్నిస్తోంది...';

  @override
  String get newWebsiteDeploymentTitle =>
      'కొత్త వెబ్‌సైట్ అప్‌డేట్ అందుబాటులో ఉంది!';

  @override
  String deploymentCommitsCompare(String current, String latest) {
    return 'ప్రస్తుత: $current → తాజా: $latest';
  }

  @override
  String get moveToLatestDeployment => 'తాజా వెర్షన్‌కు వెళ్లండి';

  @override
  String get selectLocation => 'స్థానాన్ని ఎంచుకోండి';

  @override
  String get confirmLocation => 'స్థానాన్ని నిర్ధారించండి';

  @override
  String pincodeLabel(String pincode) {
    return 'పిన్‌కోడ్ $pincode';
  }

  @override
  String get currentGpsLocation => 'ప్రస్తుత GPS స్థానం';

  @override
  String get changeBtn => 'మార్చు';

  @override
  String get pinpointExactLocation => 'ఖచ్చితమైన స్థానాన్ని ఎంచుకోండి';

  @override
  String get confirmExactPin => 'ఖచ్చితమైన పిన్‌ను నిర్ధారించండి';

  @override
  String get gpsSignalUnavailable => 'GPS సిగ్నల్ అందుబాటులో లేదు';

  @override
  String get gpsHardwareDisabledMsg =>
      'పరికరం GPS ఆఫ్‌లో లేదా బ్లాక్ చేయబడింది. దయచేసి సెట్టింగ్‌లలో లొకేషన్ సేవలను ఆన్ చేయండి, లేదా పై శోధన పట్టీలో మీ పిన్‌కోడ్ / నగరాన్ని టైప్ చేయండి.';

  @override
  String get searchAreaExample => 'ఉదా. 500001 లేదా హైదరాబాద్';

  @override
  String get searchArea => 'ప్రాంతాన్ని శోధించండి';

  @override
  String get closeLocationMap => 'స్థాన మ్యాప్‌ను మూసివేయండి';

  @override
  String get satelliteOn => 'శాటిలైట్ ఆన్';

  @override
  String get satellite => 'శాటిలైట్';

  @override
  String get moveMapToPlacePin => 'పిన్ ఉంచడానికి మ్యాప్‌ను కదిలించండి';

  @override
  String get exactShopAreaPin => 'దుకాణం / ప్రాంతం యొక్క ఖచ్చితమైన పిన్';

  @override
  String get searchLocationHint =>
      '6-అంకెల పిన్‌కోడ్, నగరం లేదా ల్యాండ్‌మార్క్ టైప్ చేయండి...';

  @override
  String get liveGpsChip => '📍 లైవ్ GPS';

  @override
  String get enterPincodeChip => '📮 పిన్‌కోడ్ నమోదు చేయండి';

  @override
  String get cityDelhiNcr => 'ఢిల్లీ NCR';

  @override
  String get cityMumbai => 'ముంబై';

  @override
  String get cityBengaluru => 'బెంగళూరు';

  @override
  String get cityKolkata => 'కోల్‌కతా';

  @override
  String get cityChennai => 'చెన్నై';

  @override
  String get cityHyderabad => 'హైదరాబాద్';

  @override
  String get cityPune => 'పుణె';

  @override
  String get cityJaipur => 'జైపూర్';

  @override
  String get mapDragGuidance =>
      'మీ ప్రాంతం లేదా దుకాణంపై ఎరుపు పిన్ ఉంచడానికి మ్యాప్‌ను లాగండి. భవనాలను చూడటానికి శాటిలైట్ వ్యూ ఉపయోగించండి.';

  @override
  String get mapTileSlowWarning =>
      'నెట్‌వర్క్ నెమ్మదిగా ఉంది — శాటిలైట్ మ్యాప్ లోడ్ అవుతోంది. మీరు పిన్‌ను స్వేచ్ఛగా కదిలించవచ్చు!';

  @override
  String get zoomIn => 'జూమ్ ఇన్';

  @override
  String get zoomOut => 'జూమ్ అవుట్';

  @override
  String get recenterToLiveGps => 'లైవ్ GPS వద్దకు కేంద్రీకరించండి';

  @override
  String get useAutoGps => 'ఆటో GPS ఉపయోగించండి';

  @override
  String get detectingExactAddress => 'ఖచ్చితమైన చిరునామాను గుర్తిస్తోంది...';

  @override
  String get pinnedMapLocation => 'పిన్ చేసిన మ్యాప్ స్థానం';

  @override
  String get dragMapOrSearchHint =>
      'పైన మీ ప్రాంతాన్ని శోధించండి లేదా మ్యాప్‌ను లాగండి';

  @override
  String get adjustImage => 'చిత్రాన్ని సర్దుబాటు చేయండి';

  @override
  String get adjustImageSub =>
      'ఫ్రేమ్ లోపల చిత్రాన్ని అమర్చండి. లోపల కనిపించేది స్పష్టంగా క్రాప్ అవుతుంది.';

  @override
  String get adjustLogoCircle => 'వృత్తంలో లోగోను సర్దుబాటు చేయండి';

  @override
  String get adjustLogoCircleSub =>
      'వృత్తం లోపల మీ లోగోను ఉంచండి. మీ దుకాణం ప్రొఫైల్ కోసం వృత్తాకార భాగం శుభ్రంగా కట్ అవుతుంది.';

  @override
  String get adjustShopBanner => 'దుకాణం బ్యానర్‌ను సర్దుబాటు చేయండి (16:9)';

  @override
  String get adjustShopBannerSub =>
      'అన్ని స్క్రీన్‌లలో స్పష్టంగా కనిపించడానికి మీ బ్యానర్‌ను 16:9 ఫ్రేమ్‌లో ఉంచండి.';

  @override
  String get adjustReelCover => 'రీల్ కవర్‌ను సర్దుబాటు చేయండి (9:16)';

  @override
  String get adjustReelCoverSub =>
      'రీల్ ప్రివ్యూ కోసం మీ నిలువు కవర్‌ను 9:16 ఫ్రేమ్‌లో ఉంచండి.';

  @override
  String get adjustSquare => 'చతురస్రంలో సర్దుబాటు చేయండి (1:1)';

  @override
  String get adjustSquareSub =>
      'చతురస్రాకార బాక్స్‌లో చిత్రాన్ని ఉంచండి. మీరు చూసేదే కట్ అయి అప్‌లోడ్ అవుతుంది.';

  @override
  String get croppingProgress => 'క్రాప్ అవుతోంది...';

  @override
  String get cropAndConfirm => 'క్రాప్ & నిర్ధారించండి';

  @override
  String get selectDiscoveryLocation => 'శోధన స్థానాన్ని ఎంచుకోండి';

  @override
  String get searchAroundThisPin => 'ఈ పిన్ చుట్టూ శోధించండి';

  @override
  String get pinAreaPincodeOnMap => 'మ్యాప్‌లో ప్రాంతం / పిన్‌కోడ్ పిన్ చేయండి';

  @override
  String get close => 'మూసివేయండి';

  @override
  String get pleaseLoginToContinue => 'కొనసాగడానికి దయచేసి లాగిన్ చేయండి';

  @override
  String get cameraNotAccessible => 'కెమెరా పరికరం అందుబాటులో లేదు';

  @override
  String get cameraPermissionDeniedBrowser =>
      'కెమెరా అనుమతి నిరాకరించబడింది. దయచేసి బ్రౌజర్ సెట్టింగ్‌లలో కెమెరా యాక్సెస్‌ను అనుమతించండి.';

  @override
  String couldNotConnectCamera(String error) {
    return 'కెమెరాకు కనెక్ట్ చేయలేకపోయాము: $error';
  }

  @override
  String get tryAgain => 'మళ్లీ ప్రయత్నించండి';

  @override
  String get orDivider => 'లేదా';

  @override
  String get continueWithGoogle => 'Google తో కొనసాగండి';

  @override
  String get accountVerifiedSuccess =>
      'ఖాతా విజయవంతంగా ధృవీకరించబడింది! దయచేసి లాగిన్ చేయండి.';

  @override
  String get deploymentSystemVersion => 'డిప్లాయ్‌మెంట్ & సిస్టమ్ వెర్షన్';

  @override
  String get checkForUpdates => 'అప్‌డేట్‌ల కోసం తనిఖీ చేయండి';

  @override
  String get developerOptions => 'డెవలపర్ ఎంపికలు';

  @override
  String get updateAvailableTitle => 'అప్‌డేట్ అందుబాటులో ఉంది 🚀';

  @override
  String get updateAvailableBody =>
      'కొత్త వెర్షన్ సిద్ధంగా ఉంది. తాజా ఫీచర్లు మరియు మెరుగుదలల కోసం ఇప్పుడే అప్‌డేట్ చేయండి.';

  @override
  String get later => 'తరువాత';

  @override
  String get updateNow => 'ఇప్పుడే అప్‌డేట్ చేయండి';

  @override
  String get runningLatestVersion => 'మీరు తాజా వెర్షన్‌ను ఉపయోగిస్తున్నారు!';

  @override
  String get newDeploymentAvailable => 'కొత్త డిప్లాయ్‌మెంట్ అందుబాటులో ఉంది';

  @override
  String get latestDeploymentActive => 'తాజా డిప్లాయ్‌మెంట్ యాక్టివ్‌గా ఉంది';

  @override
  String runningCommitLabel(String commit) {
    return 'ప్రస్తుత కమిట్: $commit';
  }

  @override
  String get checkDeploymentUpdatesTooltip =>
      'డిప్లాయ్‌మెంట్ అప్‌డేట్‌లను తనిఖీ చేయండి';

  @override
  String get olderCommitBuildNotice =>
      'మీరు పాత బిల్డ్ వెర్షన్‌ను ఉపయోగిస్తున్నారు.';

  @override
  String commitComparisonLines(String current, String latest) {
    return 'ప్రస్తుత కమిట్: $current\nతాజా కమిట్: $latest';
  }

  @override
  String get latestCommitActiveDesc =>
      'మీ యాప్/వెబ్‌సైట్ తాజా వెర్షన్‌లో నడుస్తోంది.';

  @override
  String versionBuildLabel(String version, String build) {
    return 'వెర్షన్ $version ($build)';
  }

  @override
  String commitHashLabel(String commit) {
    return 'కమిట్: $commit';
  }

  @override
  String latestServerCommitLabel(String commit) {
    return 'తాజా సర్వర్ కమిట్: $commit';
  }

  @override
  String buildDateLabel(String date) {
    return 'బిల్డ్ తేదీ: $date';
  }

  @override
  String environmentLabel(String env) {
    return 'పర్యావరణం: $env';
  }

  @override
  String get detectingGpsLanguage =>
      'GPS స్థానాన్ని గుర్తించి ప్రాంతీయ భాషను అప్‌డేట్ చేస్తోంది... 🌐';

  @override
  String exactDeliveryGpsCaptured(int accuracy) {
    return 'ఖచ్చితమైన డెలివరీ GPS క్యాప్చర్ చేయబడింది (±${accuracy}m) 📍';
  }

  @override
  String get gpsWeakTapPin =>
      'GPS బలహీనంగా/ఆఫ్‌లో ఉంది. మీ ఖచ్చితమైన డెలివరీ స్థానాన్ని ఎంచుకోవడానికి మ్యాప్ పిన్ చిహ్నంపై నొక్కండి.';

  @override
  String get backToExplore => 'అన్వేషణకు తిరిగి వెళ్లండి';

  @override
  String get shopSubtotal => 'దుకాణం ఉప-మొత్తం:';

  @override
  String get homeDeliveryChip => 'హోమ్ డెలివరీ 🚗💨';

  @override
  String get selfPickupChip => 'సెల్ఫ్-పికప్ 🏪';

  @override
  String get itemsSubtotalLabel => 'వస్తువుల ఉప-మొత్తం:';

  @override
  String get deliveryChargeLabel => 'డెలివరీ ఛార్జీ';

  @override
  String get addedByShopkeeper => 'దుకాణదారుడు జోడించారు';

  @override
  String get deliveryChargeConfirmNotice =>
      'డెలివరీ ఛార్జీ దుకాణదారుడి ద్వారా జోడించబడుతుంది. చెల్లించే ముందు నిర్ధారించండి.';

  @override
  String get itemsTotal => 'మొత్తం వస్తువులు';

  @override
  String get pinDeliveryLocationOnMap =>
      'మ్యాప్‌లో డెలివరీ స్థానాన్ని పిన్ చేయండి';

  @override
  String get useCurrentGpsLocation => 'ప్రస్తుత GPS స్థానాన్ని ఉపయోగించండి';

  @override
  String get selfPickupSelectedNotice =>
      'సెల్ఫ్-పికప్ ఎంచుకోబడింది: ఆర్డర్ తీసుకోవడానికి నేరుగా దుకాణానికి వెళ్లండి. డెలివరీ ఫీజు లేదు! 🏪';

  @override
  String get confirmAndPlaceOrderBtn => 'నిర్ధారించి ఆర్డర్ చేయండి 🚗💨';

  @override
  String get placePickupOrderBtn => 'పికప్ ఆర్డర్ చేయండి 🏪';

  @override
  String gpsPrefixCoords(String lat, String lng) {
    return 'GPS: $lat, $lng';
  }

  @override
  String get removeAttachment => 'జోడింపును తీసివేయండి';

  @override
  String unblockedUser(String name) {
    return '$name ని అన్‌బ్లాక్ చేశారు';
  }

  @override
  String blockedUser(String name) {
    return '$name ని బ్లాక్ చేశారు';
  }

  @override
  String blockUserQuestion(String name) {
    return '$name ని బ్లాక్ చేయాలా?';
  }

  @override
  String get blockedContactsNotice =>
      'బ్లాక్ చేసిన పరిచయాలు ఇకపై మీకు కాల్ చేయలేవు లేదా సందేశాలు పంపలేవు.';

  @override
  String get clearChatConfirm =>
      'ఈ సంభాషణలోని అన్ని సందేశాలను మీరు ఖచ్చితంగా క్లియర్ చేయాలనుకుంటున్నారా?';

  @override
  String unblockUser(String name) {
    return '$name ని అన్‌బ్లాక్ చేయండి';
  }

  @override
  String copiedPhoneClipboard(String phone) {
    return '$phone క్లిప్‌బోర్డ్‌కు కాపీ చేయబడింది';
  }

  @override
  String get copyPhone => 'ఫోన్ కాపీ చేయండి';

  @override
  String muteNotificationsOn(String label) {
    return '$label (ఆన్)';
  }

  @override
  String muteNotificationsEnabled(String label) {
    return '$label ప్రారంభించబడింది';
  }

  @override
  String muteNotificationsDisabled(String label) {
    return '$label నిలిపివేయబడింది';
  }

  @override
  String get deleteChatConfirm =>
      'మీరు ఈ సంభాషణను ఖచ్చితంగా తొలగించాలనుకుంటున్నారా? మీ చాట్ జాబితా నుండి సందేశాలు తొలగించబడతాయి.';

  @override
  String get analyticsBetaNotice =>
      'అనలిటిక్స్ ప్రస్తుతం బీటా వెర్షన్‌లో ఉంది 🚀';

  @override
  String get createReceipt => 'రసీదు సృష్టించండి';

  @override
  String get feedSubtitleTagline => 'స్థానిక షాపింగ్ & రీల్స్ అన్వేషణ';

  @override
  String get updateGpsLocationTooltip => 'GPS స్థానాన్ని అప్‌డేట్ చేయండి';

  @override
  String get yourLocation => 'మీ స్థానం';

  @override
  String nearbyWithArea(String area) {
    return 'సమీపంలో ($area)';
  }

  @override
  String noShopsNearbyRadius(int radius) {
    return 'మీ స్థానం నుండి ${radius}km లోపు దుకాణాలు ఏవీ కనుగొనబడలేదు';
  }

  @override
  String get expandSearchRadiusHint =>
      'శోధనను విస్తరించడానికి పైన ఉన్న దూర ఫిల్టర్‌ను పెంచడానికి ప్రయత్నించండి.';

  @override
  String get checkBackLaterHint =>
      'తర్వాత తనిఖీ చేయండి లేదా వేరే ప్రాంతాన్ని అన్వేషించండి.';

  @override
  String get noItemsFound => 'వస్తువులు ఏవీ కనుగొనబడలేదు';

  @override
  String get tryAdjustingSearchOrCategory =>
      'మీ శోధన లేదా వర్గాన్ని మార్చి ప్రయత్నించండి';

  @override
  String get verifyYourBusiness => 'మీ వ్యాపారాన్ని ధృవీకరించండి';

  @override
  String get loadingApplicationStatus => 'దరఖాస్తు స్థితి లోడ్ అవుతోంది...';

  @override
  String get getVerifiedBadgeDesc =>
      'Dhondoo To లో ధృవీకరించబడిన బ్యాడ్జ్, వీడియో రుజువు & నమ్మకాన్ని పొందండి';

  @override
  String get applicationSubmitted => 'దరఖాస్తు సమర్పించబడింది';

  @override
  String get applicationSubmittedDesc =>
      'కొనసాగడానికి వ్యాపార నమోదు లేదా గుర్తింపు పత్రాలను అప్‌లోడ్ చేయండి';

  @override
  String get documentsUnderReview => 'పత్రాలు సమీక్షలో ఉన్నాయి';

  @override
  String get documentsUnderReviewDesc =>
      'మా బృందం మీ పత్రాలను సమీక్షిస్తోంది (1–2 గంటలు)';

  @override
  String get recordPremisesVideo => 'ప్రాంగణ వీడియోను రికార్డ్ చేయండి';

  @override
  String get recordPremisesVideoDesc =>
      'పత్రాలు ఆమోదించబడ్డాయి! తుది ఆమోదం కోసం 30 సెకన్ల దుకాణం/కార్యాలయ వీడియోను రికార్డ్ చేయండి';

  @override
  String get videoUnderFinalReview => 'వీడియో తుది సమీక్షలో ఉంది';

  @override
  String get videoUnderFinalReviewDesc =>
      'మా బృందం మీ ప్రాంగణ వీడియోను తనిఖీ చేస్తోంది';

  @override
  String get verifiedBusinessStatus => 'ధృవీకరించబడిన వ్యాపారం';

  @override
  String get verifiedBusinessStatusDesc =>
      'అధికారిక Dhondoo To ధృవీకరణ బ్యాడ్జ్ & వీడియో రుజువు యాక్టివ్!';

  @override
  String get reuploadRequired => 'తిరిగి అప్‌లోడ్ అవసరం';

  @override
  String get reuploadRequiredDesc =>
      'చర్య అవసరం: దయచేసి అభ్యర్థించిన పత్రాలు లేదా వీడియోను మళ్లీ అప్‌లోడ్ చేయండి';

  @override
  String get verificationRejected => 'ధృవీకరణ తిరస్కరించబడింది';

  @override
  String get verificationRejectedDesc =>
      'అభిప్రాయాన్ని సమీక్షించి వ్యాపార ధృవీకరణ కోసం మళ్లీ దరఖాస్తు చేయండి';

  @override
  String get subscriptionExpired => 'సభ్యత్వం గడువు ముగిసింది';

  @override
  String get subscriptionExpiredDesc =>
      'మీ ధృవీకరణ బ్యాడ్జ్‌ను తిరిగి యాక్టివేట్ చేయడానికి ప్లాన్‌ను పునరుద్ధరించండి';

  @override
  String get resumePrefix => 'కొనసాగించండి: ';

  @override
  String get verificationLabel => 'ధృవీకరణ';

  @override
  String get reuploadBadge => 'తిరిగి అప్‌లోడ్';

  @override
  String get uploadDocsBadge => 'పత్రాలు అప్‌లోడ్';

  @override
  String get recordVideoBadge => 'వీడియో రికార్డ్';

  @override
  String get inReviewBadge => 'సమీక్షలో';

  @override
  String get viewStatusBadge => 'స్థితిని చూడండి';

  @override
  String get verifyNowBadge => 'ఇప్పుడే ధృవీకరించండి';

  @override
  String businessStatusUpdated(String status) {
    return 'వ్యాపార స్థితి $status కు అప్‌డేట్ చేయబడింది';
  }

  @override
  String failedToUpdateStatus(String error) {
    return 'స్థితిని అప్‌డేట్ చేయడం విఫలమైంది: $error';
  }

  @override
  String errorWithColon(String error) {
    return 'లోపం: $error';
  }

  @override
  String get editBusinessInfo => 'వ్యాపార సమాచారాన్ని సవరించండి';

  @override
  String get switchOrAddBusiness => 'వ్యాపారాన్ని మార్చండి లేదా జోడించండి';

  @override
  String get noBusinessRegistered => 'వ్యాపారం ఏదీ నమోదు కాలేదు';

  @override
  String get createShopPrompt =>
      'Dhondoo To లో అమ్మకం ప్రారంభించడానికి దుకాణం లేదా సేవా ప్రొఫైల్‌ను సృష్టించండి';

  @override
  String get createBusinessNow => 'ఇప్పుడే వ్యాపారాన్ని సృష్టించండి';

  @override
  String get shopOperatingStatus => 'దుకాణం నిర్వహణ స్థితి';

  @override
  String get autoBasedOnTimings => 'ఆటో (సమయాల ఆధారంగా)';

  @override
  String get openManuallyOpened => 'తెరిచి ఉంది (మాన్యువల్‌గా తెరవబడింది)';

  @override
  String get closedManuallyClosed =>
      'మూసివేయబడింది (మాన్యువల్‌గా మూసివేయబడింది)';

  @override
  String get manualOverrideLabel => 'మాన్యువల్ ఓవర్‌రైడ్';

  @override
  String get openLabel => 'తెరిచి ఉంది';

  @override
  String get closedLabel => 'మూసివేయబడింది';

  @override
  String get autoScheduleLabel => 'ఆటో షెడ్యూల్';

  @override
  String acceptingOrdersStatus(String status) {
    return 'ఆర్డర్లను స్వీకరిస్తోంది ($status)';
  }

  @override
  String autoTimingsValue(String open, String close) {
    return 'ఆటో ($open - $close)';
  }

  @override
  String get noPaymentQrNoteAdded => 'చెల్లింపు QR లేదా గమనిక జోడించబడలేదు';

  @override
  String get socialMediaLinks => 'సోషల్ మీడియా లింక్‌లు';

  @override
  String socialLinksCount(int count) {
    return '$count లింక్‌లు జోడించబడ్డాయి';
  }

  @override
  String get noSocialLinksAdded => 'సోషల్ లింక్‌లు ఏవీ జోడించబడలేదు';

  @override
  String get createBillingReceipt => 'బిల్లింగ్ & రసీదు సృష్టించండి';

  @override
  String get createReceiptSubtitle =>
      'అధికారిక బిల్లులను రూపొందించండి, మొత్తాలను లెక్కించండి & ఆర్డర్లను ట్రాక్ చేయండి';

  @override
  String get viewDashboardAndOrders => 'డాష్‌బోర్డ్ & ఆర్డర్లను చూడండి';

  @override
  String get manageProductsAndServices =>
      'ఉత్పత్తులు, సేవలు & ఆర్డర్లను నిర్వహించండి';

  @override
  String get businessInfoSaved => 'వ్యాపార సమాచారం';

  @override
  String get businessNameLabel => 'వ్యాపార పేరు';

  @override
  String get typeLabel => 'రకం';

  @override
  String get slugLabel => 'స్లగ్';

  @override
  String get statusLabel => 'స్థితి:';

  @override
  String get changeProfileLogo => 'ప్రొఫైల్ లోగోను మార్చండి';

  @override
  String get changeShopBanner => 'దుకాణం బ్యానర్‌ను మార్చండి (16:9)';

  @override
  String get deleteBusiness => 'వ్యాపారాన్ని తొలగించండి';

  @override
  String get areYouSure => 'మీరు ఖచ్చితంగా ఉన్నారా?';

  @override
  String deleteBusinessWarning(String name) {
    return 'ఇది \"$name\" మరియు దానికి సంబంధించిన అన్ని ఉత్పత్తులు, సేవలు మరియు రీల్స్‌ను శాశ్వతంగా తొలగిస్తుంది. దీన్ని రద్దు చేయలేము.';
  }

  @override
  String get businessDeletedSuccess => 'వ్యాపారం విజయవంతంగా తొలగించబడింది';

  @override
  String failedToDelete(String error) {
    return 'తొలగించడం విఫలమైంది: $error';
  }

  @override
  String get primaryUpiRequiredForLink =>
      'లింక్ నుండి QR కోడ్‌ను రూపొందించడానికి దయచేసి ముందుగా మీ ప్రాథమిక UPI ID ని నమోదు చేయండి.';

  @override
  String get qrGeneratedFromUpi =>
      'మీ UPI ID నుండి QR కోడ్ రూపొందించబడింది! అప్‌లోడ్ చేయడానికి సేవ్‌పై నొక్కండి.';

  @override
  String failedToGenerateQr(String error) {
    return 'QR రూపొందించడం విఫలమైంది: $error';
  }

  @override
  String get qr1Uploaded => 'QR 1 విజయవంతంగా అప్‌లోడ్ చేయబడింది!';

  @override
  String get qr2Uploaded => 'QR 2 విజయవంతంగా అప్‌లోడ్ చేయబడింది!';

  @override
  String failedToUploadQr(String error) {
    return 'QR అప్‌లోడ్ విఫలమైంది: $error';
  }

  @override
  String get paymentDetailsSaved =>
      'చెల్లింపు వివరాలు విజయవంతంగా సేవ్ చేయబడ్డాయి! 💰';

  @override
  String failedToSavePayment(String error) {
    return 'చెల్లింపు వివరాలను సేవ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get primaryQrLabel => 'ప్రాథమిక QR కోడ్';

  @override
  String get primaryQrTitle => 'ప్రాథమిక చెల్లింపు QR సర్దుబాటు చేయండి';

  @override
  String get secondaryQrTitle => 'ద్వితీయ చెల్లింపు QR సర్దుబాటు చేయండి';

  @override
  String get upiIdInvalidAt =>
      'దయచేసి \"@\" ఉన్న చెల్లుబాటు అయ్యే UPI ID ని నమోదు చేయండి (ఉదా. name@okaxis)';

  @override
  String get paymentSetupHeaderDesc =>
      'ఆర్డర్లకు చెల్లించేటప్పుడు కస్టమర్లు మీ అప్‌లోడ్ చేసిన QR కోడ్‌లు & UPI ID లను చూస్తారు.';

  @override
  String get primaryUpiRequiredHint =>
      'ఉదా. myshop@okicici లేదా 9876543210@ybl';

  @override
  String get secondaryUpiOptionalLabel => 'ద్వితీయ UPI ID (ఐచ్ఛికం)';

  @override
  String get secondaryUpiHint => 'ఉదా. backup@paytm';

  @override
  String get qrCodesSectionTitle => 'చెల్లింపు QR కోడ్‌లు (గరిష్టంగా 2)';

  @override
  String get qr1Label => 'QR కోడ్ 1 (ప్రాథమికం)';

  @override
  String get qr2Label => 'QR కోడ్ 2 (బ్యాకప్ / ఐచ్ఛికం)';

  @override
  String get generateFromUpiBtn => 'UPI నుండి రూపొందించండి';

  @override
  String get uploadQrBtn => 'QR అప్‌లోడ్ చేయండి';

  @override
  String get paymentInstructionsHint =>
      'ఉదా. చెల్లింపు తర్వాత చాట్‌లో స్క్రీన్‌షాట్ పంపండి, లేదా క్యాష్ ఆన్ డెలివరీ కోసం కాల్ చేయండి.';

  @override
  String get socialLinksUpdated => 'సోషల్ లింక్‌లు అప్‌డేట్ చేయబడ్డాయి!';

  @override
  String failedToSaveSocialLinks(String error) {
    return 'సేవ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get manageSocialLinks => 'సోషల్ లింక్‌లను నిర్వహించండి';

  @override
  String get socialLinksHeaderDesc =>
      'మీ దుకాణం పేజీ దిగువన నేరుగా లింక్‌లను చూపడానికి మీ సోషల్ ప్రొఫైల్‌లను జోడించండి.';

  @override
  String get instagramProfileUrl => 'Instagram ప్రొఫైల్ URL';

  @override
  String get facebookPageUrl => 'Facebook పేజీ URL';

  @override
  String get youtubeChannelUrl => 'YouTube ఛానెల్ URL';

  @override
  String get whatsappNumberOrLink => 'WhatsApp నంబర్ / లింక్';

  @override
  String get whatsappHint => '10-అంకెల నంబర్ లేదా https://wa.me/...';

  @override
  String get snapchatProfileUrl => 'Snapchat ప్రొఫైల్ URL';

  @override
  String get linkedinProfileUrl => 'LinkedIn ప్రొఫైల్ URL';

  @override
  String get emailAddress => 'ఇమెయిల్ చిరునామా';

  @override
  String get emailHint => 'contact@yourshop.com';

  @override
  String get saveSocialLinksBtn => 'సోషల్ లింక్‌లను సేవ్ చేయండి';

  @override
  String get savingDots => 'సేవ్ చేస్తోంది...';

  @override
  String get qrCodeDownloaded => 'QR కోడ్ డౌన్‌లోడ్ చేయబడింది!';

  @override
  String failedToSaveQr(String error) {
    return 'QR సేవ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String shareShopQrText(String name, String url) {
    return 'Dhondoo To లో $name ను చూడటానికి స్కాన్ చేయండి!\n$url';
  }

  @override
  String copiedProfileUrl(String url) {
    return '$url కాపీ చేయబడింది';
  }

  @override
  String get verifiedMerchant => 'ధృవీకరించబడిన వ్యాపారి';

  @override
  String get scanQrToOpenShop =>
      'దుకాణాన్ని నేరుగా తెరవడానికి QR స్కాన్ చేయండి';

  @override
  String get shareLink => 'లింక్ షేర్ చేయండి';

  @override
  String get saveQr => 'QR సేవ్ చేయండి';

  @override
  String get openShopUrl => 'దుకాణం URL తెరవండి';

  @override
  String get selectYourRole => 'మీ పాత్రను ఎంచుకోండి';

  @override
  String get roleCustomerTitle => 'కస్టమర్';

  @override
  String get roleCustomerSubtitle =>
      'సమీప దుకాణాలను అన్వేషించి ఉత్పత్తులను కొనుగోలు చేయండి';

  @override
  String get roleShopkeeperTitle => 'దుకాణదారుడు / వ్యాపారం';

  @override
  String get roleShopkeeperSubtitle =>
      'మీ డిజిటల్ దుకాణాన్ని సృష్టించి నిర్వహించండి';

  @override
  String get businessTypeRetail => 'రిటైల్ స్టోర్';

  @override
  String get businessTypeGrocery => 'కిరాణా / గ్రోసరీ';

  @override
  String get businessTypeRestaurant => 'రెస్టారెంట్ / కేఫ్';

  @override
  String get businessTypePharmacy => 'ఫార్మసీ / మెడికల్';

  @override
  String get businessTypeService => 'సేవా ప్రదాత';

  @override
  String get businessTypeB2b => 'B2B సరఫరాదారు / హోల్‌సేల్';

  @override
  String get businessTypeOther => 'ఇతరం';

  @override
  String failedToPickBanner(String error) {
    return 'బ్యానర్ ఎంచుకోవడం విఫలమైంది: $error';
  }

  @override
  String gpsAcquiredHighAccuracy(int accuracy) {
    return 'లైవ్ GPS పొందబడింది (ఖచ్చితత్వం: ±${accuracy}m)';
  }

  @override
  String get gpsWeakIndoorNotice =>
      'GPS బలహీనంగా/ఇండోర్‌లో ఉంది. శాటిలైట్ మ్యాప్‌లో ఖచ్చితమైన స్థానాన్ని ఎంచుకోవడానికి \"మ్యాప్‌లో దుకాణాన్ని పిన్ చేయండి\" పై నొక్కండి.';

  @override
  String failedToGetGps(String error) {
    return 'GPS స్థానం పొందడం విఫలమైంది: $error';
  }

  @override
  String failedToUploadBanner(String error) {
    return 'బ్యానర్ అప్‌లోడ్ విఫలమైంది: $error';
  }

  @override
  String get uploadShopBannerRequired =>
      'దయచేసి దుకాణం బ్యానర్‌ను అప్‌లోడ్ చేయండి (16:9 ల్యాండ్‌స్కేప్)';

  @override
  String get selectLocationRequired =>
      'దయచేసి మ్యాప్‌లో మీ దుకాణం స్థానాన్ని పిన్ చేయండి లేదా లైవ్ GPS ఉపయోగించండి';

  @override
  String get shopUpdateRequestSubmitted =>
      'అడ్మిన్ సమీక్ష కోసం దుకాణం అప్‌డేట్ అభ్యర్థన సమర్పించబడింది!';

  @override
  String failedToSaveShop(String error) {
    return 'దుకాణాన్ని సేవ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get locationAddressMismatch => 'స్థానం & చిరునామా సరిపోలడం లేదు';

  @override
  String get locationMismatchDesc =>
      'మీరు టైప్ చేసిన చిరునామా మీరు ఎంచుకున్న మ్యాప్ పిన్ / GPS కోఆర్డినేట్‌లతో సరిపోలడం లేదు.';

  @override
  String get editAddress => 'చిరునామాను సవరించండి';

  @override
  String get movePinToAddress => 'పిన్‌ను చిరునామాకు తరలించండి';

  @override
  String get autoFillFromGps => 'GPS నుండి ఆటో-ఫిల్ చేయండి';

  @override
  String get noticeTitle => 'గమనిక';

  @override
  String get reviewBtn => 'సమీక్షించండి';

  @override
  String get proceedBtn => 'కొనసాగండి';

  @override
  String mismatchState(String expected, String entered) {
    return 'రాష్ట్రం సరిపోలలేదు: మ్యాప్ పిన్ $expected లో ఉంది, $entered లో కాదు.';
  }

  @override
  String mismatchPincode(String expected, String entered) {
    return 'పిన్‌కోడ్ సరిపోలలేదు: పిన్ స్థానం PIN $expected, $entered కాదు.';
  }

  @override
  String mismatchManualPinDrift(String expected, String entered) {
    return 'పిన్ స్థానం ($expected) మీరు టైప్ చేసిన చిరునామా ($entered) తో సరిపోలడం లేదు. \"పిన్‌ను చిరునామాకు తరలించండి\" నొక్కండి లేదా మ్యాప్‌లో పిన్‌ను సర్దుబాటు చేయండి.';
  }

  @override
  String mismatchDistanceCritical(String distance) {
    return 'చిరునామా మీ ప్రస్తుత GPS స్థానం నుండి $distance km దూరంలో ఉంది.';
  }

  @override
  String mismatchDistanceMinor(String distance) {
    return 'టైప్ చేసిన చిరునామా GPS పిన్ నుండి ~$distance km దూరంలో ఉంది. మాన్యువల్ పిన్‌తో కొనసాగుతోంది.';
  }

  @override
  String mismatchDistrict(String expected, String entered) {
    return 'జిల్లా సరిపోలలేదు: పిన్ $expected జిల్లాలో ఉంది, $entered లో కాదు.';
  }

  @override
  String get uploadStorefrontBanner => 'దుకాణం బ్యానర్ అప్‌లోడ్ చేయండి *';

  @override
  String get required16by9 => 'అవసరం (16:9 ల్యాండ్‌స్కేప్)';

  @override
  String get shopBanner16by9 => 'దుకాణం బ్యానర్ (16:9) *';

  @override
  String get shopNameMin3 => 'దుకాణం పేరు కనీసం 3 అక్షరాలు ఉండాలి';

  @override
  String get valid10DigitMobile =>
      'చెల్లుబాటు అయ్యే 10-అంకెల మొబైల్ నంబర్ నమోదు చేయండి';

  @override
  String get businessTypeRequired => 'వ్యాపార రకం *';

  @override
  String get shopLocationAndAddress => 'దుకాణం స్థానం & చిరునామా';

  @override
  String get autoDetectingAddress => 'చిరునామాను స్వయంచాలకంగా గుర్తిస్తోంది...';

  @override
  String get pincode6DigitsRequired => '6-అంకెల పిన్‌కోడ్ అవసరం';

  @override
  String get hideProductsWhenClosed => 'మూసివేసినప్పుడు ఉత్పత్తులను దాచండి';

  @override
  String get hideProductsWhenClosedSub =>
      'స్టోర్ CLOSED లో ఉన్నప్పుడు కేటలాగ్‌ను దాచండి.';

  @override
  String get exactMapPin => 'ఖచ్చితమైన మ్యాప్ పిన్';

  @override
  String get gpsReady => 'GPS సిద్ధం';

  @override
  String get refreshLiveGps => 'లైవ్ GPS రిఫ్రెష్ చేయండి';

  @override
  String get indoorGpsWarning =>
      'ఇండోర్ GPS కొద్దిగా మారవచ్చు. దిగువన ఉన్న శాటిలైట్ మ్యాప్‌లో మీ దుకాణంపై ఖచ్చితమైన గుర్తును తనిఖీ చేయండి.';

  @override
  String get pinpointShopOnMap => 'మ్యాప్‌లో దుకాణాన్ని పిన్ చేయండి (శాటిలైట్)';

  @override
  String get adjustExactPinOnMap =>
      'మ్యాప్‌లో ఖచ్చితమైన పిన్‌ను సర్దుబాటు చేయండి (శాటిలైట్)';

  @override
  String get verifyingLocation => 'స్థానాన్ని ధృవీకరిస్తోంది...';

  @override
  String get savingShop => 'దుకాణాన్ని సేవ్ చేస్తోంది...';

  @override
  String get editModeReviewNotice =>
      'వివరాలను అప్‌డేట్ చేయడం వల్ల అడ్మిన్‌కు సమీక్ష అభ్యర్థన పంపబడుతుంది.';

  @override
  String get uploadAtLeastOneProductImage =>
      'దయచేసి కనీసం ఒక ఉత్పత్తి చిత్రాన్ని అప్‌లోడ్ చేయండి';

  @override
  String get businessIdMissingCreateFirst =>
      'వ్యాపార ID లేదు. దయచేసి ముందుగా వ్యాపారాన్ని సృష్టించండి.';

  @override
  String get productUpdatedSuccess => 'ఉత్పత్తి విజయవంతంగా అప్‌డేట్ చేయబడింది';

  @override
  String get productAddedSuccess => 'ఉత్పత్తి విజయవంతంగా జోడించబడింది';

  @override
  String get photos1To4Required => 'ఫోటోలు (1–4) *';

  @override
  String get addPhoto => 'ఫోటో జోడించండి';

  @override
  String get productNameRequired => 'ఉత్పత్తి పేరు *';

  @override
  String get productNameMin2 => 'ఉత్పత్తి పేరు కనీసం 2 అక్షరాలు ఉండాలి';

  @override
  String get priceRupeesRequired => 'ధర (₹) *';

  @override
  String get validPriceRequired => 'చెల్లుబాటు అయ్యే ధర అవసరం';

  @override
  String get validQuantityRequired => 'చెల్లుబాటు అయ్యే పరిమాణం అవసరం';

  @override
  String get categoryRequiredStar => 'వర్గం *';

  @override
  String get categoryRequired => 'వర్గం అవసరం';

  @override
  String get visibilityRequired => 'దృశ్యమానత *';

  @override
  String get qualityRequired => 'నాణ్యత *';

  @override
  String get orderTypeRequired => 'ఆర్డర్ రకం *';

  @override
  String get badgeRequired => 'బ్యాడ్జ్ *';

  @override
  String get descriptionRequiredStar => 'వివరణ *';

  @override
  String get descriptionRequired => 'వివరణ అవసరం';

  @override
  String get updateProductBtn => 'ఉత్పత్తిని అప్‌డేట్ చేయండి';

  @override
  String get uploadServiceThumbnailRequired =>
      'దయచేసి సేవా థంబ్‌నెయిల్ ఫోటోను అప్‌లోడ్ చేయండి';

  @override
  String get serviceUpdatedSuccess => 'సేవ విజయవంతంగా అప్‌డేట్ చేయబడింది';

  @override
  String get serviceAddedSuccess => 'సేవ విజయవంతంగా జోడించబడింది';

  @override
  String get serviceThumbnailPhotoRequired => 'సేవా థంబ్‌నెయిల్ (ఫోటో) *';

  @override
  String get uploadServicePhoto => 'సేవా ఫోటోను అప్‌లోడ్ చేయండి';

  @override
  String get servicePromoVideoOptional => 'సేవా ప్రోమో వీడియో (ఐచ్ఛికం)';

  @override
  String get videoUploaded => 'వీడియో అప్‌లోడ్ చేయబడింది';

  @override
  String get addShortVideo => 'చిన్న వీడియోను జోడించండి';

  @override
  String get serviceNameRequired => 'సేవా పేరు *';

  @override
  String get serviceNameMin2 => 'సేవా పేరు కనీసం 2 అక్షరాలు ఉండాలి';

  @override
  String get startingPriceRupeesRequired => 'ప్రారంభ ధర (₹) *';

  @override
  String get durationExampleRequired => 'వ్యవధి * (ఉదా. 1 గంట)';

  @override
  String get durationRequired => 'వ్యవధి అవసరం';

  @override
  String get suggestionRequired => 'సూచన *';

  @override
  String get serviceDescriptionRequired => 'సేవా వివరణ *';

  @override
  String get updateServiceBtn => 'సేవను అప్‌డేట్ చేయండి';

  @override
  String get uploadReelVideoRequired =>
      'దయచేసి రీల్ కోసం వీడియోను అప్‌లోడ్ చేయండి';

  @override
  String get uploadReelCoverRequired =>
      'దయచేసి రీల్ కోసం కవర్ థంబ్‌నెయిల్ (9:16) అప్‌లోడ్ చేయండి';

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
  String get verifiedOnPlatform => 'Dhondoo To ప్లాట్‌ఫారమ్‌లో ధృవీకరించబడింది';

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
    return 'సమర్పణ విఫలమైంది: $error';
  }

  @override
  String get selectFileAndUpload => 'ఫైల్ ఎంచుకుని అప్‌లోడ్ చేయండి';

  @override
  String get uploadDocumentBtn => 'పత్రం అప్‌లోడ్ చేయండి';

  @override
  String get reelUpdatedSuccess => 'రీల్ విజయవంతంగా అప్‌డేట్ చేయబడింది';

  @override
  String get reelPublishedSuccess => 'రీల్ విజయవంతంగా ప్రచురించబడింది';

  @override
  String failedToSaveReel(String error) {
    return 'రీల్ సేవ్ చేయడం విఫలమైంది: $error';
  }

  @override
  String get reelVideoRequired => 'రీల్ వీడియో *';

  @override
  String get videoReady => 'వీడియో సిద్ధంగా ఉంది';

  @override
  String get uploadVideoRequired => 'వీడియో అప్‌లోడ్ చేయండి *';

  @override
  String get cover9by16Required => 'కవర్ (9:16) *';

  @override
  String get uploadCoverRequired => 'కవర్ అప్‌లోడ్ చేయండి *';

  @override
  String get reelTitleRequired => 'రీల్ శీర్షిక *';

  @override
  String get reelTitleMin2 => 'రీల్ శీర్షిక కనీసం 2 అక్షరాలు ఉండాలి';

  @override
  String get descriptionCaptionRequired => 'వివరణ / క్యాప్షన్ *';

  @override
  String get updateReelBtn => 'రీల్‌ను అప్‌డేట్ చేయండి';

  @override
  String get publishReelBtn => 'రీల్‌ను ప్రచురించండి';

  @override
  String get enumRefurbished => 'రిఫర్బిష్డ్';

  @override
  String get enumUsed => 'ఉపయోగించినది (సెకండ్-హ్యాండ్)';

  @override
  String get enumEconomy => 'ఎకానమీ';

  @override
  String get enumCustom => 'కస్టమ్';

  @override
  String get enumBulk => 'బల్క్';

  @override
  String get enumRegular => 'రెగ్యులర్';

  @override
  String get enumFeatured => 'ఫీచర్డ్';

  @override
  String get enumBestseller => 'బెస్ట్‌సెల్లర్';

  @override
  String get enumNewArrival => 'కొత్త రాక';

  @override
  String get enumDiscount => 'తగ్గింపు';

  @override
  String get enumBooking => 'బుకింగ్';

  @override
  String get enumOnSite => 'ఆన్-సైట్';

  @override
  String get enumRemote => 'రిమోట్';

  @override
  String get enumDefault => 'డిఫాల్ట్';

  @override
  String get enumPopular => 'ప్రజాదరణ పొందినది';

  @override
  String get enumBestValue => 'ఉత్తమ విలువ';

  @override
  String get enumTopRated => 'అత్యధిక రేటింగ్';

  @override
  String get scanQrShort => 'QR స్కాన్';

  @override
  String get yourBusiness => 'మీ వ్యాపారం';

  @override
  String get businessAlreadyVerified => 'ఈ వ్యాపారం ఇప్పటికే ధృవీకరించబడింది!';

  @override
  String get switchBusinessAccount => 'వ్యాపార ఖాతాను మార్చండి';

  @override
  String get addBusiness => 'వ్యాపారాన్ని జోడించండి';

  @override
  String switchedActiveBusiness(String name) {
    return 'యాక్టివ్ వ్యాపారం $name కు మార్చబడింది';
  }

  @override
  String errorLoadingBusinesses(String error) {
    return 'వ్యాపారాలను లోడ్ చేయడంలో లోపం: $error';
  }

  @override
  String get addAnotherBusiness => 'మరొక వ్యాపారాన్ని జోడించండి';

  @override
  String get businessDocuments => 'వ్యాపార పత్రాలు';

  @override
  String get businessDocsSubtitle => 'వ్యాపార నమోదు & చిరునామా రుజువు';

  @override
  String get manageYourAccount => 'మీ ఖాతాను నిర్వహించండి';

  @override
  String get updateInfo => 'సమాచారాన్ని అప్‌డేట్ చేయండి';

  @override
  String get deleteAcc => 'ఖాతాను తొలగించండి';

  @override
  String get verifyYourBusinessBeta => 'మీ వ్యాపారాన్ని ధృవీకరించండి (బీటా)';

  @override
  String get viewSubscriptionBeta => 'సభ్యత్వాన్ని చూడండి (బీటా)';

  @override
  String get viewYourDocument => 'మీ పత్రాన్ని చూడండి';

  @override
  String get radiusLabel => 'వ్యాసార్థం:';

  @override
  String get radiusMax => '100km (గరిష్టం)';

  @override
  String get previewLabel => 'ప్రివ్యూ';

  @override
  String get closeShop => 'దుకాణాన్ని మూసివేయండి';

  @override
  String get openShop => 'దుకాణాన్ని తెరవండి';

  @override
  String couldNotOpenLink(String error, Object url) {
    return 'లింక్ తెరవలేకపోయాము: $url';
  }

  @override
  String connectWithName(String name) {
    return '$name తో కనెక్ట్ అవ్వండి';
  }

  @override
  String get connectWithUs => 'మాతో కనెక్ట్ అవ్వండి';

  @override
  String get officialVerifiedMerchant => 'అధికారిక ధృవీకరించబడిన వ్యాపారి ✓';

  @override
  String get unavailableLabel => 'అందుబాటులో లేదు';

  @override
  String get businessVerificationPending => 'వ్యాపార ధృవీకరణ పెండింగ్‌లో ఉంది';

  @override
  String get officialPremisesVerificationVideo =>
      'అధికారిక ప్రాంగణ ధృవీకరణ వీడియో';

  @override
  String get failedToPlayVerificationVideo =>
      'ధృవీకరణ వీడియో ప్లే చేయడం విఫలమైంది';

  @override
  String get verifiedPremisesIdentity =>
      'ధృవీకరించబడిన భౌతిక ప్రాంగణం & వ్యాపారి గుర్తింపు';

  @override
  String get createNewReceiptOrder => 'కొత్త రసీదు & ఆర్డర్ సృష్టించండి';

  @override
  String itemsCount(int count) {
    return '$count వస్తువులు';
  }

  @override
  String get deliverToCustomer => 'కస్టమర్‌కు డెలివరీ చేయండి:';

  @override
  String get deliveryAddressColon => 'డెలివరీ చిరునామా:';

  @override
  String get mapsShort => 'మ్యాప్స్';

  @override
  String get acceptOrderAction => 'ఆర్డర్ అంగీకరించండి 🟢';

  @override
  String get rejectOrderAction => 'ఆర్డర్ తిరస్కరించండి 🔴';

  @override
  String get confirmPaymentAction => 'చెల్లింపును నిర్ధారించండి 🟢';

  @override
  String get cancelOrderAction => 'ఆర్డర్ రద్దు చేయండి 🔴';

  @override
  String get markReadyAction => 'సిద్ధంగా గుర్తించండి 🟢';

  @override
  String get handedOverAction => 'అప్పగించబడింది 🟢';

  @override
  String get dispatchCourierAction => 'కొరియర్ / డిస్పాచ్ చేయండి 🟢';

  @override
  String get trackOrderAction => 'ఆర్డర్ ట్రాక్ చేయండి 🛵';

  @override
  String get cancelCourierAction => 'కొరియర్ రద్దు చేయండి 🔴';

  @override
  String get bookingCourierProgress =>
      'కొరియర్ బుక్ అవుతోంది / స్థితి అప్‌డేట్ అవుతోంది... ⏳';

  @override
  String get bookingCourierLabel => 'కొరియర్ బుక్ అవుతోంది... ⏳';

  @override
  String get markDeliveredAction => 'డెలివరీ అయినట్లు గుర్తించండి 🟢';

  @override
  String get createEditReceiptAction => 'రసీదు సృష్టించండి / సవరించండి 📄';

  @override
  String get payShopViaUpiAction =>
      'UPI (GPay/PhonePe/Paytm) ద్వారా దుకాణానికి చెల్లించండి ⚡';

  @override
  String get viewDownloadReceiptAction => 'రసీదు చూడండి / డౌన్‌లోడ్ చేయండి 📄';

  @override
  String get liveTrackDeliveryAction => 'డెలివరీని లైవ్ ట్రాక్ చేయండి 🛵';

  @override
  String get confirmParcelReceivedAction =>
      'పార్శిల్ అందినట్లు నిర్ధారించండి / డెలివరీ అయినట్లు గుర్తించండి ✅';

  @override
  String get cancelCourierTitle => 'కొరియర్ రద్దు చేయాలా?';

  @override
  String get cancelCourierConfirmBody =>
      'మీరు ఖచ్చితంగా ఈ కొరియర్ బుకింగ్‌ను రద్దు చేయాలనుకుంటున్నారా? ఇది కస్టమర్‌కు తెలియజేస్తుంది మరియు ఆర్డర్‌ను తిరిగి సిద్ధంగా ఉన్న స్థితికి మారుస్తుంది.';

  @override
  String get noKeepBooking => 'వద్దు, బుకింగ్ ఉంచండి';

  @override
  String get courierBookingCancelled => 'కొరియర్ బుకింగ్ రద్దు చేయబడింది ❌';

  @override
  String failedToCancelCourier(String error) {
    return 'కొరియర్ రద్దు చేయడం విఫలమైంది: $error';
  }

  @override
  String get yesCancelCourier => 'అవును, కొరియర్ రద్దు చేయండి';

  @override
  String couldNotOpenTrackingUrl(String url) {
    return 'ట్రాకింగ్ URL తెరవలేకపోయాము: $url';
  }

  @override
  String get liveTrackingUnavailable =>
      'లైవ్ ట్రాకింగ్ లింక్ ఇంకా అందుబాటులో లేదు. విక్రేతను సంప్రదించండి లేదా కొరియర్ పికప్ కోసం వేచి ఉండండి.';

  @override
  String get statusPaymentConfirmed => 'చెల్లింపు నిర్ధారించబడింది';

  @override
  String get statusDispatched => 'డిస్పాచ్ చేయబడింది';

  @override
  String get statusOutForDelivery => 'డెలివరీకి బయలుదేరింది';

  @override
  String get statusOrderCancelled => 'ఆర్డర్ రద్దు చేయబడింది';

  @override
  String get statusOrderRejectedByShop =>
      'దుకాణం ద్వారా ఆర్డర్ తిరస్కరించబడింది';

  @override
  String get stepPlaced => 'ఇవ్వబడింది';

  @override
  String get stepAccepted => 'అంగీకరించబడింది';

  @override
  String get stepPreparing => 'సిద్ధమవుతోంది';

  @override
  String get stepOnWay => 'మార్గంలో ఉంది';

  @override
  String get stepDelivered => 'డెలివరీ అయింది';

  @override
  String get catalogEmptyNotice => 'మీ దుకాణం కేటలాగ్‌లో ఇంకా ఉత్పత్తులు లేవు.';

  @override
  String get pickProductFromShop => 'మీ దుకాణం నుండి ఉత్పత్తిని ఎంచుకోండి';

  @override
  String couldNotLoadShopProducts(String error) {
    return 'దుకాణం ఉత్పత్తులను లోడ్ చేయలేకపోయాము: $error';
  }

  @override
  String enterItemNameIndex(int index) {
    return 'దయచేసి వస్తువు #$index పేరు నమోదు చేయండి';
  }

  @override
  String enterItemPricePositive(String name) {
    return 'దయచేసి \"$name\" కోసం ధర (> 0) నమోదు చేయండి';
  }

  @override
  String failedToCreateReceiptOrder(String error) {
    return 'రసీదు & ఆర్డర్ సృష్టించడం విఫలమైంది: $error';
  }

  @override
  String get noShopToCreateReceipt =>
      'రసీదు రూపొందించడానికి మీరు ముందుగా దుకాణాన్ని సృష్టించాలి.';

  @override
  String get createReceiptAndOrder => 'రసీదు & ఆర్డర్ సృష్టించండి';

  @override
  String get customerDetails => 'కస్టమర్ వివరాలు';

  @override
  String get customerNameRequired => 'కస్టమర్ పేరు *';

  @override
  String get enterCustomerName => 'కస్టమర్ పేరు నమోదు చేయండి';

  @override
  String get customerPhoneRequired => 'కస్టమర్ ఫోన్ నంబర్ *';

  @override
  String get enterValidPhone => 'చెల్లుబాటు అయ్యే ఫోన్ నంబర్ నమోదు చేయండి';

  @override
  String get counterPickup => 'కౌంటర్ / పికప్';

  @override
  String get homeDelivery => 'హోమ్ డెలివరీ';

  @override
  String get deliveryAddressRequired => 'డెలివరీ చిరునామా *';

  @override
  String get deliveryChargeOptional => 'డెలివరీ ఛార్జీ (₹) (ఐచ్ఛికం)';

  @override
  String get orderPaymentStatus => 'ఆర్డర్ / చెల్లింపు స్థితి';

  @override
  String get deliveredPaid => 'డెలివరీ / చెల్లింపు పూర్తయింది';

  @override
  String get acceptedPending => 'అంగీకరించబడింది / పెండింగ్';

  @override
  String get noteOptional => 'గమనిక (ఐచ్ఛికం)';

  @override
  String get itemsParticulars => 'వస్తువులు / వివరాలు';

  @override
  String get catalogBtn => 'కేటలాగ్';

  @override
  String itemIndexNameRequired(int index) {
    return 'వస్తువు #$index పేరు *';
  }

  @override
  String get unitPriceRequired => 'యూనిట్ ధర (₹) *';

  @override
  String subtotalItemsCount(int count) {
    return 'ఉప-మొత్తం ($count వస్తువులు)';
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
  String get grandTotal => 'మొత్తం నగదు';

  @override
  String get creatingOrderAndReceipt => 'ఆర్డర్ & రసీదు సృష్టించబడుతోంది...';

  @override
  String get createOrderAndGenerateReceipt =>
      'ఆర్డర్ సృష్టించి రసీదు రూపొందించండి';

  @override
  String get orderReceiptUpdated =>
      'ఆర్డర్ & రసీదు విజయవంతంగా అప్‌డేట్ చేయబడ్డాయి!';

  @override
  String failedToUpdateReceipt(String error) {
    return 'రసీదు అప్‌డేట్ చేయడం విఫలమైంది: $error';
  }

  @override
  String shareOrderReceiptFromShop(String id, String shop) {
    return '$shop నుండి ఆర్డర్ రసీదు #$id';
  }

  @override
  String shareOrderReceiptId(String id) {
    return 'ఆర్డర్ రసీదు #$id';
  }

  @override
  String couldNotShareReceipt(String error) {
    return 'రసీదు షేర్ చేయలేకపోయాము: $error';
  }

  @override
  String get editOrderAndReceipt => 'ఆర్డర్ & రసీదు సవరించండి';

  @override
  String get orderReceiptPreview => 'ఆర్డర్ రసీదు ప్రివ్యూ';

  @override
  String get orderReceipt => 'ఆర్డర్ రసీదు';

  @override
  String get editItemsDetailsTooltip => 'వస్తువులు / వివరాలు సవరించండి';

  @override
  String get shareDownloadReceiptTooltip => 'రసీదు షేర్ / డౌన్‌లోడ్ చేయండి';

  @override
  String get shareDownloadReceiptBtn => 'రసీదు షేర్ / డౌన్‌లోడ్ చేయండి';

  @override
  String get editOrderReceiptDetails => 'ఆర్డర్ & రసీదు వివరాలు సవరించండి';

  @override
  String get deliveryAddressOptional => 'డెలివరీ చిరునామా (ఐచ్ఛికం)';

  @override
  String get saveAndUpdateReceipt => 'సేవ్ చేసి రసీదు అప్‌డేట్ చేయండి';

  @override
  String get officialOrderReceipt => 'అధికారిక ఆర్డర్ రసీదు';

  @override
  String get phonePrefix => 'ఫోన్: ';

  @override
  String get shopQr => 'దుకాణం QR';

  @override
  String get orderIdPrefix => 'ఆర్డర్ ID: ';

  @override
  String get counterPickupUpper => 'కౌంటర్ / పికప్';

  @override
  String get homeDeliveryUpper => 'హోమ్ డెలివరీ';

  @override
  String get customerNameUpper => 'కస్టమర్ పేరు';

  @override
  String get customerPhoneUpper => 'కస్టమర్ ఫోన్';

  @override
  String get addressUpper => 'చిరునామా';

  @override
  String get particularsUpper => 'వివరాలు';

  @override
  String get qtyUpper => 'పరిమాణం';

  @override
  String get rateUpper => 'రేటు';

  @override
  String get amountUpper => 'మొత్తం';

  @override
  String get totalUpper => 'మొత్తం';

  @override
  String get rupeesInWordsPrefix => 'అక్షరాలలో రూపాయలు: ';

  @override
  String get notePrefix => 'గమనిక: ';

  @override
  String forShopUpper(String shop) {
    return '$shop తరపున';
  }

  @override
  String get authorizedSignature => 'అధికారిక సంతకం';

  @override
  String get orderPaymentTitle => 'ఆర్డర్ చెల్లింపు';

  @override
  String orderShopSubtitle(String id, String shop) {
    return 'ఆర్డర్ #$id • $shop';
  }

  @override
  String get shareQr => 'QR షేర్ చేయండి';

  @override
  String get downloadQr => 'QR డౌన్‌లోడ్ చేయండి';

  @override
  String get totalPayableUpper => 'చెల్లించవలసిన మొత్తం';

  @override
  String get noQrUploadedNotice =>
      'ఈ దుకాణదారుడు ఇంకా QR కోడ్‌ను అప్‌లోడ్ చేయలేదు.\nమీరు దిగువన ఉన్న వారి UPI ID ద్వారా చెల్లించవచ్చు.';

  @override
  String get scanAndPayAnyUpi =>
      'ఏదైనా UPI యాప్ (GPay, PhonePe, Paytm, BHIM) ద్వారా స్కాన్ చేసి చెల్లించండి';

  @override
  String get payViaUpiAppTitle =>
      'UPI యాప్ (GPay / PhonePe / Paytm) ద్వారా చెల్లించండి';

  @override
  String payViaSecondaryUpiWithId(String upi) {
    return 'ద్వితీయ UPI ($upi) ద్వారా చెల్లించండి';
  }

  @override
  String get payViaSecondaryUpi => 'ద్వితీయ UPI ద్వారా చెల్లించండి';

  @override
  String get primaryUpiId => 'ప్రాథమిక UPI ID';

  @override
  String get secondaryUpiId => 'ద్వితీయ UPI ID';

  @override
  String get shopPaymentNote => 'దుకాణం చెల్లింపు గమనిక';

  @override
  String get copied => 'కాపీ చేయబడింది';

  @override
  String copiedPasteUpi(String label) {
    return '$label కాపీ చేయబడింది! మీరు మీ UPI యాప్‌లో పేస్ట్ చేయవచ్చు.';
  }

  @override
  String get couldNotOpenPaymentApp =>
      'చెల్లింపు యాప్ స్వయంచాలకంగా తెరవబడలేదు. QR కోడ్‌ని ఉపయోగించండి లేదా UPI ID ని కాపీ చేయండి.';

  @override
  String get mainScannerQr => 'ప్రధాన స్కానర్ QR';

  @override
  String get scannerQr1TapFlip => 'స్కానర్ QR 1 (తిప్పడానికి నొక్కండి 🔄)';

  @override
  String get scannerQr2TapFlip => 'స్కానర్ QR 2 (తిప్పడానికి నొక్కండి 🔄)';

  @override
  String get noAddressStringProvided => 'చిరునామా ఏదీ అందించబడలేదు';

  @override
  String gpsCoordinatesValue(String coords) {
    return 'GPS కోఆర్డినేట్‌లు: $coords';
  }

  @override
  String get customTrackingLinkOptional =>
      'కస్టమ్ ట్రాకింగ్ లింక్ / URL (ఐచ్ఛికం)';

  @override
  String get customTrackingHint => 'ఉదా. Uber/Porter/Dunzo ట్రాకింగ్ లింక్...';

  @override
  String get driverPartnerName => 'డ్రైవర్ / భాగస్వామి పేరు';

  @override
  String get driverNameExample => 'ఉదా. రమేష్';

  @override
  String get driverPhoneNumber => 'డ్రైవర్ ఫోన్ నంబర్';

  @override
  String get statusMessageDeliveryNote => 'స్థితి సందేశం / డెలివరీ గమనిక';

  @override
  String get statusMessageExample =>
      'ఉదా. మార్గంలో ఉంది! అంచనా డెలివరీ 20 నిమిషాలు.';

  @override
  String get updatingStatusDots => 'స్థితి అప్‌డేట్ అవుతోంది...';

  @override
  String get liveDeliveryTrackingTitle => 'లైవ్ డెలివరీ ట్రాకింగ్ 🛵';

  @override
  String orderPartnerSubtitle(String id, String partner) {
    return 'ఆర్డర్: #$id • భాగస్వామి: $partner';
  }

  @override
  String statusWithColon(String status) {
    return 'స్థితి: $status';
  }

  @override
  String trackingIdEtaSubtitle(String id, String eta) {
    return 'ట్రాకింగ్ ID: $id • అంచనా సమయం: $eta';
  }

  @override
  String get storePickupLocation => 'స్టోర్ పికప్ స్థానం';

  @override
  String get customerDropoffDestination => 'కస్టమర్ డ్రాప్-ఆఫ్ గమ్యస్థానం';

  @override
  String get callAgent => 'ఏజెంట్‌కు కాల్ చేయండి';

  @override
  String get liveGpsMapSimulationActive =>
      'లైవ్ GPS మ్యాప్ సిమ్యులేషన్ యాక్టివ్ 📍';

  @override
  String get riderPositionBroadcast =>
      'రైడర్ స్థానం: లైవ్ GPS ప్రసారం యాక్టివ్';

  @override
  String get openExternalTrackingWebsite =>
      'బాహ్య డెలివరీ భాగస్వామి ట్రాకింగ్ వెబ్‌సైట్‌ను తెరవండి 🌐';

  @override
  String get defaultPartnerSelf => 'దుకాణం / స్వీయ-డెలివరీ';

  @override
  String get defaultRiderAgent => 'డెలివరీ ఏజెంట్';

  @override
  String get defaultDeliveryNote =>
      'ఆర్డర్ డిస్పాచ్ చేయబడింది మరియు డెలివరీకి బయలుదేరింది! 🛵';

  @override
  String get guidelinesRequiredError =>
      'కొనసాగే ముందు దయచేసి ధృవీకరణ మార్గదర్శకాలను అంగీకరించండి';

  @override
  String get paymentFailedCancelledError =>
      'చెల్లింపు విఫలమైంది లేదా రద్దు చేయబడింది';

  @override
  String get paymentInitFailedError => 'చెల్లింపు ప్రారంభించడం విఫలమైంది';

  @override
  String get documentUploadFailedError => 'పత్రం అప్‌లోడ్ విఫలమైంది';

  @override
  String get videoSubmissionFailedError => 'వీడియో సమర్పణ విఫలమైంది';

  @override
  String get tomorrowAt2Pm => 'రేపు మధ్యాహ్నం 2:00 గంటలకు';

  @override
  String get requestEnterpriseAppointment =>
      'ఎంటర్‌ప్రైజ్ అపాయింట్‌మెంట్ అభ్యర్థించండి';

  @override
  String get contactPersonNameRequired => 'సంప్రదింపు వ్యక్తి పేరు *';

  @override
  String get mobilePhoneRequired => 'మొబైల్ / ఫోన్ నంబర్ *';

  @override
  String get preferredMeetingDateTime => 'ప్రాధాన్య సమావేశ తేదీ & సమయం';

  @override
  String get businessSizeSpecialReq => 'వ్యాపార పరిమాణం & ప్రత్యేక అవసరాలు';

  @override
  String get enterpriseRequirementsHint =>
      'ఉదా. 5 స్టోర్ చైన్ ఇంటిగ్రేషన్, ERP సెటప్';

  @override
  String get fillNameAndPhoneError =>
      'దయచేసి మీ పేరు మరియు ఫోన్ నంబర్ నింపండి.';

  @override
  String get appointmentRequestedTitle => 'అపాయింట్‌మెంట్ అభ్యర్థించబడింది!';

  @override
  String get appointmentRequestedBody =>
      'మీ ఎంటర్‌ప్రైజ్ అపాయింట్‌మెంట్ అభ్యర్థన విజయవంతంగా సమర్పించబడింది. మా ఎంటర్‌ప్రైజ్ బృందం త్వరలో మిమ్మల్ని సంప్రదిస్తుంది.';

  @override
  String get submittingRequest => 'అభ్యర్థన సమర్పిస్తోంది...';

  @override
  String get submitAppointmentRequest =>
      'అపాయింట్‌మెంట్ అభ్యర్థనను సమర్పించండి';

  @override
  String get subscriptionPlans => 'సభ్యత్వ ప్లాన్‌లు';

  @override
  String get businessVerificationRequired => 'వ్యాపార ధృవీకరణ అవసరం 🛡️';

  @override
  String get verificationRequiredForSubDesc =>
      'సభ్యత్వ ప్లాన్‌ను కొనుగోలు చేయడానికి లేదా యాక్టివేట్ చేయడానికి ముందు మీ వ్యాపార గుర్తింపు అధికారికంగా ధృవీకరించబడాలి.';

  @override
  String get goToBusinessVerification => 'వ్యాపార ధృవీకరణకు వెళ్లండి';

  @override
  String get mostPopular => 'అత్యంత ప్రజాదరణ పొందినది';

  @override
  String get premiumPlan => 'ప్రీమియం ప్లాన్';

  @override
  String get perMonthSuffix => '/ నెల';

  @override
  String get planFeatureUnlimitedListings =>
      'అపరిమిత ఉత్పత్తి, సేవ & రీల్ జాబితాలు';

  @override
  String get planFeaturePriorityGps =>
      'ప్రాధాన్యత GPS శోధన & ధృవీకరించబడిన వ్యాపారి బ్యాడ్జ్';

  @override
  String get planFeatureAnalyticsOrders =>
      'అధునాతన అనలిటిక్స్ & నేరుగా కస్టమర్ ఆర్డర్లు';

  @override
  String get planFeaturePrioritySupport => '24/7 ప్రాధాన్యత మద్దతు';

  @override
  String get subscribePremiumBtn => '₹299.00 / నెలకు సభ్యత్వం పొందండి';

  @override
  String get enterpriseUpper => 'ఎంటర్‌ప్రైజ్';

  @override
  String get enterprisePlan => 'ఎంటర్‌ప్రైజ్ ప్లాన్';

  @override
  String get customMultiStorePricing => 'కస్టమ్ మల్టీ-స్టోర్ ధర';

  @override
  String get enterpriseFeatureMultiStore =>
      'మల్టీ-స్టోర్ & చైన్ వ్యాపార నిర్వహణ';

  @override
  String get enterpriseFeatureAccountManager =>
      'ప్రత్యేక ఖాతా మేనేజర్ & కస్టమ్ ఆన్‌బోర్డింగ్';

  @override
  String get enterpriseFeatureApiErp =>
      'కస్టమ్ API, ERP & బిల్లింగ్ సిస్టమ్ ఇంటిగ్రేషన్లు';

  @override
  String get enterpriseFeatureMarketing =>
      'అనుకూలీకరించిన మార్కెటింగ్ & స్థానిక ప్రచారాలు';

  @override
  String get businessVerificationTitle => 'వ్యాపార ధృవీకరణ';

  @override
  String businessIdPrefix(String id) {
    return 'వ్యాపార ID: $id';
  }

  @override
  String get unverifiedLabel => 'ధృవీకరించబడలేదు';

  @override
  String get selectVerificationPlan => 'ధృవీకరణ ప్లాన్‌ను ఎంచుకోండి';

  @override
  String get recommendedSave49 => 'సిఫార్సు చేయబడింది • ₹49 ఆదా చేయండి';

  @override
  String get verificationComboTitle => 'ధృవీకరణ + 1-నెల సభ్యత్వ కాంబో';

  @override
  String get verificationComboBullets =>
      '• అధికారిక ధృవీకరణ బ్యాడ్జ్ సమీక్ష\n• 1 నెల పూర్తి యాక్సెస్: అపరిమిత ఉత్పత్తులు, రీల్స్ & డెలివరీ\n• రీఫండ్ విధానం: రద్దు చేస్తే ₹250.00 వాపసు (₹149 ధృవీకరణ రుసుము ఉంచబడుతుంది)';

  @override
  String get verificationOnly => 'ధృవీకరణ మాత్రమే';

  @override
  String get verificationOnlyBullets =>
      '• ఒక-సారి ధృవీకరణ ప్రాసెసింగ్ రుసుము\n• ధృవీకరించబడిన బ్యాడ్జ్ కోసం అడ్మిన్ సమీక్ష\n• పూర్తిగా రీఫండ్ చేయబడదు';

  @override
  String get benefitsOfVerification => 'ధృవీకరణ ప్రయోజనాలు';

  @override
  String get benefitVerifiedStatusDesc =>
      'విజయవంతమైన అడ్మిన్ ఆమోదం తర్వాత అధికారిక ధృవీకరించబడిన వ్యాపారి హోదాను పొందండి.';

  @override
  String get benefitIdentityValidationTitle => 'గుర్తింపు & రుజువు ధృవీకరణ';

  @override
  String get benefitIdentityValidationDesc =>
      'మీ వ్యాపార నమోదు, చిరునామా రుజువు మరియు దుకాణం ప్రాంగణ వీడియోను ధృవీకరిస్తుంది.';

  @override
  String get benefitSubscriptionGrowthTitle => 'సభ్యత్వం & వృద్ధి';

  @override
  String get benefitSubscriptionGrowthDesc =>
      'అపరిమిత ఉత్పత్తులు, రీల్స్ మరియు డెలివరీ ఫీచర్లను అన్‌లాక్ చేయండి.';

  @override
  String get comboRefundPolicyTitle => 'కాంబో ఆఫర్ రీఫండ్ విధానం';

  @override
  String get nonRefundablePolicyTitle => 'రీఫండ్ చేయని విధానం';

  @override
  String get comboRefundPolicyDesc =>
      'మీరు సభ్యత్వ ప్లాన్‌ను రద్దు చేస్తే, మీ అసలు చెల్లింపు పద్ధతికి ₹250.00 వాపసు ఇవ్వబడుతుంది. ₹149 ధృవీకరణ ప్రాసెసింగ్ రుసుము రీఫండ్ చేయబడదు మరియు ఉంచబడుతుంది.';

  @override
  String get nonRefundablePolicyDesc =>
      'మీ ధృవీకరణ దరఖాస్తు తిరస్కరించబడినప్పటికీ ₹149 ధృవీకరణ రుసుము రీఫండ్ చేయబడదు. అడ్మిన్ సరిచేసిన రుజువును కోరితే, మీరు మళ్లీ చెల్లించకుండా తిరిగి సమర్పించవచ్చు.';

  @override
  String get verificationProcess => 'ధృవీకరణ ప్రక్రియ';

  @override
  String get verifStep1 => 'మార్గదర్శకాలను చదివి మీ ప్లాన్‌ను ఎంచుకోండి.';

  @override
  String get verifStep2Combo =>
      'Razorpay ద్వారా ₹399.00 (ధృవీకరణ + 1 నెల సభ్యత్వం) చెల్లించండి.';

  @override
  String get verifStep2Standard =>
      'Razorpay ద్వారా ₹149.00 ధృవీకరణ రుసుము చెల్లించండి.';

  @override
  String get verifStep3 =>
      'వ్యాపార పత్రాలను (GST/నమోదు/గుర్తింపు రుజువు) సమర్పించండి.';

  @override
  String get verifStep4 =>
      'పత్రాలు ఆమోదించబడిన తర్వాత, 15-30 సెకన్ల దుకాణం ప్రాంగణ వీడియోను అప్‌లోడ్ చేయండి.';

  @override
  String get verifStep5 =>
      'అడ్మిన్ సమీక్ష & అధికారిక వ్యాపార ధృవీకరణ బ్యాడ్జ్!';

  @override
  String get guidelinesCheckboxCombo =>
      'నేను మార్గదర్శకాలను చదివి అంగీకరిస్తున్నాను. సభ్యత్వాన్ని రద్దు చేస్తే ₹399 లో ₹250 వాపసు వస్తుందని, అయితే ₹149 ధృవీకరణ రుసుము రీఫండ్ కాదని నేను అర్థం చేసుకున్నాను.';

  @override
  String get guidelinesCheckboxStandard =>
      'నేను ధృవీకరణ మార్గదర్శకాలను చదివి అర్థం చేసుకున్నాను. నా దరఖాస్తు ఆమోదించబడకపోయినా ₹149 ధృవీకరణ రుసుము రీఫండ్ కాదని నేను అర్థం చేసుకున్నాను.';

  @override
  String get processingBillingTransaction =>
      'బిల్లింగ్ లావాదేవీ ప్రాసెస్ అవుతోంది...';

  @override
  String get pay399Continue => '₹399.00 చెల్లించి కొనసాగండి';

  @override
  String get pay149Continue => '₹149.00 చెల్లించి కొనసాగండి';

  @override
  String get paymentInitiationVerified => 'చెల్లింపు ప్రారంభం ధృవీకరించబడింది';

  @override
  String transactionIdLabel(String id) {
    return 'లావాదేవీ ID: $id';
  }

  @override
  String get createdStatus => 'సృష్టించబడింది';

  @override
  String gatewayOrderIdLabel(String id) {
    return 'గేట్‌వే ఆర్డర్ ID: $id';
  }

  @override
  String paymentInitiatedNextPhaseDesc(String amount) {
    return '₹$amount చెల్లింపు ప్రారంభించబడింది. తదుపరి ధృవీకరణ దశలో, మీరు అడ్మిన్ సమీక్ష కోసం మీ వ్యాపార పత్రాలు మరియు ప్రాంగణ వీడియో రుజువును సమర్పిస్తారు.';
  }

  @override
  String get continueToVerificationDashboard =>
      'ధృవీకరణ డాష్‌బోర్డ్‌కు కొనసాగండి';

  @override
  String get backToBusinessManagement => 'వ్యాపార నిర్వహణకు తిరిగి వెళ్లండి';

  @override
  String get docTypeBusinessReg => 'వ్యాపార నమోదు / లైసెన్స్';

  @override
  String get docTypeTaxCert => 'పన్ను / GST సర్టిఫికేట్';

  @override
  String get docTypeIdentityProof => 'ప్రభుత్వ గుర్తింపు రుజువు';

  @override
  String get docTypeAddressProof => 'వ్యాపార చిరునామా రుజువు';

  @override
  String get docTypeTradeLicense => 'ట్రేడ్ / FSSAI లైసెన్స్';

  @override
  String get docTypeOther => 'ఇతర సహాయక పత్రం';

  @override
  String get addBusinessDocument => 'వ్యాపార పత్రాన్ని జోడించండి';

  @override
  String get selectDocumentType => 'పత్రం రకాన్ని ఎంచుకోండి:';

  @override
  String get documentNameOptional => 'పత్రం పేరు (ఐచ్ఛికం)';

  @override
  String get documentNumberOptional => 'పత్రం నంబర్ / ID (ఐచ్ఛికం)';

  @override
  String get verificationDashboard => 'ధృవీకరణ డాష్‌బోర్డ్';

  @override
  String get refreshStatusTooltip => 'స్థితిని రిఫ్రెష్ చేయండి';

  @override
  String appIdPrefix(String id) {
    return 'దరఖాస్తు ID: $id';
  }

  @override
  String get step1VerificationFee => 'దశ 1: ధృవీకరణ రుసుము';

  @override
  String get oneTimeFee149 => '₹149.00 ఒక-సారి రుసుము';

  @override
  String get pay149UnlockDesc =>
      'వ్యాపార పత్రాల అప్‌లోడ్ మరియు ప్రాంగణ వీడియో ధృవీకరణను అన్‌లాక్ చేయడానికి ₹149 ప్రాసెసింగ్ రుసుమును చెల్లించండి.';

  @override
  String get pay149ViaRazorpay => 'Razorpay ద్వారా ₹149.00 చెల్లించండి';

  @override
  String get reviewerFeedback => 'సమీక్షకుల అభిప్రాయం';

  @override
  String get uploadingVerificationVideo =>
      'ధృవీకరణ వీడియో అప్‌లోడ్ అవుతోంది...';

  @override
  String get uploadingDocumentFile => 'పత్రం ఫైల్ అప్‌లోడ్ అవుతోంది...';

  @override
  String get step2BusinessDocuments => 'దశ 2: వ్యాపార పత్రాలు';

  @override
  String get addDocumentTooltip => 'పత్రం జోడించండి';

  @override
  String get step2LockedDesc =>
      'దశ 2 లాక్ చేయబడింది: పత్రాల అప్‌లోడ్‌లను అన్‌లాక్ చేయడానికి దశ 1 లో ₹149 ధృవీకరణ రుసుమును చెల్లించండి.';

  @override
  String get noDocumentsUploadedYet => 'ఇంకా పత్రాలు ఏవీ అప్‌లోడ్ చేయబడలేదు.';

  @override
  String get step3VerificationVideo => 'దశ 3: ప్రాంగణ వీడియో';

  @override
  String get verificationVideoUploaded => 'ప్రాంగణ వీడియో అప్‌లోడ్ చేయబడింది';

  @override
  String get recordSelectShopVideo =>
      '15-30 సెకన్ల దుకాణం వీడియోను రికార్డ్/ఎంచుకోండి';

  @override
  String get shopVideoInstructions =>
      'వీడియోలో మీ భౌతిక దుకాణం ముందు భాగం, దుకాణం పేరు బోర్డు మరియు యజమాని/ప్రాంగణాన్ని స్పష్టంగా చూపించండి.';

  @override
  String get step3LockedFeeDesc =>
      'దశ 3 లాక్ చేయబడింది: ముందుగా దశ 1 లో ₹149 ధృవీకరణ రుసుమును చెల్లించండి.';

  @override
  String get step3LockedDocsDesc =>
      'దశ 3 లాక్ చేయబడింది: పైన ఉన్న దశ 2 లో అవసరమైన వ్యాపార పత్రాలను అప్‌లోడ్ చేసి, వీడియో ధృవీకరణను అన్‌లాక్ చేయడానికి అడ్మిన్ ఆమోదం కోసం వేచి ఉండండి.';

  @override
  String get verificationCompleteApprovedDesc =>
      'ధృవీకరణ పూర్తయింది & ఆమోదించబడింది 🛡️ అదనపు వీడియో లేదా పత్రాల అప్‌లోడ్‌లు అవసరం లేదు.';

  @override
  String get videoSubmittedUnderReviewDesc =>
      'వీడియో సమర్పించబడింది మరియు అడ్మిన్ సమీక్షలో ఉంది. ధృవీకరించబడిన తర్వాత మీకు తెలియజేయబడుతుంది.';

  @override
  String get rerecordLiveShopVideo =>
      'లైవ్ దుకాణం వీడియోను మళ్లీ రికార్డ్ చేసి సమర్పించండి';

  @override
  String get record15to30sShopVideo =>
      '🎥 15-30 సెకన్ల లైవ్ దుకాణం వీడియోను రికార్డ్ చేయండి';

  @override
  String get verifStatusApprovedDesc =>
      'అభినందనలు! మీ వ్యాపార గుర్తింపు అధికారికంగా ధృవీకరించబడింది.';

  @override
  String get verifStatusRejectedDesc =>
      'మీ ధృవీకరణ అభ్యర్థన తిరస్కరించబడింది. దయచేసి దిగువన అభిప్రాయాన్ని చూడండి.';

  @override
  String get videoReuploadRequired => 'వీడియో తిరిగి అప్‌లోడ్ అవసరం';

  @override
  String get videoReuploadRequiredDesc =>
      'సమీక్షకుడు కొత్త ప్రాంగణ ధృవీకరణ వీడియోను అభ్యర్థించారు.';

  @override
  String get videoUnderAdminReview => 'వీడియో అడ్మిన్ సమీక్షలో ఉంది';

  @override
  String get videoUnderAdminReviewDesc =>
      'మీరు సమర్పించిన వీడియోను ప్రస్తుతం అడ్మిన్ ధృవీకరిస్తున్నారు.';

  @override
  String get videoSubmitted => 'వీడియో సమర్పించబడింది';

  @override
  String get videoSubmittedDesc =>
      'ప్రాంగణ వీడియో విజయవంతంగా సమర్పించబడింది. అడ్మిన్ సమీక్ష కోసం వేచి ఉంది.';

  @override
  String get uploadVerificationVideoTitle => 'ధృవీకరణ వీడియోను అప్‌లోడ్ చేయండి';

  @override
  String get uploadVerificationVideoDesc =>
      'దయచేసి దిగువన 15-30 సెకన్ల దుకాణం ప్రాంగణ వీడియోను రికార్డ్ చేసి సమర్పించండి.';

  @override
  String get verificationExpiredTitle => 'ధృవీకరణ గడువు ముగిసింది';

  @override
  String get verificationExpiredDesc =>
      'మీ ధృవీకరణ సెషన్ గడువు ముగిసింది. మళ్లీ ప్రారంభించడానికి దయచేసి రిఫ్రెష్ చేయండి.';

  @override
  String get verificationStarted => 'ధృవీకరణ ప్రారంభమైంది';

  @override
  String get verificationStartedDesc =>
      'ధృవీకరణ ప్రారంభమైంది. దిగువన మీ దుకాణం వీడియోను రికార్డ్ చేసి సమర్పించండి.';

  @override
  String typePrefix(String type) {
    return 'రకం: $type';
  }

  @override
  String rejectionReasonPrefix(String reason) {
    return 'తిరస్కరణ కారణం: $reason';
  }

  @override
  String get paymentInitiated => 'చెల్లింపు ప్రారంభించబడింది';

  @override
  String get paymentCompleted => 'చెల్లింపు పూర్తయింది';

  @override
  String get documentUploadRequired => 'పత్రం అప్‌లోడ్ అవసరం';

  @override
  String get documentUploaded => 'పత్రం అప్‌లోడ్ చేయబడింది';

  @override
  String get adminUnderReview => 'అడ్మిన్ సమీక్షలో';

  @override
  String get documentApproved => 'పత్రం ఆమోదించబడింది';

  @override
  String get trackerStep1Title => '1. ధృవీకరణ ప్రారంభమైంది';

  @override
  String get trackerStep1Sub => 'వ్యాపార గుర్తింపు ప్రక్రియ ప్రారంభించబడింది.';

  @override
  String get trackerStep2Title =>
      '2. రుసుము చెల్లించబడింది - పత్రాలు అప్‌లోడ్ చేయండి';

  @override
  String get trackerStep2Sub =>
      '₹149.00 చెల్లింపు పూర్తయింది. దశ 2 (పత్రాలు) అన్‌లాక్ అయింది.';

  @override
  String get trackerStep3Title => '3. పత్రాలు సమర్పించబడ్డాయి';

  @override
  String get trackerStep3Sub =>
      'పత్రాలు అప్‌లోడ్ చేయబడ్డాయి, అడ్మిన్ సమీక్ష & ఆమోదం కోసం వేచి ఉంది.';

  @override
  String get trackerStep4Title => '4. పత్రాలు ఆమోదించబడ్డాయి';

  @override
  String get trackerStep4Sub =>
      'పత్రాలు ఆమోదించబడ్డాయి! దశ 3 (వీడియో) అన్‌లాక్ అయింది.';

  @override
  String get trackerStep5Title => '5. వీడియో సమర్పించబడింది';

  @override
  String get trackerStep5Sub =>
      'దుకాణం ప్రాంగణ వీడియో సమర్పించబడింది, తుది అడ్మిన్ సమీక్షలో ఉంది.';

  @override
  String get trackerStep6Title => '6. వ్యాపారం ధృవీకరించబడింది';

  @override
  String get trackerStep6Sub =>
      'అధికారిక ధృవీకరించబడిన వ్యాపారి బ్యాడ్జ్ యాక్టివ్.';

  @override
  String get verificationProgress => 'ధృవీకరణ పురోగతి';

  @override
  String get rejectedFallbackDesc =>
      'అడ్మిన్ సమీక్ష ద్వారా ధృవీకరణ తిరస్కరించబడింది. దయచేసి మద్దతును సంప్రదించండి.';

  @override
  String get reuploadFallbackDesc =>
      'తిరిగి అప్‌లోడ్ అవసరం: దయచేసి కొత్త ప్రాంగణ వీడియోను రికార్డ్ చేసి సమర్పించండి.';

  @override
  String get expiredFallbackDesc =>
      'ధృవీకరణ సెషన్ గడువు ముగిసింది. ధృవీకరణను మళ్లీ ప్రారంభించడానికి దయచేసి రిఫ్రెష్ చేయండి.';

  @override
  String get youAreHere => 'మీరు ఇక్కడ ఉన్నారు';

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
    return 'గమనిక: గుర్తించిన జిల్లా \"$detectedDistrict\", కానీ మీరు \"$enteredDistrict\" నమోదు చేశారు. దయచేసి మ్యాప్‌లో సరిచూడండి.';
  }

  @override
  String get manageSocialMediaLinks => 'సోషల్ మీడియా లింక్‌లను నిర్వహించండి';

  @override
  String get refreshLiveLinks => 'లైవ్ లింక్‌లను రిఫ్రెష్ చేయండి';

  @override
  String get pleaseAddAtLeastOneSocialLink =>
      'సేవ్ చేయడానికి ముందు కనీసం ఒక సోషల్ మీడియా లింక్‌ను జోడించండి.';

  @override
  String pleaseEnterValidLinkForPlatform(String platform) {
    return '$platform కోసం చెల్లుబాటు అయ్యే లింక్‌ను నమోదు చేయండి. ఫీల్డ్ ఖాళీగా ఉండకూడదు.';
  }

  @override
  String get loginSessionExpired =>
      'మీ లాగిన్ సెషన్ గడువు ముగిసింది. మార్పులను సేవ్ చేయడానికి మళ్లీ లాగిన్ చేయండి.';

  @override
  String get addSocialLinksBannerText =>
      'గరిష్టంగా 5 సోషల్ మీడియా లేదా వెబ్‌సైట్ లింక్‌లను జోడించండి. మీ షాప్ పేజీ దిగువన అధికారిక లోగోలు చూపబడతాయి!';

  @override
  String get socialMediaLinksMax5 => 'సోషల్ మీడియా లింక్‌లు (గరిష్టం 5)';

  @override
  String socialLinksAddedCount(Object count) {
    return '$count/5 జోడించబడ్డాయి';
  }

  @override
  String get noSocialLinksAddedYet =>
      'ఇంకా సోషల్ మీడియా లింక్‌లు జోడించబడలేదు.\nప్రారంభించడానికి దిగువన ఉన్న \"+ సోషల్ లింక్ జోడించు\" ని నొక్కండి!';

  @override
  String get addSocialLinkBtn => '+ సోషల్ లింక్ జోడించు';

  @override
  String get savingChanges => 'మార్పులను సేవ్ చేస్తోంది...';

  @override
  String get saveSocialLinks => 'సోషల్ లింక్‌లను సేవ్ చేయండి';

  @override
  String get noBusinessRegisteredYet => 'ఇంకా ఏ వ్యాపారం నమోదు కాలేదు';

  @override
  String get storeStatus => 'స్టోర్ స్థితి';

  @override
  String get currentlyOpenAcceptingOrders =>
      'ప్రస్తుతం తెరిచి ఉంది & ఆర్డర్‌లను స్వీకరిస్తోంది';

  @override
  String get currentlyClosed => 'ప్రస్తుతం మూసివేయబడింది';

  @override
  String get shopQrCode => 'షాప్ QR కోడ్';

  @override
  String get manageSubscriptionPlans =>
      'సబ్‌స్క్రిప్షన్ ప్లాన్‌లను నిర్వహించండి';

  @override
  String get paymentMethodsAndQr => 'చెల్లింపు పద్ధతులు & QR';

  @override
  String get socialLinksSettings => 'సోషల్ లింక్స్ సెట్టింగ్‌లు';

  @override
  String get businessQrCode => 'బిజినెస్ QR కోడ్';

  @override
  String failedToShareQr(String error) {
    return 'QR ని షేర్ చేయడంలో విఫలమైంది: $error';
  }

  @override
  String get scanToViewBusinessProfile =>
      'వ్యాపార ప్రొఫైల్ & క్యాటలాగ్ చూడటానికి స్కాన్ చేయండి';

  @override
  String get poweredByDhondooTo => 'పవర్డ్ బై ధోండూ తో';

  @override
  String get shareQrCode => 'QR కోడ్‌ని షేర్ చేయండి';

  @override
  String get editProfileName => 'ప్రొఫైల్ పేరును సవరించండి';

  @override
  String get deploymentAndSystemVersion => 'డిప్లాయ్‌మెంట్ & సిస్టమ్ వెర్షన్';

  @override
  String get updateAvailable => 'అప్‌డేట్ అందుబాటులో ఉంది 🚀';

  @override
  String get newDeploymentVersionReady =>
      'కొత్త వెర్షన్ సిద్ధంగా ఉంది. తాజా ఫీచర్‌లను పొందడానికి ఇప్పుడే అప్‌డేట్ చేయండి.';

  @override
  String get checkForDeploymentUpdates =>
      'డిప్లాయ్‌మెంట్ అప్‌డేట్‌ల కోసం చూడండి';

  @override
  String get runningOlderCommitBuild => 'మీరు పాత బిల్డ్‌ని ఉపయోగిస్తున్నారు.';

  @override
  String get appRunningLatestDeployedBuild =>
      'మీ యాప్ తాజా బిల్డ్‌లో రన్ అవుతోంది.';

  @override
  String get helpSupportHub => 'సహాయం & మద్దతు కేంద్రం';

  @override
  String get howCanWeHelpYou => 'మేము మీకు ఎలా సహాయపడగలము?';

  @override
  String get helpHubSubtitle =>
      'మా సపోర్ట్ టీమ్‌ని సంప్రదించండి లేదా వీడియో గైడ్‌లను చూడండి.';

  @override
  String get directSupportChannels => 'నేరుగా మద్దతు మార్గాలు';

  @override
  String get officialVideoGuidesAndSocials =>
      'అధికారిక వీడియో గైడ్‌లు & సోషల్స్';

  @override
  String get whatsAppSupport => 'వాట్సాప్ సపోర్ట్';

  @override
  String get whatsAppSupportSub =>
      'వాట్సాప్‌లో మా సపోర్ట్ టీమ్‌తో నేరుగా చాట్ చేయండి';

  @override
  String get emailSupport => 'ఇమెయిల్ సపోర్ట్';

  @override
  String get emailSupportSub => 'dhondooto@gmail.com కి వివరంగా సందేశం పంపండి';

  @override
  String get youTubeChannelAndGuides => 'యూట్యూబ్ ఛానెల్ & గైడ్‌లు';

  @override
  String get youTubeChannelSub => 'వీడియో ట్యుటోరియల్స్ చూడండి';

  @override
  String get instagramHandle => 'ఇన్‌స్టాగ్రామ్ హ్యాండిల్';

  @override
  String get instagramHandleSub =>
      'అప్‌డేట్‌ల కోసం ఇన్‌స్టాగ్రామ్‌లో ఫాలో అవ్వండి (@whoami_amarjeet)';

  @override
  String get facebookPage => 'ఫేస్‌బుక్ పేజీ';

  @override
  String get facebookPageSub => 'మా ఫేస్‌బుక్ కమ్యూనిటీతో కనెక్ట్ అవ్వండి';

  @override
  String get merchantSubscriptions => 'మర్చంట్ సబ్‌స్క్రిప్షన్‌లు';

  @override
  String get merchantFeatureOnly => 'మర్చంట్ ఫీచర్ మాత్రమే';

  @override
  String get merchantFeatureOnlySub =>
      'పరిమితి లేకుండా ఉత్పత్తులు మరియు సేవలను పోస్ట్ చేయడానికి సబ్‌స్క్రిప్షన్ ప్లాన్‌లు అందుబాటులో ఉన్నాయి.';

  @override
  String get createBusinessRegisterShop =>
      'వ్యాపారాన్ని సృష్టించండి / షాప్‌ను నమోదు చేయండి';

  @override
  String get subscriptionActivatedTitle =>
      'సబ్‌స్క్రిప్షన్ యాక్టివేట్ చేయబడింది!';

  @override
  String get subscriptionActivatedContent =>
      'మీ చెల్లింపు పూర్తయింది మరియు మీ సబ్‌స్క్రిప్షన్ ప్రస్తుతం యాక్టివ్‌గా ఉంది.';

  @override
  String get paymentNotProcessed => 'చెల్లింపు ప్రాసెస్ కాలేదు';

  @override
  String get unlimitedSubscriptionPlans =>
      'పరిమితి లేని సబ్‌స్క్రిప్షన్ ప్లాన్‌లు';

  @override
  String get unableToFetchPlanPrices =>
      'సర్వర్ నుండి ధరలను పొందలేకపోయాము. దయచేసి తర్వాత మళ్లీ ప్రయత్నించండి.';

  @override
  String get officialVerifiedAccountSubInfo =>
      'అధికారికంగా ధృవీకరించబడిన ఖాతా: పరిమితి లేని క్రియేషన్.';

  @override
  String get unverifiedAccountSubInfo =>
      'ధృవీకరించబడని ఖాతా: ఉచిత పరిమితులకు మించి పోస్ట్ చేయడానికి క్రింద సబ్‌స్క్రైబ్ చేయండి!';

  @override
  String get dailyPass24Hours => 'డైలీ పాస్ • 24 గంటలు అన్‌లిమిటెడ్';

  @override
  String get dailyAccessPass => 'డైలీ యాక్సెస్ పాస్';

  @override
  String get perDay => '/ రోజుకి';

  @override
  String get dailyPassFeature1 =>
      '24 గంటల అన్‌లిమిటెడ్ ప్రొడక్ట్, సర్వీస్ & రీల్ పోస్టింగ్';

  @override
  String get dailyPassFeature2 => 'వెంటనే ఉచిత పరిమితులకు మించి పోస్ట్ చేయండి';

  @override
  String get dailyPassFeature3 => 'ఎటువంటి దీర్ఘకాలిక కమిట్‌మెంట్ అవసరం లేదు';

  @override
  String subscriptionActiveUntil(String date) {
    return 'సబ్‌స్క్రిప్షన్ యాక్టివ్‌గా ఉంది ($date వరకు)';
  }

  @override
  String payAndActivateDailyPass(String price) {
    return 'డైలీ పాస్ చెల్లించి యాక్టివేట్ చేయండి (₹$price / రోజు)';
  }

  @override
  String get mostPopularBestValue => 'చాలా ప్రాచుర్యం పొందినది • ఉత్తమ విలువ';

  @override
  String get monthlySubscription => 'నెలవారీ సబ్‌స్క్రిప్షన్';

  @override
  String get perMonth => '/ నెలకి';

  @override
  String get monthlyPassFeature1 =>
      '30 రోజుల అన్‌లిమిటెడ్ ప్రొడక్ట్, సర్వీస్ & రీల్ పోస్టింగ్';

  @override
  String get monthlyPassFeature2 => '30 రోజులు పరిమితి లేకుండా సృష్టించండి';

  @override
  String get monthlyPassFeature3 => 'ప్రాధాన్యతా GPS శోధన & ఫీడ్ స్థానం';

  @override
  String get monthlyPassFeature4 => 'నేరుగా కస్టమర్ ఆర్డర్ నిర్వహణ';

  @override
  String payAndSubscribeMonthly(String price) {
    return 'నెలవారీ ₹$price చెల్లించి సబ్‌స్క్రైబ్ చేయండి';
  }

  @override
  String get unlimitedPlanBenefits => 'అన్‌లిమిటెడ్ ప్లాన్ ప్రయోజనాలు';

  @override
  String get unlimitedProductCreation => 'పరిమితి లేని ఉత్పత్తుల సృష్టి';

  @override
  String get unlimitedProductCreationSub =>
      'మీ షాప్‌లో పరిమితి లేకుండా ఉత్పత్తులను జోడించండి.';

  @override
  String get unlimitedServiceCreation => 'పరిమితి లేని సేవలు';

  @override
  String get unlimitedServiceCreationSub =>
      'కస్టమర్లకు పరిమితి లేకుండా సేవలను అందించండి.';

  @override
  String get unlimitedReelPosting => 'పరిమితి లేని రీల్స్ పోస్టింగ్';

  @override
  String get unlimitedReelPostingSub =>
      'కస్టమర్‌లను ఆకట్టుకోవడానికి వీడియో రీల్స్ పోస్ట్ చేయండి.';

  @override
  String get unlimitedOrderCreation => 'పరిమితి లేని ఆర్డర్‌లు';

  @override
  String get unlimitedOrderCreationSub =>
      'కస్టమర్ ఆర్డర్‌లను సులభంగా నిర్వహించండి.';

  @override
  String get unlimitedReceiptCreation => 'పరిమితి లేని రసీదులు';

  @override
  String get unlimitedReceiptCreationSub =>
      'GST/డిజిటల్ రసీదులను సృష్టించండి & షేర్ చేయండి.';

  @override
  String get officialVerificationBadge => 'అధికారిక ధృవీకరణ';

  @override
  String get businessVerificationPlan => 'వ్యాపార ధృవీకరణ ప్లాన్';

  @override
  String get officialVerificationFeatures =>
      '• అధికారిక వెరిఫైడ్ బ్యాడ్జ్ సమీక్ష\n• గుర్తింపు, GST/పత్రం & వీడియో పరిశీలన\n• ఒకేసారి చెల్లించే ధృవీకరణ రుసుము';

  @override
  String get verifiedBusinessStatusSub =>
      'అడ్మిన్ ఆమోదం పొందిన తర్వాత అధికారిక వ్యాపారి హోదా పొందండి.';

  @override
  String get identityEvidenceValidation => 'గుర్తింపు & సాక్ష్యాల పరిశీలన';

  @override
  String get identityEvidenceValidationSub =>
      'మీ వ్యాపార నమోదు మరియు షాప్ వీడియోను పరిశీలిస్తుంది.';

  @override
  String get trustCustomerConversion => 'నమ్మకం & కస్టమర్ కన్వర్షన్';

  @override
  String get trustCustomerConversionSub =>
      'GPS శోధనలో కస్టమర్ల నమ్మకాన్ని పొందండి.';

  @override
  String get verificationProcessingPolicy => 'ధృవీకరణ ప్రాసెసింగ్ విధానం';

  @override
  String verificationPolicySub(String price) {
    return '₹$price ధృవీకరణ రుసుము పరిశీలన కోసం ఉపయోగించబడుతుంది. అడ్మిన్ కోరితే అదనపు ఛార్జీ లేకుండా పత్రాలను మళ్లీ సమర్పించవచ్చు.';
  }

  @override
  String get verificationProcessTitle => 'ధృవీకరణ ప్రక్రియ';

  @override
  String get verificationStep1 => 'మార్గదర్శకాలను సమీక్షించండి.';

  @override
  String verificationStep2(String price) {
    return 'Razorpay ద్వారా ₹$price ప్రాసెసింగ్ రుసుము చెల్లించండి.';
  }

  @override
  String get verificationStep3 =>
      'వ్యాపార పత్రాలను సమర్పించండి (GST/ID ప్రూఫ్).';

  @override
  String get verificationStep4 =>
      'పత్రాలు ఆమోదించబడిన తర్వాత 15-30 సెకన్ల షాప్ వీడియో అప్‌లోడ్ చేయండి.';

  @override
  String get verificationStep5 =>
      'అడ్మిన్ పరిశీలన & అధికారిక వెరిఫైడ్ బ్యాడ్జ్!';

  @override
  String get verificationGuidelinesAgreement =>
      'నేను ధృవీకరణ మార్గదర్శకాలను చదివాను మరియు అంగీకరిస్తున్నాను.';

  @override
  String payAndContinueVerification(String price) {
    return '₹$price చెల్లించి కొనసాగించండి';
  }

  @override
  String get unverifiedBadge => 'ధృవీకరించబడలేదు';

  @override
  String get upgradePlan => 'ప్లాన్ అప్‌గ్రేడ్ చేయండి ⚡';

  @override
  String get checkoutOrder => 'చెక్‌అవుట్ ఆర్డర్';

  @override
  String get selfPickup => 'సెల్ఫ్-పికప్ 🏪';

  @override
  String get selfPickupSelectedSub =>
      'సెల్ఫ్-పికప్ ఎంచుకోబడింది: ఆర్డర్ సేకరించడానికి నేరుగా స్టోర్‌ను సందర్శించండి. డెలివరీ ఛార్జీ లేదు! 🏪';

  @override
  String get confirmAndPlaceOrder => 'ఆర్డర్‌ను నిర్ధారించండి & నిలపండి 🚗💨';

  @override
  String get placePickupOrder => 'పికప్ ఆర్డర్ ఇవ్వండి 🏪';

  @override
  String get createNewReceiptAndOrder => 'కొత్త రసీదు & ఆర్డర్ సృష్టించండి';

  @override
  String get orderItems => 'ఆర్డర్ ఐటెమ్‌లు';

  @override
  String get deliveryAddressLabel => 'డెలివరీ చిరునామా:';

  @override
  String get maps => 'మ్యాప్స్';

  @override
  String get acceptOrder => 'ఆర్డర్ అంగీకరించు 🟢';

  @override
  String get rejectOrder => 'ఆర్డర్ తిరస్కరించు 🔴';

  @override
  String get confirmPayment => 'చెల్లింపు నిర్ధారించు 🟢';

  @override
  String get cancelOrder => 'ఆర్డర్ రద్దు చేయి 🔴';

  @override
  String get markReady => 'రెడీగా మార్క్ చేయి 🟢';

  @override
  String get confirmParcelReceived => 'పార్శిల్ అందింది అని నిర్ధారించు ✅';

  @override
  String get noQrCodeOrUpiUploaded =>
      'షాప్ వారు ఇంకా QR కోడ్ లేదా UPI ID అప్‌లోడ్ చేయలేదు.\nదయచేసి నేరుగా చెల్లించండి.';

  @override
  String get scanAndPayWithUpiApps =>
      'ఏదైనా UPI యాప్ ద్వారా స్కాన్ చేసి చెల్లించండి (GPay, PhonePe, Paytm, BHIM)';

  @override
  String get amountQr => 'అమౌంట్ QR';

  @override
  String get pleaseUpdateUpiDetailsFirst =>
      'కస్టమ్ అమౌంట్ QR సృష్టించే ముందు దయచేసి మీ UPI వివరాలను అప్‌డేట్ చేయండి.';

  @override
  String get updateUpi => 'UPI అప్‌డేట్ చేయి';

  @override
  String get generateAmountQr => 'అమౌంట్ QR సృష్టించు';

  @override
  String get enterCustomPayableAmount =>
      'చెల్లించాల్సిన మొత్తం (₹) నమోదు చేయండి. దీని ద్వారా కస్టమర్ UPI యాప్‌లో మొత్తం ఆటో-పాప్యులేట్ అవుతుంది.';

  @override
  String get payableAmountRupees => 'చెల్లించాల్సిన మొత్తం (₹)';

  @override
  String get generateQrCode => 'QR కోడ్ సృష్టించు';

  @override
  String deleteSelectedMessagesConfirm(Object count) {
    return 'ఎంచుకున్న $count సందేశాలను ఖచ్చితంగా తొలగించాలనుకుంటున్నారా?';
  }

  @override
  String deletedMessagesSuccess(Object count) {
    return '$count సందేశాలు విజయవంతంగా తొలగించబడ్డాయి!';
  }

  @override
  String selectedCount(Object count) {
    return '$count ఎంచుకోబడ్డాయి';
  }

  @override
  String get copySelectedMessages => 'ఎంచుకున్న సందేశాలను కాపీ చేయండి';

  @override
  String get deleteSelectedMessages => 'ఎంచుకున్న సందేశాలను తొలగించండి';

  @override
  String get selectMessages => 'సందేశాలను ఎంచుకోండి';

  @override
  String get statusUpdate => 'స్టేటస్ అప్‌డేట్';

  @override
  String customPaymentAmount(String amount) {
    return 'కస్టమ్ చెల్లింపు • ₹$amount';
  }

  @override
  String get deleteShop => 'షాప్‌ను తొలగించు';

  @override
  String get subtotal => 'సబ్‌టోటల్';

  @override
  String get deliveryFee => 'డెలివరీ రుసుము';

  @override
  String get billedTo => 'బిల్‌ను పంపినవారు';

  @override
  String get priceHeader => 'ధర';

  @override
  String get totalHeader => 'మొత్తం';

  @override
  String get qtyHeader => 'పరిమాణం';

  @override
  String get receiptNo => 'రసీదు సంఖ్య:';

  @override
  String get fulfillmentLabel => 'నెరవేర్పు:';

  @override
  String get notesLabel => 'గమనికలు:';

  @override
  String get dynamicGeneratedQrPreview => 'డైనమిక్‌గా సృష్టించబడిన QR ప్రివ్యూ';

  @override
  String get pleaseEnterValidUpiFirst =>
      'దయచేసి ముందుగా చెల్లుబాటు అయ్యే UPI IDని నమోదు చేయండి.';

  @override
  String get refreshQrCode => 'QR కోడ్‌ను రిఫ్రెష్ చేయండి';

  @override
  String get gotIt => 'అర్థమైంది';

  @override
  String get openingTime => 'తెరిచే సమయం';

  @override
  String get closingTime => 'మూసివేసే సమయం';

  @override
  String get acceptingCustomerOrders => 'కస్టమర్ ఆర్డర్‌లను స్వీకరిస్తోంది';

  @override
  String get turnOnAcceptOrdersSub =>
      'యాప్ ద్వారా ఆర్డర్‌లను స్వీకరించడానికి ఆన్ చేయండి.';

  @override
  String get autoOperationalStatus => 'ఆటో కార్యాచరణ స్థితి';

  @override
  String get openNow => 'ఇప్పుడు తెరిచి ఉంది';

  @override
  String get visitStorefront => 'స్టోర్‌ఫ్రంట్‌ను సందర్శించండి';

  @override
  String get removeLogo => 'లోగోను తీసివేయండి';

  @override
  String get stockAvailabilityStatus => 'స్టాక్ లభ్యత స్థితి';

  @override
  String get qualityTier => 'క్వాలిటీ టైర్';

  @override
  String get displayBadge => 'డిస్‌ప్లే బ్యాడ్జ్';

  @override
  String get suggestionTag => 'సలహా ట్యాగ్';

  @override
  String get customDurationClock => 'కస్టమ్ వ్యవధి గడియారం';

  @override
  String get setDuration => 'వ్యవధిని సెట్ చేయండి';

  @override
  String get setCustomTimeRequired => 'ఈ సేవకు అవసరమైన సమయాన్ని సెట్ చేయండి:';

  @override
  String get deleteStatusTitle => 'స్టేటస్‌ను తొలగించాలా?';

  @override
  String get deleteStatusConfirm =>
      'మీరు మీ లైవ్ స్టేటస్‌ను ఖచ్చితంగా తీసివేయాలనుకుంటున్నారా?';

  @override
  String get dailyStatusRemoved => 'రోజువారీ స్టేటస్ తీసివేయబడింది';

  @override
  String get applyTextToCanvas => 'క్యాన్వాస్‌కు వచనాన్ని వర్తించండి';

  @override
  String get fontStyle => 'ఫాంట్ శైలి:';

  @override
  String get textColor => 'వచనం రంగు:';

  @override
  String get textBackgroundTag => 'వచనం నేపథ్య ట్యాగ్:';

  @override
  String get pleaseEnterStatusOrPhoto =>
      'దయచేసి స్టేటస్ వచనాన్ని నమోదు చేయండి లేదా ఫోటోను జోడించండి';

  @override
  String get dailyStatusPublished =>
      'రోజువారీ స్టేటస్ ప్రచురించబడింది! యానిమేటెడ్ రింగ్ యాక్టివేట్ చేయబడింది.';
}
