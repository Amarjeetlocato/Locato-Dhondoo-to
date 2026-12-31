import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geocoding/geocoding.dart' as native_geo;
import 'package:geolocator/geolocator.dart';

import 'package:locato/l10n/app_localizations.dart';

final geocodingServiceProvider =
    Provider<GeocodingService>((ref) => GeocodingService());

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
  final String? source;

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
    this.source,
  });

  GeocodedAddress copyWith({
    String? village,
    String? block,
    String? district,
    String? state,
    String? country,
    String? pincode,
    double? latitude,
    double? longitude,
    String? displayName,
    String? source,
  }) {
    return GeocodedAddress(
      village: village ?? this.village,
      block: block ?? this.block,
      district: district ?? this.district,
      state: state ?? this.state,
      country: country ?? this.country,
      pincode: pincode ?? this.pincode,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      displayName: displayName ?? this.displayName,
      source: source ?? this.source,
    );
  }

  String get shortLabel {
    final parts = [village, district ?? block, state]
        .where((s) => s != null && s.trim().isNotEmpty)
        .map((s) => s!.trim())
        .toSet()
        .toList();
    if (parts.isNotEmpty) return parts.take(2).join(', ');
    if (pincode != null && pincode!.trim().isNotEmpty)
      return 'PIN ${pincode!.trim()}';
    return displayName ?? '';
  }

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
  minorWarning,
  criticalMismatch,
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

class IndiaPostInfo {
  final String? postOffice;
  final String? block;
  final String? district;
  final String? state;

  const IndiaPostInfo({
    this.postOffice,
    this.block,
    this.district,
    this.state,
  });
}

class GeocodingService {
  final Dio _dio;
  final native_geo.Geocoding? _nativeGeocoder =
      kIsWeb ? null : native_geo.Geocoding();
  final Map<String, GeocodedAddress> _reverseCache = {};
  final Map<String, IndiaPostInfo> _pincodeCache = {};

  GeocodingService({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                headers: kIsWeb
                    ? {}
                    : {'User-Agent': 'DhondooToApp/1.0 (dhondooto@gmail.com)'},
                connectTimeout: const Duration(seconds: 5),
                receiveTimeout: const Duration(seconds: 6),
              ),
            );

  static bool _isMeaningful(String? s) =>
      s != null &&
      s.trim().isNotEmpty &&
      s.trim().toLowerCase() != 'null' &&
      s.trim().toUpperCase() != 'NA';

  static String? _firstNonEmpty(List<dynamic> candidates) {
    for (final c in candidates) {
      final str = c?.toString().trim();
      if (_isMeaningful(str)) return str;
    }
    return null;
  }

  /// 4-Stage Unbreakable Reverse Geocoding:
  /// 1. ~11m Grid Cache
  /// 2. Native Android/iOS Google Play Geocoder
  /// 3. Photon OSM Reverse
  /// 4. Nominatim OSM Reverse + India Post Pincode Enrichment
  Future<GeocodedAddress?> reverseGeocode(
      double latitude, double longitude) async {
    if (latitude.abs() > 90 || longitude.abs() > 180) return null;
    if (latitude == 0.0 && longitude == 0.0) return null;

    final cacheKey =
        '${latitude.toStringAsFixed(4)},${longitude.toStringAsFixed(4)}';
    final cached = _reverseCache[cacheKey];
    if (cached != null) return cached;

    GeocodedAddress? result;

    // Stage 1: Native Device Geocoder (non-Web, zero API key, fast)
    if (!kIsWeb) {
      result = await _reverseViaNative(latitude, longitude);
    }

    // Stage 2: Photon OSM (fast backup if native failed or incomplete)
    if (result == null || !_isAddressRichEnough(result)) {
      final photon = await _reverseViaPhoton(latitude, longitude);
      result = _mergeAddresses(primary: result, secondary: photon);
    }

    // Stage 3: Nominatim OSM (zoom=18 detailed Indian village/block/pincode)
    if (result == null || !_isAddressRichEnough(result)) {
      final nominatim = await _reverseViaNominatim(latitude, longitude);
      result = _mergeAddresses(primary: result, secondary: nominatim);
    }

    // Stage 4: India Post Pincode Truth Anchor enrichment (fills exact block/district/state)
    if (result != null && _isMeaningful(result.pincode)) {
      final pin = result.pincode!.replaceAll(RegExp(r'\D'), '');
      if (pin.length == 6) {
        final postInfo = await lookupIndianPincode(pin);
        if (postInfo != null) {
          result = result.copyWith(
            village: _isMeaningful(result.village)
                ? result.village
                : postInfo.postOffice,
            block: _isMeaningful(result.block) ? result.block : postInfo.block,
            district: _isMeaningful(result.district)
                ? result.district
                : postInfo.district,
            state: _isMeaningful(result.state) ? result.state : postInfo.state,
          );
        }
      }
    }

    if (result != null) {
      if (_reverseCache.length > 200) {
        _reverseCache.remove(_reverseCache.keys.first);
      }
      _reverseCache[cacheKey] = result;
    }

    return result;
  }

