import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';
import 'package:locato/core/services/geocoding_service.dart';
import 'package:locato/core/services/location_service.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

class PickedLocationResult {
  final double latitude;
  final double longitude;
  final GeocodedAddress? address;
  final bool isManualPin;
  final double? gpsAccuracyMeters;

  const PickedLocationResult({
    required this.latitude,
    required this.longitude,
    this.address,
    this.isManualPin = true,
    this.gpsAccuracyMeters,
  });
}

class ExactLocationPickerSheet extends ConsumerStatefulWidget {
  final double? initialLat;
  final double? initialLng;
  final double? gpsLat;
  final double? gpsLng;
  final double? gpsAccuracyMeters;
  final String? title;
  final String? confirmLabel;
  final bool defaultSatellite;
  final bool showUseLiveGpsButton;

  const ExactLocationPickerSheet({
    super.key,
    this.initialLat,
    this.initialLng,
    this.gpsLat,
    this.gpsLng,
    this.gpsAccuracyMeters,
    this.title,
    this.confirmLabel,
    this.defaultSatellite = false,
    this.showUseLiveGpsButton = false,
  });

  static Future<PickedLocationResult?> show(
    BuildContext context, {
    double? initialLat,
    double? initialLng,
    double? gpsLat,
    double? gpsLng,
    double? gpsAccuracyMeters,
    String? title,
    String? confirmLabel,
    bool defaultSatellite = false,
    bool showUseLiveGpsButton = false,
  }) {
    return showModalBottomSheet<PickedLocationResult>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      enableDrag: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ExactLocationPickerSheet(
        initialLat: initialLat,
        initialLng: initialLng,
        gpsLat: gpsLat,
        gpsLng: gpsLng,
        gpsAccuracyMeters: gpsAccuracyMeters,
        title: title,
        confirmLabel: confirmLabel,
        defaultSatellite: defaultSatellite,
        showUseLiveGpsButton: showUseLiveGpsButton,
      ),
    );
  }

  @override
  ConsumerState<ExactLocationPickerSheet> createState() => _ExactLocationPickerSheetState();
}

class _ExactLocationPickerSheetState extends ConsumerState<ExactLocationPickerSheet> {
  final MapController _mapController = MapController();
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  late LatLng _center;
  LatLng? _liveGpsCenter;
  double? _liveGpsAccuracy;

  late bool _isSatellite;
  bool _isDragging = false;
  bool _isReverseGeocoding = false;
  bool _isFetchingGps = false;
  bool _isSearching = false;
  bool _hasMovedPin = false;
  bool _hasTileLoadIssue = false;
  bool _showHelpBanner = true;

  GeocodedAddress? _resolvedAddress;
  List<GeocodedAddress> _searchResults = [];
  Timer? _reverseDebounce;
  Timer? _searchDebounce;

  List<Map<String, String>> _getPopularCities(BuildContext context) {
    final l10n = context.l10n;
    return [
      {'name': l10n.cityDelhiNcr, 'query': '110001'},
      {'name': l10n.cityMumbai, 'query': '400001'},
      {'name': l10n.cityBengaluru, 'query': '560001'},
      {'name': l10n.cityKolkata, 'query': '700001'},
      {'name': l10n.cityChennai, 'query': '600001'},
      {'name': l10n.cityHyderabad, 'query': '500001'},
      {'name': l10n.cityPune, 'query': '411001'},
      {'name': l10n.cityJaipur, 'query': '302001'},
    ];
  }

