import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:locato/core/localization/indian_state_language_map.dart';
import 'package:shared_preferences/shared_preferences.dart';

final localeProvider =
    NotifierProvider<LocaleNotifier, Locale>(LocaleNotifier.new);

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

  /// Automatically detect regional language from GPS Position using IndianStateLanguageMap
  Future<String?> autoDetectFromPosition(Position position) async {
    final prefs = await SharedPreferences.getInstance();
    final isManual = prefs.getBool(_userOverrideKey) ?? false;

    // Respect user's manual preference if explicitly set in settings
    if (isManual) {
      return state.languageCode;
    }

    final lat = position.latitude;
    final lng = position.longitude;

    String? detectedLangCode;
    String? matchedLocationName;

    // 1. Try Reverse Geocoding via Nominatim API for exact State / City / District name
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
          final fieldsToTry = [
            address['state'],
            address['state_district'],
            address['county'],
            address['region'],
            address['city'],
            address['town'],
            address['village'],
          ];

          for (final field in fieldsToTry) {
            if (field != null && field.toString().trim().isNotEmpty) {
              final code = IndianStateLanguageMap.detectLanguageFromStateName(
                  field.toString());
              if (code != null) {
                detectedLangCode = code;
                matchedLocationName = field.toString();
                break;
              }
            }
          }
        }
      }
    } catch (e) {
      debugPrint('🌐 [L10N AUTO-DETECT] Nominatim reverse geocode skipped: $e');
    }

    // 2. Fallback to precise GPS Coordinate Bounding Box lookup if geocoding yielded no match
    if (detectedLangCode == null) {
      detectedLangCode =
          IndianStateLanguageMap.detectLanguageFromCoordinates(lat, lng);
      matchedLocationName = 'GPS Coordinates ($lat, $lng)';
    }

    // 3. Update active locale if detected language differs from current
    if (detectedLangCode != null && detectedLangCode != state.languageCode) {
      debugPrint(
          '🌐 [L10N AUTO-DETECT] Successfully mapped location ($matchedLocationName) -> Regional Language: "$detectedLangCode"');
      setLocale(Locale(detectedLangCode), isManualSelection: false);
      return detectedLangCode;
    }

    return state.languageCode;
  }
}