  bool _isAddressRichEnough(GeocodedAddress addr) {
    return _isMeaningful(addr.village) &&
        _isMeaningful(addr.block) &&
        _isMeaningful(addr.district) &&
        _isMeaningful(addr.state) &&
        _isMeaningful(addr.pincode);
  }

  GeocodedAddress? _mergeAddresses(
      {GeocodedAddress? primary, GeocodedAddress? secondary}) {
    if (primary == null) return secondary;
    if (secondary == null) return primary;
    return GeocodedAddress(
      village:
          _isMeaningful(primary.village) ? primary.village : secondary.village,
      block: _isMeaningful(primary.block) ? primary.block : secondary.block,
      district: _isMeaningful(primary.district)
          ? primary.district
          : secondary.district,
      state: _isMeaningful(primary.state) ? primary.state : secondary.state,
      country:
          _isMeaningful(primary.country) ? primary.country : secondary.country,
      pincode:
          _isMeaningful(primary.pincode) ? primary.pincode : secondary.pincode,
      latitude: primary.latitude ?? secondary.latitude,
      longitude: primary.longitude ?? secondary.longitude,
      displayName: _isMeaningful(primary.displayName)
          ? primary.displayName
          : secondary.displayName,
      source: primary.source ?? secondary.source,
    );
  }

  Future<GeocodedAddress?> _reverseViaNative(double lat, double lng) async {
    if (kIsWeb || _nativeGeocoder == null) return null;
    try {
      final placemarks = await _nativeGeocoder
          .placemarkFromCoordinates(lat, lng)
          .timeout(const Duration(seconds: 4));
      if (placemarks.isEmpty) return null;
      final p = placemarks.first;

      final village = _firstNonEmpty([
        p.subLocality,
        p.thoroughfare,
        p.name != null && !RegExp(r'^[A-Z0-9+]+$').hasMatch(p.name!)
            ? p.name
            : null,
        p.locality,
      ]);
      final block = _firstNonEmpty([p.locality, p.subAdministrativeArea]);
      final district = _firstNonEmpty([p.subAdministrativeArea, p.locality]);
      final state = _firstNonEmpty([p.administrativeArea]);
      final country = _firstNonEmpty([p.country]) ?? 'India';
      final pincode = _firstNonEmpty([p.postalCode]);

      final displayParts = <String?>[
        p.name,
        p.subLocality,
        p.locality,
        p.subAdministrativeArea,
        p.administrativeArea,
        p.postalCode,
      ].where((s) => _isMeaningful(s)).toSet().join(', ');

      return GeocodedAddress(
        village: village,
        block: block,
        district: district,
        state: state,
        country: country,
        pincode: pincode,
        latitude: lat,
        longitude: lng,
        displayName: displayParts.isNotEmpty ? displayParts : null,
        source: 'native',
      );
    } catch (e) {
      debugPrint('⚠️ [GEOCODING] Native reverse geocode fallback: $e');
      return null;
    }
  }

  Future<GeocodedAddress?> _reverseViaPhoton(double lat, double lng) async {
    try {
      final response = await _dio.get(
        'https://photon.komoot.io/reverse',
        queryParameters: {'lat': lat, 'lon': lng},
      );
      if (response.statusCode == 200 && response.data is Map) {
        final features = response.data['features'];
        if (features is List && features.isNotEmpty) {
          final props = (features.first['properties'] as Map?) ?? {};
          final village = _firstNonEmpty([
            props['locality'],
            props['district'],
            props['suburb'],
            props['street'],
            props['name'],
          ]);
          final block = _firstNonEmpty([props['county'], props['city']]);
          final district =
              _firstNonEmpty([props['county'], props['city'], props['state']]);
          final state = _firstNonEmpty([props['state']]);
          final country = _firstNonEmpty([props['country']]) ?? 'India';
          final pincode = _firstNonEmpty([props['postcode']]);

          final parts = [
            props['name'],
            props['street'],
            props['locality'],
            props['city'],
            props['state'],
            props['postcode']
          ].where((s) => _isMeaningful(s?.toString())).toSet().join(', ');

          return GeocodedAddress(
            village: village,
            block: block,
            district: district,
            state: state,
            country: country,
            pincode: pincode,
            latitude: lat,
            longitude: lng,
            displayName: parts.isNotEmpty ? parts : null,
            source: 'photon',
          );
        }
      }
    } catch (e) {
      debugPrint('⚠️ [GEOCODING] Photon reverse geocode error: $e');
    }
    return null;
  }

