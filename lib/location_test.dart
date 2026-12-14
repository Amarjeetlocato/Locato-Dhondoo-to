import 'dart:async';
import 'dart:convert';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import 'package:locato/core/utils/auto_semantics.dart';

typedef GeoAddressMap = Map<String, dynamic>;

class PostOfficeInfo {
  final String name;
  final String? branchType;
  final String? block;
  final String district;
  final String state;
  final String pincode;

  const PostOfficeInfo({
    required this.name,
    this.branchType,
    this.block,
    required this.district,
    required this.state,
    required this.pincode,
  });

  factory PostOfficeInfo.fromJson(GeoAddressMap json) {
    return PostOfficeInfo(
      name: (json['Name'] as String?)?.trim() ?? 'Post Office',
      branchType: (json['BranchType'] as String?)?.trim(),
      block: (json['Block'] as String?)?.trim(),
      district: (json['District'] as String?)?.trim() ?? '',
      state: (json['State'] as String?)?.trim() ?? '',
      pincode: (json['Pincode'] as String?)?.trim() ?? '',
    );
  }

  String get formattedAddress {
    final parts = <String>[
      name,
      if (block != null && block!.isNotEmpty && block != 'NA') block!,
      if (district.isNotEmpty) district,
      if (state.isNotEmpty) state,
      if (pincode.isNotEmpty) 'PIN $pincode',
      'India',
    ];
    return parts.join(', ');
  }
}

class PincodeLookupResult {
  final String pincode;
  final List<PostOfficeInfo> postOffices;
  final List<PlaceSuggestion> estimatedPlaces;
  final String summaryAddress;

  const PincodeLookupResult({
    required this.pincode,
    required this.postOffices,
    required this.estimatedPlaces,
    required this.summaryAddress,
  });
}

class PlaceSuggestion {
  final String displayName;
  final double latitude;
  final double longitude;
  final String? placeType;

  const PlaceSuggestion({
    required this.displayName,
    required this.latitude,
    required this.longitude,
    this.placeType,
  });

  factory PlaceSuggestion.fromJson(GeoAddressMap json) {
    return PlaceSuggestion(
      displayName: (json['display_name'] as String?) ?? 'Unknown place',
      latitude: double.tryParse('${json['lat']}') ?? 0.0,
      longitude: double.tryParse('${json['lon']}') ?? 0.0,
      placeType: json['type'] as String?,
    );
  }
}

class ResolvedLocation {
  final double latitude;
  final double longitude;
  final String methodUsed;
  final String accuracyNote;
  final String fullAddress;
  final String devicePlatformInfo;
  final GeoAddressMap addressDetails;

  const ResolvedLocation({
    required this.latitude,
    required this.longitude,
    required this.methodUsed,
    required this.accuracyNote,
    required this.fullAddress,
    required this.devicePlatformInfo,
    this.addressDetails = const <String, dynamic>{},
  });
}

class SmartLocationService {
  static const double targetAccuracyMeters = 5.0;

  static Future<String> getRealDeviceInfo() async {
    final deviceInfo = DeviceInfoPlugin();
    try {
      if (kIsWeb) {
        final webInfo = await deviceInfo.webBrowserInfo;
        final browser = webInfo.browserName.name.toUpperCase();
        final platform = webInfo.platform ?? 'Web';
        return '$browser Browser ($platform)';
      }
      switch (defaultTargetPlatform) {
        case TargetPlatform.android:
          final androidInfo = await deviceInfo.androidInfo;
          return 'Android ${androidInfo.version.release} (${androidInfo.manufacturer} ${androidInfo.model})';
        case TargetPlatform.iOS:
          final iosInfo = await deviceInfo.iosInfo;
          return 'iOS ${iosInfo.systemVersion} (${iosInfo.name} ${iosInfo.model})';
        case TargetPlatform.windows:
          final windowsInfo = await deviceInfo.windowsInfo;
          return 'Windows PC (${windowsInfo.computerName})';
        case TargetPlatform.macOS:
          final macInfo = await deviceInfo.macOsInfo;
          return 'macOS (${macInfo.computerName})';
        case TargetPlatform.linux:
          final linuxInfo = await deviceInfo.linuxInfo;
          return 'Linux (${linuxInfo.name})';
        default:
          return 'Mobile/Desktop App';
      }
    } catch (e) {
      debugPrint('Device info error: $e');
    }
    return kIsWeb ? 'Web Browser' : 'Mobile/Desktop App';
  }