  @override
  void initState() {
    super.initState();
    _isSatellite = widget.defaultSatellite;

    final startLat = LocationService.isValidCoordinate(widget.initialLat, widget.initialLng) &&
            !LocationService.isDefaultLocation(widget.initialLat, widget.initialLng)
        ? widget.initialLat!
        : (LocationService.isValidCoordinate(widget.gpsLat, widget.gpsLng)
            ? widget.gpsLat!
            : 20.5937); // India geographic center (no hardcoded New Delhi)
    final startLng = LocationService.isValidCoordinate(widget.initialLat, widget.initialLng) &&
            !LocationService.isDefaultLocation(widget.initialLat, widget.initialLng)
        ? widget.initialLng!
        : (LocationService.isValidCoordinate(widget.gpsLat, widget.gpsLng)
            ? widget.gpsLng!
            : 78.9629);

    _center = LatLng(startLat, startLng);

    if (LocationService.isValidCoordinate(widget.gpsLat, widget.gpsLng) &&
        !LocationService.isDefaultLocation(widget.gpsLat, widget.gpsLng)) {
      _liveGpsCenter = LatLng(widget.gpsLat!, widget.gpsLng!);
      _liveGpsAccuracy = widget.gpsAccuracyMeters;
    }

    if (LocationService.isValidCoordinate(widget.initialLat, widget.initialLng) &&
        !LocationService.isDefaultLocation(widget.initialLat, widget.initialLng)) {
      _reverseGeocodeCenter(_center);
    } else {
      // Auto-attempt live GPS immediately if opening with no coordinates
      WidgetsBinding.instance.addPostFrameCallback((_) => _recenterToLiveGps(silentIfUnavailable: true));
    }
  }

  double get _initialZoom {
    if (LocationService.isValidCoordinate(widget.initialLat, widget.initialLng) &&
        !LocationService.isDefaultLocation(widget.initialLat, widget.initialLng)) {
      return 17.5;
    }
    return _liveGpsCenter != null ? 16.5 : 12.0;
  }

  Future<void> _reverseGeocodeCenter(LatLng point) async {
    if (!mounted) return;
    setState(() => _isReverseGeocoding = true);
    try {
      final addr = await ref.read(geocodingServiceProvider).reverseGeocode(point.latitude, point.longitude);
      if (!mounted) return;
      if ((_center.latitude - point.latitude).abs() < 0.0005 &&
          (_center.longitude - point.longitude).abs() < 0.0005) {
        setState(() {
          _resolvedAddress = addr;
        });
      }
    } catch (_) {
    } finally {
      if (mounted) setState(() => _isReverseGeocoding = false);
    }
  }

  void _onPositionChanged(MapCamera camera, bool hasGesture) {
    _center = camera.center;
    if (hasGesture) {
      _hasMovedPin = true;
    }
  }

  void _onMapEvent(MapEvent event) {
    if (event is MapEventMoveStart) {
      if (mounted && !_isDragging) {
        setState(() => _isDragging = true);
      }
      _reverseDebounce?.cancel();
    } else if (event is MapEventMoveEnd || event is MapEventFlingAnimationEnd) {
      if (mounted && _isDragging) {
        setState(() => _isDragging = false);
      }
      final target = _center;
      _reverseDebounce?.cancel();
      _reverseDebounce = Timer(const Duration(milliseconds: 450), () {
        _reverseGeocodeCenter(target);
      });
    }
  }

  Future<void> _recenterToLiveGps({bool silentIfUnavailable = false}) async {
    if (_isFetchingGps) return;
    setState(() => _isFetchingGps = true);
    try {
      Position? pos = await ref.read(locationServiceProvider.notifier).getCurrentLocation(
            forceGps: true,
            fallbackToDefault: false,
            targetAccuracyMeters: 20.0,
            maxWait: kIsWeb ? const Duration(seconds: 4) : const Duration(seconds: 7),
          );

      if (!mounted) return;

      // Background Network Geo-IP fallback ONLY on Web if hardware GPS is off or delayed.
      // Native Android devices use hardware GPS exclusively without network IP fallbacks.
      if (pos == null && kIsWeb) {
        try {
          final dio = Dio(BaseOptions(connectTimeout: const Duration(seconds: 3)));
          final res = await dio.get('https://ipapi.co/json/');
          if (res.statusCode == 200 && res.data is Map) {
            final lat = double.tryParse(res.data['latitude']?.toString() ?? '');
            final lon = double.tryParse(res.data['longitude']?.toString() ?? '');
            if (LocationService.isValidCoordinate(lat, lon)) {
              pos = Position(
                latitude: lat!,
                longitude: lon!,
                timestamp: DateTime.now(),
                accuracy: 100.0,
                altitude: 0, heading: 0, speed: 0, speedAccuracy: 0, altitudeAccuracy: 0, headingAccuracy: 0,
              );
            }
          }
        } catch (_) {}
      }

      if (pos != null &&
          LocationService.isValidCoordinate(pos.latitude, pos.longitude) &&
          !LocationService.isDefaultLocation(pos.latitude, pos.longitude)) {
        final target = LatLng(pos.latitude, pos.longitude);
        setState(() {
          _liveGpsCenter = target;
          _liveGpsAccuracy = pos!.accuracy;
          _center = target;
          _searchResults = [];
        });
        _mapController.move(target, 17.5);
        await _reverseGeocodeCenter(target);
      } else if (!silentIfUnavailable) {
        _showPincodePromptDialog();
      }
    } finally {
      if (mounted) setState(() => _isFetchingGps = false);
    }
  }