  Future<GeocodedAddress?> _reverseViaNominatim(double lat, double lng) async {
    try {
      final response = await _dio.get(
        'https://nominatim.openstreetmap.org/reverse',
        queryParameters: {
          'lat': lat,
          'lon': lng,
          'format': 'json',
          'addressdetails': 1,
          'zoom': 18,
        },
      );

      if (response.statusCode == 200 && response.data is Map) {
        final data = response.data as Map;
        final addr = (data['address'] as Map?) ?? {};

        final village = _firstNonEmpty([
          addr['village'],
          addr['suburb'],
          addr['neighbourhood'],
          addr['residential'],
          addr['road'],
          addr['hamlet'],
          addr['city_district'],
        ]);

        final block = _firstNonEmpty([
          addr['subdistrict'],
          addr['county'],
          addr['taluk'],
          addr['tehsil'],
          addr['block'],
        ]);

        final district = _firstNonEmpty([
          addr['district'],
          addr['state_district'],
          addr['city'],
          addr['town'],
          addr['county'],
        ]);

        final state = _firstNonEmpty([addr['state']]);
        final country = _firstNonEmpty([addr['country']]) ?? 'India';
        final pincode = _firstNonEmpty([addr['postcode']]);

        return GeocodedAddress(
          village: village,
          block: block,
          district: district,
          state: state,
          country: country,
          pincode: pincode,
          latitude: lat,
          longitude: lng,
          displayName: data['display_name']?.toString(),
          source: 'nominatim',
        );
      }
    } catch (e) {
      debugPrint(
          '⚠️ [GEOCODING] Nominatim reverse geocode error for ($lat, $lng): $e');
    }
    return null;
  }

  /// Official India Post lookup for accurate rural/urban Block, District & State
  Future<IndiaPostInfo?> lookupIndianPincode(String pincode) async {
    final cleanPin = pincode.trim();
    if (!RegExp(r'^\d{6}$').hasMatch(cleanPin)) return null;
    if (_pincodeCache.containsKey(cleanPin)) return _pincodeCache[cleanPin];

    try {
      final res =
          await _dio.get('https://api.postalpincode.in/pincode/$cleanPin');
      if (res.statusCode == 200 &&
          res.data is List &&
          (res.data as List).isNotEmpty) {
        final first = (res.data as List).first as Map;
        if (first['Status'] == 'Success' &&
            first['PostOffice'] is List &&
            (first['PostOffice'] as List).isNotEmpty) {
          final po = (first['PostOffice'] as List).first as Map;
          final info = IndiaPostInfo(
            postOffice: _firstNonEmpty([po['Name']]),
            block: _firstNonEmpty([po['Block'], po['Taluk'], po['Division']]),
            district: _firstNonEmpty([po['District']]),
            state: _firstNonEmpty([po['State']]),
          );
          _pincodeCache[cleanPin] = info;
          return info;
        }
      }
    } catch (e) {
      debugPrint('⚠️ [GEOCODING] India Post lookup failed for $cleanPin: $e');
    }
    return null;
  }