  static Future<ResolvedLocation> getExactLocation({
    void Function(String status)? onStatusUpdate,
  }) async {
    double? lat;
    double? lng;
    String methodUsed = '';
    String accuracyNote = '';

    onStatusUpdate?.call('Detecting current live hardware & platform details...');
    final devicePlatform = await getRealDeviceInfo();

    try {
      const timeout = Duration(seconds: 15);
      final LocationSettings settings = kIsWeb
          ? WebSettings(
              accuracy: LocationAccuracy.high,
              maximumAge: Duration.zero,
              timeLimit: timeout,
            )
          : const LocationSettings(
              accuracy: LocationAccuracy.high,
              timeLimit: timeout,
            );

      final pos = await Geolocator.getCurrentPosition(locationSettings: settings);
      lat = pos.latitude;
      lng = pos.longitude;
      final isHighPrecision = pos.accuracy <= 35;
      methodUsed = isHighPrecision
          ? 'Layer 1: High-Accuracy Lock'
          : 'Layer 2: Approximate Area Fix';
      accuracyNote = '±${pos.accuracy.toStringAsFixed(0)}m';
    } catch (e) {
      onStatusUpdate?.call('Primary location timed out or failed: $e');
    }

    if (lat == null || lng == null) {
      try {
        final lastPos = await Geolocator.getLastKnownPosition();
        if (lastPos != null) {
          lat = lastPos.latitude;
          lng = lastPos.longitude;
          methodUsed = 'Layer 3: Cached OS Location';
          accuracyNote = 'Cached (±${lastPos.accuracy.toStringAsFixed(0)}m)';
        }
      } catch (_) {}
    }

    if (lat == null || lng == null) {
      lat = 20.5937;
      lng = 78.9629;
      methodUsed = 'Layer 3: Default Location';
      accuracyNote = 'Default Center';
    }

    final addressData = await reverseGeocode(lat, lng);

    return ResolvedLocation(
      latitude: lat,
      longitude: lng,
      methodUsed: methodUsed,
      accuracyNote: accuracyNote,
      fullAddress: (addressData['display_name'] as String?) ??
          'Lat: ${lat.toStringAsFixed(6)}, Lng: ${lng.toStringAsFixed(6)}',
      devicePlatformInfo: devicePlatform,
      addressDetails: addressData['address'] is Map<String, dynamic>
          ? addressData['address'] as Map<String, dynamic>
          : const <String, dynamic>{},
    );
  }

  static Future<GeoAddressMap> reverseGeocode(
      double lat,
      double lng,
      ) async {
    final coordLabel =
        'Lat: ${lat.toStringAsFixed(6)}, Lng: ${lng.toStringAsFixed(6)}';
    try {
      final uri = Uri.parse(
        'https://nominatim.openstreetmap.org/reverse'
            '?format=jsonv2&lat=$lat&lon=$lng&zoom=18&addressdetails=1&extratags=1',
      );

      final response = await http.get(
        uri,
        headers: const {
          'User-Agent': 'LocatoApp/1.0 (support@locato.app)',
          'Accept-Language': 'en',
        },
      ).timeout(const Duration(seconds: 8));

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        if (decoded is Map<String, dynamic>) {
          return decoded;
        }
      }
    } catch (e) {
      debugPrint('Reverse geocoding fallback ($coordLabel): $e');
    }

