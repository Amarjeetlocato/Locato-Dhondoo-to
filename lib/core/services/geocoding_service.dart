import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

final geocodingServiceProvider = Provider<GeocodingService>((ref) => GeocodingService());

class GeocodedAddress {
  final String? village;
  final String? block;
  final String? district;
  final String? state;
  final String? country;
  final String? pincode;
  final double? latitude;
  final double? longitude;
  final String? displayName;

  const GeocodedAddress({
    this.village,
    this.block,
    this.district,
    this.state,
    this.country = 'India',
    this.pincode,
    this.latitude,
    this.longitude,
    this.displayName,
  });

  String get formattedAddress {
    final parts = [village, block, district, state, pincode, country]
        .where((s) => s != null && s.trim().isNotEmpty)
        .toList();
    return parts.join(', ');
  }

  @override
  String toString() => formattedAddress;
}

enum LocationMismatchSeverity {
  none,
  minorWarning, // e.g. same state, slightly different subdistrict (5-20 km)
  criticalMismatch, // e.g. different state or > 30 km distance
}

class LocationValidationResult {
  final bool isValid;
  final LocationMismatchSeverity severity;
  final String? message;
  final double? distanceInKm;
  final GeocodedAddress? detectedAddress;
  final GeocodedAddress? enteredAddressGeocoded;

  const LocationValidationResult({
    required this.isValid,
    required this.severity,
    this.message,
    this.distanceInKm,
    this.detectedAddress,
    this.enteredAddressGeocoded,
  });

  bool get hasWarning => severity != LocationMismatchSeverity.none;
}

class GeocodingService {
  final Dio _dio;

  GeocodingService({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                headers: {'User-Agent': 'LocatoApp/1.0 (support@locato.com)'},
                connectTimeout: const Duration(seconds: 5),
                receiveTimeout: const Duration(seconds: 5),
              ),
            );

  /// Reverse geocode GPS coordinates to a structured address
  Future<GeocodedAddress?> reverseGeocode(double latitude, double longitude) async {
    try {
      final response = await _dio.get(
        'https://nominatim.openstreetmap.org/reverse',
        queryParameters: {
          'lat': latitude,
          'lon': longitude,
          'format': 'json',
          'addressdetails': 1,
          'zoom': 18,
        },
      );

      if (response.statusCode == 200 && response.data is Map) {
        final data = response.data as Map;
        final addr = (data['address'] as Map?) ?? {};

        final village = addr['village'] ??
            addr['suburb'] ??
            addr['neighbourhood'] ??
            addr['residential'] ??
            addr['road'] ??
            addr['hamlet'] ??
            addr['city_district'];

        final block = addr['subdistrict'] ??
            addr['county'] ??
            addr['taluk'] ??
            addr['tehsil'] ??
            addr['block'];

        final district = addr['district'] ??
            addr['state_district'] ??
            addr['city'] ??
            addr['town'] ??
            addr['county'];

        final state = addr['state'];
        final country = addr['country'] ?? 'India';
        final pincode = addr['postcode'];

        return GeocodedAddress(
          village: village?.toString().trim(),
          block: block?.toString().trim(),
          district: district?.toString().trim(),
          state: state?.toString().trim(),
          country: country?.toString().trim(),
          pincode: pincode?.toString().trim(),
          latitude: latitude,
          longitude: longitude,
          displayName: data['display_name']?.toString(),
        );
      }
    } catch (e) {
      debugPrint('⚠️ [GEOCODING] Reverse geocode error for ($latitude, $longitude): $e');
    }
    return null;
  }

  /// Forward geocode an address string to obtain its physical coordinates
  Future<GeocodedAddress?> forwardGeocode(String query) async {
    if (query.trim().isEmpty) return null;
    try {
      final response = await _dio.get(
        'https://nominatim.openstreetmap.org/search',
        queryParameters: {
          'q': query,
          'format': 'json',
          'addressdetails': 1,
          'limit': 1,
          'countrycodes': 'in',
        },
      );

      if (response.statusCode == 200 && response.data is List && (response.data as List).isNotEmpty) {
        final item = (response.data as List).first as Map;
        final addr = (item['address'] as Map?) ?? {};
        final lat = double.tryParse(item['lat']?.toString() ?? '');
        final lon = double.tryParse(item['lon']?.toString() ?? '');

        return GeocodedAddress(
          village: addr['village']?.toString() ?? addr['suburb']?.toString(),
          block: addr['subdistrict']?.toString() ?? addr['county']?.toString(),
          district: addr['district']?.toString() ?? addr['city']?.toString() ?? addr['state_district']?.toString(),
          state: addr['state']?.toString(),
          country: addr['country']?.toString() ?? 'India',
          pincode: addr['postcode']?.toString(),
          latitude: lat,
          longitude: lon,
          displayName: item['display_name']?.toString(),
        );
      }
    } catch (e) {
      debugPrint('⚠️ [GEOCODING] Forward geocode error for "$query": $e');
    }
    return null;
  }

  /// Calculate distance between two GPS coordinates in kilometers
  double calculateDistanceInKm(double lat1, double lng1, double lat2, double lng2) {
    return Geolocator.distanceBetween(lat1, lng1, lat2, lng2) / 1000.0;
  }