  /// Multi-source search for Map Pin Picker (supports area names, villages, cities & 6-digit Indian pincodes)
  Future<List<GeocodedAddress>> searchLocations(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return [];

    final List<GeocodedAddress> results = [];
    final isIndianPincode = RegExp(r'^\d{6}$').hasMatch(trimmed);

    // If 6-digit Indian pincode, enrich search query via India Post safely (non-blocking)
    String effectiveQuery = trimmed;
    IndiaPostInfo? postInfo;
    if (isIndianPincode) {
      try {
        postInfo = await lookupIndianPincode(trimmed);
      } catch (_) {}

      if (postInfo != null) {
        effectiveQuery = [
          postInfo.postOffice,
          postInfo.block,
          postInfo.district,
          postInfo.state,
          trimmed,
          'India',
        ].where((s) => _isMeaningful(s)).join(', ');
      } else {
        effectiveQuery = '$trimmed, India';
      }

      // Priority 0: Dedicated Structured Nominatim Pincode Search for 6-digit Indian Pincodes
      try {
        final Map<String, dynamic> params = {
          'postalcode': trimmed,
          'country': 'India',
          'format': 'json',
          'addressdetails': 1,
          'limit': 3,
          'email': 'dhondooto@gmail.com',
        };

        final Options options = kIsWeb
            ? Options()
            : Options(headers: {'User-Agent': 'DhondooToApp/1.0'});

        final res = await _dio.get(
          'https://nominatim.openstreetmap.org/search',
          queryParameters: params,
          options: options,
        );

        if (res.statusCode == 200 &&
            res.data is List &&
            (res.data as List).isNotEmpty) {
          for (final raw in (res.data as List)) {
            if (raw is! Map) continue;
            final addr = (raw['address'] as Map?) ?? {};
            final lat = double.tryParse(raw['lat']?.toString() ?? '');
            final lon = double.tryParse(raw['lon']?.toString() ?? '');
            if (lat == null || lon == null) continue;

            final displayLabel = [
              trimmed,
              _firstNonEmpty([
                addr['suburb'],
                addr['village'],
                addr['neighbourhood'],
                postInfo?.postOffice
              ]),
              _firstNonEmpty([
                addr['district'],
                addr['city'],
                addr['town'],
                postInfo?.district
              ]),
              _firstNonEmpty([addr['state'], postInfo?.state]),
              'India',
            ].where((s) => _isMeaningful(s)).toSet().join(', ');

            results.add(GeocodedAddress(
              village: _firstNonEmpty(
                  [addr['village'], addr['suburb'], postInfo?.postOffice]),
              block: _firstNonEmpty(
                  [addr['subdistrict'], addr['county'], postInfo?.block]),
              district: _firstNonEmpty([
                addr['district'],
                addr['city'],
                addr['town'],
                postInfo?.district
              ]),
              state: _firstNonEmpty([addr['state'], postInfo?.state]),
              country: 'India',
              pincode: trimmed,
              latitude: lat,
              longitude: lon,
              displayName: displayLabel,
              source: 'nominatim_pincode',
            ));
          }
        }
      } catch (e) {
        debugPrint(
            '⚠️ [GEOCODING] Nominatim structured pincode search failed: $e');
      }
    }

    // 1. Native forward geocoding (fast on Android/iOS)
    if (!kIsWeb && _nativeGeocoder != null) {
      try {
        final locs = await _nativeGeocoder
            .locationFromAddress(effectiveQuery)
            .timeout(const Duration(seconds: 4));
        for (final l in locs.take(3)) {
          results.add(GeocodedAddress(
            village: postInfo?.postOffice,
            block: postInfo?.block,
            district: postInfo?.district,
            state: postInfo?.state,
            country: 'India',
            pincode: isIndianPincode ? trimmed : null,
            latitude: l.latitude,
            longitude: l.longitude,
            displayName: effectiveQuery,
            source: 'native',
          ));
        }
      } catch (_) {}
    }

    // 2. Photon OSM search (fast, fuzzy-tolerant)
    try {
      final res = await _dio.get(
        'https://photon.komoot.io/api/',
        queryParameters: {
          'q': isIndianPincode ? '$trimmed India' : trimmed,
          'limit': 5,
          'lat': 22.9734,
          'lon': 78.6569,
        },
      );
      if (res.statusCode == 200 &&
          res.data is Map &&
          res.data['features'] is List) {
        for (final feat in (res.data['features'] as List)) {
          if (feat is! Map) continue;
          final coords = feat['geometry']?['coordinates'];
          final props = (feat['properties'] as Map?) ?? {};
          if (coords is List && coords.length >= 2) {
            final lon = double.tryParse(coords[0].toString());
            final lat = double.tryParse(coords[1].toString());
            if (lat == null || lon == null) continue;
            final label = [
              props['name'],
              props['locality'],
              props['city'] ?? props['county'],
              props['state'],
              props['postcode'],
            ].where((s) => _isMeaningful(s?.toString())).toSet().join(', ');

            results.add(GeocodedAddress(
              village: _firstNonEmpty(
                  [props['locality'], props['name'], postInfo?.postOffice]),
              block: _firstNonEmpty([props['county'], postInfo?.block]),
              district: _firstNonEmpty(
                  [props['city'], props['county'], postInfo?.district]),
              state: _firstNonEmpty([props['state'], postInfo?.state]),
              country: _firstNonEmpty([props['country']]) ?? 'India',
              pincode: _firstNonEmpty(
                  [props['postcode'], isIndianPincode ? trimmed : null]),
              latitude: lat,
              longitude: lon,
              displayName: label.isNotEmpty ? label : effectiveQuery,
              source: 'photon',
            ));
          }
        }
      }
    } catch (_) {}

    // 3. Nominatim fallback (structured/country-filtered)
    if (results.isEmpty) {
      try {
        final response = await _dio.get(
          'https://nominatim.openstreetmap.org/search',
          queryParameters: {
            'q': effectiveQuery,
            'format': 'json',
            'addressdetails': 1,
            'limit': 5,
            'countrycodes': 'in',
          },
        );
        if (response.statusCode == 200 && response.data is List) {
          for (final raw in (response.data as List)) {
            if (raw is! Map) continue;
            final addr = (raw['address'] as Map?) ?? {};
            final lat = double.tryParse(raw['lat']?.toString() ?? '');
            final lon = double.tryParse(raw['lon']?.toString() ?? '');
            if (lat == null || lon == null) continue;

            results.add(GeocodedAddress(
              village: _firstNonEmpty(
                  [addr['village'], addr['suburb'], postInfo?.postOffice]),
              block: _firstNonEmpty(
                  [addr['subdistrict'], addr['county'], postInfo?.block]),
              district: _firstNonEmpty([
                addr['district'],
                addr['city'],
                addr['state_district'],
                postInfo?.district
              ]),
              state: _firstNonEmpty([addr['state'], postInfo?.state]),
              country: _firstNonEmpty([addr['country']]) ?? 'India',
              pincode: _firstNonEmpty(
                  [addr['postcode'], isIndianPincode ? trimmed : null]),
              latitude: lat,
              longitude: lon,
              displayName: raw['display_name']?.toString(),
              source: 'nominatim',
            ));
          }
        }
      } catch (e) {
        debugPrint('⚠️ [GEOCODING] Forward geocode error for "$trimmed": $e');
      }
    }

    // Deduplicate nearby coordinate hits (~150m)
    final List<GeocodedAddress> unique = [];
    for (final candidate in results) {
      if (candidate.latitude == null || candidate.longitude == null) continue;
      final duplicate = unique.any((existing) =>
          calculateDistanceInKm(
            existing.latitude!,
            existing.longitude!,
            candidate.latitude!,
            candidate.longitude!,
          ) <
          0.15);
      if (!duplicate) {
        unique.add(candidate);
      }
    }

    return unique;
  }

