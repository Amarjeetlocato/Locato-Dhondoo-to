import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/localization/locale_provider.dart';
import 'package:locato/core/services/geocoding_service.dart';
import 'package:locato/core/storage/storage_service.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/location_test.dart';

enum LocationSource {
  gpsHighPrecision,
  gpsWeighted,
  manualPin,
  verifiedCache,
  serverProfile,
  unavailable,
}

class ActiveLocationMeta {
  final double latitude;
  final double longitude;
  final double accuracyMeters;
  final LocationSource source;
  final String? areaLabel;
  final String? pincode;
  final DateTime updatedAt;

  const ActiveLocationMeta({
    required this.latitude,
    required this.longitude,
    required this.accuracyMeters,
    required this.source,
    this.areaLabel,
    this.pincode,
    required this.updatedAt,
  });

  bool get isManualPin => source == LocationSource.manualPin;
  bool get isReal => source != LocationSource.unavailable && !LocationService.isDefaultLocation(latitude, longitude);

  ActiveLocationMeta copyWith({
    double? latitude,
    double? longitude,
    double? accuracyMeters,
    LocationSource? source,
    String? areaLabel,
    String? pincode,
    DateTime? updatedAt,
  }) {
    return ActiveLocationMeta(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      accuracyMeters: accuracyMeters ?? this.accuracyMeters,
      source: source ?? this.source,
      areaLabel: areaLabel ?? this.areaLabel,
      pincode: pincode ?? this.pincode,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

final activeLocationMetaProvider =
    NotifierProvider<ActiveLocationMetaNotifier, ActiveLocationMeta?>(ActiveLocationMetaNotifier.new);

class ActiveLocationMetaNotifier extends Notifier<ActiveLocationMeta?> {
  @override
  ActiveLocationMeta? build() => null;

  void updateMeta(ActiveLocationMeta? meta) {
    state = meta;
  }
}

final locationServiceProvider = AsyncNotifierProvider<LocationService, Position?>(LocationService.new);

class LocationService extends AsyncNotifier<Position?> {
  static const double defaultLat = 28.6139;
  static const double defaultLng = 77.2090;

  // SharedPreferences keys for verified persistence (never stores fake New Delhi)
  static const _kLat = 'loc_v2_lat';
  static const _kLng = 'loc_v2_lng';
  static const _kAcc = 'loc_v2_acc';
  static const _kSource = 'loc_v2_source';
  static const _kLabel = 'loc_v2_label';
  static const _kPin = 'loc_v2_pin';
  static const _kTs = 'loc_v2_ts';

  /// Returns true if coordinates match the legacy hardcoded New Delhi fallback or (0,0)
  static bool isDefaultLocation(double? lat, double? lng) {
    if (lat == null || lng == null) return false;
    if (lat.abs() < 0.0001 && lng.abs() < 0.0001) return true;
    return (lat - defaultLat).abs() < 0.0001 && (lng - defaultLng).abs() < 0.0001;
  }

  static bool isValidCoordinate(double? lat, double? lng) {
    if (lat == null || lng == null) return false;
    if (lat.isNaN || lng.isNaN) return false;
    if (lat < -90 || lat > 90 || lng < -180 || lng > 180) return false;
    if (lat.abs() < 0.0001 && lng.abs() < 0.0001) return false;
    return true;
  }

  Position _makePosition(double lat, double lng, double accuracy, {DateTime? timestamp}) {
    return Position(
      longitude: lng,
      latitude: lat,
      timestamp: timestamp ?? DateTime.now(),
      accuracy: accuracy,
      altitude: 0,
      heading: 0,
      speed: 0,
      speedAccuracy: 0,
      altitudeAccuracy: 0,
      headingAccuracy: 0,
    );
  }

  Position _defaultPosition() => _makePosition(defaultLat, defaultLng, 100);

  @override
  FutureOr<Position?> build() async {
    // 1. Instantly restore verified location (Manual Pin or last real GPS cache) for zero-delay feed load
    final cached = await _loadPersistedMeta();
    if (cached != null && isValidCoordinate(cached.latitude, cached.longitude)) {
      Future.microtask(() {
        if (ref.mounted) {
          ref.read(activeLocationMetaProvider.notifier).updateMeta(cached);
        }
      });

      final cachedPos = _makePosition(
        cached.latitude,
        cached.longitude,
        cached.accuracyMeters,
        timestamp: cached.updatedAt,
      );

      // If user explicitly pinned an area on map, keep it as active discovery location
      if (cached.source == LocationSource.manualPin) {
        return cachedPos;
      }

      // Refresh GPS silently in background if cached GPS is older than 3 minutes
      final age = DateTime.now().difference(cached.updatedAt);
      if (age > const Duration(minutes: 3)) {
        Future.microtask(() => _silentBackgroundGpsRefresh(cached));
      }

      return cachedPos;
    }

    // 2. Fresh start: acquire real weighted GPS (NO fake New Delhi fallback)
    return await getCurrentLocation(fallbackToDefault: false);
  }

  Future<void> _silentBackgroundGpsRefresh(ActiveLocationMeta previous) async {
    if (!ref.mounted) return;
    final fresh = await _acquireWeightedGps(
      targetAccuracyMeters: 30.0,
      maxWait: const Duration(seconds: 7),
    );
    if (!ref.mounted || fresh == null) return;

    // Respect if user switched to manualPin while GPS was running
    final currentMeta = ref.read(activeLocationMetaProvider);
    if (currentMeta?.source == LocationSource.manualPin) return;

    final movedMeters = Geolocator.distanceBetween(
      previous.latitude,
      previous.longitude,
      fresh.latitude,
      fresh.longitude,
    );
    final accuracyImproved = fresh.accuracy + 15 < previous.accuracyMeters;

    if (movedMeters > 100 || accuracyImproved) {
      final source = fresh.accuracy <= 20 ? LocationSource.gpsHighPrecision : LocationSource.gpsWeighted;
      await _commitLocation(
        latitude: fresh.latitude,
        longitude: fresh.longitude,
        accuracyMeters: fresh.accuracy,
        source: source,
        resolveLabel: true,
      );
      if (ref.mounted) {
        state = AsyncData(fresh);
        ref.read(localeProvider.notifier).autoDetectFromPosition(fresh);
      }
    }
  }

  /// Acquires live hardware GPS using stream + outlier-filtered inverse-variance weighted centroid.
  /// Respects Manual Pin unless [forceGps] is true.
  Future<Position?> getCurrentLocation({
    bool fallbackToDefault = false,
    LocationAccuracy accuracy = LocationAccuracy.bestForNavigation,
    double targetAccuracyMeters = 20.0,
    bool forceGps = false,
    Duration maxWait = const Duration(seconds: 7),
  }) async {
    // If not forcing live hardware GPS, honor active Manual Pin first
    if (!forceGps) {
      final persisted = await _loadPersistedMeta();
      if (persisted != null && persisted.source == LocationSource.manualPin) {
        final pinPos = _makePosition(
          persisted.latitude,
          persisted.longitude,
          persisted.accuracyMeters,
          timestamp: persisted.updatedAt,
        );
        if (ref.mounted) {
          ref.read(activeLocationMetaProvider.notifier).updateMeta(persisted);
          state = AsyncData(pinPos);
        }
        return pinPos;
      }
    }

    // Acquire fresh weighted GPS fix
    final gpsPos = await _acquireWeightedGps(
      accuracy: accuracy,
      targetAccuracyMeters: targetAccuracyMeters,
      maxWait: maxWait,
    );

    if (gpsPos != null && isValidCoordinate(gpsPos.latitude, gpsPos.longitude)) {
      final source = gpsPos.accuracy <= 20 ? LocationSource.gpsHighPrecision : LocationSource.gpsWeighted;
      await _commitLocation(
        latitude: gpsPos.latitude,
        longitude: gpsPos.longitude,
        accuracyMeters: gpsPos.accuracy,
        source: source,
        resolveLabel: true,
      );
      if (ref.mounted) {
        state = AsyncData(gpsPos);
        ref.read(localeProvider.notifier).autoDetectFromPosition(gpsPos);
      }
      return gpsPos;
    }

    // Tier 2 Fallback: Last verified real GPS / pinned location from SharedPreferences
    final cached = await _loadPersistedMeta();
    if (cached != null && isValidCoordinate(cached.latitude, cached.longitude)) {
      final cachedPos = _makePosition(
        cached.latitude,
        cached.longitude,
        cached.accuracyMeters,
        timestamp: cached.updatedAt,
      );
      if (ref.mounted) {
        ref.read(activeLocationMetaProvider.notifier).updateMeta(
          cached.copyWith(source: LocationSource.verifiedCache),
        );
        state = AsyncData(cachedPos);
      }
      return cachedPos;
    }

    // Tier 3 Fallback: Recover last saved user coordinate from backend DB (fresh install / cleared storage)
    final serverPos = await _fetchServerProfileLocation();
    if (serverPos != null) {
      await _commitLocation(
        latitude: serverPos.latitude,
        longitude: serverPos.longitude,
        accuracyMeters: serverPos.accuracy,
        source: LocationSource.serverProfile,
        resolveLabel: true,
      );
      if (ref.mounted) {
        state = AsyncData(serverPos);
      }
      return serverPos;
    }

    // Never pretend New Delhi is a real location unless caller explicitly insists on default
    if (fallbackToDefault) {
      final def = _defaultPosition();
      if (ref.mounted) state = AsyncData(def);
      return def;
    }

    if (ref.mounted) {
      state = const AsyncData(null);
    }
    return null;
  }

  Future<Position?> _fetchServerProfileLocation() async {
    try {
      final userId = await ref.read(storageServiceProvider).getUserId();
      if (userId == null || userId.trim().isEmpty) return null;

      final res = await ref.read(dioProvider).get('/api/locations/user/$userId/recent');
      if (res.statusCode == 200 && res.data is List && (res.data as List).isNotEmpty) {
        final first = (res.data as List).first;
        if (first is Map) {
          final lat = (first['latitude'] as num?)?.toDouble();
          final lng = (first['longitude'] as num?)?.toDouble();
          if (isValidCoordinate(lat, lng) && !isDefaultLocation(lat, lng)) {
            return _makePosition(lat!, lng!, 60.0);
          }
        }
      }
    } catch (_) {}
    return null;
  }

  /// Explicitly sets a user-selected Map Pin as the active discovery location (1-5m exact)
  Future<Position> setManualLocation({
    required double latitude,
    required double longitude,
    String? areaLabel,
    String? pincode,
  }) async {
    await _commitLocation(
      latitude: latitude,
      longitude: longitude,
      accuracyMeters: 5.0,
      source: LocationSource.manualPin,
      areaLabel: areaLabel,
      pincode: pincode,
      resolveLabel: areaLabel == null || areaLabel.trim().isEmpty,
    );

    final pos = _makePosition(latitude, longitude, 5.0);
    if (ref.mounted) {
      state = AsyncData(pos);
    }
    return pos;
  }

  /// Clears manual pin override and switches back to live 3-layer precision GPS
  Future<Position?> switchToLiveGps() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getString(_kSource) == LocationSource.manualPin.name) {
      await prefs.setString(_kSource, LocationSource.verifiedCache.name);
    }

    // 1. FIRST: Attempt high-precision live hardware GPS fix (target accuracy <= 20.0m)
    final gpsPos = await getCurrentLocation(
      forceGps: true,
      fallbackToDefault: false,
      targetAccuracyMeters: 20.0,
      maxWait: kIsWeb ? const Duration(seconds: 4) : const Duration(seconds: 7));
    if (gpsPos != null && isValidCoordinate(gpsPos.latitude, gpsPos.longitude)) {
      return gpsPos;
    }

    try {
      final resolved = await SmartLocationService.getExactLocation();
      final pos = _makePosition(resolved.latitude, resolved.longitude, 15.0);

      await _commitLocation(
        latitude: resolved.latitude,
        longitude: resolved.longitude,
        accuracyMeters: 15.0,
        source: LocationSource.gpsHighPrecision,
        areaLabel: resolved.fullAddress,
        resolveLabel: false,
      );

      // Persist to backend server API
      try {
        final userId = await ref.read(storageServiceProvider).getUserId();
        if (userId != null && userId.isNotEmpty) {
          ref.read(dioProvider).post('/api/locations/user/$userId', data: {
            'latitude': resolved.latitude,
            'longitude': resolved.longitude,
            'address': resolved.fullAddress,
            'source': resolved.methodUsed,
          });
        }
      } catch (e) {
        debugPrint('⚠️ [LOCATION] Background server sync error: $e');
      }

      if (ref.mounted) {
        state = AsyncData(pos);
      }
      return pos;
    } catch (e) {
      debugPrint('⚠️ [LOCATION] SmartLocationService error: $e');
      return await getCurrentLocation(
        forceGps: true,
        fallbackToDefault: false,
        targetAccuracyMeters: 20.0,
      );
    }
  }

  /// Core Weighted GPS Acquisition Algorithm:
  /// - Streams live fixes for up to [maxWait]
  /// - Discards mocked, (0,0), New Delhi dummy, and >1500m coarse fixes
  /// - Locks immediately if accuracy <= [targetAccuracyMeters]
  /// - Otherwise clusters samples within 300m of the sharpest fix and computes
  ///   Inverse-Variance Weighted Centroid (w_i = 1 / max(accuracy_i, 5)^2)
  Future<Position?> _acquireWeightedGps({
    LocationAccuracy accuracy = LocationAccuracy.bestForNavigation,
    double targetAccuracyMeters = 20.0,
    Duration maxWait = const Duration(seconds: 7),
  }) async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) return null;

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) return null;
      }
      if (permission == LocationPermission.deniedForever) return null;

      final List<Position> samples = [];

      // Check recent OS last known position ONLY if fresh (< 2 mins) and sharp (<= 50m)
      try {
        final lastKnown = await Geolocator.getLastKnownPosition();
        if (lastKnown != null &&
            !lastKnown.isMocked &&
            isValidCoordinate(lastKnown.latitude, lastKnown.longitude) &&
            !isDefaultLocation(lastKnown.latitude, lastKnown.longitude) &&
            lastKnown.accuracy > 0 &&
            lastKnown.accuracy <= 50.0) {
          final age = DateTime.now().difference(lastKnown.timestamp);
          if (age <= const Duration(minutes: 2)) {
            if (lastKnown.accuracy <= targetAccuracyMeters) {
              return lastKnown;
            }
            samples.add(lastKnown);
          }
        }
      } catch (_) {}

      final completer = Completer<Position?>();
      StreamSubscription<Position>? sub;
      Timer? timer;

      void finish() {
        if (completer.isCompleted) return;
        timer?.cancel();
        sub?.cancel();
        completer.complete(_computeWeightedBest(samples));
      }

      timer = Timer(maxWait, finish);

      final LocationSettings streamSettings = (!kIsWeb && defaultTargetPlatform == TargetPlatform.android)
          ? AndroidSettings(
              accuracy: accuracy,
              distanceFilter: 0,
              intervalDuration: const Duration(milliseconds: 500),
            )
          : LocationSettings(
              accuracy: accuracy,
              distanceFilter: 0,
            );

      sub = Geolocator.getPositionStream(
        locationSettings: streamSettings,
      ).listen(
        (pos) {
          if (pos.isMocked) return;
          if (!isValidCoordinate(pos.latitude, pos.longitude)) return;
          if (isDefaultLocation(pos.latitude, pos.longitude)) return;
          if (pos.accuracy <= 0 || pos.accuracy > 1500) return;

          samples.add(pos);

          if (pos.accuracy <= targetAccuracyMeters) {
            if (!completer.isCompleted) {
              timer?.cancel();
              sub?.cancel();
              completer.complete(pos);
            }
          }
        },
        onError: (_) => finish(),
        onDone: finish,
      );

      final result = await completer.future;
      if (result != null) return result;

      // Fallback single-shot high accuracy attempt if stream emitted nothing
      try {
        final single = await Geolocator.getCurrentPosition(
          locationSettings: LocationSettings(
            accuracy: accuracy,
            timeLimit: const Duration(seconds: 5),
          ),
        );
        if (!single.isMocked &&
            isValidCoordinate(single.latitude, single.longitude) &&
            !isDefaultLocation(single.latitude, single.longitude) &&
            single.accuracy > 0 &&
            single.accuracy <= 1500) {
          return single;
        }
      } catch (_) {}

      return null;
    } catch (e) {
      debugPrint('⚠️ [LOCATION SERVICE] Weighted GPS acquisition failed: $e');
      return null;
    }
  }

  Position? _computeWeightedBest(List<Position> samples) {
    if (samples.isEmpty) return null;
    if (samples.length == 1) return samples.first;

    // Pick sharpest anchor sample
    samples.sort((a, b) => a.accuracy.compareTo(b.accuracy));
    final anchor = samples.first;

    // Keep only samples within 300m of anchor so coarse cell-tower outliers don't pull centroid
    final cluster = samples.where((p) {
      final dist = Geolocator.distanceBetween(
        anchor.latitude,
        anchor.longitude,
        p.latitude,
        p.longitude,
      );
      return dist <= 300.0;
    }).toList();

    if (cluster.length <= 1) return anchor;

    double sumW = 0;
    double sumLat = 0;
    double sumLng = 0;
    for (final p in cluster) {
      final clampedAcc = math.max(p.accuracy, 5.0);
      final w = 1.0 / (clampedAcc * clampedAcc);
      sumW += w;
      sumLat += w * p.latitude;
      sumLng += w * p.longitude;
    }

    if (sumW <= 0) return anchor;

    final weightedLat = sumLat / sumW;
    final weightedLng = sumLng / sumW;
    final effectiveAccuracy = math.sqrt(1.0 / sumW).clamp(5.0, anchor.accuracy);

    return _makePosition(weightedLat, weightedLng, effectiveAccuracy, timestamp: anchor.timestamp);
  }

  Future<void> _commitLocation({
    required double latitude,
    required double longitude,
    required double accuracyMeters,
    required LocationSource source,
    String? areaLabel,
    String? pincode,
    bool resolveLabel = false,
  }) async {
    if (!isValidCoordinate(latitude, longitude) || isDefaultLocation(latitude, longitude)) {
      return;
    }

    final now = DateTime.now();
    final meta = ActiveLocationMeta(
      latitude: latitude,
      longitude: longitude,
      accuracyMeters: accuracyMeters,
      source: source,
      areaLabel: areaLabel,
      pincode: pincode,
      updatedAt: now,
    );

    if (ref.mounted) {
      ref.read(activeLocationMetaProvider.notifier).updateMeta(meta);
    }

    await _savePersistedMeta(meta);
    _syncLocationToBackendServer(latitude, longitude);

    if (resolveLabel && (areaLabel == null || areaLabel.trim().isEmpty)) {
      Future.microtask(() async {
        try {
          final addr = await ref.read(geocodingServiceProvider).reverseGeocode(latitude, longitude);
          if (addr != null && ref.mounted) {
            final label = addr.shortLabel;
            final updated = meta.copyWith(
              areaLabel: label.isNotEmpty ? label : null,
              pincode: addr.pincode ?? meta.pincode,
            );
            // Only update if coordinates haven't changed since
            final current = ref.read(activeLocationMetaProvider);
            if (current != null &&
                (current.latitude - latitude).abs() < 0.0001 &&
                (current.longitude - longitude).abs() < 0.0001) {
              ref.read(activeLocationMetaProvider.notifier).updateMeta(updated);
              await _savePersistedMeta(updated);
            }
          }
        } catch (_) {}
      });
    }
  }

  Future<void> _savePersistedMeta(ActiveLocationMeta meta) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setDouble(_kLat, meta.latitude);
      await prefs.setDouble(_kLng, meta.longitude);
      await prefs.setDouble(_kAcc, meta.accuracyMeters);
      await prefs.setString(_kSource, meta.source.name);
      if (meta.areaLabel != null) {
        await prefs.setString(_kLabel, meta.areaLabel!);
      }
      if (meta.pincode != null) {
        await prefs.setString(_kPin, meta.pincode!);
      }
      await prefs.setInt(_kTs, meta.updatedAt.millisecondsSinceEpoch);
    } catch (_) {}
  }

  static Future<void> clearPersistedLocation() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_kLat);
      await prefs.remove(_kLng);
      await prefs.remove(_kAcc);
      await prefs.remove(_kSource);
      await prefs.remove(_kLabel);
      await prefs.remove(_kPin);
      await prefs.remove(_kTs);
    } catch (_) {}
  }

  Future<ActiveLocationMeta?> _loadPersistedMeta() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final lat = prefs.getDouble(_kLat);
      final lng = prefs.getDouble(_kLng);
      if (!isValidCoordinate(lat, lng) || isDefaultLocation(lat, lng)) {
        return null;
      }

      final acc = prefs.getDouble(_kAcc) ?? 50.0;
      final srcName = prefs.getString(_kSource);
      final source = LocationSource.values.firstWhere(
        (e) => e.name == srcName,
        orElse: () => LocationSource.verifiedCache,
      );
      final label = prefs.getString(_kLabel);
      final pin = prefs.getString(_kPin);
      final tsMs = prefs.getInt(_kTs);
      final ts = tsMs != null ? DateTime.fromMillisecondsSinceEpoch(tsMs) : DateTime.now();

      // Auto-expire manual pins after 6 hours to prevent stale location lock bugs
      final age = DateTime.now().difference(ts);
      if (source == LocationSource.manualPin && age > const Duration(hours: 6)) {
        debugPrint('⏰ [LOCATION] Manual pin expired after 6 hours. Clearing stale cache.');
        await clearPersistedLocation();
        return null;
      }

      return ActiveLocationMeta(
        latitude: lat!,
        longitude: lng!,
        accuracyMeters: acc,
        source: source,
        areaLabel: label,
        pincode: pin,
        updatedAt: ts,
      );
    } catch (_) {
      return null;
    }
  }

  void _syncLocationToBackendServer(double lat, double lng) {
    Future.microtask(() async {
      try {
        final user = ref.read(authControllerProvider).value;
        if (user != null && user.userId != null && user.userId!.isNotEmpty) {
          await ref.read(shopRepositoryProvider).updateCustomerLocation(
            latitude: lat,
            longitude: lng,
            userId: user.userId!,
          );
          debugPrint('✅ [LOCATION] Synced active location ($lat, $lng) to backend DB for user ${user.userId}');
        }
      } catch (e) {
        debugPrint('⚠️ [LOCATION] Backend location sync note: $e');
      }
    });
  }
}
