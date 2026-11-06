import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

final localeProvider = NotifierProvider<LocaleNotifier, Locale>(LocaleNotifier.new);

class LocaleNotifier extends Notifier<Locale> {
  static const _prefKey = 'selected_language_code';
  static const _userOverrideKey = 'user_manually_set_language';

  @override
  Locale build() {
    _loadSavedLocale();
    return const Locale('en');
  }

  Future<void> _loadSavedLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final savedCode = prefs.getString(_prefKey);
    if (savedCode != null && savedCode.isNotEmpty) {
      state = Locale(savedCode);
    }
  }

  /// Manually select language from settings
  Future<void> setLocale(Locale locale, {bool isManualSelection = true}) async {
    state = locale;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefKey, locale.languageCode);
    if (isManualSelection) {
      await prefs.setBool(_userOverrideKey, true);
    }
  }

  /// Reset manual override so auto-location detection can resume
  Future<void> resetManualOverride() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userOverrideKey);
  }

  /// Automatically detect regional language from GPS Position
  Future<String?> autoDetectFromPosition(Position position) async {
    final prefs = await SharedPreferences.getInstance();
    final isManual = prefs.getBool(_userOverrideKey) ?? false;

    // Respect user's manual preference if explicitly set in settings
    if (isManual) {
      return state.languageCode;
    }

    final lat = position.latitude;
    final lng = position.longitude;

    String? detectedLangCode = _detectFromCoordinates(lat, lng);
    String? stateName;

    // Try reverse geocoding via Nominatim API for exact state name match
    try {
      final dio = Dio();
      dio.options.headers['User-Agent'] = 'LocatoApp/1.0';
      dio.options.connectTimeout = const Duration(seconds: 4);
      dio.options.receiveTimeout = const Duration(seconds: 4);

      final response = await dio.get(
        'https://nominatim.openstreetmap.org/reverse',
        queryParameters: {
          'lat': lat,
          'lon': lng,
          'format': 'json',
          'zoom': 10,
        },
      );

      if (response.statusCode == 200 && response.data is Map) {
        final address = response.data['address'];
        if (address is Map) {
          stateName = (address['state'] ?? address['region'] ?? address['county'] ?? address['city'])?.toString();
          if (stateName != null && stateName.isNotEmpty) {
            final codeFromState = _detectFromStateName(stateName);
            if (codeFromState != null) {
              detectedLangCode = codeFromState;
            }
          }
        }
      }
    } catch (e) {
      debugPrint('🌐 [L10N AUTO-DETECT] Reverse geocode lookup skipped: $e');
    }

    if (detectedLangCode != null && detectedLangCode != state.languageCode) {
      debugPrint('🌐 [L10N AUTO-DETECT] Switching language to "$detectedLangCode" for location: Lat $lat, Lng $lng (State: $stateName)');
      setLocale(Locale(detectedLangCode), isManualSelection: false);
      return detectedLangCode;
    }

    return state.languageCode;
  }

  /// Map state name to Indian regional language code
  String? _detectFromStateName(String stateName) {
    final name = stateName.toLowerCase().trim();

    if (name.contains('telangana') || name.contains('andhra') || name.contains('hyderabad') || name.contains('secunderabad') || name.contains('visakhapatnam') || name.contains('vijayawada')) {
      return 'te'; // Telugu
    }
    if (name.contains('tamil') || name.contains('puducherry') || name.contains('pondicherry') || name.contains('chennai') || name.contains('coimbatore')) {
      return 'ta'; // Tamil
    }
    if (name.contains('karnataka') || name.contains('bengaluru') || name.contains('bangalore') || name.contains('mysuru')) {
      return 'kn'; // Kannada
    }
    if (name.contains('kerala') || name.contains('kochi') || name.contains('trivandrum') || name.contains('thiruvananthapuram')) {
      return 'ml'; // Malayalam
    }
    if (name.contains('maharashtra') || name.contains('mumbai') || name.contains('pune') || name.contains('nagpur')) {
      return 'mr'; // Marathi
    }
    if (name.contains('gujarat') || name.contains('ahmedabad') || name.contains('surat') || name.contains('vadodara')) {
      return 'gu'; // Gujarati
    }
    if (name.contains('bengal') || name.contains('kolkata') || name.contains('howrah')) {
      return 'bn'; // Bengali
    }
    if (name.contains('assam') || name.contains('guwahati') || name.contains('northeast')) {
      return 'as'; // Assamese
    }
    if (name.contains('odisha') || name.contains('orissa') || name.contains('bhubaneswar') || name.contains('cuttack')) {
      return 'or'; // Odia
    }
    if (name.contains('punjab') || name.contains('ludhiana') || name.contains('amritsar') || name.contains('chandigarh')) {
      return 'pa'; // Punjabi
    }
    if (name.contains('delhi') || name.contains('pradesh') || name.contains('rajasthan') || name.contains('bihar') || name.contains('haryana') || name.contains('uttarakhand') || name.contains('jharkhand')) {
      return 'hi'; // Hindi
    }

    return null;
  }

  /// Coordinate bounding boxes for Indian regions
  String? _detectFromCoordinates(double lat, double lng) {
    // 1. Telangana & Andhra Pradesh (Telugu)
    if (lat >= 12.5 && lat <= 19.9 && lng >= 76.8 && lng <= 84.8) {
      return 'te';
    }
    // 2. Tamil Nadu & Puducherry (Tamil)
    if (lat >= 8.0 && lat <= 13.5 && lng >= 76.2 && lng <= 80.3) {
      return 'ta';
    }
    // 3. Kerala (Malayalam)
    if (lat >= 8.2 && lat <= 12.8 && lng >= 74.8 && lng <= 77.5) {
      return 'ml';
    }
    // 4. Karnataka (Kannada)
    if (lat >= 11.5 && lat <= 18.5 && lng >= 74.0 && lng <= 78.5) {
      return 'kn';
    }
    // 5. Maharashtra (Marathi)
    if (lat >= 15.6 && lat <= 22.0 && lng >= 72.6 && lng <= 80.9) {
      return 'mr';
    }
    // 6. Gujarat (Gujarati)
    if (lat >= 20.1 && lat <= 24.7 && lng >= 68.1 && lng <= 74.5) {
      return 'gu';
    }
    // 7. West Bengal (Bengali)
    if (lat >= 21.5 && lat <= 27.2 && lng >= 85.8 && lng <= 89.9) {
      return 'bn';
    }
    // 8. Assam & North East (Assamese)
    if (lat >= 24.1 && lat <= 28.0 && lng >= 89.7 && lng <= 96.0) {
      return 'as';
    }
    // 9. Odisha (Odia)
    if (lat >= 17.8 && lat <= 22.5 && lng >= 81.4 && lng <= 87.5) {
      return 'or';
    }
    // 10. Punjab (Punjabi)
    if (lat >= 29.5 && lat <= 32.5 && lng >= 73.8 && lng <= 76.9) {
      return 'pa';
    }
    // 11. Hindi Belt (North/Central/West India)
    if (lat >= 20.0 && lat <= 35.0 && lng >= 68.0 && lng <= 88.0) {
      return 'hi';
    }

    return null;
  }
}
