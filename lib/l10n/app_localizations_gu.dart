// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Gujarati (`gu`).
class AppLocalizationsGu extends AppLocalizations {
  AppLocalizationsGu([String locale = 'gu']) : super(locale);

  @override
  String get otp => 'OTP';

  @override
  String get today => 'આજે';

  @override
  String get yesterday => 'ગઈકાલે';

  @override
  String get buyProduct => 'પ્રોડક્ટ ખરીદો';

  @override
  String get bookService => 'સેવા બુક કરો';

  @override
  String get justNow => 'હમણાં જ';

  @override
  String mAgo(int count) {
    return '$count મિનિટ પહેલા';
  }

  @override
  String hAgo(int count) {
    return '$count કલાક પહેલા';
  }

  @override
  String get buyNow => 'હમણાં ખરીદો';

  @override
  String get watchNow => 'હમણાં જુઓ';

  @override
  String get trackOrder => 'ઓર્ડર ટ્રેક કરો';

  @override
  String get dismiss => 'દૂર કરો';

  @override
  String get login => 'લોગિન';

  @override
  String get logout => 'લોગઆઉટ';

  @override
  String get save => 'સાચવો';

  @override
  String saveSomething(String name) {
    return '$name સાચવો';
  }

  @override
  String get search => 'શોધો';

  @override
  String get home => 'હોમ';

  @override
  String get settings => 'સેટિંગ્સ';

  @override
  String get notifications => 'સૂચનાઓ';

  @override
  String get profile => 'પ્રોફાઇલ';

  @override
  String get followers => 'ફોલોઅર્સ';

  @override
  String get following => 'ફોલોઇંગ';

  @override
  String get follow => 'ફોલો';

  @override
  String get viewShop => 'દુકાન જુઓ';

  @override
  String get addProduct => 'પ્રોડક્ટ ઉમેરો';

  @override
  String get editProduct => 'પ્રોડક્ટ સંપાદિત કરો';

  @override
  String get addReel => 'રીલ ઉમેરો';

  @override
  String get editReel => 'રીલ સંપાદિત કરો';

  @override
  String get addService => 'સેવા ઉમેરો';

  @override
  String get editService => 'સેવા સંપાદિત કરો';

  @override
  String get chat => 'ચેટ';

  @override
  String get orders => 'ઓર્ડર્સ';

  @override
  String get dashboard => 'ડેશબોર્ડ';

  @override
  String get reels => 'રીલ્સ';

  @override
  String get services => 'સેવાઓ';

  @override
  String get products => 'પ્રોડક્ટ્સ';

  @override
  String get shops => 'દુકાનો';

  @override
  String get electronics => 'ઇલેક્ટ્રોનિક્સ';

  @override
  String get groceries => 'કરિયાણું';

  @override
  String get vegetables => 'શાકભાજી';

  @override
  String get fruits => 'ફળો';

  @override
  String get dairy => 'ડેરી';

  @override
  String get bakery => 'બેકરી';

  @override
  String get medicines => 'દવાઓ';

  @override
  String get fashion => 'ફેશન';

  @override
  String get homeAppliances => 'ઘરગથ્થુ ઉપકરણો';

  @override
  String get repairs => 'રિપેરિંગ';

  @override
  String get cancel => 'રદ કરો';

  @override
  String get delete => 'ડિલીટ';

  @override
  String get copy => 'કોપી';

  @override
  String get retry => 'ફરી પ્રયાસ કરો';

  @override
  String get loading => 'લોડ થઈ રહ્યું છે...';

  @override
  String get pleaseWait => 'કૃપા કરીને રાહ જુઓ';

  @override
  String get fetchingData => 'ડેટા મેળવી રહ્યો છે...';

  @override
  String get processing => 'પ્રોસેસિંગ થઈ રહ્યું છે...';

  @override
  String get uploading => 'અપલોડ થઈ રહ્યું છે...';

  @override
  String get downloading => 'ડાઉનલોડ થઈ રહ્યું છે...';

  @override
  String get searching => 'શોધાઈ રહ્યું છે...';

  @override
  String get creatingShop => 'દુકાન બનાવી રહ્યા છે...';

  @override
  String get creatingProduct => 'પ્રોડક્ટ બનાવી રહ્યા છે...';

  @override
  String get saving => 'સાચવી રહ્યા છે...';

  @override
  String get updating => 'અપડેટ કરી રહ્યા છે...';

  @override
  String get deleting => 'ડિલીટ કરી રહ્યા છે...';

  @override
  String get noDataFound => 'કોઈ ડેટા મળ્યો નથી';

  @override
  String get somethingWentWrong => 'કંઈક ખોટું થયું છે';

  @override
  String get successfullyUpdated => 'સફળતાપૂર્વક અપડેટ થયું';