  void _showPincodePromptDialog() {
    final pincodeController = TextEditingController();
    final l10n = context.l10n;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            const Icon(Icons.location_off_rounded, color: Colors.orange),
            const SizedBox(width: 8),
            Expanded(child: Text(l10n.gpsSignalUnavailable, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.gpsHardwareDisabledMsg,
              style: const TextStyle(fontSize: 13),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: pincodeController,
              autofocus: true,
              keyboardType: TextInputType.text,
              decoration: InputDecoration(
                hintText: l10n.searchAreaExample,
                prefixIcon: const Icon(Icons.pin_drop_outlined),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onSubmitted: (val) {
                Navigator.of(ctx).pop();
                if (val.trim().isNotEmpty) {
                  _searchController.text = val.trim();
                  _performSearch(val.trim());
                }
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.cancel),
          ),
          ElevatedButton.icon(
            onPressed: () {
              final val = pincodeController.text.trim();
              Navigator.of(ctx).pop();
              if (val.isNotEmpty) {
                _searchController.text = val;
                _performSearch(val);
              }
            },
            icon: const Icon(Icons.search, size: 18),
            label: Text(l10n.searchArea),
          ),
        ],
      ),
    );
  }

  void _onSearchChanged(String val) {
    _searchDebounce?.cancel();
    final q = val.trim();
    if (q.length < 3) {
      if (_searchResults.isNotEmpty) {
        setState(() => _searchResults = []);
      }
      return;
    }
    _searchDebounce = Timer(const Duration(milliseconds: 450), () => _performSearch(q));
  }

  Future<void> _performSearch(String query) async {
    if (query.trim().isEmpty) return;
    setState(() => _isSearching = true);
    try {
      final list = await ref.read(geocodingServiceProvider).searchLocations(query.trim());
      if (!mounted) return;
      setState(() => _searchResults = list);

      // Auto-jump to first result if only 1 exact match or user typed 6-digit pincode
      if (list.isNotEmpty) {
        final first = list.first;
        if (RegExp(r'^\d{6}$').hasMatch(query.trim()) && first.latitude != null && first.longitude != null) {
          _selectSearchResult(first);
        }
      }
    } catch (_) {
    } finally {
      if (mounted) setState(() => _isSearching = false);
    }
  }

  void _selectSearchResult(GeocodedAddress item) {
    if (item.latitude == null || item.longitude == null) return;
    FocusScope.of(context).unfocus();
    final target = LatLng(item.latitude!, item.longitude!);
    setState(() {
      _center = target;
      _resolvedAddress = item;
      _searchResults = [];
      _hasMovedPin = true;
    });
    _mapController.move(target, item.pincode != null ? 16.5 : 16.8);
    _reverseGeocodeCenter(target);
  }

  void _zoomBy(double delta) {
    final currentZoom = _mapController.camera.zoom;
    final nextZoom = (currentZoom + delta).clamp(3.0, 19.0);
    _mapController.move(_center, nextZoom);
  }

  void _confirm() {
    Navigator.of(context).pop(
      PickedLocationResult(
        latitude: _center.latitude,
        longitude: _center.longitude,
        address: _resolvedAddress,
        isManualPin: _hasMovedPin,
        gpsAccuracyMeters: _liveGpsAccuracy,
      ),
    );
  }

  Future<void> _switchBackToLiveGpsAndPop() async {
    setState(() => _isFetchingGps = true);
    try {
      final pos = await ref.read(locationServiceProvider.notifier).switchToLiveGps();
      if (!mounted) return;
      if (pos != null) {
        final addr = await ref.read(geocodingServiceProvider).reverseGeocode(pos.latitude, pos.longitude);
        if (!mounted) return;
        Navigator.of(context).pop(
          PickedLocationResult(
            latitude: pos.latitude,
            longitude: pos.longitude,
            address: addr,
            isManualPin: false,
            gpsAccuracyMeters: pos.accuracy,
          ),
        );
      } else {
        _showPincodePromptDialog();
      }
    } finally {
      if (mounted) setState(() => _isFetchingGps = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = context.l10n;
    final popularCities = _getPopularCities(context);

    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && context.mounted) {
          context.go('/explore');
        }
      },
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.keyboard_arrow_down, size: 28),
              tooltip: l10n.closeLocationMap,
              onPressed: () {
                if (Navigator.canPop(context)) {
                  Navigator.pop(context);
                } else {
                  context.go('/explore');
                }
              },
            ),
            title: Text(widget.title ?? l10n.pinpointExactLocation, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  avatar: Icon(
                    _isSatellite ? Icons.map_outlined : Icons.satellite_alt_rounded,
                    size: 16,
                    color: _isSatellite ? Colors.white : theme.colorScheme.primary,
                  ),
                  label: Text(
                    _isSatellite ? l10n.satelliteOn : l10n.satellite,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: _isSatellite ? Colors.white : theme.colorScheme.onSurface,
                    ),
                  ),
                  selected: _isSatellite,
                  selectedColor: theme.colorScheme.primary,
                  onSelected: (v) => setState(() => _isSatellite = v),
                ),
              ),
            ],
          ),
          body: Stack(
            children: [
          // 1. Interactive Map
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _center,
              initialZoom: _initialZoom,
              minZoom: 3,
              maxZoom: 19,
              onPositionChanged: _onPositionChanged,
              onMapEvent: _onMapEvent,
            ),
            children: [
              TileLayer(
                urlTemplate: _isSatellite
                    ? 'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}'
                    : 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.whoami.locato',
                maxZoom: 19,
                errorTileCallback: (_, __, ___) {
                  if (mounted && !_hasTileLoadIssue) {
                    setState(() => _hasTileLoadIssue = true);
                  }
                },
              ),
              if (_isSatellite)
                TileLayer(
                  urlTemplate:
                      'https://services.arcgisonline.com/ArcGIS/rest/services/Reference/World_Boundaries_and_Places/MapServer/tile/{z}/{y}/{x}',
                  userAgentPackageName: 'com.whoami.locato',
                  maxZoom: 19,
                ),
              if (_liveGpsCenter != null && _liveGpsAccuracy != null)
                CircleLayer(
                  circles: [
                    CircleMarker(
                      point: _liveGpsCenter!,
                      radius: (_liveGpsAccuracy! / 8).clamp(12.0, 36.0),
                      useRadiusInMeter: false, // Prevents flutter_map infinite loop assertion across zoom levels
                      color: Colors.blue.withValues(alpha: 0.14),
                      borderColor: Colors.blue.withValues(alpha: 0.65),
                      borderStrokeWidth: 1.5,
                    ),
                  ],
                ),
              if (_liveGpsCenter != null)
                MarkerLayer(
                  markers: [
                    Marker(
                      point: _liveGpsCenter!,
                      width: 20,
                      height: 20,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2.5),
                          boxShadow: [
                            BoxShadow(color: Colors.black.withValues(alpha: 0.25), blurRadius: 4),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),

          // 2. Fixed Center Pin
          IgnorePointer(
            child: Center(
              child: Transform.translate(
                offset: Offset(0, _isDragging ? -26 : -18),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 140),
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.black87,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        _isDragging ? l10n.moveMapToPlacePin : l10n.exactShopAreaPin,
                        style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w600),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Icon(
                      Icons.location_on_rounded,
                      size: 46,
                      color: Colors.red.shade600,
                      shadows: const [Shadow(color: Colors.black45, blurRadius: 6, offset: Offset(0, 3))],
                    ),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 140),
                      width: _isDragging ? 6 : 10,
                      height: _isDragging ? 3 : 5,
                      decoration: BoxDecoration(
                        color: Colors.black38,
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // 3. Top Search Bar & Quick City Shortcuts
          Positioned(
            top: 12,
            left: 12,
            right: 12,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Material(
                  elevation: 4,
                  borderRadius: BorderRadius.circular(12),
                  color: isDark ? Colors.grey[900] : Colors.white,
                  child: TextField(
                    controller: _searchController,
                    focusNode: _searchFocusNode,
                    onChanged: _onSearchChanged,
                    onSubmitted: _performSearch,
                    textInputAction: TextInputAction.search,
                    decoration: InputDecoration(
                      hintText: l10n.searchLocationHint,
                      hintStyle: const TextStyle(fontSize: 13),
                      prefixIcon: const Icon(Icons.search, color: Colors.red),
                      suffixIcon: _isSearching
                          ? const Padding(
                              padding: EdgeInsets.all(12),
                              child: SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)),
                            )
                          : (_searchController.text.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.clear, size: 18),
                                  onPressed: () {
                                    _searchController.clear();
                                    setState(() => _searchResults = []);
                                  },
                                )
                              : null),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                    ),
                  ),
                ),

                // Quick City / Pincode Shortcuts Bar
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.only(top: 8),
                  child: Row(
                    children: [
                      ActionChip(
                        avatar: const Icon(Icons.my_location, size: 14, color: Colors.blue),
                        label: Text(l10n.liveGpsChip, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                        backgroundColor: isDark ? Colors.grey[850] : Colors.white,
                        onPressed: () => _recenterToLiveGps(),
                      ),
                      const SizedBox(width: 6),
                      ActionChip(
                        avatar: const Icon(Icons.pin_drop, size: 14, color: Colors.orange),
                        label: Text(l10n.enterPincodeChip, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                        backgroundColor: isDark ? Colors.grey[850] : Colors.white,
                        onPressed: _showPincodePromptDialog,
                      ),
                      const SizedBox(width: 6),
                      ...popularCities.map((city) => Padding(
                            padding: const EdgeInsets.only(right: 6),
                            child: ActionChip(
                              label: Text(city['name']!, style: const TextStyle(fontSize: 11)),
                              backgroundColor: isDark ? Colors.grey[850] : Colors.white,
                              onPressed: () {
                                _searchController.text = city['query']!;
                                _performSearch(city['query']!);
                              },
                            ),
                          )),
                    ],
                  ),
                ),

                // Search Results Dropdown
                if (_searchResults.isNotEmpty)
                  Container(
                    margin: const EdgeInsets.only(top: 6),
                    constraints: const BoxConstraints(maxHeight: 220),
                    decoration: BoxDecoration(
                      color: isDark ? Colors.grey[900] : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.15), blurRadius: 8)],
                    ),
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: _searchResults.length,
                      separatorBuilder: (_, __) => const Divider(height: 1),
                      itemBuilder: (context, index) {
                        final item = _searchResults[index];
                        return ListTile(
                          dense: true,
                          leading: const Icon(Icons.place_outlined, color: Colors.red, size: 20),
                          title: Text(
                            item.shortLabel.isNotEmpty ? item.shortLabel : (item.displayName ?? l10n.location),
                            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: item.displayName != null
                              ? Text(
                                  item.displayName!,
                                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                )
                              : null,
                          onTap: () => _selectSearchResult(item),
                        );
                      },
                    ),
                  ),

                // Helper Guidance Banner
                if (_showHelpBanner)
                  Container(
                    margin: const EdgeInsets.only(top: 6),
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: isDark ? Colors.blueGrey[900] : Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.blue.shade200),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.info_outline, size: 16, color: Colors.blue),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            l10n.mapDragGuidance,
                            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
                          ),
                        ),
                        InkWell(
                          onTap: () => setState(() => _showHelpBanner = false),
                          child: const Icon(Icons.close, size: 16, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),

                if (_hasTileLoadIssue)
                  Container(
                    margin: const EdgeInsets.only(top: 6),
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.amber.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.wifi_off_rounded, size: 15, color: Colors.brown),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            l10n.mapTileSlowWarning,
                            style: const TextStyle(fontSize: 11, color: Colors.brown),
                          ),
                        ),
                        InkWell(
                          onTap: () => setState(() => _hasTileLoadIssue = false),
                          child: const Icon(Icons.close, size: 15, color: Colors.brown),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),

          // 4. Right-side Zoom + Recenter Controls
          Positioned(
            right: 12,
            bottom: 215,
            child: Column(
              children: [
                _mapControlBtn(
                  icon: Icons.add,
                  tooltip: l10n.zoomIn,
                  onTap: () => _zoomBy(1.2),
                  isDark: isDark,
                ),
                const SizedBox(height: 8),
                _mapControlBtn(
                  icon: Icons.remove,
                  tooltip: l10n.zoomOut,
                  onTap: () => _zoomBy(-1.2),
                  isDark: isDark,
                ),
                const SizedBox(height: 12),
                FloatingActionButton.small(
                  heroTag: 'recenter_gps_btn',
                  onPressed: _isFetchingGps ? null : () => _recenterToLiveGps(),
                  backgroundColor: isDark ? Colors.grey[850] : Colors.white,
                  foregroundColor: theme.colorScheme.primary,
                  tooltip: l10n.recenterToLiveGps,
                  child: _isFetchingGps
                      ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                      : const Icon(Icons.my_location),
                ),
              ],
            ),
          ),

          // 5. Bottom Address Preview & Confirm Card
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: EdgeInsets.fromLTRB(16, 14, 16, MediaQuery.of(context).padding.bottom + 14),
              decoration: BoxDecoration(
                color: isDark ? Colors.grey[900] : Colors.white,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                boxShadow: [
                  BoxShadow(color: Colors.black.withValues(alpha: 0.14), blurRadius: 12, offset: const Offset(0, -3)),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.green.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '${_center.latitude.toStringAsFixed(6)}, ${_center.longitude.toStringAsFixed(6)}',
                          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.green),
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (_liveGpsAccuracy != null)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: Colors.blue.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'GPS ±${_liveGpsAccuracy!.round()}m',
                            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.blue),
                          ),
                        ),
                      const Spacer(),
                      if (widget.showUseLiveGpsButton)
                        TextButton.icon(
                          onPressed: _isFetchingGps ? null : _switchBackToLiveGpsAndPop,
                          icon: const Icon(Icons.gps_fixed, size: 15),
                          label: Text(l10n.useAutoGps, style: const TextStyle(fontSize: 12)),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.location_on, color: Colors.red, size: 22),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _isReverseGeocoding
                            ? Row(
                                children: [
                                  const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2)),
                                  const SizedBox(width: 8),
                                  Text(l10n.detectingExactAddress, style: const TextStyle(fontSize: 13, color: Colors.grey)),
                                ],
                              )
                            : Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _resolvedAddress?.shortLabel.isNotEmpty == true
                                        ? _resolvedAddress!.shortLabel
                                        : l10n.pinnedMapLocation,
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    _resolvedAddress?.formattedAddress.isNotEmpty == true
                                        ? _resolvedAddress!.formattedAddress
                                        : (_resolvedAddress?.displayName ?? l10n.dragMapOrSearchHint),
                                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _confirm,
                      icon: const Icon(Icons.check_circle_outline, size: 20),
                      label: Text(widget.confirmLabel ?? l10n.confirmExactPin, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        backgroundColor: theme.colorScheme.primary,
                        foregroundColor: theme.colorScheme.onPrimary,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
    ),
    );
  }

  Widget _mapControlBtn({
    required IconData icon,
    required String tooltip,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return Material(
      elevation: 3,
      shape: const CircleBorder(),
      color: isDark ? Colors.grey[850] : Colors.white,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Icon(icon, size: 20),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _reverseDebounce?.cancel();
    _searchDebounce?.cancel();
    _searchController.dispose();
    _searchFocusNode.dispose();
    _mapController.dispose();
    super.dispose();
  }
}