    return <String, dynamic>{
      'display_name': coordLabel,
      'address': <String, dynamic>{},
    };
  }

  static Future<List<PlaceSuggestion>> searchPlaces(
      String query, {
        LatLng? near,
      }) async {
    final trimmed = query.trim();
    if (trimmed.length < 2) return const <PlaceSuggestion>[];

    try {
      final buffer = StringBuffer(
        'https://nominatim.openstreetmap.org/search'
            '?format=jsonv2&limit=6&addressdetails=1&countrycodes=in&q=${Uri.encodeComponent(trimmed)}',
      );
      if (near != null) {
        const latDelta = 0.35;
        const lonDelta = 0.35;
        final left = near.longitude - lonDelta;
        final right = near.longitude + lonDelta;
        final top = near.latitude + latDelta;
        final bottom = near.latitude - latDelta;
        buffer.write('&viewbox=$left,$top,$right,$bottom');
      }

      final response = await http.get(
        Uri.parse(buffer.toString()),
        headers: const {
          'User-Agent': 'LocatoApp/1.0 (support@locato.app)',
          'Accept-Language': 'en',
        },
      ).timeout(const Duration(seconds: 8));

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        if (decoded is List) {
          return decoded
              .whereType<Map<String, dynamic>>()
              .map((item) => PlaceSuggestion.fromJson(item))
              .where((p) => p.latitude != 0.0 || p.longitude != 0.0)
              .toList();
        }
      }
    } catch (e) {
      debugPrint('Place search error: $e');
    }
    return const <PlaceSuggestion>[];
  }

  /// Fetches official India Post data for a 6-digit Indian PIN code and
  /// estimates nearby coordinates via geocoding search.
  static Future<PincodeLookupResult?> lookupPincode(String rawPincode) async {
    final pin = rawPincode.trim();
    if (!RegExp(r'^[1-9][0-9]{5}$').hasMatch(pin)) {
      return null;
    }

    final uri = Uri.parse('https://api.postalpincode.in/pincode/$pin');
    final response = await http.get(
      uri,
      headers: const {
        'Accept': 'application/json',
      },
    ).timeout(const Duration(seconds: 8));

    if (response.statusCode != 200) {
      return null;
    }

    final decoded = jsonDecode(response.body);
    if (decoded is! List || decoded.isEmpty) return null;

    final root = decoded.first;
    if (root is! Map<String, dynamic>) return null;
    if (root['Status'] != 'Success') return null;

    final rawOffices = root['PostOffice'];
    if (rawOffices is! List || rawOffices.isEmpty) return null;

    final offices = rawOffices
        .whereType<Map<String, dynamic>>()
        .map(PostOfficeInfo.fromJson)
        .toList();

    if (offices.isEmpty) return null;

    final primary = offices.first;
    final summaryAddress = primary.formattedAddress;

    // Try multiple fallback queries so Nominatim finds nearby coordinates reliably.
    final candidateQueries = <String>[
      '${primary.name}, ${primary.district}, ${primary.state}, $pin, India',
      '${primary.district}, ${primary.state}, $pin, India',
      '${primary.district}, ${primary.state}, India',
      '$pin, India',
    ];

    List<PlaceSuggestion> estimated = const <PlaceSuggestion>[];
    for (final q in candidateQueries) {
      final matches = await searchPlaces(q);
      if (matches.isNotEmpty) {
        // Attach a clean label showing the matched post office + estimated place
        estimated = matches.map((m) {
          return PlaceSuggestion(
            displayName: '${primary.name} ($pin) — ${m.displayName}',
            latitude: m.latitude,
            longitude: m.longitude,
            placeType: m.placeType ?? 'pincode_estimate',
          );
        }).toList();
        break;
      }
    }

    return PincodeLookupResult(
      pincode: pin,
      postOffices: offices,
      estimatedPlaces: estimated,
      summaryAddress: summaryAddress,
    );
  }
}

class LocationTestScreen extends StatefulWidget {
  const LocationTestScreen({super.key});

  @override
  State<LocationTestScreen> createState() => _LocationTestScreenState();
}

class _LocationTestScreenState extends State<LocationTestScreen> {
  final MapController _mapController = MapController();
  bool _mapReady = false;
  bool _userLockedLocation = false;
  bool _showPincodePanel = false;
  int _geocodeSeq = 0;
  int _pincodeSeq = 0;

  LatLng _pickedLatLng = const LatLng(20.5937, 78.9629);
  double _targetZoom = 15.0;
  double? _accuracyMeters;
  String _statusText = 'Detecting your exact location (target <= 5m)...';
  String _currentMethod = 'Pending Detection';
  bool _loading = true;
  bool _searchingPincode = false;
  String _deviceInfo = 'Detecting device...';
  ResolvedLocation? _resolvedLocation;
  List<PlaceSuggestion> _suggestions = const <PlaceSuggestion>[];
  List<PostOfficeInfo> _postOffices = const <PostOfficeInfo>[];