  /// Check whether the entered address matches the detected GPS coordinates
  Future<LocationValidationResult> validateAddressCoordinatesMatch({
    required double gpsLat,
    required double gpsLng,
    required String enteredVillage,
    required String enteredBlock,
    required String enteredDistrict,
    required String enteredState,
    required String enteredPincode,
    GeocodedAddress? cachedDetectedAddress,
  }) async {
    // 1. Fetch reverse geocoded address if not provided
    final detected = cachedDetectedAddress ?? await reverseGeocode(gpsLat, gpsLng);

    final normEnteredState = _normalize(enteredState);
    final normEnteredDistrict = _normalize(enteredDistrict);

    // 2. High-level State mismatch check
    if (detected?.state != null && normEnteredState.isNotEmpty) {
      final normDetectedState = _normalize(detected!.state!);
      if (!_statesMatch(normDetectedState, normEnteredState)) {
        return LocationValidationResult(
          isValid: false,
          severity: LocationMismatchSeverity.criticalMismatch,
          message: 'State mismatch: Your current GPS location is in "${detected.state}", but you entered state "$enteredState".',
          detectedAddress: detected,
        );
      }
    }

    // 3. Pincode circle prefix check (India: first 2 digits represent postal circle)
    if (enteredPincode.trim().length >= 2 && detected?.pincode != null && detected!.pincode!.trim().length >= 2) {
      final p1 = enteredPincode.trim().substring(0, 2);
      final p2 = detected.pincode!.trim().substring(0, 2);
      if (p1 != p2 && normEnteredState.isNotEmpty && detected.state != null) {
        // Different postal circle in India
        return LocationValidationResult(
          isValid: false,
          severity: LocationMismatchSeverity.criticalMismatch,
          message: 'Pincode mismatch: Pincode "$enteredPincode" belongs to a different region than your GPS location (${detected.pincode ?? detected.district ?? detected.state}).',
          detectedAddress: detected,
        );
      }
    }

    // 4. Forward geocode the entered address to compute actual physical distance
    final queryParts = [
      if (enteredVillage.trim().isNotEmpty) enteredVillage.trim(),
      if (enteredDistrict.trim().isNotEmpty) enteredDistrict.trim(),
      if (enteredState.trim().isNotEmpty) enteredState.trim(),
      if (enteredPincode.trim().isNotEmpty) enteredPincode.trim(),
      'India',
    ];
    final searchQuery = queryParts.join(', ');

    final enteredGeocoded = await forwardGeocode(searchQuery);
    if (enteredGeocoded?.latitude != null && enteredGeocoded?.longitude != null) {
      final distKm = calculateDistanceInKm(
        gpsLat,
        gpsLng,
        enteredGeocoded!.latitude!,
        enteredGeocoded.longitude!,
      );

      if (distKm > 35.0) {
        return LocationValidationResult(
          isValid: false,
          severity: LocationMismatchSeverity.criticalMismatch,
          distanceInKm: distKm,
          message: 'Location mismatch: The address entered is approximately ${distKm.toStringAsFixed(1)} km away from your detected physical GPS location.',
          detectedAddress: detected,
          enteredAddressGeocoded: enteredGeocoded,
        );
      } else if (distKm > 15.0) {
        return LocationValidationResult(
          isValid: true,
          severity: LocationMismatchSeverity.minorWarning,
          distanceInKm: distKm,
          message: 'Notice: The entered address is ${distKm.toStringAsFixed(1)} km away from your GPS pin. Please verify it is accurate for your physical shop.',
          detectedAddress: detected,
          enteredAddressGeocoded: enteredGeocoded,
        );
      }
    } else {
      // District check fallback if forward geocoding is unavailable
      if (detected?.district != null && normEnteredDistrict.isNotEmpty) {
        final normDetectedDist = _normalize(detected!.district!);
        if (!normDetectedDist.contains(normEnteredDistrict) &&
            !normEnteredDistrict.contains(normDetectedDist)) {
          return LocationValidationResult(
            isValid: true,
            severity: LocationMismatchSeverity.minorWarning,
            message: 'Notice: Your GPS detected district is "${detected.district}", but you entered "$enteredDistrict". Please confirm this is correct.',
            detectedAddress: detected,
          );
        }
      }
    }

    return LocationValidationResult(
      isValid: true,
      severity: LocationMismatchSeverity.none,
      detectedAddress: detected,
      enteredAddressGeocoded: enteredGeocoded,
    );
  }

  static String _normalize(String s) {
    return s.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
  }

  static bool _statesMatch(String s1, String s2) {
    if (s1 == s2) return true;
    if (s1.contains(s2) || s2.contains(s1)) return true;
    // Known aliases in India
    final aliases = [
      {'odisha', 'orissa'},
      {'uttarpradesh', 'up'},
      {'madhyapradesh', 'mp'},
      {'andhrapradesh', 'ap'},
      {'tamilnadu', 'tn'},
      {'westbengal', 'wb'},
      {'delhi', 'nctofdelhi', 'newdelhi'},
      {'jammuandkashmir', 'jnk', 'jk'},
      {'puducherry', 'pondicherry'},
      {'uttarakhand', 'uttaranchal'},
    ];
    for (final group in aliases) {
      if (group.contains(s1) && group.contains(s2)) return true;
    }
    return false;
  }
}
