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
  String get customerDeliveryLocation => 'ગ્રાહકનું ડિલિવરી સ્થાન';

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

  @override
  String get channelChatName => 'ચેટ સંદેશાઓ';

  @override
  String get channelChatDesc => 'રીઅલ-ટાઇમ ડાયરેક્ટ ચેટ સંદેશાઓ';

  @override
  String get channelOrdersName => 'ઓર્ડર્સ';

  @override
  String get channelOrdersDesc => 'ઓર્ડર સ્થિતિ અને અપડેટ્સ';

  @override
  String get channelShopUpdatesName => 'દુકાન અપડેટ્સ';

  @override
  String get channelShopUpdatesDesc => 'દુકાનની સ્થિતિ અને જાહેરાતો';

  @override
  String get channelProductUpdatesName => 'ઉત્પાદન અપડેટ્સ';

  @override
  String get channelProductUpdatesDesc =>
      'નવા ઉત્પાદનો, સ્ટોક અપડેટ્સ અને ઓફર્સ';

  @override
  String get channelServiceUpdatesName => 'સેવા અપડેટ્સ';

  @override
  String get channelServiceUpdatesDesc => 'નવી સેવાઓ અને ઉપલબ્ધતા અપડેટ્સ';

  @override
  String get channelReelUpdatesName => 'રીલ અપડેટ્સ';

  @override
  String get channelReelUpdatesDesc => 'નવી રીલ્સ અને ફીચર્ડ વિડિયો અપડેટ્સ';

  @override
  String get channelFollowUpdatesName => 'ફોલો અપડેટ્સ';

  @override
  String get channelFollowUpdatesDesc => 'નવા ફોલોઅર્સ અને સોશિયલ પ્રવૃત્તિ';

  @override
  String get channelGeneralUpdatesName => 'સામાન્ય અપડેટ્સ';

  @override
  String get channelGeneralUpdatesDesc => 'એપ સૂચનાઓ અને જાહેરાતો';

  @override
  String brandBulletTime(String time) {
    return 'Dhondoo To • $time';
  }

  @override
  String get userNotLoggedIn => 'વપરાશકર્તા લોગ ઇન નથી';

  @override
  String get shopIdRequiredUpdateOrder =>
      'ઓર્ડર સ્થિતિ અપડેટ કરવા માટે દુકાન ID જરૂરી છે';

  @override
  String get invalidResponseFormat => 'અમાન્ય પ્રતિસાદ ફોર્મેટ';

  @override
  String get otpVerificationFailed => 'OTP ચકાસણી નિષ્ફળ';

  @override
  String get failedToSendOtp => 'OTP મોકલવામાં નિષ્ફળ';

  @override
  String get passwordResetFailed => 'પાસવર્ડ રીસેટ નિષ્ફળ';

  @override
  String get googleUserDetailsFailed =>
      'Google પરથી વપરાશકર્તા વિગતો મેળવવામાં નિષ્ફળ';

  @override
  String get firebaseIdTokenFailed => 'Firebase ID ટોકન મેળવવામાં નિષ્ફળ';

  @override
  String get googleAuthFailed => 'Google પ્રમાણીकरण નિષ્ફળ';

  @override
  String get failedToChangeEmail => 'ઈમેલ બદલવામાં નિષ્ફળ';

  @override
  String get failedToDeleteAccount => 'ખાતું કાઢી નાખવામાં નિષ્ફળ';

  @override
  String get startupCheckingInternet => 'ઇન્ટરનેટ તપાસી રહ્યું છે...';

  @override
  String get startupNoInternet => 'ઇન્ટરનેટ કનેક્શન નથી';

  @override
  String get startupAuthenticating => 'પ્રમાણિત કરી રહ્યું છે...';

  @override
  String get startupCheckingPermissions => 'પરવાનગીઓ તપાસી રહ્યું છે...';

  @override
  String get startupLoadingSystem => 'સિસ્ટમ ડેટા લોડ થઈ રહ્યો છે...';

  @override
  String get startupPreparingMarketplace =>
      'માર્કેટપ્લેસ તૈયાર થઈ રહ્યું છે...';

  @override
  String get startupLoadingProfile => 'પ્રોફાઇલ લોડ થઈ રહી છે...';

  @override
  String get startupAlmostReady => 'લગભગ તૈયાર...';

  @override
  String get installPwaTitle => 'Dhondoo To વેબ એપ ઇન્સ્ટોલ કરો';

  @override
  String get installPwaSubtitle =>
      'ઝડપી, પૂર્ણ-સ્ક્રીન ઍક્સેસ માટે હોમ સ્ક્રીન પર ઉમેરો';

  @override
  String get installBtn => 'ઇન્સ્ટોલ કરો';

  @override
  String get serverUnreachableRetrying =>
      'સર્વર હાલમાં ઉપલબ્ધ નથી. ફરી પ્રયાસ કરી રહ્યું છે...';

  @override
  String get newWebsiteDeploymentTitle => 'નવું વેબસાઇટ અપડેટ ઉપલબ્ધ છે!';

  @override
  String deploymentCommitsCompare(String current, String latest) {
    return 'વર્તમાન: $current → નવીનતમ: $latest';
  }

  @override
  String get moveToLatestDeployment => 'નવીનતમ ડિપ્લોયમેન્ટ પર જાઓ';

  @override
  String get selectLocation => 'સ્થાન પસંદ કરો';

  @override
  String get confirmLocation => 'સ્થાનની પુષ્ટિ કરો';

  @override
  String pincodeLabel(String pincode) {
    return 'પિનકોડ $pincode';
  }

  @override
  String get currentGpsLocation => 'વર્તમાન GPS સ્થાન';

  @override
  String get changeBtn => 'બદલો';

  @override
  String get pinpointExactLocation => 'ચોક્કસ સ્થાન પસંદ કરો';

  @override
  String get confirmExactPin => 'ચોક્કસ પિનની પુષ્ટિ કરો';

  @override
  String get gpsSignalUnavailable => 'GPS સિગ્નલ ઉપલબ્ધ નથી';

  @override
  String get gpsHardwareDisabledMsg =>
      'ઉપકરણનું GPS બંધ અથવા અવરોધિત છે. કૃપા કરીને સેટિંગ્સમાં લોકેશન સેવાઓ ચાલુ કરો, અથવા ઉપરના સર્ચ બારમાં તમારો પિનકોડ / શહેર ટાઇપ કરો.';

  @override
  String get searchAreaExample => 'દા.ત. 380001 અથવા અમદાવાદ';

  @override
  String get searchArea => 'વિસ્તાર શોધો';

  @override
  String get closeLocationMap => 'સ્થાન નકશો બંધ કરો';

  @override
  String get satelliteOn => 'સેટેલાઇટ ચાલુ';

  @override
  String get satellite => 'સેટેલાઇટ';

  @override
  String get moveMapToPlacePin => 'પિન મૂકવા માટે નકશો ખસેડો';

  @override
  String get exactShopAreaPin => 'દુકાન / વિસ્તારનો ચોક્કસ પિન';

  @override
  String get searchLocationHint =>
      '૬ અંકનો પિનકોડ, શહેર અથવા લેન્ડમાર્ક ટાઇપ કરો...';

  @override
  String get liveGpsChip => '📍 લાઇવ GPS';

  @override
  String get enterPincodeChip => '📮 પિનકોડ દાખલ કરો';

  @override
  String get cityDelhiNcr => 'દિલ્હી NCR';

  @override
  String get cityMumbai => 'મુંબઈ';

  @override
  String get cityBengaluru => 'બેંગલુરુ';

  @override
  String get cityKolkata => 'કોલકાતા';

  @override
  String get cityChennai => 'ચેન્નાઈ';

  @override
  String get cityHyderabad => 'હૈદરાબાદ';

  @override
  String get cityPune => 'પુણે';

  @override
  String get cityJaipur => 'જયપુર';

  @override
  String get mapDragGuidance =>
      'તમારા વિસ્તાર અથવા દુકાન પર લાલ પિન મૂકવા માટે નકશો ખેંચો. ઇમારતો જોવા માટે સેટેલાઇટ વ્યૂનો ઉપયોગ કરો.';

  @override
  String get mapTileSlowWarning =>
      'નેટવર્ક ધીમું છે — સેટેલાઇટ નકશો લોડ થઈ રહ્યો છે. તમે પિન મુક્તપણે ખસેડી શકો છો!';

  @override
  String get zoomIn => 'ઝૂમ ઇન';

  @override
  String get zoomOut => 'ઝૂમ આઉટ';

  @override
  String get recenterToLiveGps => 'લાઇવ GPS પર કેન્દ્રિત કરો';

  @override
  String get useAutoGps => 'ઓટો GPS વાપરો';

  @override
  String get detectingExactAddress => 'ચોક્કસ સરનામું શોધી રહ્યું છે...';

  @override
  String get pinnedMapLocation => 'પિન કરેલ નકશા સ્થાન';

  @override
  String get dragMapOrSearchHint => 'ઉપર તમારો વિસ્તાર શોધો અથવા નકશો ખેંચો';

  @override
  String get adjustImage => 'છબી સમાયોજિત કરો';

  @override
  String get adjustImageSub =>
      'ફ્રેમની અંદર છબી ગોઠવો. જે અંદર દેખાય છે તે સ્પષ્ટ રીતે ક્રોપ થશે.';

  @override
  String get adjustLogoCircle => 'વર્તુળમાં લોગો ગોઠવો';

  @override
  String get adjustLogoCircleSub =>
      'વર્તુળની અંદર તમારો લોગો મૂકો. તમારી દુકાનની પ્રોફાઇલ માટે વર્તુળ સ્વચ્છ રીતે કપાશે.';

  @override
  String get adjustShopBanner => 'દુકાન બેનર ગોઠવો (16:9)';

  @override
  String get adjustShopBannerSub =>
      'બધી સ્ક્રીન પર સ્પષ્ટ દેખાય તે માટે તમારું બેનર 16:9 ફ્રેમમાં ગોઠવો.';

  @override
  String get adjustReelCover => 'રીલ કવર ગોઠવો (9:16)';

  @override
  String get adjustReelCoverSub =>
      'રીલ પૂર્વાવલોકન માટે તમારું ઊભું કવર 9:16 ફ્રેમમાં ગોઠવો.';

  @override
  String get adjustSquare => 'ચોરસમાં ગોઠવો (1:1)';

  @override
  String get adjustSquareSub =>
      'ચોરસ બોક્સમાં છબી ગોઠવો. જે તમે જુઓ છો તે જ કપાઈને અપલોડ થશે.';

  @override
  String get croppingProgress => 'ક્રોપ થઈ રહ્યું છે...';

  @override
  String get cropAndConfirm => 'ક્રોપ અને પુષ્ટિ કરો';

  @override
  String get selectDiscoveryLocation => 'શોધ સ્થાન પસંદ કરો';

  @override
  String get searchAroundThisPin => 'આ પિનની આસપાસ શોધો';

  @override
  String get pinAreaPincodeOnMap => 'નકશા પર વિસ્તાર / પિનકોડ પિન કરો';

  @override
  String get close => 'બંધ કરો';

  @override
  String get pleaseLoginToContinue => 'ચાલુ રાખવા માટે કૃપા કરીને લોગિન કરો';

  @override
  String get cameraNotAccessible => 'કેમેરા ઉપકરણ ઉપલબ્ધ નથી';

  @override
  String get cameraPermissionDeniedBrowser =>
      'કેમેરા પરવાનગી નકારવામાં આવી હતી. કૃપા કરીને બ્રાઉઝર સેટિંગ્સમાં કેમેરા ઍક્સેસની મંજૂરી આપો.';

  @override
  String couldNotConnectCamera(String error) {
    return 'કેમેરા સાથે કનેક્ટ થઈ શક્યું નહીં: $error';
  }

  @override
  String get tryAgain => 'ફરી પ્રયાસ કરો';

  @override
  String get orDivider => 'અથવા';

  @override
  String get continueWithGoogle => 'Google સાથે ચાલુ રાખો';

  @override
  String get accountVerifiedSuccess =>
      'ખાતું સફળતાપૂર્વક ચકાસાયું! કૃપા કરીને લોગિન કરો.';

  @override
  String get deploymentSystemVersion => 'ડિપ્લોયમેન્ટ અને સિસ્ટમ સંસ્કરણ';

  @override
  String get checkForUpdates => 'અપડેટ્સ તપાસો';

  @override
  String get developerOptions => 'ડેવલપર વિકલ્પો';

  @override
  String get updateAvailableTitle => 'અપડેટ ઉપલબ્ધ છે 🚀';

  @override
  String get updateAvailableBody =>
      'નવું સંસ્કરણ તૈયાર છે. નવીનતમ સુવિધાઓ અને સુધારાઓ માટે હમણાં અપડેટ કરો.';

  @override
  String get later => 'પછી';

  @override
  String get updateNow => 'હમણાં જ અપડેટ કરો';

  @override
  String get runningLatestVersion => 'તમે નવીનતમ સંસ્કરણ ચલાવી રહ્યા છો!';

  @override
  String get newDeploymentAvailable => 'નવું ડિપ્લોયમેન્ટ ઉપલબ્ધ છે';

  @override
  String get latestDeploymentActive => 'નવીનતમ ડિપ્લોયમેન્ટ સક્રિય છે';

  @override
  String runningCommitLabel(String commit) {
    return 'ચાલુ કમિટ: $commit';
  }

  @override
  String get checkDeploymentUpdatesTooltip => 'ડિપ્લોયમેન્ટ અપડેટ્સ તપાસો';

  @override
  String get olderCommitBuildNotice =>
      'તમે જૂનું બિલ્ડ સંસ્કરણ ચલાવી રહ્યા છો.';

  @override
  String commitComparisonLines(String current, String latest) {
    return 'વર્તમાન કમિટ: $current\nનવીનતમ કમિટ: $latest';
  }

  @override
  String get latestCommitActiveDesc =>
      'તમારી એપ/વેબસાઇટ નવીનતમ સંસ્કરણ પર ચાલી રહી છે.';

  @override
  String versionBuildLabel(String version, String build) {
    return 'સંસ્કરણ $version ($build)';
  }

  @override
  String commitHashLabel(String commit) {
    return 'કમિટ: $commit';
  }

  @override
  String latestServerCommitLabel(String commit) {
    return 'નવીનતમ સર્વર કમિટ: $commit';
  }

  @override
  String buildDateLabel(String date) {
    return 'બિલ્ડ તારીખ: $date';
  }

  @override
  String environmentLabel(String env) {
    return 'પર્યાવરણ: $env';
  }

  @override
  String get detectingGpsLanguage =>
      'GPS સ્થાન શોધી રહ્યું છે અને પ્રાદેશિક ભાષા અપડેટ કરી રહ્યું છે... 🌐';

  @override
  String exactDeliveryGpsCaptured(int accuracy) {
    return 'ચોક્કસ ડિલિવરી GPS કેપ્ચર થયું (±${accuracy}m) 📍';
  }

  @override
  String get gpsWeakTapPin =>
      'GPS નબળું/બંધ છે. તમારું ચોક્કસ ડિલિવરી સ્થાન પસંદ કરવા માટે નકશા પિન ચિહ્ન પર ટેપ કરો.';

  @override
  String get backToExplore => 'એક્સપ્લોર પર પાછા જાઓ';

  @override
  String get shopSubtotal => 'દુકાન પેટા-કુલ:';

  @override
  String get homeDeliveryChip => 'હોમ ડિલિવરી 🚗💨';

  @override
  String get selfPickupChip => 'સેલ્ફ-પિકઅપ 🏪';

  @override
  String get itemsSubtotalLabel => 'આઇટમ પેટા-કુલ:';

  @override
  String get deliveryChargeLabel => 'ડિલિવરી ચાર્જ';

  @override
  String get addedByShopkeeper => 'દુકાનદાર દ્વારા ઉમેરાયેલ';

  @override
  String get deliveryChargeConfirmNotice =>
      'ડિલિવરી ચાર્જ દુકાનદાર દ્વારા ઉમેરવામાં આવશે. ચુકવણી કરતા પહેલા કૃપા કરીને ખાતરી કરો.';

  @override
  String get itemsTotal => 'કુલ આઇટમ્સ';

  @override
  String get pinDeliveryLocationOnMap => 'નકશા પર ડિલિવરી સ્થાન પિન કરો';

  @override
  String get useCurrentGpsLocation => 'વર્તમાન GPS સ્થાનનો ઉપયોગ કરો';

  @override
  String get selfPickupSelectedNotice =>
      'સેલ્ફ-પિકઅપ પસંદ કર્યું: ઓર્ડર લેવા સીધા દુકાને જાઓ. કોઈ ડિલિવરી ચાર્જ નહીં! 🏪';

  @override
  String get confirmAndPlaceOrderBtn => 'પુષ્ટિ કરો અને ઓર્ડર આપો 🚗💨';

  @override
  String get placePickupOrderBtn => 'પિકઅપ ઓર્ડર આપો 🏪';

  @override
  String gpsPrefixCoords(String lat, String lng) {
    return 'GPS: $lat, $lng';
  }

  @override
  String get removeAttachment => 'એટેચમેન્ટ દૂર કરો';

  @override
  String unblockedUser(String name) {
    return '$name ને અનબ્લોક કર્યા';
  }

  @override
  String blockedUser(String name) {
    return '$name ને બ્લોક કર્યા';
  }

  @override
  String blockUserQuestion(String name) {
    return '$name ને બ્લોક કરવા?';
  }

  @override
  String get blockedContactsNotice =>
      'બ્લોક કરેલા સંપર્કો હવે તમને કોલ કે સંદેશ મોકલી શકશે નહીં.';

  @override
  String get clearChatConfirm =>
      'શું તમે ખરેખર આ વાતચીતના બધા સંદેશાઓ સાફ કરવા માંગો છો?';

  @override
  String unblockUser(String name) {
    return '$name ને અનબ્લોક કરો';
  }

  @override
  String copiedPhoneClipboard(String phone) {
    return '$phone ક્લિપબોર્ડ પર કોપી થયું';
  }

  @override
  String get copyPhone => 'ફોન નકલ કરો';

  @override
  String muteNotificationsOn(String label) {
    return 'સૂચનાઓ મ્યૂટ કરો (ચાલુ)';
  }

  @override
  String muteNotificationsEnabled(String label) {
    return 'સૂચનાઓ મ્યૂટ કરી';
  }

  @override
  String muteNotificationsDisabled(String label) {
    return 'સૂચનાઓ અનમ્યૂટ કરી';
  }

  @override
  String get deleteChatConfirm =>
      'શું તમે ખરેખર આ વાતચીત કાઢી નાખવા માંગો છો? તમારી ચેટ સૂચિમાંથી સંદેશાઓ દૂર થઈ જશે.';

  @override
  String get analyticsBetaNotice => 'એનાલિટિક્સ હાલમાં બીટા સંસ્કરણમાં છે 🚀';

  @override
  String get createReceipt => 'રસીદ બનાવો';

  @override
  String get feedSubtitleTagline => 'સ્થાનિક ખરીદી અને રીલ્સ શોધ';

  @override
  String get updateGpsLocationTooltip => 'GPS સ્થાન અપડેટ કરો';

  @override
  String get yourLocation => 'તમારું સ્થાન';

  @override
  String nearbyWithArea(String area) {
    return 'નજીકમાં ($area)';
  }

  @override
  String noShopsNearbyRadius(int radius) {
    return 'તમારા સ્થાનના ${radius}km ની અંદર કોઈ દુકાનો મળી નથી';
  }

  @override
  String get expandSearchRadiusHint =>
      'શોધ વધારવા માટે ઉપરનું અંતર ફિલ્ટર વધારવાનો પ્રયાસ કરો.';

  @override
  String get checkBackLaterHint => 'પછી તપાસો અથવા અન્ય વિસ્તાર શોધો.';

  @override
  String get noItemsFound => 'કોઈ વસ્તુઓ મળી નથી';

  @override
  String get tryAdjustingSearchOrCategory => 'તમારી શોધ અથવા શ્રેણી બદલી જુઓ';

  @override
  String get verifyYourBusiness => 'તમારો વ્યવસાય ચકાસો';

  @override
  String get loadingApplicationStatus => 'અરજીની સ્થિતિ લોડ થઈ રહી છે...';

  @override
  String get getVerifiedBadgeDesc =>
      'Dhondoo To પર ચકાસાયેલ બેજ, વિડિયો પુરાવો અને વિશ્વાસ મેળવો';

  @override
  String get applicationSubmitted => 'અરજી સબમિટ થઈ';

  @override
  String get applicationSubmittedDesc =>
      'આગળ વધવા માટે વ્યવસાય નોંધણી અથવા ઓળખ દસ્તાવેજો અપલોડ કરો';

  @override
  String get documentsUnderReview => 'દસ્તાવેજો સમીક્ષા હેઠળ છે';

  @override
  String get documentsUnderReviewDesc =>
      'અમારી ટીમ તમારા દસ્તાવેજોની સમીક્ષા કરી રહી છે (૧–૨ કલાક)';

  @override
  String get recordPremisesVideo => 'પરિસરનો વિડિયો રેકોર્ડ કરો';

  @override
  String get recordPremisesVideoDesc =>
      'દસ્તાવેજો મંજૂર! અંતિમ મંજૂરી માટે ૩૦ સેકન્ડનો દુકાન/કાર્યસ્થળ વિડિયો રેકોર્ડ કરો';

  @override
  String get videoUnderFinalReview => 'વિડિયો અંતિમ સમીક્ષા હેઠળ';

  @override
  String get videoUnderFinalReviewDesc =>
      'અમારી ટીમ તમારા પરિસરનો વિડિયો તપાસી રહી છે';

  @override
  String get verifiedBusinessStatus => 'ચકાસાયેલ વ્યાવસાયિક સ્થિતિ';

  @override
  String get verifiedBusinessStatusDesc =>
      'સત્તાવાર Dhondoo To ચકાસણી બેજ અને વિડિયો પુરાવો સક્રિય!';

  @override
  String get reuploadRequired => 'ફરી અપલોડ જરૂરી';

  @override
  String get reuploadRequiredDesc =>
      'કાર્યવાહી જરૂરી: કૃપા કરીને વિનંતી કરેલા દસ્તાવેજો અથવા વિડિયો ફરી અપલોડ કરો';

  @override
  String get verificationRejected => 'ચકાસણી નકારાઈ';

  @override
  String get verificationRejectedDesc =>
      'પ્રતિસાદ તપાસો અને વ્યવસાય ચકાસણી માટે ફરી અરજી કરો';

  @override
  String get subscriptionExpired => 'સબ્સ્ક્રિપ્શન સમાપ્ત';

  @override
  String get subscriptionExpiredDesc =>
      'તમારો ચકાસણી બેજ ફરી સક્રિય કરવા પ્લાન રિન્યૂ કરો';

  @override
  String get resumePrefix => 'ફરી શરૂ કરો: ';

  @override
  String get verificationLabel => 'ચકાસણી';

  @override
  String get reuploadBadge => 'ફરી અપલોડ';

  @override
  String get uploadDocsBadge => 'દસ્તાવેજો અપલોડ';

  @override
  String get recordVideoBadge => 'વિડિયો રેકોર્ડ';

  @override
  String get inReviewBadge => 'સમીક્ષા હેઠળ';

  @override
  String get viewStatusBadge => 'સ્થિતિ જુઓ';

  @override
  String get verifyNowBadge => 'હમણાં ચકાસો';

  @override
  String businessStatusUpdated(String status) {
    return 'વ્યવસાય સ્થિતિ $status પર અપડેટ થઈ';
  }

  @override
  String failedToUpdateStatus(String error) {
    return 'સ્થિતિ અપડેટ કરવામાં નિષ્ફળ: $error';
  }

  @override
  String errorWithColon(String error) {
    return 'ભૂલ: $error';
  }

  @override
  String get editBusinessInfo => 'વ્યવસાય માહિતી સંપાદિત કરો';

  @override
  String get switchOrAddBusiness => 'વ્યવસાય બદલો અથવા ઉમેરો';

  @override
  String get noBusinessRegistered => 'કોઈ વ્યવસાય નોંધાયેલ નથી';

  @override
  String get createShopPrompt =>
      'Dhondoo To પર વેચાણ શરૂ કરવા માટે દુકાન અથવા સેવા પ્રોફાઇલ બનાવો';

  @override
  String get createBusinessNow => 'હમણાં વ્યવસાય બનાવો';

  @override
  String get shopOperatingStatus => 'દુકાન સંચાલન સ્થિતિ';

  @override
  String get autoBasedOnTimings => 'ઓટો (સમય અનુસાર)';

  @override
  String get openManuallyOpened => 'ખુલ્લું (મેન્યુઅલી ખોલેલું)';

  @override
  String get closedManuallyClosed => 'બંધ (મેન્યુઅલી બંધ કરેલું)';

  @override
  String get manualOverrideLabel => 'મેન્યુઅલ ઓવરરાઇડ';

  @override
  String get openLabel => 'ખુલ્લું';

  @override
  String get closedLabel => 'બંધ';

  @override
  String get autoScheduleLabel => 'ઓટો શેડ્યૂલ';

  @override
  String acceptingOrdersStatus(String status) {
    return 'ઓર્ડર્સ સ્વીકારી રહ્યા છે ($status)';
  }

  @override
  String autoTimingsValue(String open, String close) {
    return 'ઓટો ($open - $close)';
  }

  @override
  String get noPaymentQrNoteAdded => 'કોઈ પેમેન્ટ QR અથવા નોંધ ઉમેરેલ નથી';

  @override
  String get socialMediaLinks => 'સોશિયલ મીડિયા લિંક્સ';

  @override
  String socialLinksCount(int count) {
    return '$count લિંક્સ ઉમેરેલ છે';
  }

  @override
  String get noSocialLinksAdded => 'કોઈ સોશિયલ લિંક્સ ઉમેરેલ નથી';

  @override
  String get createBillingReceipt => 'બિલિંગ અને રસીદ બનાવો';

  @override
  String get createReceiptSubtitle =>
      'સત્તાવાર બિલ બનાવો, કુલ ગણતરી કરો અને ઓર્ડર્સ ટ્રેક કરો';

  @override
  String get viewDashboardAndOrders => 'ડેશબોર્ડ અને ઓર્ડર્સ જુઓ';

  @override
  String get manageProductsAndServices =>
      'ઉત્પાદનો, સેવાઓ અને ઓર્ડર્સ મેનેજ કરો';

  @override
  String get businessInfoSaved => 'વ્યવસાય માહિતી';

  @override
  String get businessNameLabel => 'વ્યવસાયનું નામ';

  @override
  String get typeLabel => 'પ્રકાર';

  @override
  String get slugLabel => 'સ્લગ';

  @override
  String get statusLabel => 'સ્થિતિ:';

  @override
  String get changeProfileLogo => 'પ્રોફાઇલ લોગો બદલો';

  @override
  String get changeShopBanner => 'દુકાન બેનર બદલો (16:9)';

  @override
  String get deleteBusiness => 'વ્યવસાય કાઢી નાખો';

  @override
  String get areYouSure => 'શું તમને ખાતરી છે?';

  @override
  String deleteBusinessWarning(String name) {
    return 'આ \"$name\" અને તેની સાથે જોડાયેલા તમામ ઉત્પાદનો, સેવાઓ અને રીલ્સ કાયમ માટે કાઢી નાખશે. આ પૂર્વવત્ કરી શકાશે નહીં.';
  }

  @override
  String get businessDeletedSuccess => 'વ્યવસાય સફળતાપૂર્વક કાઢી નખાયો';

  @override
  String failedToDelete(String error) {
    return 'કાઢી નાખવામાં નિષ્ફળ: $error';
  }

  @override
  String get primaryUpiRequiredForLink =>
      'લિંક પરથી QR કોડ બનાવવા માટે કૃપા કરીને પહેલા તમારી પ્રાથમિક UPI ID દાખલ કરો.';

  @override
  String get qrGeneratedFromUpi =>
      'તમારી UPI ID પરથી QR કોડ બન્યો! અપલોડ કરવા માટે સાચવો પર ટેપ કરો.';

  @override
  String failedToGenerateQr(String error) {
    return 'QR બનાવવામાં નિષ્ફળ: $error';
  }

  @override
  String get qr1Uploaded => 'QR 1 સફળતાપૂર્વક અપલોડ થયો!';

  @override
  String get qr2Uploaded => 'QR 2 સફળતાપૂર્વક અપલોડ થયો!';

  @override
  String failedToUploadQr(String error) {
    return 'QR અપલોડ કરવામાં નિષ્ફળ: $error';
  }

  @override
  String get paymentDetailsSaved => 'ચુકવણી વિગતો સફળતાપૂર્વક સાચવાઈ! 💰';

  @override
  String failedToSavePayment(String error) {
    return 'ચુકવણી વિગતો સાચવવામાં નિષ્ફળ: $error';
  }

  @override
  String get primaryQrLabel => 'પ્રાથમિક QR કોડ';

  @override
  String get primaryQrTitle => 'પ્રાથમિક ચુકવણી QR ગોઠવો';

  @override
  String get secondaryQrTitle => 'ગૌણ ચુકવણી QR ગોઠવો';

  @override
  String get upiIdInvalidAt =>
      'કૃપા કરીને \"@\" ધરાવતી માન્ય UPI ID દાખલ કરો (દા.ત. name@okaxis)';

  @override
  String get paymentSetupHeaderDesc =>
      'ઓર્ડર માટે ચુકવણી કરતી વખતે ગ્રાહકો તમારા અપલોડ કરેલા QR કોડ અને UPI ID જોશે.';

  @override
  String get primaryUpiRequiredHint =>
      'દા.ત. myshop@okicici અથવા 9876543210@ybl';

  @override
  String get secondaryUpiOptionalLabel => 'ગૌણ UPI ID (વૈકલ્પિક)';

  @override
  String get secondaryUpiHint => 'દા.ત. backup@paytm';

  @override
  String get qrCodesSectionTitle => 'ચુકવણી QR કોડ (મહત્તમ ૨)';

  @override
  String get qr1Label => 'QR કોડ 1 (પ્રાથમિક)';

  @override
  String get qr2Label => 'QR કોડ 2 (બેકઅપ / વૈકલ્પિક)';

  @override
  String get generateFromUpiBtn => 'UPI માંથી બનાવો';

  @override
  String get uploadQrBtn => 'QR અપલોડ કરો';

  @override
  String get paymentInstructionsHint =>
      'દા.ત. ચુકવણી પછી ચેટ પર સ્ક્રીનશોટ મોકલો, અથવા કેશ ઓન ડિલિવરી માટે કોલ કરો.';

  @override
  String get socialLinksUpdated => 'સોશિયલ લિંક્સ અપડેટ થઈ!';

  @override
  String failedToSaveSocialLinks(String error) {
    return 'સોશિયલ મીડિયા લિંક્સ સેવ કરવામાં નિષ્ફળ: $error';
  }

  @override
  String get manageSocialLinks => 'સોશિયલ લિંક્સ મેનેજ કરો';

  @override
  String get socialLinksHeaderDesc =>
      'તમારા દુકાન પેજના તળિયે સીધી લિંક્સ બતાવવા માટે તમારી સોશિયલ પ્રોફાઇલ્સ ઉમેરો.';

  @override
  String get instagramProfileUrl => 'Instagram પ્રોફાઇલ URL';

  @override
  String get facebookPageUrl => 'Facebook પેજ URL';

  @override
  String get youtubeChannelUrl => 'YouTube ચેનલ URL';

  @override
  String get whatsappNumberOrLink => 'WhatsApp નંબર / લિંક';

  @override
  String get whatsappHint => '૧૦ અંકનો નંબર અથવા https://wa.me/...';

  @override
  String get snapchatProfileUrl => 'Snapchat પ્રોફાઇલ URL';

  @override
  String get linkedinProfileUrl => 'LinkedIn પ્રોફાઇલ URL';

  @override
  String get emailAddress => 'ઈમેલ સરનામું';

  @override
  String get emailHint => 'contact@yourshop.com';

  @override
  String get saveSocialLinksBtn => 'સોશિયલ લિંક્સ સાચવો';

  @override
  String get savingDots => 'સાચવી રહ્યું છે...';

  @override
  String get qrCodeDownloaded => 'QR કોડ ડાઉનલોડ થયો!';

  @override
  String failedToSaveQr(String error) {
    return 'QR સાચવવામાં નિષ્ફળ: $error';
  }

  @override
  String shareShopQrText(String name, String url) {
    return 'Dhondoo To પર $name જોવા માટે સ્કેન કરો!\n$url';
  }

  @override
  String copiedProfileUrl(String url) {
    return '$url કોપી થયું';
  }

  @override
  String get verifiedMerchant => 'ચકાસાયેલ વેપારી';

  @override
  String get scanQrToOpenShop => 'દુકાન સીધી ખોલવા માટે QR સ્કેન કરો';

  @override
  String get shareLink => 'લિંક શેર કરો';

  @override
  String get saveQr => 'QR સાચવો';

  @override
  String get openShopUrl => 'દુકાન URL ખોલો';

  @override
  String get selectYourRole => 'તમારી ભૂમિકા પસંદ કરો';

  @override
  String get roleCustomerTitle => 'ગ્રાહક';

  @override
  String get roleCustomerSubtitle => 'નજીકની દુકાનો જુઓ અને વસ્તુઓ ખરીદો';

  @override
  String get roleShopkeeperTitle => 'દુકાનદાર / વ્યવસાય';

  @override
  String get roleShopkeeperSubtitle => 'તમારી ડિજિટલ દુકાન બનાવો અને મેનેજ કરો';

  @override
  String get businessTypeRetail => 'રિટેલ સ્ટોર';

  @override
  String get businessTypeGrocery => 'કરિયાણા / ગ્રોસરી';

  @override
  String get businessTypeRestaurant => 'રેસ્ટોરન્ટ / કાફે';

  @override
  String get businessTypePharmacy => 'ફાર્મસી / મેડિકલ';

  @override
  String get businessTypeService => 'સેવા પ્રદાતા';

  @override
  String get businessTypeB2b => 'B2B સપ્લાયર / જથ્થાબંધ';

  @override
  String get businessTypeOther => 'અન્ય';

  @override
  String failedToPickBanner(String error) {
    return 'બેનર પસંદ કરવામાં નિષ્ફળ: $error';
  }

  @override
  String gpsAcquiredHighAccuracy(int accuracy) {
    return 'લાઇવ GPS પ્રાપ્ત થયું (ચોકસાઈ: ±${accuracy}m)';
  }

  @override
  String get gpsWeakIndoorNotice =>
      'GPS નબળું/ઇનડોર છે. સેટેલાઇટ નકશા પર ચોક્કસ સ્થાન પસંદ કરવા \"નકશા પર દુકાન પિન કરો\" પર ટેપ કરો.';

  @override
  String failedToGetGps(String error) {
    return 'GPS સ્થાન મેળવવામાં નિષ્ફળ: $error';
  }

  @override
  String failedToUploadBanner(String error) {
    return 'બેનર અપલોડ કરવામાં નિષ્ફળ: $error';
  }

  @override
  String get uploadShopBannerRequired =>
      'કૃપા કરીને દુકાન બેનર અપલોડ કરો (16:9 લેન્ડસ્કેપ)';

  @override
  String get selectLocationRequired =>
      'કૃપા કરીને નકશા પર તમારી દુકાનનું સ્થાન પસંદ કરો અથવા લાઇવ GPS વાપરો';

  @override
  String get shopUpdateRequestSubmitted =>
      'એડમિન સમીક્ષા માટે દુકાન અપડેટ વિનંતી સબમિટ થઈ!';

  @override
  String failedToSaveShop(String error) {
    return 'દુકાન સાચવવામાં નિષ્ફળ: $error';
  }

  @override
  String get locationAddressMismatch => 'સ્થાન અને સરનામામાં અસંગતતા';

  @override
  String get locationMismatchDesc =>
      'તમે ટાઇપ કરેલું સરનામું તમારા પસંદ કરેલા નકશા પિન/GPS કોઓર્ડિનેટ્સ સાથે મેળ ખાતું નથી.';

  @override
  String get editAddress => 'સરનામું સંપાદિત કરો';

  @override
  String get movePinToAddress => 'પિન સરનામા પર ખસેડો';

  @override
  String get autoFillFromGps => 'GPS માંથી આપમેળે ભરો';

  @override
  String get noticeTitle => 'સૂચના';

  @override
  String get reviewBtn => 'સમીક્ષા કરો';

  @override
  String get proceedBtn => 'આગળ વધો';

  @override
  String mismatchState(String expected, String entered) {
    return 'રાજ્યમાં વિસંગતતા: નકશા પિન $expected માં છે, $entered માં નહીં.';
  }

  @override
  String mismatchPincode(String expected, String entered) {
    return 'પિનકોડ વિસંગતતા: પિન સ્થાન PIN $expected છે, $entered નહીં.';
  }

  @override
  String mismatchManualPinDrift(String expected, String entered) {
    return 'પિન સ્થાન ($expected) તમારા ટાઇપ કરેલા સરનામા ($entered) સાથે મેળ ખાતું નથી. \"પિન સરનામા પર ખસેડો\" પર ટેપ કરો અથવા નકશા પર પિન ગોઠવો.';
  }

  @override
  String mismatchDistanceCritical(String distance) {
    return 'સરનામું તમારા વર્તમાન GPS સ્થાનથી $distance km દૂર છે.';
  }

  @override
  String mismatchDistanceMinor(String distance) {
    return 'ટાઇપ કરેલું સરનામું GPS પિનથી ~$distance km દૂર છે. મેન્યુઅલ પિન સાથે આગળ વધી રહ્યા છીએ.';
  }

  @override
  String mismatchDistrict(String expected, String entered) {
    return 'જિલ્લામાં વિસંગતતા: પિન $expected જિલ્લામાં છે, $entered માં નહીં.';
  }

  @override
  String get uploadStorefrontBanner => 'દુકાન બેનર અપલોડ કરો *';

  @override
  String get required16by9 => 'જરૂરી (16:9 લેન્ડસ્કેપ)';

  @override
  String get shopBanner16by9 => 'દુકાન બેનર (16:9) *';

  @override
  String get shopNameMin3 => 'દુકાનનું નામ ઓછામાં ઓછા ૩ અક્ષરોનું હોવું જોઈએ';

  @override
  String get valid10DigitMobile => 'માન્ય ૧૦ અંકનો મોબાઇલ નંબર દાખલ કરો';

  @override
  String get businessTypeRequired => 'વ્યવસાયનો પ્રકાર *';

  @override
  String get shopLocationAndAddress => 'દુકાનનું સ્થાન અને સરનામું';

  @override
  String get autoDetectingAddress => 'સરનામું આપમેળે શોધી રહ્યું છે...';

  @override
  String get pincode6DigitsRequired => '૬ અંકનો પિનકોડ જરૂરી છે';

  @override
  String get hideProductsWhenClosed => 'બંધ હોય ત્યારે પ્રોડક્ટ્સ છુપાવો';

  @override
  String get hideProductsWhenClosedSub =>
      'જ્યારે સ્ટોર CLOSED હોય ત્યારે કેટલોગ છુપાવો.';

  @override
  String get exactMapPin => 'ચોક્કસ નકશા પિન';

  @override
  String get gpsReady => 'GPS તૈયાર';

  @override
  String get refreshLiveGps => 'લાઇવ GPS રિફ્રેશ કરો';

  @override
  String get indoorGpsWarning =>
      'ઇનડોર GPS થોડું ખસી શકે છે. નીચે સેટેલાઇટ નકશા પર તમારી દુકાનનું ચોક્કસ ચિહ્ન તપાસો.';

  @override
  String get pinpointShopOnMap => 'નકશા પર દુકાન પિન કરો (સેટેલાઇટ)';

  @override
  String get adjustExactPinOnMap => 'નકશા પર ચોક્કસ પિન ગોઠવો (સેટેલાઇટ)';

  @override
  String get verifyingLocation => 'સ્થાન ચકાસી રહ્યું છે...';

  @override
  String get savingShop => 'દુકાન સાચવી રહ્યું છે...';

  @override
  String get editModeReviewNotice =>
      'વિગતો અપડેટ કરવાથી એડમિનને સમીક્ષા વિનંતી મોકલવામાં આવે છે.';

  @override
  String get uploadAtLeastOneProductImage =>
      'કૃપા કરીને ઓછામાં ઓછી એક ઉત્પાદન છબી અપલોડ કરો';

  @override
  String get businessIdMissingCreateFirst =>
      'વ્યવસાય ID ખૂટે છે. કૃપા કરીને પહેલા વ્યવસાય બનાવો.';

  @override
  String get productUpdatedSuccess => 'ઉત્પાદન સફળતાપૂર્વક અપડેટ થયું';

  @override
  String get productAddedSuccess => 'ઉત્પાદન સફળતાપૂર્વક ઉમેરાયું';

  @override
  String get photos1To4Required => 'ફોટા (૧–૪) *';

  @override
  String get addPhoto => 'ફોટો ઉમેરો';

  @override
  String get productNameRequired => 'ઉત્પાદનનું નામ *';

  @override
  String get productNameMin2 =>
      'ઉત્પાદનનું નામ ઓછામાં ઓછા ૨ અક્ષરોનું હોવું જોઈએ';

  @override
  String get priceRupeesRequired => 'કિંમત (₹) *';

  @override
  String get validPriceRequired => 'માન્ય કિંમત જરૂરી છે';

  @override
  String get validQuantityRequired => 'માન્ય જથ્થો જરૂરી છે';

  @override
  String get categoryRequiredStar => 'શ્રેણી *';

  @override
  String get categoryRequired => 'શ્રેણી જરૂરી છે';

  @override
  String get visibilityRequired => 'દૃશ્યતા *';

  @override
  String get qualityRequired => 'ગુણવત્તા *';

  @override
  String get orderTypeRequired => 'ઓર્ડર પ્રકાર *';

  @override
  String get badgeRequired => 'બેજ *';

  @override
  String get descriptionRequiredStar => 'વર્ણન *';

  @override
  String get descriptionRequired => 'વર્ણન જરૂરી છે';

  @override
  String get updateProductBtn => 'ઉત્પાદન અપડેટ કરો';

  @override
  String get uploadServiceThumbnailRequired =>
      'કૃપા કરીને સેવા થંબનેલ ફોટો અપલોડ કરો';

  @override
  String get serviceUpdatedSuccess => 'સેવા સફળતાપૂર્વક અપડેટ થઈ';

  @override
  String get serviceAddedSuccess => 'સેવા સફળતાપૂર્વક ઉમેરાઈ';

  @override
  String get serviceThumbnailPhotoRequired => 'સેવા થંબનેલ (ફોટો) *';

  @override
  String get uploadServicePhoto => 'સેવા ફોટો અપલોડ કરો';

  @override
  String get servicePromoVideoOptional => 'સેવા પ્રોમો વિડિયો (વૈકલ્પિક)';

  @override
  String get videoUploaded => 'વિડિયો અપલોડ થયો';

  @override
  String get addShortVideo => 'ટૂંકો વિડિયો ઉમેરો';

  @override
  String get serviceNameRequired => 'સેવાનું નામ *';

  @override
  String get serviceNameMin2 => 'સેવાનું નામ ઓછામાં ઓછા ૨ અક્ષરોનું હોવું જોઈએ';

  @override
  String get startingPriceRupeesRequired => 'શરૂઆતની કિંમત (₹) *';

  @override
  String get durationExampleRequired => 'સમયગાળો * (દા.ત. ૧ કલાક)';

  @override
  String get durationRequired => 'સમયગાળો જરૂરી છે';

  @override
  String get suggestionRequired => 'સૂચન *';

  @override
  String get serviceDescriptionRequired => 'સેવાનું વર્ણન *';

  @override
  String get updateServiceBtn => 'સેવા અપડેટ કરો';

  @override
  String get uploadReelVideoRequired => 'કૃપા કરીને રીલ માટે વિડિયો અપલોડ કરો';

  @override
  String get uploadReelCoverRequired =>
      'કૃપા કરીને રીલ માટે કવર થંબનેલ (9:16) અપલોડ કરો';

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
  String get verifiedOnPlatform => 'Dhondoo To પ્લેટફોર્મ પર ચકાસાયેલ';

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
    return 'સબમિશન નિષ્ફળ: $error';
  }

  @override
  String get selectFileAndUpload => 'ફાઇલ પસંદ કરો અને અપલોડ કરો';

  @override
  String get uploadDocumentBtn => 'દસ્તાવેજ અપલોડ કરો';

  @override
  String get reelUpdatedSuccess => 'રીલ સફળતાપૂર્વક અપડેટ થઈ';

  @override
  String get reelPublishedSuccess => 'રીલ સફળતાપૂર્વક પ્રકાશિત થઈ';

  @override
  String failedToSaveReel(String error) {
    return 'રીલ સાચવવામાં નિષ્ફળ: $error';
  }

  @override
  String get reelVideoRequired => 'રીલ વિડિયો *';

  @override
  String get videoReady => 'વિડિયો તૈયાર છે';

  @override
  String get uploadVideoRequired => 'વિડિયો અપલોડ કરો *';

  @override
  String get cover9by16Required => 'કવર (9:16) *';

  @override
  String get uploadCoverRequired => 'કવર અપલોડ કરો *';

  @override
  String get reelTitleRequired => 'રીલ શીર્ષક *';

  @override
  String get reelTitleMin2 => 'રીલ શીર્ષક ઓછામાં ઓછા ૨ અક્ષરોનું હોવું જોઈએ';

  @override
  String get descriptionCaptionRequired => 'વર્ણન / કેપ્શન *';

  @override
  String get updateReelBtn => 'રીલ અપડેટ કરો';

  @override
  String get publishReelBtn => 'રીલ પ્રકાશિત કરો';

  @override
  String get enumRefurbished => 'રિફર્બિશ્ડ';

  @override
  String get enumUsed => 'વપરાયેલ (સેકન્ડ-હેન્ડ)';

  @override
  String get enumEconomy => 'ઇકોનોમી';

  @override
  String get enumCustom => 'કસ્ટમ';

  @override
  String get enumBulk => 'જથ્થાબંધ';

  @override
  String get enumRegular => 'નિયમિત';

  @override
  String get enumFeatured => 'ફીચર્ડ';

  @override
  String get enumBestseller => 'બેસ્ટસેલર';

  @override
  String get enumNewArrival => 'નવું આગમન';

  @override
  String get enumDiscount => 'ડિસ્કાઉન્ટ';

  @override
  String get enumBooking => 'બુકિંગ';

  @override
  String get enumOnSite => 'ઓન-સાઇટ';

  @override
  String get enumRemote => 'રિમોટ';

  @override
  String get enumDefault => 'ડિફોલ્ટ';

  @override
  String get enumPopular => 'લોકપ્રિય';

  @override
  String get enumBestValue => 'બેસ્ટ વેલ્યુ';

  @override
  String get enumTopRated => 'ટોપ રેટેડ';

  @override
  String get scanQrShort => 'QR સ્કેન';

  @override
  String get yourBusiness => 'તમારો વ્યવસાય';

  @override
  String get businessAlreadyVerified => 'આ વ્યવસાય પહેલેથી જ ચકાસાયેલ છે!';

  @override
  String get switchBusinessAccount => 'વ્યવસાય ખાતું બદલો';

  @override
  String get addBusiness => 'વ્યવસાય ઉમેરો';

  @override
  String switchedActiveBusiness(String name) {
    return 'સક્રિય વ્યવસાય $name પર બદલાયો';
  }

  @override
  String errorLoadingBusinesses(String error) {
    return 'વ્યવસાય લોડ કરવામાં ભૂલ: $error';
  }

  @override
  String get addAnotherBusiness => 'બીજો વ્યવસાય ઉમેરો';

  @override
  String get businessDocuments => 'વ્યવસાય દસ્તાવેજો';

  @override
  String get businessDocsSubtitle => 'વ્યવસાય નોંધણી અને સરનામા પુરાવો';

  @override
  String get manageYourAccount => 'તમારું ખાતું મેનેજ કરો';

  @override
  String get updateInfo => 'માહિતી અપડેટ કરો';

  @override
  String get deleteAcc => 'ખાતું કાઢી નાખો';

  @override
  String get verifyYourBusinessBeta => 'તમારો વ્યવસાય ચકાસો (બીટા)';

  @override
  String get viewSubscriptionBeta => 'સબ્સ્ક્રિપ્શન જુઓ (બીટા)';

  @override
  String get viewYourDocument => 'તમારો દસ્તાવેજ જુઓ';

  @override
  String get radiusLabel => 'ત્રિજ્યા:';

  @override
  String get radiusMax => '100km (મહત્તમ)';

  @override
  String get previewLabel => 'પૂર્વાવલોકન';

  @override
  String get closeShop => 'દુકાન બંધ કરો';

  @override
  String get openShop => 'દુકાન ખોલો';

  @override
  String couldNotOpenLink(String error, Object url) {
    return 'લિંક ખોલી શકાઈ નથી: $error';
  }

  @override
  String connectWithName(String name) {
    return '$name સાથે જોડાઓ';
  }

  @override
  String get connectWithUs => 'અમારી સાથે જોડાઓ';

  @override
  String get officialVerifiedMerchant => 'સત્તાવાર ચકાસાયેલ વેપારી ✓';

  @override
  String get unavailableLabel => 'અનુપલબ્ધ';

  @override
  String get businessVerificationPending => 'વ્યવસાય ચકાસણી બાકી';

  @override
  String get officialPremisesVerificationVideo =>
      'સત્તાવાર પરિસર ચકાસણી વિડિયો';

  @override
  String get failedToPlayVerificationVideo => 'ચકાસણી વિડિયો ચલાવવામાં નિષ્ફળ';

  @override
  String get verifiedPremisesIdentity =>
      'ચકાસાયેલ પ્રત્યક્ષ પરિસર અને વેપારી ઓળખ';

  @override
  String get createNewReceiptOrder => 'નવી રસીદ અને ઓર્ડર બનાવો';

  @override
  String itemsCount(int count) {
    return '$count વસ્તુઓ';
  }

  @override
  String get deliverToCustomer => 'ગ્રાહકને ડિલિવરી:';

  @override
  String get deliveryAddressColon => 'ડિલિવરી સરનામું:';

  @override
  String get mapsShort => 'નકશો';

  @override
  String get acceptOrderAction => 'ઓર્ડર સ્વીકારો 🟢';

  @override
  String get rejectOrderAction => 'ઓર્ડર નકારો 🔴';

  @override
  String get confirmPaymentAction => 'ચુકવણીની પુષ્ટિ કરો 🟢';

  @override
  String get cancelOrderAction => 'ઓર્ડર રદ કરો 🔴';

  @override
  String get markReadyAction => 'તૈયાર ચિહ્નિત કરો 🟢';

  @override
  String get handedOverAction => 'સોંપી દીધું 🟢';

  @override
  String get dispatchCourierAction => 'કુરિયર / ડિસ્પેચ કરો 🟢';

  @override
  String get trackOrderAction => 'ઓર્ડર ટ્રેક કરો 🛵';

  @override
  String get cancelCourierAction => 'કુરિયર રદ કરો 🔴';

  @override
  String get bookingCourierProgress =>
      'કુરિયર બુક થઈ રહ્યું છે / સ્થિતિ અપડેટ થઈ રહી છે... ⏳';

  @override
  String get bookingCourierLabel => 'કુરિયર બુક થઈ રહ્યું છે... ⏳';

  @override
  String get markDeliveredAction => 'ડિલિવર ચિહ્નિત કરો 🟢';

  @override
  String get createEditReceiptAction => 'રસીદ બનાવો / સંપાદિત કરો 📄';

  @override
  String get payShopViaUpiAction =>
      'UPI (GPay/PhonePe/Paytm) દ્વારા દુકાનને ચૂકવો ⚡';

  @override
  String get viewDownloadReceiptAction => 'રસીદ જુઓ / ડાઉનલોડ કરો 📄';

  @override
  String get liveTrackDeliveryAction => 'ડિલિવરી લાઇવ ટ્રેક કરો 🛵';

  @override
  String get confirmParcelReceivedAction =>
      'પાર્સલ મળ્યાની પુષ્ટિ કરો / ડિલિવર ચિહ્નિત કરો ✅';

  @override
  String get cancelCourierTitle => 'કુરિયર રદ કરવું?';

  @override
  String get cancelCourierConfirmBody =>
      'શું તમે ખરેખર આ કુરિયર બુકિંગ રદ કરવા માંગો છો? આ ગ્રાહકને સૂચિત કરશે અને ઓર્ડર ફરી તૈયાર સ્થિતિમાં આવશે.';

  @override
  String get noKeepBooking => 'ના, બુકિંગ રાખો';

  @override
  String get courierBookingCancelled => 'કુરિયર બુકિંગ રદ થયું ❌';

  @override
  String failedToCancelCourier(String error) {
    return 'કુરિયર રદ કરવામાં નિષ્ફળ: $error';
  }

  @override
  String get yesCancelCourier => 'હા, કુરિયર રદ કરો';

  @override
  String couldNotOpenTrackingUrl(String url) {
    return 'ટ્રેકિંગ URL ખોલી શકાયું નહીં: $url';
  }

  @override
  String get liveTrackingUnavailable =>
      'લાઇવ ટ્રેકિંગ લિંક હજી ઉપલબ્ધ નથી. વિક્રેતાનો સંપર્ક કરો અથવા કુરિયર પિકઅપની રાહ જુઓ.';

  @override
  String get statusPaymentConfirmed => 'ચુકવણી પુષ્ટિ થઈ';

  @override
  String get statusDispatched => 'ડિસ્પેચ થયું';

  @override
  String get statusOutForDelivery => 'ડિલિવરી માટે નીકળ્યું';

  @override
  String get statusOrderCancelled => 'ઓર્ડર રદ થયો';

  @override
  String get statusOrderRejectedByShop => 'દુકાન દ્વારા ઓર્ડર નકારાયો';

  @override
  String get stepPlaced => 'આપ્યો';

  @override
  String get stepAccepted => 'સ્વીકાર્યો';

  @override
  String get stepPreparing => 'તૈયાર થઈ રહ્યું છે';

  @override
  String get stepOnWay => 'રસ્તામાં';

  @override
  String get stepDelivered => 'ડિલિવર';

  @override
  String get catalogEmptyNotice =>
      'તમારી દુકાનના કેટલોગમાં હજી કોઈ ઉત્પાદનો નથી.';

  @override
  String get pickProductFromShop => 'તમારી દુકાનમાંથી ઉત્પાદન પસંદ કરો';

  @override
  String couldNotLoadShopProducts(String error) {
    return 'દુકાનના ઉત્પાદનો લોડ થઈ શક્યા નહીં: $error';
  }

  @override
  String enterItemNameIndex(int index) {
    return 'કૃપા કરીને આઇટમ #$index નું નામ દાખલ કરો';
  }

  @override
  String enterItemPricePositive(String name) {
    return 'કૃપા કરીને \"$name\" માટે કિંમત (> 0) દાખલ કરો';
  }

  @override
  String failedToCreateReceiptOrder(String error) {
    return 'રસીદ અને ઓર્ડર બનાવવામાં નિષ્ફળ: $error';
  }

  @override
  String get noShopToCreateReceipt =>
      'રસીદ બનાવવા માટે તમારે પહેલા દુકાન બનાવવી પડશે.';

  @override
  String get createReceiptAndOrder => 'રસીદ અને ઓર્ડર બનાવો';

  @override
  String get customerDetails => 'ગ્રાહક વિગતો';

  @override
  String get customerNameRequired => 'ગ્રાહકનું નામ *';

  @override
  String get enterCustomerName => 'ગ્રાહકનું નામ દાખલ કરો';

  @override
  String get customerPhoneRequired => 'ગ્રાહક ફોન નંબર *';

  @override
  String get enterValidPhone => 'માન્ય ફોન નંબર દાખલ કરો';

  @override
  String get counterPickup => 'કાઉન્ટર / પિકઅપ';

  @override
  String get homeDelivery => 'હોમ ડિલિવરી 🚗💨';

  @override
  String get deliveryAddressRequired => 'ડિલિવરી સરનામું *';

  @override
  String get deliveryChargeOptional => 'ડિલિવરી ચાર્જ (₹) (વૈકલ્પિક)';

  @override
  String get orderPaymentStatus => 'ઓર્ડર / ચુકવણી સ્થિતિ';

  @override
  String get deliveredPaid => 'ડિલિવર / ચુકવણી પૂર્ણ';

  @override
  String get acceptedPending => 'સ્વીકૃત / બાકી';

  @override
  String get noteOptional => 'નોંધ (વૈકલ્પિક)';

  @override
  String get itemsParticulars => 'વસ્તુઓ / વિગતો';

  @override
  String get catalogBtn => 'કેટલોગ';

  @override
  String itemIndexNameRequired(int index) {
    return 'આઇટમ #$index નામ *';
  }

  @override
  String get unitPriceRequired => 'એકમ કિંમત (₹) *';

  @override
  String subtotalItemsCount(int count) {
    return 'પેટા-કુલ ($count વસ્તુઓ)';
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
  String get grandTotal => 'કુલ રકમ';

  @override
  String get creatingOrderAndReceipt => 'ઓર્ડર અને રસીદ બની રહી છે...';

  @override
  String get createOrderAndGenerateReceipt => 'ઓર્ડર બનાવો અને રસીદ જનરેટ કરો';

  @override
  String get orderReceiptUpdated => 'ઓર્ડર અને રસીદ સફળતાપૂર્વક અપડેટ થઈ!';

  @override
  String failedToUpdateReceipt(String error) {
    return 'રસીદ અપડેટ કરવામાં નિષ્ફળ: $error';
  }

  @override
  String shareOrderReceiptFromShop(String id, String shop) {
    return '$shop તરફથી ઓર્ડર રસીદ #$id';
  }

  @override
  String shareOrderReceiptId(String id) {
    return 'ઓર્ડર રસીદ #$id';
  }

  @override
  String couldNotShareReceipt(String error) {
    return 'રસીદ શેર કરી શકાઈ નહીં: $error';
  }

  @override
  String get editOrderAndReceipt => 'ઓર્ડર અને રસીદ સંપાદિત કરો';

  @override
  String get orderReceiptPreview => 'ઓર્ડર રસીદ પૂર્વાવલોકન';

  @override
  String get orderReceipt => 'ઓર્ડર રસીદ';

  @override
  String get editItemsDetailsTooltip => 'વસ્તુઓ / વિગતો સંપાદિત કરો';

  @override
  String get shareDownloadReceiptTooltip => 'રસીદ શેર / ડાઉનલોડ કરો';

  @override
  String get shareDownloadReceiptBtn => 'રસીદ શેર / ડાઉનલોડ કરો';

  @override
  String get editOrderReceiptDetails => 'ઓર્ડર અને રસીદ વિગતો સંપાદિત કરો';

  @override
  String get deliveryAddressOptional => 'ડિલિવરી સરનામું (વૈકલ્પિક)';

  @override
  String get saveAndUpdateReceipt => 'સાચવો અને રસીદ અપડેટ કરો';

  @override
  String get officialOrderReceipt => 'સત્તાવાર ઓર્ડર રસીદ';

  @override
  String get phonePrefix => 'ફોન: ';

  @override
  String get shopQr => 'દુકાન QR';

  @override
  String get orderIdPrefix => 'ઓર્ડર ID: ';

  @override
  String get counterPickupUpper => 'કાઉન્ટર / પિકઅપ';

  @override
  String get homeDeliveryUpper => 'હોમ ડિલિવરી';

  @override
  String get customerNameUpper => 'ગ્રાહકનું નામ';

  @override
  String get customerPhoneUpper => 'ગ્રાહક ફોન';

  @override
  String get addressUpper => 'સરનામું';

  @override
  String get particularsUpper => 'વિગતો';

  @override
  String get qtyUpper => 'જથ્થો';

  @override
  String get rateUpper => 'દર';

  @override
  String get amountUpper => 'રકમ';

  @override
  String get totalUpper => 'કુલ';

  @override
  String get rupeesInWordsPrefix => 'શબ્દોમાં રૂપિયા: ';

  @override
  String get notePrefix => 'નોંધ: ';

  @override
  String forShopUpper(String shop) {
    return 'માટે $shop';
  }

  @override
  String get authorizedSignature => 'અધિકૃત સહી';

  @override
  String get orderPaymentTitle => 'ઓર્ડર ચુકવણી';

  @override
  String orderShopSubtitle(String id, String shop) {
    return 'ઓર્ડર #$id • $shop';
  }

  @override
  String get shareQr => 'QR શેર કરો';

  @override
  String get downloadQr => 'QR ડાઉનલોડ કરો';

  @override
  String get totalPayableUpper => 'કુલ ચૂકવવાપાત્ર રકમ';

  @override
  String get noQrUploadedNotice =>
      'આ દુકાનદાર દ્વારા હજી કોઈ QR કોડ અપલોડ કરાયો નથી.\nતમે નીચેની તેમની UPI ID પર ચુકવણી કરી શકો છો.';

  @override
  String get scanAndPayAnyUpi =>
      'કોઈપણ UPI એપ (GPay, PhonePe, Paytm, BHIM) થી સ્કેન કરી ચૂકવો';

  @override
  String get payViaUpiAppTitle =>
      'UPI એપ (GPay / PhonePe / Paytm) દ્વારા ચૂકવો';

  @override
  String payViaSecondaryUpiWithId(String upi) {
    return 'ગૌણ UPI ($upi) દ્વારા ચૂકવો';
  }

  @override
  String get payViaSecondaryUpi => 'ગૌણ UPI દ્વારા ચૂકવો';

  @override
  String get primaryUpiId => 'પ્રાથમિક UPI ID';

  @override
  String get secondaryUpiId => 'ગૌણ UPI ID';

  @override
  String get shopPaymentNote => 'દુકાન ચુકવણી નોંધ';

  @override
  String get copied => 'કોપી થયું';

  @override
  String copiedPasteUpi(String label) {
    return '$label કોપી થયું! તમે તમારી UPI એપમાં પેસ્ટ કરી શકો છો.';
  }

  @override
  String get couldNotOpenPaymentApp =>
      'ચુકવણી એપ આપમેળે ખુલી શકી નહીં. QR કોડ વાપરો અથવા UPI ID કોપી કરો.';

  @override
  String get mainScannerQr => 'મુખ્ય સ્કેનર QR';

  @override
  String get scannerQr1TapFlip => 'સ્કેનર QR 1 (ઉલટાવવા ટેપ કરો 🔄)';

  @override
  String get scannerQr2TapFlip => 'સ્કેનર QR 2 (ઉલટાવવા ટેપ કરો 🔄)';

  @override
  String get noAddressStringProvided => 'કોઈ સરનામું આપવામાં આવ્યું નથી';

  @override
  String gpsCoordinatesValue(String coords) {
    return 'GPS કોઓર્ડિનેટ્સ: $coords';
  }

  @override
  String get customTrackingLinkOptional =>
      'કસ્ટમ ટ્રેકિંગ લિંક / URL (વૈકલ્પિક)';

  @override
  String get customTrackingHint => 'દા.ત. Uber/Porter/Dunzo ટ્રેકિંગ લિંક...';

  @override
  String get driverPartnerName => 'ડ્રાઇવર / પાર્ટનરનું નામ';

  @override
  String get driverNameExample => 'દા.ત. રમેશ';

  @override
  String get driverPhoneNumber => 'ડ્રાઇવરનો ફોન નંબર';

  @override
  String get statusMessageDeliveryNote => 'સ્થિતિ સંદેશ / ડિલિવરી નોંધ';

  @override
  String get statusMessageExample =>
      'દા.ત. રસ્તામાં છે! અંદાજિત ડિલિવરી ૨૦ મિનિટ.';

  @override
  String get updatingStatusDots => 'સ્થિતિ અપડેટ થઈ રહી છે...';

  @override
  String get liveDeliveryTrackingTitle => 'લાઇવ ડિલિવરી ટ્રેકિંગ 🛵';

  @override
  String orderPartnerSubtitle(String id, String partner) {
    return 'ઓર્ડર: #$id • પાર્ટનર: $partner';
  }

  @override
  String statusWithColon(String status) {
    return 'સ્થિતિ: $status';
  }

  @override
  String trackingIdEtaSubtitle(String id, String eta) {
    return 'ટ્રેકિંગ ID: $id • અંદાજિત સમય: $eta';
  }

  @override
  String get storePickupLocation => 'સ્ટોર પિકઅપ સ્થાન';

  @override
  String get customerDropoffDestination => 'ગ્રાહકનું ડ્રોપ-ઓફ સ્થળ';

  @override
  String get callAgent => 'એજન્ટને કોલ કરો';

  @override
  String get liveGpsMapSimulationActive => 'લાઇવ GPS નકશા સિમ્યુલેશન સક્રિય 📍';

  @override
  String get riderPositionBroadcast => 'રાઇડર સ્થિતિ: લાઇવ GPS પ્રસારણ સક્રિય';

  @override
  String get openExternalTrackingWebsite =>
      'બાહ્ય ડિલિવરી પાર્ટનર ટ્રેકિંગ વેબસાઇટ ખોલો 🌐';

  @override
  String get defaultPartnerSelf => 'દુકાન / સ્વ-ડિલિવરી';

  @override
  String get defaultRiderAgent => 'ડિલિવરી એજન્ટ';

  @override
  String get defaultDeliveryNote =>
      'ઓર્ડર ડિસ્પેચ થયો છે અને ડિલિવરી માટે નીકળી ગયો છે! 🛵';

  @override
  String get guidelinesRequiredError =>
      'આગળ વધતા પહેલા કૃપા કરીને ચકાસણી માર્ગદર્શિકા સ્વીકારો';

  @override
  String get paymentFailedCancelledError =>
      'ચુકવણી નિષ્ફળ ગઈ અથવા રદ કરવામાં આવી';

  @override
  String get paymentInitFailedError => 'ચુકવણી શરૂ કરવામાં નિષ્ફળ';

  @override
  String get documentUploadFailedError => 'દસ્તાવેજ અપલોડ નિષ્ફળ';

  @override
  String get videoSubmissionFailedError => 'વિડિયો સબમિશન નિષ્ફળ';

  @override
  String get tomorrowAt2Pm => 'આવતીકાલે બપોરે ૨:૦૦ વાગ્યે';

  @override
  String get requestEnterpriseAppointment =>
      'એન્ટરપ્રાઇઝ એપોઇન્ટમેન્ટની વિનંતી કરો';

  @override
  String get contactPersonNameRequired => 'સંપર્ક વ્યક્તિનું નામ *';

  @override
  String get mobilePhoneRequired => 'મોબાઇલ / ફોન નંબર *';

  @override
  String get preferredMeetingDateTime => 'પસંદગીની મીટિંગ તારીખ અને સમય';

  @override
  String get businessSizeSpecialReq => 'વ્યવસાયનું કદ અને વિશેષ જરૂરિયાતો';

  @override
  String get enterpriseRequirementsHint =>
      'દા.ત. ૫ સ્ટોર ચેઇન એકીકરણ, ERP સેટઅપ';

  @override
  String get fillNameAndPhoneError => 'કૃપા કરીને નામ અને ફોન નંબર ભરો.';

  @override
  String get appointmentRequestedTitle => 'એપોઇન્ટમેન્ટ વિનંતી મોકલાઈ!';

  @override
  String get appointmentRequestedBody =>
      'તમારી એન્ટરપ્રાઇઝ એપોઇન્ટમેન્ટ વિનંતી સફળતાપૂર્વક સબમિટ થઈ છે. અમારી એન્ટરપ્રાઇઝ ટીમ ટૂંક સમયમાં તમારો સંપર્ક કરશે.';

  @override
  String get submittingRequest => 'વિનંતી સબમિટ થઈ રહી છે...';

  @override
  String get submitAppointmentRequest => 'એપોઇન્ટમેન્ટ વિનંતી સબમિટ કરો';

  @override
  String get subscriptionPlans => 'સબ્સ્ક્રિપ્શન પ્લાન';

  @override
  String get businessVerificationRequired => 'વ્યવસાય ચકાસણી જરૂરી 🛡️';

  @override
  String get verificationRequiredForSubDesc =>
      'સબ્સ્ક્રિપ્શન પ્લાન ખરીદતા અથવા સક્રિય કરતા પહેલા તમારી વ્યવસાય ઓળખ સત્તાવાર રીતે ચકાસાયેલ હોવી આવશ્યક છે.';

  @override
  String get goToBusinessVerification => 'વ્યવસાય ચકાસણી પર જાઓ';

  @override
  String get mostPopular => 'સૌથી વધુ લોકપ્રિય';

  @override
  String get premiumPlan => 'પ્રીમિયમ પ્લાન';

  @override
  String get perMonthSuffix => '/ મહિનો';

  @override
  String get planFeatureUnlimitedListings =>
      'અમર્યાદિત ઉત્પાદન, સેવા અને રીલ લિસ્ટિંગ';

  @override
  String get planFeaturePriorityGps =>
      'પ્રાથમિકતા GPS શોધ અને ચકાસાયેલ વેપારી બેજ';

  @override
  String get planFeatureAnalyticsOrders =>
      'અદ્યતન એનાલિટિક્સ અને સીધા ગ્રાહક ઓર્ડર્સ';

  @override
  String get planFeaturePrioritySupport => '૨૪/૭ પ્રાથમિકતા સહાય';

  @override
  String get subscribePremiumBtn => '₹299.00 / મહિના માટે સબ્સ્ક્રાઇબ કરો';

  @override
  String get enterpriseUpper => 'એન્ટરપ્રાઇઝ';

  @override
  String get enterprisePlan => 'એન્ટરપ્રાઇઝ પ્લાન';

  @override
  String get customMultiStorePricing => 'કસ્ટમ મલ્ટી-સ્ટોર કિંમત';

  @override
  String get enterpriseFeatureMultiStore =>
      'મલ્ટી-સ્ટોર અને ચેઇન વ્યવસાય સંચાલન';

  @override
  String get enterpriseFeatureAccountManager =>
      'સમર્પિત ખાતા મેનેજર અને કસ્ટમ ઓનબોર્ડિંગ';

  @override
  String get enterpriseFeatureApiErp =>
      'કસ્ટમ API, ERP અને બિલિંગ સિસ્ટમ એકીકરણ';

  @override
  String get enterpriseFeatureMarketing =>
      'કસ્ટમાઇઝ્ડ માર્કેટિંગ અને સ્થાનિક અભિયાનો';

  @override
  String get businessVerificationTitle => 'વ્યવસાય ચકાસણી';

  @override
  String businessIdPrefix(String id) {
    return 'વ્યવસાય ID: $id';
  }

  @override
  String get unverifiedLabel => 'અચકાસાયેલ';

  @override
  String get selectVerificationPlan => 'ચકાસણી પ્લાન પસંદ કરો';

  @override
  String get recommendedSave49 => 'ભલામણ કરેલ • ₹49 બચાવો';

  @override
  String get verificationComboTitle => 'ચકાસણી + ૧-મહિના સબ્સ્ક્રિપ્શન કોમ્બો';

  @override
  String get verificationComboBullets =>
      '• સત્તાવાર ચકાસણી બેજ સમીક્ષા\n• ૧ મહિનો સંપૂર્ણ ઍક્સેસ: અમર્યાદિત ઉત્પાદનો, રીલ્સ અને ડિલિવરી\n• રિફંડ નીતિ: રદ કરવા પર ₹250.00 પરત (₹149 ચકાસણી ફી રખાશે)';

  @override
  String get verificationOnly => 'ફક્ત ચકાસણી';

  @override
  String get verificationOnlyBullets =>
      '• એક વખતની ચકાસણી પ્રક્રિયા ફી\n• ચકાસાયેલ બેજ માટે એડમિન સમીક્ષા\n• સંપૂર્ણપણે નોન-રિફંડેબલ';

  @override
  String get benefitsOfVerification => 'ચકાસણીના લાભો';

  @override
  String get benefitVerifiedStatusDesc =>
      'સફળ એડમિન મંજૂરી પછી સત્તાવાર ચકાસાયેલ વેપારી દરજ્જો મેળવો.';

  @override
  String get benefitIdentityValidationTitle => 'ઓળખ અને પુરાવા ચકાસણી';

  @override
  String get benefitIdentityValidationDesc =>
      'તમારી વ્યવસાય નોંધણી, સરનામા પુરાવા અને દુકાનના વિડિયોને પ્રમાણિત કરે છે.';

  @override
  String get benefitSubscriptionGrowthTitle => 'સબ્સ્ક્રિપ્શન અને વૃદ્ધિ';

  @override
  String get benefitSubscriptionGrowthDesc =>
      'અમર્યાદિત ઉત્પાદનો, રીલ્સ અને ડિલિવરી સુવિધાઓ અનલોક કરો.';

  @override
  String get comboRefundPolicyTitle => 'કોમ્બો ઓફર રિફંડ નીતિ';

  @override
  String get nonRefundablePolicyTitle => 'નોન-રિફંડેબલ નીતિ';

  @override
  String get comboRefundPolicyDesc =>
      'જો તમે સબ્સ્ક્રિપ્શન પ્લાન રદ કરો છો, તો તમારી ચુકવણી પદ્ધતિ પર ₹250.00 પરત કરવામાં આવશે. ₹149 ચકાસણી પ્રક્રિયા ફી નોન-રિફંડેબલ છે અને રાખવામાં આવશે.';

  @override
  String get nonRefundablePolicyDesc =>
      'તમારી ચકાસણી અરજી નકારવામાં આવે તો પણ ₹149 ચકાસણી ફી નોન-રિફંડેબલ છે. જો એડમિન સુધારેલા પુરાવા માંગે, તો તમે વધારાની ફી વિના ફરી સબમિટ કરી શકો છો.';

  @override
  String get verificationProcess => 'ચકાસણી પ્રક્રિયા';

  @override
  String get verifStep1 => 'માર્ગદર્શિકા વાંચો અને તમારો પ્લાન પસંદ કરો.';

  @override
  String get verifStep2Combo =>
      'Razorpay દ્વારા ₹399.00 (ચકાસણી + ૧ મહિનો સબ્સ્ક્રિપ્શન) ચૂકવો.';

  @override
  String get verifStep2Standard => 'Razorpay દ્વારા ₹149.00 ચકાસણી ફી ચૂકવો.';

  @override
  String get verifStep3 =>
      'વ્યવસાય દસ્તાવેજો (GST/નોંધણી/ઓળખ પુરાવો) સબમિટ કરો.';

  @override
  String get verifStep4 =>
      'દસ્તાવેજો મંજૂર થયા પછી, ૧૫-૩૦ સેકન્ડનો દુકાન વિડિયો અપલોડ કરો.';

  @override
  String get verifStep5 => 'એડમિન સમીક્ષા અને સત્તાવાર વ્યવસાય ચકાસણી બેજ!';

  @override
  String get guidelinesCheckboxCombo =>
      'મેં માર્ગદર્શિકા વાંચી છે અને સંમત છું. હું સમજું છું કે ₹399 માંથી સબ્સ્ક્રિપ્શન રદ કરવા પર ₹250 રિફંડેબલ છે, જ્યારે ₹149 ચકાસણી ફી નોન-રિફંડેબલ છે.';

  @override
  String get guidelinesCheckboxStandard =>
      'મેં ચકાસણી માર્ગદર્શિકા વાંચી અને સમજી છે. હું સમજું છું કે મારી અરજી મંજૂર ન થાય તો પણ ₹149 ચકાસણી ફી નોન-રિફંડેબલ છે.';

  @override
  String get processingBillingTransaction =>
      'બિલિંગ ટ્રાન્ઝેક્શન પ્રક્રિયા થઈ રહી છે...';

  @override
  String get pay399Continue => '₹399.00 ચૂકવો અને આગળ વધો';

  @override
  String get pay149Continue => '₹149.00 ચૂકવો અને આગળ વધો';

  @override
  String get paymentInitiationVerified => 'ચુકવણી પ્રારંભ ચકાસાયેલ';

  @override
  String transactionIdLabel(String id) {
    return 'વ્યવહાર ID: $id';
  }

  @override
  String get createdStatus => 'બનાવાયું';

  @override
  String gatewayOrderIdLabel(String id) {
    return 'ગેટવે ઓર્ડર ID: $id';
  }

  @override
  String paymentInitiatedNextPhaseDesc(String amount) {
    return '₹$amount ચુકવણી શરૂ થઈ. આગળના ચકાસણી તબક્કામાં, તમે એડમિન સમીક્ષા માટે તમારા વ્યવસાય દસ્તાવેજો અને વિડિયો પુરાવો સબમિટ કરશો.';
  }

  @override
  String get continueToVerificationDashboard => 'ચકાસણી ડેશબોર્ડ પર ચાલુ રાખો';

  @override
  String get backToBusinessManagement => 'વ્યવસાય વ્યવસ્થાપન પર પાછા જાઓ';

  @override
  String get docTypeBusinessReg => 'વ્યવસાય નોંધણી / લાઇસન્સ';

  @override
  String get docTypeTaxCert => 'ટેક્સ / GST પ્રમાણપત્ર';

  @override
  String get docTypeIdentityProof => 'સરકારી ઓળખ પુરાવો';

  @override
  String get docTypeAddressProof => 'વ્યવસાય સરનામા પુરાવો';

  @override
  String get docTypeTradeLicense => 'ટ્રેડ / FSSAI લાઇસન્સ';

  @override
  String get docTypeOther => 'અન્ય સહાયક દસ્તાવેજ';

  @override
  String get addBusinessDocument => 'વ્યવસાય દસ્તાવેજ ઉમેરો';

  @override
  String get selectDocumentType => 'દસ્તાવેજ પ્રકાર પસંદ કરો:';

  @override
  String get documentNameOptional => 'દસ્તાવેજનું નામ (વૈકલ્પિક)';

  @override
  String get documentNumberOptional => 'દસ્તાવેજ નંબર / ID (વૈકલ્પિક)';

  @override
  String get verificationDashboard => 'ચકાસણી ડેશબોર્ડ';

  @override
  String get refreshStatusTooltip => 'સ્થિતિ રિફ્રેશ કરો';

  @override
  String appIdPrefix(String id) {
    return 'અરજી ID: $id';
  }

  @override
  String get step1VerificationFee => 'તબક્કો ૧: ચકાસણી ફી';

  @override
  String get oneTimeFee149 => '₹149.00 એક વખતની ફી';

  @override
  String get pay149UnlockDesc =>
      'વ્યવસાય દસ્તાવેજ અપલોડ અને વિડિયો ચકાસણી અનલોક કરવા ₹149 પ્રક્રિયા ફી ચૂકવો.';

  @override
  String get pay149ViaRazorpay => 'Razorpay દ્વારા ₹149.00 ચૂકવો';

  @override
  String get reviewerFeedback => 'સમીક્ષક પ્રતિસાદ';

  @override
  String get uploadingVerificationVideo => 'ચકાસણી વિડિયો અપલોડ થઈ રહ્યો છે...';

  @override
  String get uploadingDocumentFile => 'દસ્તાવેજ ફાઇલ અપલોડ થઈ રહી છે...';

  @override
  String get step2BusinessDocuments => 'તબક્કો ૨: વ્યવસાય દસ્તાવેજો';

  @override
  String get addDocumentTooltip => 'દસ્તાવેજ ઉમેરો';

  @override
  String get step2LockedDesc =>
      'તબક્કો ૨ લોક છે: દસ્તાવેજ અપલોડ અનલોક કરવા તબક્કા ૧ માં ₹149 ચકાસણી ફી ચૂકવો.';

  @override
  String get noDocumentsUploadedYet => 'હજી સુધી કોઈ દસ્તાવેજ અપલોડ કરાયો નથી.';

  @override
  String get step3VerificationVideo => 'તબક્કો ૩: ચકાસણી વિડિયો';

  @override
  String get verificationVideoUploaded => 'ચકાસણી વિડિયો અપલોડ થયો';

  @override
  String get recordSelectShopVideo =>
      '૧૫-૩૦ સેકન્ડનો દુકાન વિડિયો રેકોર્ડ/પસંદ કરો';

  @override
  String get shopVideoInstructions =>
      'વિડિયોમાં તમારી વાસ્તવિક દુકાનનો આગળનો ભાગ, દુકાનના નામનું બોર્ડ અને માલિક/પરિસર સ્પષ્ટ બતાવો.';

  @override
  String get step3LockedFeeDesc =>
      'તબક્કો ૩ લોક છે: પહેલા તબક્કા ૧ માં ₹149 ચકાસણી ફી ચૂકવો.';

  @override
  String get step3LockedDocsDesc =>
      'તબક્કો ૩ લોક છે: ઉપરના તબક્કા ૨ માં જરૂરી વ્યવસાય દસ્તાવેજો અપલોડ કરો અને વિડિયો ચકાસણી અનલોક કરવા એડમિન મંજૂરીની રાહ જુઓ.';

  @override
  String get verificationCompleteApprovedDesc =>
      'ચકાસણી પૂર્ણ અને મંજૂર 🛡️ હવે કોઈ વધારાના વિડિયો કે દસ્તાવેજ અપલોડની જરૂર નથી.';

  @override
  String get videoSubmittedUnderReviewDesc =>
      'વિડિયો સબમિટ થયો છે અને એડમિન સમીક્ષા હેઠળ છે. ચકાસાયા પછી તમને સૂચિત કરાશે.';

  @override
  String get rerecordLiveShopVideo =>
      'લાઇવ દુકાન વિડિયો ફરી રેકોર્ડ કરો અને સબમિટ કરો';

  @override
  String get record15to30sShopVideo =>
      '🎥 ૧૫-૩૦ સેકન્ડનો લાઇવ દુકાન વિડિયો રેકોર્ડ કરો';

  @override
  String get verifStatusApprovedDesc =>
      'અભિનંદન! તમારી વ્યવસાય ઓળખ સત્તાવાર રીતે ચકાસાઈ ગઈ છે.';

  @override
  String get verifStatusRejectedDesc =>
      'તમારી ચકાસણી વિનંતી નકારવામાં આવી. કૃપા કરીને નીચે પ્રતિસાદ જુઓ.';

  @override
  String get videoReuploadRequired => 'વિડિયો ફરી અપલોડ જરૂરી';

  @override
  String get videoReuploadRequiredDesc =>
      'સમીક્ષકે નવા ચકાસણી વિડિયોની વિનંતી કરી છે.';

  @override
  String get videoUnderAdminReview => 'વિડિયો એડમિન સમીક્ષા હેઠળ';

  @override
  String get videoUnderAdminReviewDesc =>
      'તમારો સબમિટ કરેલો વિડિયો હાલમાં એડમિન દ્વારા તપાસવામાં આવી રહ્યો છે.';

  @override
  String get videoSubmitted => 'વિડિયો સબમિટ થયો';

  @override
  String get videoSubmittedDesc =>
      'ચકાસણી વિડિયો સફળતાપૂર્વક સબમિટ થયો. એડમિન સમીક્ષાની રાહ છે.';

  @override
  String get uploadVerificationVideoTitle => 'ચકાસણી વિડિયો અપલોડ કરો';

  @override
  String get uploadVerificationVideoDesc =>
      'કૃપા કરીને નીચે ૧૫-૩૦ સેકન્ડનો દુકાન વિડિયો રેકોર્ડ કરીને સબમિટ કરો.';

  @override
  String get verificationExpiredTitle => 'ચકાસણી સમાપ્ત';

  @override
  String get verificationExpiredDesc =>
      'તમારું ચકાસણી સત્ર સમાપ્ત થયું. ફરી શરૂ કરવા કૃપા કરીને રિફ્રેશ કરો.';

  @override
  String get verificationStarted => 'ચકાસણી શરૂ થઈ';

  @override
  String get verificationStartedDesc =>
      'ચકાસણી શરૂ થઈ. નીચે તમારો દુકાન વિડિયો રેકોર્ડ કરીને સબમિટ કરો.';

  @override
  String typePrefix(String type) {
    return 'પ્રકાર: $type';
  }

  @override
  String rejectionReasonPrefix(String reason) {
    return 'નકારવાનું કારણ: $reason';
  }

  @override
  String get paymentInitiated => 'ચુકવણી શરૂ થઈ';

  @override
  String get paymentCompleted => 'ચુકવણી પૂર્ણ થઈ';

  @override
  String get documentUploadRequired => 'દસ્તાવેજ અપલોડ જરૂરી';

  @override
  String get documentUploaded => 'દસ્તાવેજ અપલોડ થયો';

  @override
  String get adminUnderReview => 'એડમિન સમીક્ષા હેઠળ';

  @override
  String get documentApproved => 'દસ્તાવેજ મંજૂર';

  @override
  String get trackerStep1Title => '૧. ચકાસણી શરૂ થઈ';

  @override
  String get trackerStep1Sub => 'વ્યવસાય ઓળખ પ્રક્રિયા શરૂ થઈ.';

  @override
  String get trackerStep2Title => '૨. ફી ચૂકવાઈ - દસ્તાવેજો અપલોડ કરો';

  @override
  String get trackerStep2Sub =>
      '₹149.00 ચુકવણી પૂર્ણ. તબક્કો ૨ (દસ્તાવેજો) અનલોક.';

  @override
  String get trackerStep3Title => '૩. દસ્તાવેજો સબમિટ થયા';

  @override
  String get trackerStep3Sub =>
      'દસ્તાવેજો અપલોડ થયા, એડમિન સમીક્ષા અને મંજૂરીની રાહ.';

  @override
  String get trackerStep4Title => '૪. દસ્તાવેજો મંજૂર';

  @override
  String get trackerStep4Sub => 'દસ્તાવેજો મંજૂર! તબક્કો ૩ (વિડિયો) અનલોક.';

  @override
  String get trackerStep5Title => '૫. વિડિયો સબમિટ થયો';

  @override
  String get trackerStep5Sub =>
      'દુકાન વિડિયો સબમિટ થયો, અંતિમ એડમિન સમીક્ષામાં.';

  @override
  String get trackerStep6Title => '૬. વ્યવસાય ચકાસાયેલ';

  @override
  String get trackerStep6Sub => 'સત્તાવાર ચકાસાયેલ વેપારી બેજ સક્રિય.';

  @override
  String get verificationProgress => 'ચકાસણી પ્રગતિ';

  @override
  String get rejectedFallbackDesc =>
      'એડમિન સમીક્ષા દ્વારા ચકાસણી નકારાઈ. કૃપા કરીને સહાયનો સંપર્ક કરો.';

  @override
  String get reuploadFallbackDesc =>
      'ફરી અપલોડ જરૂરી: કૃપા કરીને નવો ચકાસણી વિડિયો રેકોર્ડ કરીને સબમિટ કરો.';

  @override
  String get expiredFallbackDesc =>
      'ચકાસણી સત્ર સમાપ્ત થયું. ચકાસણી ફરી શરૂ કરવા કૃપા કરીને રિફ્રેશ કરો.';

  @override
  String get youAreHere => 'તમે અહીં છો';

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
    return 'સૂચના: મળેલ જિલ્લો \"$detectedDistrict\" છે, પરંતુ તમે \"$enteredDistrict\" દાખલ કર્યો છે. કૃપા કરીને નકશા પર ચકાસો.';
  }

  @override
  String get manageSocialMediaLinks => 'સોશિયલ મીડિયા લિંક્સ મેનેજ કરો';

  @override
  String get refreshLiveLinks => 'લાઇવ લિંક્સ રિફ્રેશ કરો';

  @override
  String get pleaseAddAtLeastOneSocialLink =>
      'કૃપા કરીને સેવ કરતા પહેલા ઓછામાં ઓછી એક સોશિયલ મીડિયા લિંક ઉમેરો.';

  @override
  String pleaseEnterValidLinkForPlatform(String platform) {
    return 'કૃપા કરીને $platform માટે માન્ય લિંક દાખલ કરો. ફિલ્ડ ખાલી હોઈ શકતું નથી.';
  }

  @override
  String get loginSessionExpired =>
      'તમારું લોગિન સેશન સમાપ્ત થઈ ગયું છે. ફેરફારો સેવ કરવા માટે કૃપા કરીને ફરીથી લોગિન કરો.';

  @override
  String get addSocialLinksBannerText =>
      'મહત્તમ 5 સોશિયલ મીડિયા અથવા વેબસાઇટ લિંક્સ ઉમેરો. સત્તાવાર બ્રાન્ડ લોગો તમારા સાર્વજનિક દુકાન પૃષ્ઠના ફુટરમાં દર્શાવવામાં આવશે!';

  @override
  String get socialMediaLinksMax5 => 'સોશિયલ મીડિયા લિંક્સ (મહત્તમ 5)';

  @override
  String socialLinksAddedCount(Object count) {
    return '$count/5 ઉમેરાઈ';
  }

  @override
  String get noSocialLinksAddedYet =>
      'હજુ સુધી કોઈ સોશિયલ મીડિયા લિંક્સ ઉમેરાઈ નથી.\nશરૂ કરવા માટે નીચે \"+ સોશિયલ લિંક ઉમેરો\" પર ટેપ કરો!';

  @override
  String get addSocialLinkBtn => '+ સોશિયલ લિંક ઉમેરો';

  @override
  String get savingChanges => 'ફેરફારો સેવ થઈ રહ્યા છે...';

  @override
  String get saveSocialLinks => 'સોશિયલ લિંક્સ સેવ કરો';

  @override
  String get noBusinessRegisteredYet => 'હજુ સુધી કોઈ વ્યવસાય નોંધાયેલ નથી';

  @override
  String get storeStatus => 'સ્ટોર સ્થિતિ';

  @override
  String get currentlyOpenAcceptingOrders =>
      'હાલમાં ખુલ્લું છે અને ઓર્ડર સ્વીકારી રહ્યું છે';

  @override
  String get currentlyClosed => 'હાલમાં બંધ છે';

  @override
  String get shopQrCode => 'દુકાન QR કોડ';

  @override
  String get manageSubscriptionPlans => 'સબ્સ્ક્રિપ્શન પ્લાન મેનેજ કરો';

  @override
  String get paymentMethodsAndQr => 'ચુકવણી પદ્ધતિઓ અને QR';

  @override
  String get socialLinksSettings => 'સોશિયલ લિંક્સ સેટિંગ્સ';

  @override
  String get businessQrCode => 'બિઝનેસ QR કોડ';

  @override
  String failedToShareQr(String error) {
    return 'QR શેર કરવામાં નિષ્ફળ: $error';
  }

  @override
  String get scanToViewBusinessProfile =>
      'વ્યવસાય પ્રોફાઇલ અને કેટલોગ જોવા માટે સ્કેન કરો';

  @override
  String get poweredByDhondooTo => 'Powered by Dhondoo To';

  @override
  String get shareQrCode => 'QR કોડ શેર કરો';

  @override
  String get editProfileName => 'પ્રોફાઇલ નામ સંપાદિત કરો';

  @override
  String get deploymentAndSystemVersion => 'ડિપ્લોયમેન્ટ અને સિસ્ટમ વર્ઝન';

  @override
  String get updateAvailable => 'અપડેટ ઉપલબ્ધ છે 🚀';

  @override
  String get newDeploymentVersionReady =>
      'નવું ડિપ્લોયમેન્ટ વર્ઝન તૈયાર છે. નવીનતમ સુવિધાઓ અને ફિક્સ ઍક્સેસ કરવા માટે હમણાં જ અપડેટ કરો.';

  @override
  String get checkForDeploymentUpdates => 'અપડેટ્સ માટે તપાસો';

  @override
  String get runningOlderCommitBuild => 'તમે જૂનું કમિટ બિલ્ડ ચલાવી રહ્યા છો.';

  @override
  String get appRunningLatestDeployedBuild =>
      'તમારી એપ્લિકેશન/વેબસાઇટ નવીનતમ ડિપ્લોય કરેલ બિલ્ડ ચલાવી રહી છે.';

  @override
  String get helpSupportHub => 'મદદ અને સપોર્ટ કેન્દ્ર';

  @override
  String get howCanWeHelpYou => 'અમે તમને કેવી રીતે મદદ કરી શકીએ?';

  @override
  String get helpHubSubtitle =>
      'અમારી સપોર્ટ ટીમ સાથે જોડાઓ અથવા વિડિઓ માર્ગદર્શિકા અને સોશિયલ ચેનલો તપાસો.';

  @override
  String get directSupportChannels => 'સીધા સપોર્ટ ચેનલો';

  @override
  String get officialVideoGuidesAndSocials =>
      'સત્તાવાર વિડિઓ માર્ગદર્શિકા અને સોશિયલ્સ';

  @override
  String get whatsAppSupport => 'WhatsApp સપોર્ટ';

  @override
  String get whatsAppSupportSub =>
      'WhatsApp પર સીધા જ અમારી સપોર્ટ ટીમ સાથે ચેટ કરો';

  @override
  String get emailSupport => 'ઇમેઇલ સપોર્ટ';

  @override
  String get emailSupportSub =>
      'અમને dhondooto@gmail.com પર વિગતવાર સંદેશ મોકલો';

  @override
  String get youTubeChannelAndGuides => 'YouTube ચેનલ અને ગાઇડ્સ';

  @override
  String get youTubeChannelSub =>
      'પગલું-દર-પગલાં વિડિઓ ટ્યુટોરિયલ્સ અને એપ્લિકેશન વોકથ્રુ જુઓ';

  @override
  String get instagramHandle => 'Instagram હેન્ડલ';

  @override
  String get instagramHandleSub =>
      'ઓફર્સ અને અપડેટ્સ માટે Instagram પર અમને ફોલો કરો (@whoami_amarjeet)';

  @override
  String get facebookPage => 'Facebook પેજ';

  @override
  String get facebookPageSub => 'અમારા Facebook સમુદાય અને જાહેરાતો સાથે જોડાઓ';

  @override
  String get merchantSubscriptions => 'મર્ચન્ટ સબ્સ્ક્રિપ્શન્સ';

  @override
  String get merchantFeatureOnly => 'માત્ર મર્ચન્ટ ફીચર';

  @override
  String get merchantFeatureOnlySub =>
      'સબ્સ્ક્રિપ્શન પ્લાન દુકાનદારો અને વ્યવસાય માલિકો માટે અમર્યાદિત ઉત્પાદનો, રીલ્સ અને સેવાઓ પોસ્ટ કરવા માટે રચાયેલ છે.';

  @override
  String get createBusinessRegisterShop => 'વ્યવસાય બનાવો / દુકાન રજીસ્ટર કરો';

  @override
  String get subscriptionActivatedTitle => 'સબ્સ્ક્રિપ્શન સક્રિય થયું!';

  @override
  String get subscriptionActivatedContent =>
      'તમારી ચુકવણી સફળ રહી અને તમારું સબ્સ્ક્રિપ્શન હવે સક્રિય છે.';

  @override
  String get paymentNotProcessed => 'ચુકવણી પ્રક્રિયા થઈ નથી';

  @override
  String get unlimitedSubscriptionPlans => 'અમર્યાદિત સબ્સ્ક્રિપ્શન પ્લાન્સ';

  @override
  String get unableToFetchPlanPrices =>
      'અમે સર્વર પરથી પ્લાનની કિંમતો મેળવવામાં અસમર્થ છીએ. કૃપા કરીને પછીથી ફરી પ્રયાસ કરો.';

  @override
  String get officialVerifiedAccountSubInfo =>
      'સત્તાવાર ચકાસાયેલ એકાઉન્ટ: સબ્સ્ક્રિપ્શન અમર્યાદિત નિર્માણ અનલૉક કરે છે.';

  @override
  String get unverifiedAccountSubInfo =>
      'અચકાસાયેલ એકાઉન્ટ: મફત મર્યાદાથી આગળ પોસ્ટ કરવા માટે નીચે સબ્સ્ક્રિપ્શન સક્રિય કરો!';

  @override
  String get dailyPass24Hours => 'ડેઇલી પાસ • 24 કલાક અમર્યાદિત';

  @override
  String get dailyAccessPass => 'ડેઇલી એક્સેસ પાસ';

  @override
  String get perDay => '/ દિવસ';

  @override
  String get dailyPassFeature1 =>
      '24 કલાક અમર્યાદિત ઉત્પાદન, સેવા અને રીલ પોસ્ટિંગ';

  @override
  String get dailyPassFeature2 => 'મફત સ્તરની મર્યાદાથી તરત જ આગળ પોસ્ટ કરો';

  @override
  String get dailyPassFeature3 => 'કોઈ લાંબા ગાળાની પ્રતિબદ્ધતા જરૂરી નથી';

  @override
  String subscriptionActiveUntil(String date) {
    return 'સબ્સ્ક્રિપ્શન સક્રિય ($date સુધી)';
  }

  @override
  String payAndActivateDailyPass(String price) {
    return 'ચુકવણી કરો અને ડેઇલી પાસ સક્રિય કરો (₹$price / દિવસ)';
  }

  @override
  String get mostPopularBestValue => 'સૌથી લોકપ્રિય • ઉત્તમ મૂલ્ય';

  @override
  String get monthlySubscription => 'માસિક સબ્સ્ક્રિપ્શન';

  @override
  String get perMonth => '/ મહિનો';

  @override
  String get monthlyPassFeature1 =>
      '30 દિવસ અમર્યાદિત ઉત્પાદન, સેવા અને રીલ પોસ્ટિંગ';

  @override
  String get monthlyPassFeature2 => 'આખા 30 દિવસ માટે મફત મર્યાદાથી આગળ બનાવો';

  @override
  String get monthlyPassFeature3 => 'પ્રાથમિકતા GPS શોધ અને ફીડ પ્લેસમેન્ટ';

  @override
  String get monthlyPassFeature4 => 'સીધું ગ્રાહક ઓર્ડર મેનેજમેન્ટ';

  @override
  String payAndSubscribeMonthly(String price) {
    return 'ચુકવણી કરો અને ₹$price / મહિનામાં સબ્સ્ક્રાઇબ કરો';
  }

  @override
  String get unlimitedPlanBenefits => 'અમર્યાદિત પ્લાનના લાભો';

  @override
  String get unlimitedProductCreation => 'અમર્યાદિત ઉત્પાદન નિર્માણ';

  @override
  String get unlimitedProductCreationSub =>
      'તમારી સ્ટોરફ્રન્ટ પર કોઈ મર્યાદા વિના અમર્યાદિત ઉત્પાદનો ઉમેરો અને દર્શાવો.';

  @override
  String get unlimitedServiceCreation => 'અમર્યાદિત સેવા નિર્માણ';

  @override
  String get unlimitedServiceCreationSub =>
      'સ્થાનિક ગ્રાહકોને અમર્યાદિત વ્યાવસાયિક સેવાઓ બનાવો અને ઓફર કરો.';

  @override
  String get unlimitedReelPosting => 'અમર્યાદિત રીલ પોસ્ટિંગ';

  @override
  String get unlimitedReelPostingSub =>
      'ગ્રાહકોને આકર્ષવા માટે અમર્યાદિત પ્રમોશનલ વિડિઓ રીલ્સ પોસ્ટ કરો.';

  @override
  String get unlimitedOrderCreation => 'અમર્યાદિત ઓર્ડર નિર્માણ';

  @override
  String get unlimitedOrderCreationSub =>
      'અમર્યાદિત ગ્રાહક ઓર્ડર્સ સરળતાથી સ્વીકારો અને મેનેજ કરો.';

  @override
  String get unlimitedReceiptCreation => 'અમર્યાદિત રસીદ નિર્માણ';

  @override
  String get unlimitedReceiptCreationSub =>
      'અમર્યાદિત જીએસટી / ડિજિટલ વેચાણ રસીદો બનાવો અને શેર કરો.';

  @override
  String get officialVerificationBadge => 'સત્તાવાર ચકાસણી';

  @override
  String get businessVerificationPlan => 'વ્યવસાય ચકાસણી પ્લાન';

  @override
  String get officialVerificationFeatures =>
      '• સત્તાવાર ચકાસાયેલ ચેકમાર્ક બેજ સમીક્ષા\n• સંપૂર્ણ ઓળખ, જીએસટી/દસ્તાવેજ અને વિડિઓ માન્યતા\n• એક વખતની ચકાસણી પ્રક્રિયા ફી';

  @override
  String get verifiedBusinessStatusSub =>
      'સફળ એડમિન મંજૂરી પછી સત્તાવાર ચકાસાયેલ મર્ચન્ટ સ્થિતિ મેળવો.';

  @override
  String get identityEvidenceValidation => 'ઓળખ અને પુરાવા માન્યતા';

  @override
  String get identityEvidenceValidationSub =>
      'તમારા વ્યવસાય નોંધણી, સરનામાના પુરાવા અને દુકાનના વિડિઓને પ્રમાણિત કરે છે.';

  @override
  String get trustCustomerConversion => 'વિશ્વાસ અને ગ્રાહક રૂપાંતર';

  @override
  String get trustCustomerConversionSub =>
      'GPS શોધ અને શોપ પ્રોફાઇલ પર નજીકના ગ્રાહકો સાથે મજબૂત વિશ્વાસ બનાવો.';

  @override
  String get verificationProcessingPolicy => 'ચકાસણી પ્રક્રિયા નીતિ';

  @override
  String verificationPolicySub(String price) {
    return '₹$price ચકાસણી ફી વહીવટી સમીક્ષા અને ચકાસણીને આવરી લે છે. જો એડમિન સુધારેલા પુરાવાની વિનંતી કરે છે, તો તમે વધારાના ચાર્જ વિના દસ્તાવેજો ફરીથી સબમિટ કરી શકો છો.';
  }

  @override
  String get verificationProcessTitle => 'ચકાસણી પ્રક્રિયા';

  @override
  String get verificationStep1 => 'માર્ગદર્શિકા અને શરતોની સમીક્ષા કરો.';

  @override
  String verificationStep2(String price) {
    return 'Razorpay દ્વારા ₹$price ચકાસણી પ્રક્રિયા ફી ચૂકવો.';
  }

  @override
  String get verificationStep3 =>
      'વ્યવસાયિક દસ્તાવેજો (જીએસટી/નોંધણી/આઈડી પુરાવો) સબમિટ કરો.';

  @override
  String get verificationStep4 =>
      'એકવાર દસ્તાવેજો મંજૂર થઈ જાય, પછી 15-30 સેકન્ડનો દુકાનનો વિડિઓ અપલોડ કરો.';

  @override
  String get verificationStep5 =>
      'એડમિન સમીક્ષા અને સત્તાવાર વ્યવસાય ચકાસણી બેજ!';

  @override
  String get verificationGuidelinesAgreement =>
      'મેં ચકાસણી માર્ગદર્શિકા વાંચી અને સમજી લીધી છે. હું એડમિન સમીક્ષા માટે જરૂરી વ્યવસાયિક દસ્તાવેજો અને દુકાનનો વિડિઓ સબમિટ કરવા સંમત છું.';

  @override
  String payAndContinueVerification(String price) {
    return '₹$price ચૂકવો અને ચાલુ રાખો';
  }

  @override
  String get unverifiedBadge => 'અચકાસાયેલ';

  @override
  String get upgradePlan => 'પ્લાન અપગ્રેડ કરો ⚡';

  @override
  String get checkoutOrder => 'ચેકઆઉટ ઓર્ડર';

  @override
  String get selfPickup => 'સેલ્ફ-પિકઅપ 🏪';

  @override
  String get selfPickupSelectedSub =>
      'સેલ્ફ-પિકઅપ પસંદ કરેલ: ઓર્ડર એકત્રિત કરવા માટે સીધા સ્ટોરની મુલાકાત લો. કોઈ ડિલિવરી ફી નથી! 🏪';

  @override
  String get confirmAndPlaceOrder => 'પુષ્ટિ કરો અને ઓર્ડર આપો 🚗💨';

  @override
  String get placePickupOrder => 'પિકઅપ ઓર્ડર આપો 🏪';

  @override
  String get createNewReceiptAndOrder => 'નવી રસીદ અને ઓર્ડર બનાવો';

  @override
  String get orderItems => 'ઓર્ડર આઇટમ્સ';

  @override
  String get deliveryAddressLabel => 'ડિલિવરી સરનામું:';

  @override
  String get maps => 'નકશા';

  @override
  String get acceptOrder => 'ઓર્ડર સ્વીકારો 🟢';

  @override
  String get rejectOrder => 'ઓર્ડર અસ્વીકાર કરો 🔴';

  @override
  String get confirmPayment => 'ચુકવણીની પુષ્ટિ કરો 🟢';

  @override
  String get cancelOrder => 'ઓર્ડર રદ કરો 🔴';

  @override
  String get markReady => 'તૈયાર તરીકે ચિહ્નિત કરો 🟢';

  @override
  String get confirmParcelReceived =>
      'પાર્સલ પ્રાપ્તિની પુષ્ટિ કરો / ડિલિવર થયેલ ચિહ્નિત કરો ✅';

  @override
  String get noQrCodeOrUpiUploaded =>
      'દુકાન દ્વારા હજુ સુધી કોઈ QR કોડ અથવા UPI ID અપલોડ કરવામાં આવ્યો નથી.\nકૃપા કરીને સીધા UPI ID અથવા વ્યક્તિગત રીતે ચૂકવણી કરો.';

  @override
  String get scanAndPayWithUpiApps =>
      'કોઈપણ UPI એપ્લિકેશન (GPay, PhonePe, Paytm, BHIM) થી સ્કેન કરીને ચુકવણી કરો';

  @override
  String get amountQr => 'રકમ QR';

  @override
  String get pleaseUpdateUpiDetailsFirst =>
      'કસ્ટમ રકમ QR કોડ જનરેટ કરતા પહેલા કૃપા કરીને તમારી UPI ID ચુકવણી વિગતો અપડેટ કરો.';

  @override
  String get updateUpi => 'UPI અપડેટ કરો';

  @override
  String get generateAmountQr => 'રકમ QR જનરેટ કરો';

  @override
  String get enterCustomPayableAmount =>
      'કસ્ટમ ચૂકવવાપાત્ર રકમ (₹) દાખલ કરો. આ QR સ્કેન કરવાથી ગ્રાહકની UPI એપ્લિકેશનમાં ચોક્કસ રકમ આપમેળે ભરાઈ જશે.';

  @override
  String get payableAmountRupees => 'ચૂકવવાપાત્ર રકમ (₹)';

  @override
  String get generateQrCode => 'QR કોડ જનરેટ કરો';

  @override
  String deleteSelectedMessagesConfirm(Object count) {
    return 'શું તમે ખરેખર $count પસંદ કરેલા સંદેશાઓ કાઢી નાખવા માંગો છો?';
  }

  @override
  String deletedMessagesSuccess(Object count) {
    return '$count સંદેશાઓ સફળતાપૂર્વક કાઢી નાખ્યા!';
  }

  @override
  String selectedCount(Object count) {
    return '$count પસંદ કરેલ';
  }

  @override
  String get copySelectedMessages => 'પસંદ કરેલા સંદેશાઓ કોપી કરો';

  @override
  String get deleteSelectedMessages => 'પસંદ કરેલા સંદેશાઓ કાઢી નાખો';

  @override
  String get selectMessages => 'સંદેશાઓ પસંદ કરો';

  @override
  String get statusUpdate => 'સ્ટેટસ અપડેટ';

  @override
  String customPaymentAmount(String amount) {
    return 'કસ્ટમ ચુકવણી • ₹$amount';
  }

  @override
  String get deleteShop => 'દુકાન કાઢી નાખો';

  @override
  String get subtotal => 'સબટોટલ';

  @override
  String get deliveryFee => 'ડિલિવરી ફી';

  @override
  String get billedTo => 'બિલ કોના નામે';

  @override
  String get priceHeader => 'કિંમત';

  @override
  String get totalHeader => 'કુલ';

  @override
  String get qtyHeader => 'જથ્થો';

  @override
  String get receiptNo => 'રસીદ નં:';

  @override
  String get fulfillmentLabel => 'પૂર્ણતા:';

  @override
  String get notesLabel => 'નોંધ:';

  @override
  String get dynamicGeneratedQrPreview => 'ડાયનેમિકલી જનરેટેડ QR પૂર્વાવલોકન';

  @override
  String get pleaseEnterValidUpiFirst =>
      'કૃપા કરીને પહેલા માન્ય UPI ID દાખલ કરો.';

  @override
  String get refreshQrCode => 'QR કોડ રિફ્રેશ કરો';

  @override
  String get gotIt => 'સમજી ગયા';

  @override
  String get openingTime => 'ખુલવાનો સમય';

  @override
  String get closingTime => 'બંધ થવાનો સમય';

  @override
  String get acceptingCustomerOrders => 'ગ્રાહકના ઓર્ડર સ્વીકારી રહ્યા છીએ';

  @override
  String get turnOnAcceptOrdersSub =>
      'એપ દ્વારા ગ્રાહક ઓર્ડર સ્વીકારવા માટે ઓન કરો.';

  @override
  String get autoOperationalStatus => 'સ્વચાલિત ઓપરેશનલ સ્થિતિ';

  @override
  String get openNow => 'હવે ખુલ્લું છે';

  @override
  String get visitStorefront => 'સ્ટોરફ્રન્ટની મુલાકાત લો';

  @override
  String get removeLogo => 'લોગો દૂર કરો';

  @override
  String get stockAvailabilityStatus => 'સ્ટોક ઉપલબ્ધતા સ્થિતિ';

  @override
  String get qualityTier => 'ગુણવત્તા સ્તર';

  @override
  String get displayBadge => 'ડિસ્પ્લે બેજ';

  @override
  String get suggestionTag => 'સૂચન ટેગ';

  @override
  String get customDurationClock => 'કસ્ટમ અવધિ ઘડિયાળ';

  @override
  String get setDuration => 'અવધિ સેટ કરો';

  @override
  String get setCustomTimeRequired => 'આ સેવા માટે જરૂરી કસ્ટમ સમય સેટ કરો:';

  @override
  String get deleteStatusTitle => 'સ્ટેટસ કાઢી નાખવું છે?';

  @override
  String get deleteStatusConfirm =>
      'શું તમે ખરેખર તમારું લાઈવ સ્ટેટસ દૂર કરવા માંગો છો?';

  @override
  String get dailyStatusRemoved => 'દૈનિક સ્ટેટસ દૂર કરવામાં આવ્યું';

  @override
  String get applyTextToCanvas => 'કેનવાસ પર લખાણ લાગુ કરો';

  @override
  String get fontStyle => 'ફોન્ટ શૈલી:';

  @override
  String get textColor => 'લખાણનો રંગ:';

  @override
  String get textBackgroundTag => 'લખાણ પૃષ્ઠભૂમિ ટેગ:';

  @override
  String get pleaseEnterStatusOrPhoto =>
      'કૃપા કરીને લખાણ દાખલ કરો અથવા ફોટો જોડો';

  @override
  String get dailyStatusPublished =>
      'દૈનિક સ્ટેટસ પ્રકાશિત થયું! એનિમેટેડ રિંગ સક્રિય થઈ.';
}