  @override
  String hello(String name) {
    return 'નમસ્તે $name';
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
      other: '$countString ફોલોઅર્સ',
      one: '1 ફોલોઅર',
      zero: 'કોઈ ફોલોઅર્સ નથી',
    );
    return '$_temp0';
  }

  @override
  String get productName => 'પ્રોડક્ટનું નામ';

  @override
  String get quantity => 'જથ્થો';

  @override
  String get unit => 'એકમ';

  @override
  String get username => 'વપરાશકર્તા નામ';

  @override
  String get email => 'ઇમેઇલ';

  @override
  String get password => 'પાસવર્ડ';

  @override
  String get confirmPassword => 'પાસવર્ડની પુષ્ટિ કરો';

  @override
  String get createAccount => 'ખાતું બનાવો';

  @override
  String get alreadyHaveAccount => 'પહેલેથી જ ખાતું છે? સાઇન ઇન કરો';

  @override
  String get verification => 'ચકાસણી';

  @override
  String get registration => 'નોંધણી';

  @override
  String get otpSent => 'OTP ઇમેઇલ પર મોકલવામાં આવ્યો છે';

  @override
  String get verify => 'ચકાસો';

  @override
  String get editDetails => 'વિગતો સંપાદિત કરો';

  @override
  String get forgotPassword => 'પાસવર્ડ ભૂલી ગયા છો?';

  @override
  String get sendResetCode => 'રીસેટ કોડ મોકલો';

  @override
  String get otpCode => 'OTP કોડ';

  @override
  String get selectLanguage => 'ભાષા પસંદ કરો';

  @override
  String get shoppingCart => 'શોપિંગ કાર્ટ';

  @override
  String get startShopping => 'ખરીદી શરૂ કરો';

  @override
  String get totalAmount => 'કુલ રકમ';

  @override
  String get deliveryAddress => 'ડિલિવરી સરનામું';

  @override
  String get placeOrder => 'ઓર્ડર આપો';

  @override
  String get clearCart => 'કાર્ટ સાફ કરો';

  @override
  String get createShoppingList => 'શોપિંગ લિસ્ટ બનાવો';

  @override
  String get manualEntry => 'મેન્યુઅલ એન્ટ્રી';

  @override
  String get qty => 'જથ્થો';

  @override
  String get addItem => 'વસ્તુ ઉમેરો';

  @override
  String get editItem => 'વસ્તુ સંપાદિત કરો';

  @override
  String get update => 'અપડેટ કરો';

  @override
  String get viewProfile => 'પ્રોફાઇલ જુઓ';

  @override
  String get blockUser => 'વપરાશકર્તાને બ્લોક કરો';

  @override
  String get clearChat => 'ચેટ સાફ કરો';

  @override
  String get savedMessages => 'સાચવેલા સંદેશા';

  @override
  String get galleryVideo => 'ગેલેરી વિડિઓ';

  @override
  String get galleryImageTest => 'ગેલેરી ઇમેજ ટેસ્ટ';

  @override
  String get cloudinaryUploadTest => 'Cloudinary અપલોડ ટેસ્ટ';

  @override
  String get cropImage => 'છબી ક્રોપ કરો';

  @override
  String get sessionExpired => 'સત્ર સમાપ્ત થઈ ગયું છે';

  @override
  String get appRecovery => 'એપ્લિકેશન પુનઃપ્રાપ્તિ';

  @override
  String get nearbyLocation => 'નજીકનું સ્થાન';

  @override
  String get refreshFeed => 'ફીડ રિફ્રેશ કરો';

  @override
  String get retryNow => 'અત્યારે ફરી પ્રયાસ કરો';

  @override
  String get notificationOrder => 'ઓર્ડર';

  @override
  String get notificationChat => 'ચેટ';

  @override
  String get notificationShop => 'દુકાન';

  @override
  String get notificationProduct => 'પ્રોડક્ટ';

  @override
  String get notificationReel => 'રીલ';

  @override
  String get notificationService => 'સેવા';

  @override
  String notificationFollow(String name) {
    return '$name એ તમને ફોલો કરવાનું શરૂ કર્યું';
  }

  @override
  String get notificationAdmin => 'એડમિન';

  @override
  String get notificationSystem => 'સિસ્ટમ';

  @override
  String get notificationPromotion => 'પ્રમોશન';

  @override
  String get notificationShopCreated => 'દુકાન બનાવવામાં આવી';

  @override
  String get notificationShopOpened => 'દુકાન ખોલવામાં આવી';

  @override
  String get notificationShopClosed => 'દુકાન બંધ કરવામાં આવી';

  @override
  String get notificationProductHidden => 'ઉત્પાદન છુપાવેલ છે';

  @override
  String get notificationProductOutOfStock => 'સ્ટોક સમાપ્ત';

  @override
  String get notificationProductBackInStock => 'ફરી સ્ટોકમાં ઉપલબ્ધ';

  @override
  String get notificationNewService => 'નવી સેવા';

  @override
  String get notificationServiceUnavailable => 'સેવા અનુપલબ્ધ છે';

  @override
  String get notificationServiceAvailable => 'સેવા ઉપલબ્ધ છે';

  @override
  String get notificationNewReel => 'નવી રીલ';

  @override
  String get notificationReelFeatured => 'રીલ ફીચર કરવામાં આવી';

  @override
  String get notificationReelUpdated => 'રીલ અપડેટ કરવામાં આવી';

  @override
  String get notificationChatMessage => 'નવો સંદેશ';

  @override
  String get notificationChatSharedShop => 'દુકાન શેર કરી';

  @override
  String get notificationChatSharedProduct => 'પ્રોડક્ટ શેર કરી';

  @override
  String get notificationChatSharedService => 'સેવા શેર કરી';

  @override
  String get notificationChatSharedReel => 'રીલ શેર કરી';

  @override
  String get notificationOrderCreated => 'ઓર્ડર અપાયો';

  @override
  String get notificationOrderAccepted => 'ઓર્ડર સ્વીકારવામાં આવ્યો';

  @override
  String get notificationOrderCompleted => 'ઓર્ડર પૂર્ણ થયો';

  @override
  String get notificationOrderCancelled => 'ઓર્ડર રદ કરવામાં આવ્યો છે';

  @override
  String notificationNewProductMessage(String productName, String price) {
    return '$productName @ ₹$price';
  }

  @override
  String get loginFailed => 'લોગિન નિષ્ફળ ગયું';

  @override
  String get registrationFailed => 'નોંધણી નિષ્ફળ ગઈ';

  @override
  String get required => 'જરૂરી';

  @override
  String get invalid => 'અમાન્ય';

  @override
  String get min8Chars => 'ઓછામાં ઓછા 8 અક્ષર';

  @override
  String get cartEmpty => 'તમારી કાર્ટ ખાલી છે';

  @override
  String get shop => 'દુકાન';

  @override
  String get addNote => 'નોંધ ઉમેરો (વૈકલ્પિક)';

  @override
  String get orderPlacedSuccess => 'ઓર્ડર સફળતાપૂર્વક અપાયો!';

  @override
  String get orderFailed => 'ઓર્ડર આપવામાં નિષ્ફળતા';

  @override
  String get enterAddress => 'કૃપા કરીને ડિલિવરી સરનામું દાખલ કરો';

  @override
  String get changeLogo => 'લોગો બદલો';

  @override
  String get changeEmail => 'ઇમેઇલ બદલો';

  @override
  String get changePassword => 'પાસવર્ડ બદલો';

  @override
  String get viewAnalytics => 'એનાલિટિક્સ જુઓ';

  @override
  String get manageShop => 'દુકાનનું સંચાલન કરો';

  @override
  String get createShop => 'દુકાન બનાવો';

  @override
  String get yourReels => 'તમારી રીલ્સ';

  @override
  String get yourOrders => 'તમારા ઓર્ડર્સ';

  @override
  String get yourProducts => 'તમારી પ્રોડક્ટ્સ';

  @override
  String get yourServices => 'તમારી સેવાઓ';

  @override
  String get language => 'ભાષા';

  @override
  String get developerTools => 'ડેવલપર ટૂલ્સ';

  @override
  String get deleteAccount => 'ખાતું ડિલીટ કરો';

  @override
  String get signOut => 'સાઇન આઉટ';

  @override
  String get cameraNotSupported => 'વેબ પર કેમેરો સપોર્ટ કરતો નથી';

  @override
  String get failedToSaveProduct => 'પ્રોડક્ટ સાચવવામાં નિષ્ફળતા';

  @override
  String get priceWithCurrency => 'કિંમત (₹)';

  @override
  String priceDisplay(String price) {
    return '₹$price';
  }

  @override
  String get errorPickingImage => 'છબી પસંદ કરવામાં ભૂલ';

  @override
  String get errorPickingVideo => 'વિડિઓ પસંદ કરવામાં ભૂલ';

  @override
  String get pageNotFound => 'પૃષ્ઠ મળ્યું નથી';

  @override
  String get goHome => 'હોમ પર જાઓ';

  @override
  String get noData => 'કોઈ ડેટા નથી';

  @override
  String get ok => 'ઠીક છે';

  @override
  String get stayInApp => 'એપ્લિકેશનમાં રહો';

  @override
  String get openWebVersion => 'વેબ સંસ્કરણ ખોલો';

  @override
  String get locationUpdated => 'સ્થાન સફળતાપૂર્વક અપડેટ થયું';

  @override
  String get refreshingFeed => 'ફીડ રિફ્રેશ થઈ રહી છે...';

  @override
  String get feedUpdated => 'ફીડ અપડેટ થઈ ગઈ!';

  @override
  String addedToCart(String name) {
    return '$name કાર્ટમાં ઉમેરવામાં આવ્યું';
  }

  @override
  String get passwordsDoNotMatch => 'પાસવર્ડ મેળ ખાતા નથી';

  @override
  String get otpSentEmail => 'તમારા ઇમેઇલ પર OTP મોકલવામાં આવ્યો છે';

  @override
  String get otpExact6Digits => 'OTP બરાબર 6 અંકનો હોવો જોઈએ';

  @override
  String get copiedToClipboard => 'ક્લિપબોર્ડ પર કોપી કરવામાં આવ્યું';

  @override
  String get contactInfo => 'સંપર્ક માહિતી';

  @override
  String get direction => 'દિશા';

  @override
  String distanceKm(String distance) {
    return '$distance કિમી';
  }

  @override
  String get about => 'વિશે';

  @override
  String get markAllAsRead => 'બધાને વંચાયેલા તરીકે ચિહ્નિત કરો';

  @override
  String get noNotifications => 'હજી સુધી કોઈ સૂચના નથી';

  @override
  String get activityLog => 'પ્રવૃત્તિ લોગ';

  @override
  String get noActivity => 'હજી સુધી કોઈ પ્રવૃત્તિ નથી';

  @override
  String get accept => 'સ્વીકારો';

  @override
  String get reject => 'નકારો';

  @override
  String get startPreparing => 'તૈયારી શરૂ કરો';

  @override
  String get readyForDelivery => 'ડિલિવરી માટે તૈયાર';

  @override
  String get markDelivered => 'ડિલિવર થઈ ગયું';

  @override
  String get newReel => 'નવી રીલ';

  @override
  String get shopTimings => 'દુકાનનો સમય';

  @override
  String get opening => 'ખુલવાનો સમય';

  @override
  String get closing => 'બંધ થવાનો સમય';

  @override
  String get fetchingLocation => 'સ્થાન મેળવી રહ્યું છે...';

  @override
  String get nearbyShops => 'નજીકની દુકાનો';

  @override
  String get noShopsNearby => 'નજીકમાં કોઈ દુકાન મળી નથી';

  @override
  String get exploreMore => 'વધુ અન્વેષણ કરો';

  @override
  String get muteNotifications => 'સૂચનાઓ મ્યૂટ કરો';

  @override
  String get mediaLinksDocs => 'મીડિયા, લિંક્સ અને દસ્તાવેજો';

  @override
  String get starredMessages => 'તારાંકિત સંદેશા';

  @override
  String get reportUser => 'વપરાશકર્તાનો રિપોર્ટ કરો';

  @override
  String get reportContent => 'સામગ્રીનો રિપોર્ટ કરો';

  @override
  String get whyReporting => 'તમે આનો રિપોર્ટ કેમ કરી રહ્યા છો?';

  @override
  String get additionalDetailsOptional => 'વધારાની વિગતો (વૈકલ્પિક)';

  @override
  String get reportSubmittedSuccessfully =>
      'રિપોર્ટ સફળતાપૂર્વક સબમિટ કરવામાં આવ્યો';

  @override
  String get deleteChat => 'ચેટ ડિલીટ કરો';

  @override
  String get successful => 'સફળ';

  @override
  String get replyingTo => 'જવાબ આપી રહ્યા છો';

  @override
  String get explore => 'અન્વેષણ કરો';

  @override
  String get messages => 'સંદેશા';

  @override
  String get unread => 'વણવાંચ્યા';

  @override
  String get favorites => 'મનપસંદ';

  @override
  String get all => 'બધા';

  @override
  String get business => 'વ્યવસાય';

  @override
  String get noMessagesYet => 'હજી સુધી કોઈ સંદેશા નથી';

  @override
  String get startConversation =>
      'વાતચીત શરૂ કરવા માટે કોઈ દુકાન અથવા વપરાશકર્તાને શોધો.';

  @override
  String get searchPeopleMessages => 'લોકો અથવા સંદેશા શોધો';

  @override
  String get typing => 'ટાઇપ કરી રહ્યા છે...';

  @override
  String get online => 'ઓનલાઇન';

  @override
  String get failedToSaveService => 'સેવા સાચવવામાં નિષ્ફળતા';

  @override
  String get promoVideo => 'પ્રોમો વિડિઓ';

  @override
  String get serviceName => 'સેવાનું નામ';

  @override
  String get duration => 'સમયગાળો';

  @override
  String get suggestions => 'સૂચનો';

  @override
  String get badges => 'બેજ';

  @override
  String get offline => 'ઓફલાઇન';

  @override
  String lastSeen(String time) {
    return 'છેલ્લે જોયું $time';
  }

  @override
  String get seen => 'જોયું';

  @override
  String get delivered => 'ડિલિવર થયું';

  @override
  String get sending => 'મોકલાઈ રહ્યું છે...';

  @override
  String get reply => 'જવાબ આપો';

  @override
  String get forward => 'આગળ મોકલો';

  @override
  String get searchMessages => 'સંદેશા શોધો';

  @override
  String get media => 'મીડિયા';

  @override
  String get documents => 'દસ્તાવેજો';

  @override
  String get camera => 'કેમેરો';

  @override
  String get gallery => 'ગેલેરી';

  @override
  String get validationRequired => 'આ ફીલ્ડ જરૂરી છે';

  @override
  String get validationInvalidEmail => 'અમાન્ય ઇમેઇલ';

  @override
  String get validationInvalidPhone => 'અમાન્ય ફોન';

  @override
  String get validationPasswordShort => 'પાસવર્ડ ખૂબ ટૂંકો છે';

  @override
  String get validationNameRequired => 'નામ જરૂરી છે';

  @override
  String get validationSelectCategory => 'કેટેગરી પસંદ કરો';

  @override
  String get validationSelectLocation => 'સ્થાન પસંદ કરો';

  @override
  String get validationEnterQuantity => 'જથ્થો દાખલ કરો';

  @override
  String get validationEnterPrice => 'કિંમત દાખલ કરો';

  @override
  String get errorNetwork => 'નેટવર્ક ભૂલ';

  @override
  String get errorUnauthorized => 'બિનઅધિકૃત';

  @override
  String get errorServerOffline =>
      'સર્વર ઓફલાઇન છે. અમે ફરીથી કનેક્ટ કરવાનો પ્રયાસ કરી રહ્યા છીએ...';

  @override
  String get errorTimeout => 'વિનંતીનો સમય સમાપ્ત થઈ ગયો';

  @override
  String get errorConnection =>
      'કોઈ ઇન્ટરનેટ કનેક્શન નથી અથવા સર્વર સુધી પહોંચી શકાતું નથી';

  @override
  String get errorUserNotFound => 'વપરાશકર્તા મળ્યો નથી';

  @override
  String get errorInvalidOtp => 'અમાન્ય OTP';

  @override
  String get errorShopClosed => 'દુકાન અત્યારે બંધ છે';

  @override
  String get errorOutOfStock => 'સ્ટોક નથી';

  @override
  String get errorInvalidCredentials => 'અમાન્ય ઇમેઇલ અથવા પાસવર્ડ';

  @override
  String get errorEmailExists => 'ઇમેઇલ પહેલેથી અસ્તિત્વમાં છે';

  @override
  String get errorWeakPassword => 'પાસવર્ડ ખૂબ નબળો છે';

  @override
  String get errorPermissionDenied => 'પરવાનગી નકારવામાં આવી';

  @override
  String get errorNotFound => 'સંસાધન મળ્યું નથી';

  @override
  String get errorInternal => 'આંતરિક સર્વર ભૂલ';

  @override
  String notificationNewMessage(String name) {
    return '$name તરફથી નવો સંદેશ';
  }

  @override
  String notificationNewProduct(String shopName) {
    return '$shopName એ નવી પ્રોડક્ટ ઉમેરી';
  }

  @override
  String get notificationOrderReceived => 'નવો ઓર્ડર મળ્યો!';

  @override
  String get notificationOrderConfirmed => 'તમારો ઓર્ડર કન્ફર્મ થઈ ગયો છે';

  @override
  String get notificationPaymentSuccess => 'ચુકવણી સફળ રહી';

  @override
  String get cameraNotSupportedOnWeb =>
      'કેમેરા વેબ પર સપોર્ટ કરતું નથી. કૃપા કરીને ભૌતિક ઉપકરણ પર ટેસ્ટ કરો.';

  @override
  String errorUsingCamera(String error) {
    return 'કેમેરાનો ઉપયોગ કરવામાં ભૂલ: $error';
  }

  @override
  String get scanner => 'સ્કેનર';

  @override
  String get updateGpsLocation => 'GPS સ્થાન અપડેટ કરો';

  @override
  String get nearby => 'નજીકમાં';

  @override
  String updateFailed(String error) {
    return 'અપડેટ નિષ્ફળ ગયું: $error';
  }

  @override
  String errorWithDetails(String error) {
    return 'ભૂલ: $error';
  }

  @override
  String get confirmClearCart =>
      'શું તમે ખરેખર બધી વસ્તુઓ કાઢી નાખવા માંગો છો?';

  @override
  String addedToCartSuccess(String name) {
    return '$name કાર્ટમાં ઉમેરાઈ ગયું!';
  }

  @override
  String failedToAddToCart(String error) {
    return 'કાર્ટમાં ઉમેરવામાં નિષ્ફળતા: $error';
  }

  @override
  String failedToUpdateQuantity(String error) {
    return 'જથ્થો અપડેટ કરવામાં નિષ્ફળતા: $error';
  }

  @override
  String get downloadStarted => 'ડાઉનલોડ શરૂ થયું...';

  @override
  String sharedTo(String name) {
    return '$name ને શેર કર્યું';
  }

  @override
  String get shareToChat => 'ચેટ પર શેર કરો';

  @override
  String get send => 'મોકલો';

  @override
  String get viewReel => 'રીલ જુઓ';

  @override
  String get reportReel => 'રીલનો રિપોર્ટ કરો';

  @override
  String get saveReel => 'રીલ સાચવો';

  @override
  String get editReelPost => 'રીલ સંપાદિત કરો';

  @override
  String get whoCanComment => 'તમારી પોસ્ટ પર કોણ ટિપ્પણી કરી શકે છે?';

  @override
  String get editPrivacy => 'ગોપનીયતા સંપાદિત કરો';

  @override
  String get moveToArchive => 'આર્કાઇવમાં ખસેડો';

  @override
  String get moveToTrash => 'કચરાપેટીમાં ખસેડો';

  @override
  String get trashDeletionNotice =>
      'તમારી કચરાપેટીમાં રહેલી વસ્તુઓ 30 દિવસ પછી ડિલીટ થઈ જાય છે.';

  @override
  String get turnOffStars => 'આ પોસ્ટ માટે સ્ટાર્સ બંધ કરો';

  @override
  String get turnOffNotifications => 'આ પોસ્ટ માટે સૂચનાઓ બંધ કરો';

  @override
  String get copyLink => 'લિંક કોપી કરો';

  @override
  String get sharePartnershipCode => 'ભાગીદારી જાહેરાત કોડ શેર કરો';

  @override
  String get locatoCreator => 'Dhondoo To ક્રિએટર';

  @override
  String get viewProduct => 'પ્રોડક્ટ જુઓ';

  @override
  String get cameraTest => 'કેમેરા ટેસ્ટ';

  @override
  String get openCamera => 'કેમેરો ખોલો';

  @override
  String get imagePreviewNotAvailable => 'વેબ પર છબીનું પૂર્વાવલોકન ઉપલબ્ધ નથી';

  @override
  String get metadata => 'મેટાડેટા';

  @override
  String get retakePhoto => 'ફરીથી ફોટો લો';

  @override
  String get capturePhoto => 'ફોટો લો';

  @override
  String get recordVideo => 'વિડિઓ રેકોર્ડ કરો';

  @override
  String get retake => 'ફરીથી લો';

  @override
  String get upload => 'અપલોડ';

  @override
  String get uploadingToCloudinary => 'Cloudinary પર અપલોડ થઈ રહ્યું છે...';

  @override
  String get uploadResult => 'અપલોડ પરિણામ';

  @override
  String get startNewTest => 'નવો ટેસ્ટ શરૂ કરો';

  @override
  String get mediaDiagnostics => 'મીડિયા ડાયગ્નોસ્ટિક્સ';

  @override
  String get permissionsStatus => 'પરવાનગી સ્થિતિ';

  @override
  String get deviceInformation => 'ઉપકરણ માહિતી';

  @override
  String get refreshDiagnostics => 'રિફ્રેશ કરો';

  @override
  String get reset => 'રીસેટ';

  @override
  String get videoRecordingTest => 'વિડિઓ રેકોર્ડિંગ ટેસ્ટ';

  @override
  String get recordAgain => 'ફરીથી રેકોર્ડ કરો';

  @override
  String get notificationSettings => 'સૂચના સેટિંગ્સ';

  @override
  String get alerts => 'ચેતવણીઓ';

  @override
  String get orderNotifications => 'ઓર્ડર સૂચનાઓ';

  @override
  String get orderNotificationsSub => 'તમારા ઓર્ડર વિશે અપડેટ્સ';

  @override
  String get chatNotifications => 'ચેટ સૂચનાઓ';

  @override
  String get chatNotificationsSub => 'દુકાનો અને વપરાશકર્તાઓ તરફથી સીધા સંદેશા';

  @override
  String get reelNotifications => 'રીલ સૂચનાઓ';

  @override
  String get reelNotificationsSub => 'તમે ફોલો કરો છો તે ચેનલોની નવી રીલ્સ';

  @override
  String get shopping => 'શોપિંગ';

  @override
  String get productUpdates => 'પ્રોડક્ટ અપડેટ્સ';

  @override
  String get productUpdatesSub => 'કિંમતમાં ઘટાડો અને નવું આગમન';

  @override
  String get shopUpdates => 'દુકાન અપડેટ્સ';

  @override
  String get shopUpdatesSub => 'દુકાનો તરફથી જાહેરાતો';

  @override
  String get other => 'અન્ય';

  @override
  String get promotions => 'પ્રમોશન';

  @override
  String get promotionsSub => 'ખાસ ઓફરો અને ડિસ્કાઉન્ટ';

  @override
  String get followersNotification => 'ફોલોઅર સૂચનાઓ';

  @override
  String get followersNotificationSub => 'જ્યારે કોઈ તમને ફોલો કરે';

  @override
  String get adminMessages => 'એડમિન સંદેશા';

  @override
  String get adminMessagesSub => 'Dhondoo To તરફથી મહત્વપૂર્ણ અપડેટ્સ';

  @override
  String get markAsRead => 'વંચાયેલા તરીકે ચિહ્નિત કરો';

  @override
  String get total => 'કુલ';

  @override
  String get comments => 'ટિપ્પણીઓ';

  @override
  String get noCommentsYet => 'રીલ માટેની ટિપ્પણીઓ અહીં દેખાશે';

  @override
  String get failedToPostReel => 'રીલ પોસ્ટ કરવામાં નિષ્ફળતા';

  @override
  String get selectVideo => 'વિડિઓ પસંદ કરો';

  @override
  String get thumbnail => 'થંબનેલ';

  @override
  String get writeCaption => 'કૅપ્શન લખો...';

  @override
  String get category => 'કેટેગરી';

  @override
  String get share => 'શેર';

  @override
  String get noShareOptions => 'શેર કરવાના વિકલ્પો અહીં દેખાશે';

  @override
  String get reelLinkCopied => 'રીલ લિંક ક્લિપબોર્ડ પર કોપી થઈ!';

  @override
  String get linkCopied => 'લિંક કોપી થઈ ગઈ!';

  @override
  String get logoUpdated => 'લોગો સફળતાપૂર્વક અપડેટ થયો';

  @override
  String failedToUpdateLogo(String error) {
    return 'લોગો અપડેટ કરવામાં નિષ્ફળતા: $error';
  }

  @override
  String get bannerUpdated => 'બેનર સફળતાપૂર્વક અપડેટ થયું';

  @override
  String failedToUpdateBanner(String error) {
    return 'બેનર અપડેટ કરવામાં નિષ્ફળતા: $error';
  }

  @override
  String get themeModeSystem => 'થીમ મોડ સિસ્ટમ સેટિંગ્સ મુજબ રહેશે';

  @override
  String errorLoadingAccount(String error) {
    return 'ખાતું લોડ કરવામાં ભૂલ: $error';
  }

  @override
  String failedToUpdateEmail(String error) {
    return 'ઇમેઇલ અપડેટ કરવામાં નિષ્ફળતા: $error';
  }

  @override
  String get confirmDeleteAccount =>
      'શું તમે ખરેખર તમારું ખાતું કાઢી નાખવા માંગો છો? આ ક્રિયા કાયમી છે.';

  @override
  String get createShopFirst => 'પહેલા તમારે તમારી દુકાન બનાવવી પડશે';

  @override
  String get fillRequiredFields => 'જરૂરી ફીલ્ડ્સ ભરો';

  @override
  String get productImages => 'પ્રોડક્ટની છબીઓ';

  @override
  String get videoAndCaptionRequired => 'વિડિઓ અને કૅપ્શન જરૂરી છે';

  @override
  String get mediaAssets => 'મીડિયા સંપત્તિ';

  @override
  String get locationPermissionRequired =>
      'દુકાન બનાવવા માટે કૃપા કરીને સ્થાનની પરવાનગી આપો';

  @override
  String get shopDetails => 'દુકાનની વિગતો';

  @override
  String get addressInformation => 'સરનામાંની માહિતી';

  @override
  String get operationalSettings => 'ઓપરેશનલ સેટિંગ્સ';

  @override
  String get open => 'ખુલ્લું';

  @override
  String get closed => 'બંધ';

  @override
  String get autoTimeBased => 'ઓટો (સમય આધારિત)';

  @override
  String get acceptingOrders => 'ઓર્ડર સ્વીકારી રહ્યા છીએ';

  @override
  String get allowPlaceOrders => 'ગ્રાહકોને ઓર્ડર આપવા દો';

  @override
  String get autoMode => 'ઓટો મોડ';

  @override
  String get autoModeDescription => 'સમય મુજબ ખોલો/બંધ કરો';

  @override
  String get location => 'સ્થાન';

  @override
  String get moreFromThisShop => 'આ દુકાનમાંથી વધુ';

  @override
  String get noOtherItems => 'બીજી કોઈ વસ્તુ નથી.';

  @override
  String get storeClosedOrderingDisabled =>
      'ઓર્ડર આપવાનું નિષ્ક્રિય છે. દુકાન બંધ છે.';

  @override
  String get moreFromThisProvider => 'આ પ્રદાતા પાસેથી વધુ';

  @override
  String get noDescription => 'કોઈ વર્ણન આપવામાં આવ્યું નથી.';

  @override
  String get description => 'વર્ણન';

  @override
  String get myShopQr => 'મારી દુકાનનો QR';

  @override
  String get myOrdersBuying => 'મારા ઓર્ડર (ખરીદી)';

  @override
  String get yourOrdersSelling => 'તમારા ઓર્ડર (વેચાણ)';

  @override
  String get noOrdersReceived => 'હજી સુધી કોઈ ઓર્ડર મળ્યો નથી.';

  @override
  String get noOrdersYet => 'તમારી પાસે હજી સુધી કોઈ ઓર્ડર નથી.';

  @override
  String get seller => 'વિક્રેતા';

  @override
  String get customer => 'ગ્રાહક';

  @override
  String get orderRequested => 'વિનંતી કરેલ';

  @override
  String get orderAccepted => 'સ્વીકૃત';

  @override
  String get orderPreparing => 'તૈયાર થઈ રહ્યું છે';

  @override
  String get orderReady => 'તૈયાર';

  @override
  String get orderDelivered => 'ડિલિવર થયું';

  @override
  String get orderCancelled => 'રદ થયું';

  @override
  String get orderRejected => 'નકારેલ';

  @override
  String qrCodeSaved(String path) {
    return 'QR કોડ $path પર સાચવવામાં આવ્યો';
  }

  @override
  String get download => 'ડાઉનલોડ';

  @override
  String get createListManually => 'મેન્યુઅલી લિસ્ટ બનાવો';

  @override
  String get productNameExample => 'દા.ત. દૂધ';

  @override
  String get unitExample => 'દા.ત. કિગ્રા, નંગ, પેકેટ';

  @override
  String get unitKg => 'કિગ્રા';

  @override
  String get unitGm => 'ગ્રામ';

  @override
  String get unitMl => 'મિલી';

  @override
  String get unitLtr => 'લિટર';

  @override
  String get unitPcs => 'નંગ';

  @override
  String get unitPkt => 'પેકેટ';

  @override
  String get noItemsAddedYet => 'હજી સુધી કોઈ વસ્તુ ઉમેરવામાં આવી નથી';

  @override
  String get confirmList => 'લિસ્ટ કન્ફર્મ કરો';

  @override
  String get reviewList => 'લિસ્ટ રિવ્યૂ કરો';

  @override
  String get reviews => 'રિવ્યૂઝ';

  @override
  String get noReviewsYet =>
      'હજી સુધી કોઈ રિવ્યૂ નથી. તમારા વિચારો શેર કરનાર પ્રથમ બનો!';

  @override
  String get writeReview => 'રિવ્યૂ લખો';

  @override
  String get shareExperience => 'તમારો અનુભવ શેર કરો...';

  @override
  String get submitReview => 'રિવ્યૂ સબમિટ કરો';

  @override
  String get submitReport => 'રિપોર્ટ સબમિટ કરો';

  @override
  String get testKey => 'ટેસ્ટ';

  @override
  String get reviewSubmitted => 'રિવ્યૂ સબમિટ થયો!';

  @override
  String get anonymous => 'અનામી';

  @override
  String get matchingProducts => 'મેળ ખાતી પ્રોડક્ટ્સ';

  @override
  String get noItemsInList => 'તમારા લિસ્ટમાં કોઈ વસ્તુ નથી';

  @override
  String get noMatchesFoundNearby => 'નજીકમાં કંઈ મળ્યું નથી';

  @override
  String shareProductText(String title, String price) {
    return 'Dhondoo To પર ₹$price માં આ $title જુઓ!';
  }

  @override
  String get pleaseLoginToComment => 'ટિપ્પણી કરવા માટે કૃપા કરીને લોગિન કરો';

  @override
  String get addComment => 'ટિપ્પણી ઉમેરો...';

  @override
  String get noCommentsYetBeFirst =>
      'હજી સુધી કોઈ ટિપ્પણી નથી. ટિપ્પણી કરનાર પ્રથમ બનો!';

  @override
  String get review => 'રિવ્યૂ';

  @override
  String get report => 'રિપોર્ટ';

  @override
  String get addToCart => 'કાર્ટમાં ઉમેરો';

  @override
  String bookingDisabledStoreClosed(String status) {
    return 'ઓર્ડર આપવાનું નિષ્ક્રિય છે. દુકાન અત્યારે $status છે';
  }

  @override
  String get stockStatus => 'સ્ટોક સ્થિતિ';

  @override
  String get visibility => 'દૃશ્યતા';

  @override
  String get orderType => 'ઓર્ડર પ્રકાર';

  @override
  String get quality => 'ગુણવત્તા';

  @override
  String get available => 'ઉપલબ્ધ';

  @override
  String get lowStock => 'ઓછો સ્ટોક';

  @override
  String get outOfStock => 'સ્ટોક નથી';

  @override
  String get public => 'જાહેર';

  @override
  String get private => 'ખાનગી';

  @override
  String get hidden => 'છુપાયેલ';

  @override
  String get preOrder => 'પ્રી-ઓર્ડર';

  @override
  String get standard => 'સ્ટાન્ડર્ડ';

  @override
  String get premium => 'પ્રીમિયમ';

  @override
  String get luxury => 'લક્ઝરી';

  @override
  String get recommended => 'ભલામણ કરેલ';

  @override
  String get new_badge => 'નવું';

  @override
  String get low_stock => 'ઓછો સ્ટોક';

  @override
  String get thisWeek => 'આ અઠવાડિયે';

  @override
  String get older => 'જૂનું';

  @override
  String get messageDeleted => 'સંદેશ કાઢી નાખવામાં આવ્યો';

  @override
  String get english => 'અંગ્રેજી';

  @override
  String get hindi => 'હિન્દી';

  @override
  String get bengali => 'બંગાળી';

  @override
  String get marathi => 'મરાઠી';

  @override
  String get tamil => 'તમિલ';

  @override
  String get telugu => 'તેલુગુ';

  @override
  String get kannada => 'કન્નડ';

  @override
  String get malayalam => 'મલયાલમ';

  @override
  String get gujarati => 'ગુજરાતી';

  @override
  String get punjabi => 'પંજાબી';

  @override
  String get odia => 'ઓડિયા';

  @override
  String get assamese => 'આસામી';

  @override
  String get suspended => 'સસ્પેન્ડ કરેલ';

  @override
  String get underReview => 'રિવ્યૂ હેઠળ';

  @override
  String get toggleTheme => 'થીમ બદલો';

  @override
  String deleteConfirmation(String type) {
    return 'શું તમે ખરેખર આ $type કાઢી નાખવા માંગો છો?';
  }

  @override
  String get village => 'ગામ';

  @override
  String get block => 'બ્લોક';

  @override
  String get district => 'જિલ્લો';

  @override
  String get state => 'રાજ્ય';

  @override
  String get country => 'દેશ';

  @override
  String get pincode => 'પિનકોડ';

  @override
  String get mobileNumber => 'મોબાઇલ નંબર';

  @override
  String get businessEmail => 'વ્યવસાય ઇમેઇલ';

  @override
  String get manualOverrideStatus => 'મેન્યુઅલ ઓવરરાઇડ સ્થિતિ';

  @override
  String get updateShop => 'દુકાન અપડેટ કરો';

  @override
  String get shopUpdated => 'દુકાન સફળતાપૂર્વક અપડેટ થઈ!';

  @override
  String get shopCreated => 'દુકાન સફળતાપૂર્વક બનાવવામાં આવી!';

  @override
  String get locationNotDetected => 'સ્થાન મળી શક્યું નથી';

  @override
  String coordinates(Object lat, Object lng) {
    return 'કોઓર્ડિનેટ્સ: $lat, $lng';
  }

  @override
  String get you => 'તમે';

  @override
  String get newUser => 'નવા વપરાશકર્તા?';

  @override
  String get newToLocato => 'Dhondoo To પર નવા છો?';

  @override
  String get like => 'લાઇક';

  @override
  String get product => 'પ્રોડક્ટ';

  @override
  String get service => 'સેવા';

  @override
  String get reasonSpam => 'સ્પામ';

  @override
  String get reasonFakeInfo => 'ખોટી માહિતી';

  @override
  String get reasonHarassment => 'પજવણી';

  @override
  String get reasonAbuse => 'દુરૂપયોગ';

  @override
  String get reasonCopyright => 'કોપીરાઇટ';

  @override
  String get reasonAdultContent => 'પુખ્ત સામગ્રી';

  @override
  String get reasonViolence => 'હિંસા';

  @override
  String get reasonOther => 'અન્ય';

  @override
  String get ocrLanguage => 'OCR ભાષા';

  @override
  String get fromCamera => 'કેમેરાથી';

  @override
  String get fromGallery => 'ગેલેરીથી';

  @override
  String get testCameraCapture => 'CamerAwesome ફોટો કેપ્ચર ટેસ્ટ';

  @override
  String get testVideoRecording => 'CamerAwesome વિડિઓ રેકોર્ડિંગ ટેસ્ટ';

  @override
  String get testImagePicking => 'ગેલેરીમાંથી છબી પસંદ કરવાનો ટેસ્ટ';

  @override
  String get testVideoPicking => 'ગેલેરીમાંથી વિડિઓ પસંદ કરવાનો ટેસ્ટ';

  @override
  String get testCloudinaryUpload => 'Cloudinary પર મીડિયા અપલોડ ટેસ્ટ';

  @override
  String get checkPermissionsInfo => 'પરવાનગીઓ અને ઉપકરણની માહિતી તપાસો';

  @override
  String get books => 'પુસ્તકો';

  @override
  String get toys => 'રમકડાં';

  @override
  String get stationery => 'સ્ટેશનરી';

  @override
  String get hardware => 'હાર્ડવેર';

  @override
  String get electricals => 'ઇલેક્ટ્રિકલ્સ';

  @override
  String get petSupplies => 'પાલતુ પ્રાણીઓ માટેની વસ્તુઓ';

  @override
  String get sports => 'રમતગમત';

  @override
  String get beauty => 'બ્યુટી';

  @override
  String get health => 'સ્વાસ્થ્ય';

  @override
  String get jewelry => 'જ્વેલરી';

  @override
  String get automotive => 'ઓટોમોટિવ';

  @override
  String get furniture => 'ફર્નિચર';

  @override
  String get mobilePhones => 'મોબાઇલ ફોન';

  @override
  String get laptops => 'લેપટોપ';

  @override
  String get fileName => 'ફાઇલનું નામ';

  @override
  String get filePath => 'ફાઇલ પાથ';

  @override
  String get fileSize => 'ફાઇલનું કદ';

  @override
  String get captureTime => 'કેપ્ચર કરવાનો સમય';

  @override
  String get resolution => 'રિઝોલ્યુશન';

  @override
  String get unknown => 'અજ્ઞાત';

  @override
  String get pickVideo => 'વિડિઓ પસંદ કરો';

  @override
  String get pickImage => 'છબી પસંદ કરો';

  @override
  String get sentImage => 'એક છબી મોકલી';

  @override
  String get sentVideo => 'એક વિડિઓ મોકલ્યો';

  @override
  String get photo => 'ફોટો';

  @override
  String get video => 'વિડિઓ';

  @override
  String get pleaseLoginToUpdateLocation =>
      'સ્થાન અપડેટ કરવા માટે કૃપા કરીને લોગિન કરો';

  @override
  String get couldNotGetLocation => 'વર્તમાન સ્થાન મેળવી શકાયું નથી';

  @override
  String get pending => 'બાકી';

  @override
  String get active => 'સક્રિય';

  @override
  String get inactive => 'નિષ્ક્રિય';

  @override
  String get approved => 'મંજૂર';

  @override
  String get rejected => 'નકારેલ';

  @override
  String get sessionExpiredMessage =>
      'તમારું સત્ર સમાપ્ત થઈ ગયું છે. ચાલુ રાખવા માટે કૃપા કરીને ફરી લોગિન કરો.';

  @override
  String get appRecoveredFromCrash =>
      'એપ્લિકેશન અણધારી ભૂલમાંથી પુનઃપ્રાપ્ત થઈ છે.';

  @override
  String get call => 'કોલ કરો';

  @override
  String shareLocationText(String url) {
    return 'આ સ્થાન જુઓ: $url';
  }

  @override
  String shareProfileText(String name, String id) {
    return 'Dhondoo To પર $name સાથે ચેટ કરો! ID: $id';
  }

  @override
  String get status => 'સ્થિતિ';

  @override
  String get success => 'સફળ';

  @override
  String get failed => 'નિષ્ફળ';

  @override
  String get seconds => 'સેકન્ડ';

  @override
  String get account => 'ખાતું';

  @override
  String get preferences => 'પસંદગીઓ';

  @override
  String get support => 'સહાય';

  @override
  String get helpSupport => 'મદદ અને સહાય';

  @override
  String get dangerZone => 'જોખમ વિસ્તાર';

  @override
  String get admin => 'એડમિન';

  @override
  String get general => 'સામાન્ય';

  @override
  String get beFirstInArea =>
      'તમારા વિસ્તારમાં તમારી દુકાન ઓનલાઇન લાવનાર પ્રથમ બનો!';

  @override
  String get promoteWithReels =>
      'ગ્રાહકોને આકર્ષવા માટે રીલ્સ બનાવો અને તમારી દુકાનનો પ્રચાર કરો!';

  @override
  String get addFirstProductHook =>
      'વેચાણ શરૂ કરવા માટે તમારું પ્રથમ ઉત્પાદન ઉમેરો!';

  @override
  String get addFirstServiceHook =>
      'તમારી સેવાઓ આપવા માટે તમારી પ્રથમ સેવા ઉમેરો!';

  @override
  String get watchGuide => 'માર્ગદર્શિકા જુઓ';

  @override
  String get createShopNow => 'હવે દુકાન બનાવો';

  @override
  String get analytics => 'એનાલિટિક્સ';

  @override
  String get totalRevenue => 'કુલ આવક';

  @override
  String get totalOrders => 'કુલ ઓર્ડર';

  @override
  String get productsSold => 'વેચાયેલા ઉત્પાદનો';

  @override
  String get servicesBooked => 'બુક કરેલી સેવાઓ';

  @override
  String get last7Days => 'છેલ્લા 7 દિવસ';

  @override
  String get last30Days => 'છેલ્લા 30 દિવસ';

  @override
  String get thisMonth => 'આ મહિને';

  @override
  String get lastMonth => 'ગયા મહિને';

  @override
  String get noSalesFound => 'કોઈ વેચાણ મળ્યું નથી';

  @override
  String get noSalesFoundDescription =>
      'ગ્રાહકો ઓર્ડર આપે પછી વેચાણ અહીં દેખાશે.';

  @override
  String get createShopToAccessAnalytics => 'એનાલિટિક્સ જોવા માટે દુકાન બનાવો.';

  @override
  String get filter => 'ફિલ્ટર';

  @override
  String get calculator => 'કેલ્ક્યુલેટર';

  @override
  String get fullName => 'પૂરું નામ';

  @override
  String get managePaymentMethods => 'ચુકવણી પદ્ધતિઓ અને QR મેનેજ કરો';

  @override
  String get shopUpiId => 'દુકાન UPI આઈડી / VPA';

  @override
  String get payViaUpiApp => 'GPay / PhonePe / Paytm દ્વારા ચૂકવો ⚡';

  @override
  String get copyUpiId => 'કૉપિ કરો';

  @override
  String upiIdCopied(String upi) {
    return 'UPI આઈડી કૉપિ થયું: $upi! 📋';
  }

  @override
  String get scanShopQrCode => 'અથવા દુકાનનો QR કોડ સ્કેન કરો 📷';

  @override
  String get paymentNotesInstructions => 'ગ્રાહકો માટે ચુકવણી નોંધો અને સૂચનાઓ';

  @override
  String get savePaymentDetails => 'ચુકવણી વિગતો સાચવો';

  @override
  String get bookCourierDispatch => 'પાર્સલ બુક કરો / ઓર્ડર મોકલો 🛵';

  @override
  String get openInGoogleMaps => 'Google Maps / Uber માં ખોલો 🗺️';

  @override
  String get customerDeliveryLocation => 'ગ્રાહકનું ડિલિવરી સરનામું';

  @override
  String get confirmDispatchNotifyCustomer =>
      'ડિસ્પેચ કન્ફર્મ કરો અને ગ્રાહકને જણાવો 🛵';

  @override
  String get payShopViaQrUpi => 'QR / UPI એપ દ્વારા દુકાનને ચૂકવો ⚡';

  @override
  String get urdu => 'ઉર્દૂ';

  @override
  String get autoDetectLanguage => 'સ્થાન પરથી ભાષા આપમેળે ઓળખો 🌐';

  @override
  String get autoDetectLanguageSub =>
      'તમારા GPS સ્થાનનો ઉપયોગ કરીને પ્રાદેશિક ભાષા આપમેળે પસંદ કરો';

  @override
  String get manageBusiness => 'વ્યવસાય મેનેજ કરો';

  @override
  String get createBusiness => 'વ્યવસાય બનાવો';

  @override
  String get authRequired => 'લોગિન જરૂરી છે';

  @override
  String get loginToViewOrders =>
      'તમારા ઓર્ડર જોવા અને ખરીદીનો ઇતિહાસ ટ્રૅક કરવા કૃપા કરીને લોગિન કરો.';

  @override
  String get loginToViewCart =>
      'તમારું શોપિંગ કાર્ટ જોવા, વસ્તુઓ ઉમેરવા અને ઓર્ડર આપવા કૃપા કરીને લોગિન કરો.';

  @override
  String get loginRegisterBtn => 'લોગિન / રજિસ્ટર';

  @override
  String get termsOfService => 'સેવાની શરતો';

  @override
  String get privacyPolicy => 'ગોપનીયતા નીતિ';

  @override
  String get readPrivacyPolicy => 'ગોપનીયતા નીતિ વાંચો';

  @override
  String get viewTermsOfService => 'સેવાની શરતો જુઓ';

  @override
  String get acknowledgeAndClose => 'સ્વીકારો અને બંધ કરો';

  @override
  String get iAgreeToThe => 'હું સંમત છું ';

  @override
  String get andWord => ' અને ';

  @override
  String get acceptTermsPrivacyError =>
      'આગળ વધવા માટે કૃપા કરીને સેવાની શરતો અને ગોપનીયતા નીતિ સ્વીકારો.';

  @override
  String get governedUnderIndianLaw => 'ભારતના કાયદાઓ હેઠળ સંચાલિત';

  @override
  String get dpdpaCompliantBadge => 'DPDPA 2023 અને IT નિયમો 2021 સુસંગત';

  @override
  String get effectiveDateLabel => 'અમલી તારીખ: નવેમ્બર 2026';

  @override
  String get lastUpdatedLabel => 'છેલ્લું અપડેટ: 30 નવેમ્બર 2026';

  @override
  String get jurisdictionLabel => 'અધિકારક્ષેત્ર: ભારત ગણરાજ્ય';

  @override
  String get allRightsReservedFooter => '© 2026 Dhondoo To. સર્વ હકો અબાધિત.';
}
