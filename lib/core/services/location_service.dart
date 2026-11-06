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

  Position _defaultPosition() {
    return Position(
      longitude: 77.2090,
      latitude: 28.6139,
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

  Future<Position?> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    try {
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        state = AsyncData(_defaultPosition());
        return _defaultPosition();
      }

      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          state = AsyncData(_defaultPosition());
          return _defaultPosition();
        }
      }
      
      if (permission == LocationPermission.deniedForever) {
        state = AsyncData(_defaultPosition());
        return _defaultPosition();
      } 

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
          timeLimit: Duration(seconds: 8),
        ),
      );
      state = AsyncData(position);

      // Auto-detect and switch regional language based on location (e.g. Telangana -> Telugu)
      ref.read(localeProvider.notifier).autoDetectFromPosition(position);

      return position;
    } catch (e) {
      debugPrint('⚠️ [LOCATION SERVICE] Error getting location: $e');
      final def = _defaultPosition();
      state = AsyncData(def);
      return def;
    }
  }
}