  /// Forward geocode an address string to obtain its physical coordinates
  Future<GeocodedAddress?> forwardGeocode(String query) async {
    final list = await searchLocations(query);
    return list.isNotEmpty ? list.first : null;
  }

  /// Calculate distance between two GPS coordinates in kilometers
  double calculateDistanceInKm(
      double lat1, double lng1, double lat2, double lng2) {
    return Geolocator.distanceBetween(lat1, lng1, lat2, lng2) / 1000.0;
  }

  /// Pin-First Validation:
  /// - Always checks State & Indian Postal Circle (first 2 digits) integrity
  /// - When user manually placed Satellite Map Pin (`isManualPin = true`), never falsely blocks
  ///   due to inaccurate rural forward-geocoding; instead warns softly only if live GPS is
  ///   high-accuracy and >20 km away from the pin.
  Future<LocationValidationResult> validateAddressCoordinatesMatch({
    required AppLocalizations l10n,
    required double gpsLat,
    required double gpsLng,
    required String enteredVillage,
    required String enteredBlock,
    required String enteredDistrict,
    required String enteredState,
    required String enteredPincode,
    GeocodedAddress? cachedDetectedAddress,
    bool isManualPin = false,
    double? gpsLatForDriftCheck,
    double? gpsLngForDriftCheck,
    double? gpsAccuracyMeters,
  }) async {
    final detected =
        cachedDetectedAddress ?? await reverseGeocode(gpsLat, gpsLng);

    final normEnteredState = _normalize(enteredState);
    final normEnteredDistrict = _normalize(enteredDistrict);

    // 1. State mismatch check
    if (detected?.state != null && normEnteredState.isNotEmpty) {
      final normDetectedState = _normalize(detected!.state!);
      if (!_statesMatch(normDetectedState, normEnteredState)) {
        return LocationValidationResult(
          isValid: false,
          severity: LocationMismatchSeverity.criticalMismatch,
          message: l10n.stateMismatchError(detected.state ?? '', enteredState),
          detectedAddress: detected,
        );
      }
    }

    // 2. Indian postal circle prefix check (first 2 digits represent postal circle)
    final cleanEnteredPin = enteredPincode.trim().replaceAll(RegExp(r'\D'), '');
    final cleanDetectedPin =
        detected?.pincode?.trim().replaceAll(RegExp(r'\D'), '') ?? '';
    if (cleanEnteredPin.length == 6 && cleanDetectedPin.length == 6) {
      final p1 = cleanEnteredPin.substring(0, 2);
      final p2 = cleanDetectedPin.substring(0, 2);
      if (p1 != p2) {
        return LocationValidationResult(
          isValid: false,
          severity: LocationMismatchSeverity.criticalMismatch,
          message: l10n.pincodeMismatchError(cleanEnteredPin, cleanDetectedPin),
          detectedAddress: detected,
        );
      }
    }

    // 3. Pin-First Drift Check when user manually placed pin on map
    if (isManualPin) {
      if (gpsLatForDriftCheck != null &&
          gpsLngForDriftCheck != null &&
          (gpsAccuracyMeters ?? 999) <= 100) {
        final driftKm = calculateDistanceInKm(
          gpsLat,
          gpsLng,
          gpsLatForDriftCheck,
          gpsLngForDriftCheck,
        );
        if (driftKm > 20.0) {
          return LocationValidationResult(
            isValid: true,
            severity: LocationMismatchSeverity.minorWarning,
            distanceInKm: driftKm,
            message: l10n.manualPinDriftWarning(driftKm.toStringAsFixed(1)),
            detectedAddress: detected,
          );
        }
      }

      return LocationValidationResult(
        isValid: true,
        severity: LocationMismatchSeverity.none,
        detectedAddress: detected,
      );
    }

    // 4. Legacy GPS-only flow (when user didn't drag manual pin): forward geocode sanity check
    final queryParts = [
      if (enteredVillage.trim().isNotEmpty) enteredVillage.trim(),
      if (enteredDistrict.trim().isNotEmpty) enteredDistrict.trim(),
      if (enteredState.trim().isNotEmpty) enteredState.trim(),
      if (cleanEnteredPin.isNotEmpty) cleanEnteredPin,
      'India',
    ];
    final enteredGeocoded = await forwardGeocode(queryParts.join(', '));
    if (enteredGeocoded?.latitude != null &&
        enteredGeocoded?.longitude != null) {
      final distKm = calculateDistanceInKm(
        gpsLat,
        gpsLng,
        enteredGeocoded!.latitude!,
        enteredGeocoded.longitude!,
      );

      if (distKm > 45.0) {
        return LocationValidationResult(
          isValid: false,
          severity: LocationMismatchSeverity.criticalMismatch,
          distanceInKm: distKm,
          message: l10n.locationMismatchError(distKm.toStringAsFixed(1)),
          detectedAddress: detected,
          enteredAddressGeocoded: enteredGeocoded,
        );
      } else if (distKm > 15.0) {
        return LocationValidationResult(
          isValid: true,
          severity: LocationMismatchSeverity.minorWarning,
          distanceInKm: distKm,
          message: l10n.locationDistanceNotice(distKm.toStringAsFixed(1)),
          detectedAddress: detected,
          enteredAddressGeocoded: enteredGeocoded,
        );
      }
    } else if (detected?.district != null && normEnteredDistrict.isNotEmpty) {
      final normDetectedDist = _normalize(detected!.district!);
      if (!normDetectedDist.contains(normEnteredDistrict) &&
          !normEnteredDistrict.contains(normDetectedDist)) {
        return LocationValidationResult(
          isValid: true,
          severity: LocationMismatchSeverity.minorWarning,
          message:
              l10n.districtMismatchNotice(detected.district!, enteredDistrict),
          detectedAddress: detected,
        );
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
      {'telangana', 'tg', 'ts'},
    ];
    for (final group in aliases) {
      if (group.contains(s1) && group.contains(s2)) return true;
    }
    return false;
  }
}
