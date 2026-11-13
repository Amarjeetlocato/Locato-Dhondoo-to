import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/localization/locale_provider.dart';

final locationServiceProvider = AsyncNotifierProvider<LocationService, Position?>(LocationService.new);

class LocationService extends AsyncNotifier<Position?> {
  @override
  FutureOr<Position?> build() async {
    try {
      return await getCurrentLocation();
    } catch (e) {
      debugPrint('⚠️ [LOCATION SERVICE] Defaulting location due to: $e');
      return _defaultPosition();
    }
  }

  static const double defaultLat = 28.6139;
  static const double defaultLng = 77.2090;

  /// Returns true if coordinates match the hardcoded New Delhi fallback
  static bool isDefaultLocation(double? lat, double? lng) {
    if (lat == null || lng == null) return false;
    return (lat - defaultLat).abs() < 0.0001 && (lng - defaultLng).abs() < 0.0001;
  }

  Position _defaultPosition() {
    return Position(
      longitude: defaultLng,
      latitude: defaultLat,
      timestamp: DateTime.now(),
      accuracy: 100,
      altitude: 0,
      heading: 0,
      speed: 0,
      speedAccuracy: 0,
      altitudeAccuracy: 0,
      headingAccuracy: 0,
    );
  }

  Future<Position?> getCurrentLocation({
    bool fallbackToDefault = true,
    LocationAccuracy accuracy = LocationAccuracy.high,
  }) async {
    bool serviceEnabled;
    LocationPermission permission;

    try {
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        if (!fallbackToDefault) return null;
        state = AsyncData(_defaultPosition());
        return _defaultPosition();
      }

      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          if (!fallbackToDefault) return null;
          state = AsyncData(_defaultPosition());
          return _defaultPosition();
        }
      }
      
      if (permission == LocationPermission.deniedForever) {
        if (!fallbackToDefault) return null;
        state = AsyncData(_defaultPosition());
        return _defaultPosition();
      } 

      final position = await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(
          accuracy: accuracy,
          timeLimit: const Duration(seconds: 10),
        ),
      );
      state = AsyncData(position);

      // Auto-detect and switch regional language based on location (e.g. Telangana -> Telugu)
      ref.read(localeProvider.notifier).autoDetectFromPosition(position);

      return position;
    } catch (e) {
      debugPrint('⚠️ [LOCATION SERVICE] Error getting location: $e');
      if (!fallbackToDefault) return null;
      final def = _defaultPosition();
      state = AsyncData(def);
      return def;
    }
  }
}