  final TextEditingController _pincodeController = TextEditingController();
  final FocusNode _pincodeFocusNode = FocusNode();
  final TextEditingController _latController = TextEditingController();
  final TextEditingController _lngController = TextEditingController();
  Timer? _debounceTimer;
  Timer? _pincodeDebounceTimer;

  @override
  void initState() {
    super.initState();
    _latController.text = _pickedLatLng.latitude.toStringAsFixed(6);
    _lngController.text = _pickedLatLng.longitude.toStringAsFixed(6);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _detectInitialLocation();
      }
    });
  }

  void _moveMapSafely(LatLng center, double zoom) {
    _targetZoom = zoom;
    if (_mapReady) {
      _mapController.move(center, zoom);
    }
  }

  void _activatePincodePanelForLowAccuracy(String message) {
    setState(() {
      _loading = false;
      _showPincodePanel = true;
      _statusText = message;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _pincodeFocusNode.canRequestFocus) {
        _pincodeFocusNode.requestFocus();
      }
    });
  }

  Future<void> _detectInitialLocation() async {
    debugPrint('📍 [LOC] Starting location detection (target <= 5m)...');
    setState(() {
      _loading = true;
      _statusText =
      'Layer 1: Querying High-Accuracy positioning (target <= 5m)...';
    });

    try {
      final devicePlatform = await SmartLocationService.getRealDeviceInfo();
      debugPrint('📍 [LOC] Device: $devicePlatform');
      if (!mounted) return;
      setState(() => _deviceInfo = devicePlatform);

      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      debugPrint('📍 [LOC] Service enabled: $serviceEnabled');
      if (!serviceEnabled) {
        if (!mounted || _userLockedLocation) return;
        _currentMethod = 'Layer 3: Pincode + Map Pin (Service OFF)';
        _activatePincodePanelForLowAccuracy(
          'Location OFF. Enter 6-digit PIN code or drag the pin on the map.',
        );
        return;
      }

      var permission = await Geolocator.checkPermission();
      debugPrint('📍 [LOC] Initial permission: $permission');
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        debugPrint('📍 [LOC] Requested permission result: $permission');
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        if (!mounted || _userLockedLocation) return;
        _currentMethod = 'Layer 3: Pincode + Map Pin (Denied)';
        _activatePincodePanelForLowAccuracy(
          'Permission denied (${permission.name}). Enter 6-digit PIN code or drag pin on map.',
        );
        return;
      }

      const timeout = Duration(seconds: 15);
      final LocationSettings settings = kIsWeb
          ? WebSettings(
        accuracy: LocationAccuracy.bestForNavigation,
        maximumAge: Duration.zero,
        timeLimit: timeout,
      )
          : const LocationSettings(
        accuracy: LocationAccuracy.bestForNavigation,
        timeLimit: timeout,
      );

      debugPrint('📍 [LOC] Calling getCurrentPosition...');
      final pos = await Geolocator.getCurrentPosition(
        locationSettings: settings,
      );
      debugPrint(
        '✅ [LOC] Fix received: lat=${pos.latitude}, lng=${pos.longitude}, accuracy=${pos.accuracy}m',
      );

      if (!mounted || _userLockedLocation) return;

      final detected = LatLng(pos.latitude, pos.longitude);
      final isWithin5m =
          pos.accuracy <= SmartLocationService.targetAccuracyMeters;
      final method = isWithin5m
          ? 'Layer 1: Within 5m Lock'
          : 'Layer 2: Accuracy > 5m (±${pos.accuracy.toStringAsFixed(0)}m) → Pincode/Pin';

      setState(() {
        _pickedLatLng = detected;
        _accuracyMeters = pos.accuracy;
        _currentMethod = method;
        _latController.text = pos.latitude.toStringAsFixed(6);
        _lngController.text = pos.longitude.toStringAsFixed(6);
        _loading = false;
        _showPincodePanel = !isWithin5m;
        _statusText = isWithin5m
            ? 'Exact <= 5m Lock (±${pos.accuracy.toStringAsFixed(1)}m)'
            : 'Layer 2: Accuracy ±${pos.accuracy.toStringAsFixed(0)}m (> 5m). Enter PIN code or refine pin on map.';
      });

      _moveMapSafely(detected, isWithin5m ? 19.0 : 15.0);
      await _fetchReverseAddress(detected.latitude, detected.longitude, method);

      if (!isWithin5m && mounted) {
        _pincodeFocusNode.requestFocus();
      }
    } catch (e, st) {
      debugPrint('❌ [LOC] Error: $e\n$st');
      if (!mounted || _userLockedLocation) return;
      _currentMethod = 'Layer 3: Pincode + Map Pin (Error)';
      _activatePincodePanelForLowAccuracy(
        'Auto-detect failed. Enter 6-digit PIN code or drag pin on the map.',
      );
    }
  }

  void _onPincodeChanged(String value) {
    _pincodeDebounceTimer?.cancel();
    final digitsOnly = value.replaceAll(RegExp(r'[^0-9]'), '');

    if (digitsOnly.length < 6) {
      setState(() {
        _searchingPincode = false;
        _suggestions = const <PlaceSuggestion>[];
        _postOffices = const <PostOfficeInfo>[];
      });
      return;
    }

    _pincodeDebounceTimer = Timer(const Duration(milliseconds: 400), () {
      _lookupByPincode(digitsOnly);
    });
  }

  Future<void> _lookupByPincode(String pin) async {
    final trimmed = pin.trim();
    if (!RegExp(r'^[1-9][0-9]{5}$').hasMatch(trimmed)) {
      setState(() {
        _statusText = 'Enter a valid 6-digit Indian PIN code.';
      });
      return;
    }

    final reqId = ++_pincodeSeq;
    setState(() {
      _searchingPincode = true;
      _statusText = 'Fetching India Post details for PIN $trimmed...';
    });

    try {
      final result = await SmartLocationService.lookupPincode(trimmed);
      if (!mounted || reqId != _pincodeSeq) return;

      if (result == null || result.postOffices.isEmpty) {
        setState(() {
          _searchingPincode = false;
          _suggestions = const <PlaceSuggestion>[];
          _postOffices = const <PostOfficeInfo>[];
          _statusText = 'No post office found for PIN $trimmed.';
        });
        return;
      }

      setState(() {
        _searchingPincode = false;
        _postOffices = result.postOffices;
        _suggestions = result.estimatedPlaces;
      });

      if (result.estimatedPlaces.isNotEmpty) {
        await _applyEstimatedPlace(
          result.estimatedPlaces.first,
          fallbackAddress: result.summaryAddress,
          pincode: trimmed,
        );
      } else {
        setState(() {
          _statusText =
          'Found ${result.summaryAddress}. Could not estimate map point—drag pin on map.';
        });
      }
    } catch (e) {
      debugPrint('Pincode lookup error: $e');
      if (!mounted || reqId != _pincodeSeq) return;
      setState(() {
        _searchingPincode = false;
        _statusText = 'Could not reach Postal API. Drag pin on map manually.';
      });
    }
  }

  Future<void> _applyEstimatedPlace(
      PlaceSuggestion place, {
        String? fallbackAddress,
        required String pincode,
      }) async {
    final method = 'Layer 3: India Post PIN ($pincode) + Map Pin';
    final target = LatLng(place.latitude, place.longitude);

    _userLockedLocation = true;
    setState(() {
      _pickedLatLng = target;
      _accuracyMeters = null;
      _currentMethod = method;
      _latController.text = target.latitude.toStringAsFixed(6);
      _lngController.text = target.longitude.toStringAsFixed(6);
      _statusText =
      'Estimated near PIN $pincode. Drag map pin to fine-tune exact spot.';
    });

    _moveMapSafely(target, 15.0);
    await _fetchReverseAddress(
      target.latitude,
      target.longitude,
      method,
      preferredAddress: fallbackAddress,
    );
  }

  Future<void> _selectPostOffice(PostOfficeInfo office) async {
    final method = 'Layer 3: Post Office (${office.name}) + Map Pin';
    setState(() => _searchingPincode = true);

    final query =
        '${office.name}, ${office.district}, ${office.state}, ${office.pincode}, India';
    final matches = await SmartLocationService.searchPlaces(query);
    if (!mounted) return;

    setState(() => _searchingPincode = false);

    if (matches.isNotEmpty) {
      final first = matches.first;
      final target = LatLng(first.latitude, first.longitude);
      _userLockedLocation = true;
      setState(() {
        _pickedLatLng = target;
        _accuracyMeters = null;
        _currentMethod = method;
        _latController.text = target.latitude.toStringAsFixed(6);
        _lngController.text = target.longitude.toStringAsFixed(6);
        _statusText =
        'Moved to ${office.name} area. Drag map pin for exact <= 5m spot.';
      });
      _moveMapSafely(target, 16.0);
      await _fetchReverseAddress(
        target.latitude,
        target.longitude,
        method,
        preferredAddress: office.formattedAddress,
      );
    } else {
      setState(() {
        _statusText =
        'Selected ${office.formattedAddress}. Drag map pin to set exact spot.';
      });
    }
  }

  Future<void> _fetchReverseAddress(
      double lat,
      double lng,
      String method, {
        String? preferredAddress,
      }) async {
    final reqId = ++_geocodeSeq;
    final GeoAddressMap addressData =
    await SmartLocationService.reverseGeocode(lat, lng);
    if (!mounted || reqId != _geocodeSeq) return;

    final rawAddress = addressData['address'];
    final nominatimAddress = addressData['display_name'] as String?;
    final resolvedAddress = (nominatimAddress != null &&
        !nominatimAddress.startsWith('Lat:'))
        ? nominatimAddress
        : (preferredAddress ??
        nominatimAddress ??
        'Lat: ${lat.toStringAsFixed(6)}, Lng: ${lng.toStringAsFixed(6)}');

    setState(() {
      _resolvedLocation = ResolvedLocation(
        latitude: lat,
        longitude: lng,
        methodUsed: method,
        accuracyNote: _accuracyMeters != null
            ? 'Initial read ±${_accuracyMeters!.toStringAsFixed(1)}m (target <= 5m); pin confirmed'
            : 'PIN/area estimated & pin confirmed on map',
        fullAddress: resolvedAddress,
        devicePlatformInfo: _deviceInfo,
        addressDetails: rawAddress is Map<String, dynamic>
            ? rawAddress
            : const <String, dynamic>{},
      );
    });
  }

  void _onMapCameraMove(LatLng newCenter, bool hasGesture) {
    if (!hasGesture) return;

    const method = 'Layer 3: Interactive Map Pin Drag';
    _userLockedLocation = true;
    setState(() {
      _pickedLatLng = newCenter;
      _accuracyMeters = null;
      _currentMethod = method;
      _latController.text = newCenter.latitude.toStringAsFixed(6);
      _lngController.text = newCenter.longitude.toStringAsFixed(6);
      _statusText = 'Layer 3: Center Map Pin Adjusted (<= 5m manual precision)';
    });

    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 1150), () {
      if (mounted) {
        _fetchReverseAddress(newCenter.latitude, newCenter.longitude, method);
      }
    });
  }

  Future<void> _runManualOverride() async {
    final lat = double.tryParse(_latController.text.trim());
    final lng = double.tryParse(_lngController.text.trim());

    if (lat == null ||
        lng == null ||
        lat < -90 ||
        lat > 90 ||
        lng < -180 ||
        lng > 180) {
      setState(() {
        _statusText =
        'Enter valid coordinates: Latitude (-90 to 90), Longitude (-180 to 180).';
      });
      return;
    }

    const method = 'Layer 3: Manual Coordinate Override';
    final newCenter = LatLng(lat, lng);
    _userLockedLocation = true;
    setState(() {
      _pickedLatLng = newCenter;
      _accuracyMeters = null;
      _currentMethod = method;
      _statusText = method;
    });

    _moveMapSafely(newCenter, 18.0);
    await _fetchReverseAddress(lat, lng, method);
  }

  ResolvedLocation _buildFinalResolvedLocation() {
    final existing = _resolvedLocation;
    if (existing != null &&
        (existing.latitude - _pickedLatLng.latitude).abs() < 1e-7 &&
        (existing.longitude - _pickedLatLng.longitude).abs() < 1e-7) {
      return existing;
    }

    return ResolvedLocation(
      latitude: _pickedLatLng.latitude,
      longitude: _pickedLatLng.longitude,
      methodUsed: _currentMethod,
      accuracyNote: _accuracyMeters != null
          ? 'Initial read ±${_accuracyMeters!.toStringAsFixed(1)}m (target <= 5m); pin confirmed'
          : 'Confirmed at pin coordinates',
      fullAddress: existing?.fullAddress ??
          'Lat: ${_pickedLatLng.latitude.toStringAsFixed(6)}, Lng: ${_pickedLatLng.longitude.toStringAsFixed(6)}',
      devicePlatformInfo: _deviceInfo,
      addressDetails: existing?.addressDetails ?? const <String, dynamic>{},
    );
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _pincodeDebounceTimer?.cancel();
    _pincodeController.dispose();
    _pincodeFocusNode.dispose();
    _latController.dispose();
    _lngController.dispose();
    super.dispose();
  }

  Widget _buildPincodeLookupPanel() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.indigo.shade50.withValues(alpha: 0.55),
        border: Border(
          bottom: BorderSide(color: Colors.indigo.shade100),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: AutoSemantics(
                  label: 'pincode_lookup_input',
                  isTextField: true,
                  child: TextField(
                    controller: _pincodeController,
                    focusNode: _pincodeFocusNode,
                    maxLength: 6,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    onChanged: _onPincodeChanged,
                    onSubmitted: _lookupByPincode,
                    style: const TextStyle(fontSize: 13),
                    decoration: InputDecoration(
                      counterText: '',
                      hintText: 'Enter 6-digit PIN code (e.g. 800001)...',
                      prefixIcon:
                      const Icon(Icons.markunread_mailbox, color: Colors.indigo),
                      suffixIcon: _searchingPincode
                          ? const Padding(
                        padding: EdgeInsets.all(12),
                        child: SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      )
                          : (_pincodeController.text.isNotEmpty
                          ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _pincodeController.clear();
                          _onPincodeChanged('');
                        },
                      )
                          : null),
                      filled: true,
                      fillColor: Colors.white,
                      isDense: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: _searchingPincode
                    ? null
                    : () => _lookupByPincode(_pincodeController.text),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text('Find', style: TextStyle(fontSize: 12)),
              ),
            ],
          ),
          if (_postOffices.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              'Postal Address (${_postOffices.first.district}, ${_postOffices.first.state}) — tap a post office to focus nearby:',
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: Colors.indigo,
              ),
            ),
            const SizedBox(height: 6),
            SizedBox(
              height: 34,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _postOffices.length,
                separatorBuilder: (_, __) => const SizedBox(width: 6),
                itemBuilder: (context, index) {
                  final po = _postOffices[index];
                  return ActionChip(
                    label: Text(
                      po.name,
                      style: const TextStyle(fontSize: 11),
                    ),
                    onPressed: () => _selectPostOffice(po),
                  );
                },
              ),
            ),
          ],
          if (_suggestions.isNotEmpty)
            Container(
              margin: const EdgeInsets.only(top: 8),
              constraints: const BoxConstraints(maxHeight: 160),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.indigo.shade200),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                clipBehavior: Clip.antiAlias,
                child: ListView.separated(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  itemCount: _suggestions.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (context, index) {
                    final item = _suggestions[index];
                    return ListTile(
                      dense: true,
                      leading: const Icon(
                        Icons.place_outlined,
                        color: Colors.redAccent,
                        size: 20,
                      ),
                      title: Text(
                        item.displayName,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        'Est: ${item.latitude.toStringAsFixed(5)}, ${item.longitude.toStringAsFixed(5)}',
                        style: const TextStyle(fontSize: 10),
                      ),
                      onTap: () => _applyEstimatedPlace(
                        item,
                        pincode: _pincodeController.text.trim(),
                      ),
                    );
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildMapWidget() {
    return Stack(
      alignment: Alignment.center,
      children: [
        FlutterMap(
          mapController: _mapController,
          options: MapOptions(
            initialCenter: _pickedLatLng,
            initialZoom: _targetZoom,
            onMapReady: () {
              _mapReady = true;
              _mapController.move(_pickedLatLng, _targetZoom);
            },
            onPositionChanged: (camera, hasGesture) {
              _onMapCameraMove(camera.center, hasGesture);
            },
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.whoami.locato',
            ),
          ],
        ),
        const IgnorePointer(
          child: Padding(
            padding: EdgeInsets.only(bottom: 36),
            child: Icon(
              Icons.location_pin,
              size: 48,
              color: Colors.red,
            ),
          ),
        ),
        if (_loading)
          Container(
            color: Colors.white.withValues(alpha: 0.6),
            child: const Center(
              child: CircularProgressIndicator(),
            ),
          ),
        Positioned(
          right: 16,
          bottom: 16,
          child: AutoSemantics(
            label: 're_detect_location_button',
            isButton: true,
            child: FloatingActionButton(
              onPressed: _loading
                  ? null
                  : () {
                _userLockedLocation = false;
                _detectInitialLocation();
              },
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
              child: const Icon(Icons.my_location),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildControlsAndConfirmCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_resolvedLocation != null) ...[
            Row(
              children: [
                const Icon(Icons.devices, color: Colors.blue, size: 16),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    _resolvedLocation!.devicePlatformInfo,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.green.shade300),
                  ),
                  child: Text(
                    _resolvedLocation!.methodUsed,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Colors.green.shade900,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              _resolvedLocation!.fullAddress,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 10),
          ],
          Row(
            children: [
              Expanded(
                child: AutoSemantics(
                  label: 'manual_latitude_input',
                  isTextField: true,
                  child: TextField(
                    controller: _latController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                      signed: true,
                    ),
                    style: const TextStyle(fontSize: 12),
                    decoration: const InputDecoration(
                      labelText: 'Latitude',
                      isDense: true,
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: AutoSemantics(
                  label: 'manual_longitude_input',
                  isTextField: true,
                  child: TextField(
                    controller: _lngController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                      signed: true,
                    ),
                    style: const TextStyle(fontSize: 12),
                    decoration: const InputDecoration(
                      labelText: 'Longitude',
                      isDense: true,
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              AutoSemantics(
                label: 'manual_override_button',
                isButton: true,
                child: IconButton.filledTonal(
                  onPressed: _loading ? null : _runManualOverride,
                  icon: const Icon(Icons.check, size: 18),
                  tooltip: 'Apply Coordinates',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          AutoSemantics(
            label: 'confirm_exact_location_button',
            isButton: true,
            child: ElevatedButton.icon(
              onPressed: _loading
                  ? null
                  : () {
                Navigator.pop(
                  context,
                  _buildFinalResolvedLocation(),
                );
              },
              icon: const Icon(Icons.check_circle_outline),
              label: Text(
                'Confirm This Exact Location (${_pickedLatLng.latitude.toStringAsFixed(4)}, ${_pickedLatLng.longitude.toStringAsFixed(4)})',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isExact = _accuracyMeters != null &&
        _accuracyMeters! <= SmartLocationService.targetAccuracyMeters;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Confirm Exact Location (<= 5m)'),
        actions: [
          IconButton(
            icon: Icon(
              _showPincodePanel
                  ? Icons.markunread_mailbox_outlined
                  : Icons.markunread_mailbox,
            ),
            tooltip: 'Toggle PIN Code Lookup',
            onPressed: () {
              setState(() => _showPincodePanel = !_showPincodePanel);
            },
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Re-detect Location',
            onPressed: _loading
                ? null
                : () {
              _userLockedLocation = false;
              _detectInitialLocation();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: isExact ? Colors.green.shade100 : Colors.amber.shade100,
            child: Row(
              children: [
                Icon(
                  isExact ? Icons.verified : Icons.info_outline,
                  color: isExact ? Colors.green.shade900 : Colors.amber.shade900,
                  size: 20,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    _statusText,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: isExact
                          ? Colors.green.shade900
                          : Colors.amber.shade900,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth >= 768;

                if (isWide) {
                  return Row(
                    children: [
                      SizedBox(
                        width: (constraints.maxWidth * 0.42).clamp(320.0, 480.0),
                        child: Column(
                          children: [
                            if (_showPincodePanel) _buildPincodeLookupPanel(),
                            Expanded(
                              child: SingleChildScrollView(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: _buildControlsAndConfirmCard(),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const VerticalDivider(width: 1),
                      Expanded(child: _buildMapWidget()),
                    ],
                  );
                }

                return Column(
                  children: [
                    if (_showPincodePanel) _buildPincodeLookupPanel(),
                    Expanded(child: _buildMapWidget()),
                    _buildControlsAndConfirmCard(),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}