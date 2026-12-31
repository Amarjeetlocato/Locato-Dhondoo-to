import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/media/widgets/media_source_bottom_sheet.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/core/services/geocoding_service.dart';
import 'package:locato/core/services/location_service.dart';
import 'package:locato/core/services/media_service.dart';
import 'package:locato/core/utils/auto_semantics.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/core/widgets/interactive_square_cropper_dialog.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/location_test.dart';

class CreateShopPage extends ConsumerStatefulWidget {
  final Map<String, dynamic>? initialData;
  const CreateShopPage({super.key, this.initialData});

  @override
  ConsumerState<CreateShopPage> createState() => _CreateShopPageState();
}

class _CreateShopPageState extends ConsumerState<CreateShopPage> {
  final _formKey = GlobalKey<FormState>();

  static const List<Map<String, String>> _businessTypes = [
    {'value': 'RETAIL', 'label': 'Retail Store'},
    {'value': 'GROCERY', 'label': 'Grocery / Kirana'},
    {'value': 'RESTAURANT', 'label': 'Restaurant / Cafe'},
    {'value': 'PHARMACY', 'label': 'Pharmacy / Medical'},
    {'value': 'SERVICE', 'label': 'Service Provider'},
    {'value': 'STREET_VENDOR', 'label': 'Street Vendor / Tehla (Mobile Cart)'},
    {'value': 'B2B_SUPPLIER', 'label': 'B2B Supplier / Wholesale'},
    {'value': 'OTHER', 'label': 'Other'},
  ];

  static const List<String> _createStatuses = ['OPEN', 'CLOSED', 'AUTO'];
  static const List<String> _editStatuses = [
    'OPEN',
    'CLOSED',
    'AUTO',
    'ACTIVE'
  ];

  String? _shopId;
  String? _logoUrl;
  String? _bannerUrl;

  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();

  // Address fields
  final _villageController = TextEditingController();
  final _blockController = TextEditingController();
  final _districtController = TextEditingController();
  final _stateController = TextEditingController();
  final _countryController = TextEditingController(text: 'India');
  final _pincodeController = TextEditingController();

  // Original snapshot for edit mode (backend rejects direct core detail mutations)
  String _origName = '';
  String _origPhone = '';
  String _origVillage = '';
  String _origBlock = '';
  String _origDistrict = '';
  String _origState = '';
  String _origCountry = 'India';
  String _origPincode = '';
  double? _origLat;
  double? _origLng;

  // Operational fields
  String _status = 'OPEN';
  String _businessType = 'RETAIL';
  bool _acceptingOrders = true;
  bool _hideProductsWhenClosed = false;
  bool _autoMode = false;
  TimeOfDay _openingTime = const TimeOfDay(hour: 9, minute: 0);
  TimeOfDay _closingTime = const TimeOfDay(hour: 21, minute: 0);

  double? _lat;
  double? _lng;
  double? _locationAccuracyMeters;
  bool _isManualPin = false;
  double? _liveGpsLat;
  double? _liveGpsLng;
  double? _liveGpsAccuracy;
  bool _isLoadingLocation = false;
  bool _isLoadingAddress = false;
  bool _isCheckingMismatch = false;
  bool _isUploadingBanner = false;
  bool _isUploadingLogo = false;
  bool _isDeletingShop = false;
  GeocodedAddress? _detectedAddress;
  bool _isAddressAutoFilled = false;
  bool _userEditedAddressFields = false;

  bool get _isEditMode => _shopId != null && _shopId!.isNotEmpty;

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      _fillForm();
    } else {
      _fetchCurrentLocation(autoFill: true);
    }
  }

  double? _toDouble(dynamic v) {
    if (v is num) return v.toDouble();
    return double.tryParse(v?.toString() ?? '');
  }

  void _fillForm() {
    final d = widget.initialData!;
    _shopId = (d['businessId'] ?? d['shopId'] ?? d['id'])?.toString();
    _nameController.text =
        (d['businessName'] ?? d['shopName'] ?? d['name'] ?? d['fullName'] ?? '')
            .toString();

    final rawPhone = (d['mobileNumber'] ?? d['phone'] ?? '').toString();
    _phoneController.text = rawPhone;

    _villageController.text = (d['village'] ?? '').toString();
    _blockController.text = (d['block'] ?? '').toString();
    _districtController.text = (d['district'] ?? '').toString();
    _stateController.text = (d['state'] ?? d['regionState'] ?? '').toString();
    final country = (d['country'] ?? 'India').toString();
    _countryController.text = country.isNotEmpty ? country : 'India';
    _pincodeController.text = (d['pincode'] ?? '').toString();

    final rawLogo = (d['businessLogoUrl'] ?? d['logoUrl'])?.toString();
    _logoUrl = (rawLogo != null && rawLogo.isNotEmpty && rawLogo != 'null')
        ? rawLogo
        : null;
    final rawBanner = d['bannerUrl']?.toString();
    _bannerUrl =
        (rawBanner != null && rawBanner.isNotEmpty && rawBanner != 'null')
            ? rawBanner
            : null;

    final rawType =
        (d['businessType'] ?? d['type'] ?? 'RETAIL').toString().toUpperCase();
    final validTypes = _businessTypes.map((e) => e['value']!).toSet();
    _businessType = validTypes.contains(rawType) ? rawType : 'RETAIL';

    final rawStatus =
        (d['businessStatus'] ?? d['status'] ?? 'OPEN').toString().toUpperCase();
    _status = _editStatuses.contains(rawStatus) ? rawStatus : 'OPEN';

    _acceptingOrders = d['acceptingOrders'] != false;
    _hideProductsWhenClosed = d['hideProductsWhenClosed'] == true;
    _autoMode = d['autoMode'] == true;
    _lat = _toDouble(d['latitude']);
    _lng = _toDouble(d['longitude']);

    if (d['openingTime'] != null)
      _openingTime = _parseTime(d['openingTime'].toString());
    if (d['closingTime'] != null)
      _closingTime = _parseTime(d['closingTime'].toString());

    // Capture baseline for detecting core field changes
    _origName = _nameController.text.trim();
    _origPhone = _normalizePhone(_phoneController.text);
    _origVillage = _villageController.text.trim();
    _origBlock = _blockController.text.trim();
    _origDistrict = _districtController.text.trim();
    _origState = _stateController.text.trim();
    _origCountry = _countryController.text.trim();
    _origPincode = _pincodeController.text.trim();
    _origLat = _lat;
    _origLng = _lng;
  }

  String _normalizePhone(String input) {
    final digits = input.trim().replaceAll(RegExp(r'\D'), '');
    return digits.length > 10 ? digits.substring(digits.length - 10) : digits;
  }

  TimeOfDay _parseTime(String time) {
    try {
      final parts = time.split(':');
      return TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1]));
    } catch (_) {
      return const TimeOfDay(hour: 9, minute: 0);
    }
  }

  Future<void> _pickBanner() async {
    final media = await MediaSourceBottomSheet.show(context, allowVideo: false);
    if (media == null || !mounted) return;

    final rawBytes = await XFile(media.path).readAsBytes();
    if (!mounted) return;

    final croppedBytes = await InteractiveSquareCropperDialog.show(
      context,
      rawBytes,
      shape: CropShape.banner,
      title: 'Adjust Shop Banner (16:9)',
      subtitle: 'Position your storefront banner inside the 16:9 frame.',
    );
    if (croppedBytes == null || !mounted) return;

    final fileName = 'banner_${DateTime.now().millisecondsSinceEpoch}.png';
    XFile xfileToUpload;
    if (kIsWeb) {
      xfileToUpload =
          XFile.fromData(croppedBytes, name: fileName, mimeType: 'image/png');
    } else {
      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/$fileName');
      await file.writeAsBytes(croppedBytes);
      xfileToUpload = XFile(file.path, name: fileName, mimeType: 'image/png');
    }

    setState(() => _isUploadingBanner = true);
    try {
      final res = await ref
          .read(mediaServiceProvider)
          .uploadXFile(xfileToUpload, folder: 'banners');
      if (res != null && mounted) {
        setState(() => _bannerUrl = res.url);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(context.l10n.failedToUploadBanner(e.toString()))),
        );
      }
    } finally {
      if (mounted) setState(() => _isUploadingBanner = false);
    }
  }

  Future<void> _pickLogo() async {
    final media = await MediaSourceBottomSheet.show(context, allowVideo: false);
    if (media == null || !mounted) return;

    final rawBytes = await XFile(media.path).readAsBytes();
    if (!mounted) return;

    final croppedBytes = await InteractiveSquareCropperDialog.show(
      context,
      rawBytes,
      shape: CropShape.circle,
      title: 'Adjust Shop Logo',
      subtitle: 'Position your business logo inside the circle.',
    );
    if (croppedBytes == null || !mounted) return;

    final fileName = 'shop_logo_${DateTime.now().millisecondsSinceEpoch}.png';
    XFile xfileToUpload;
    if (kIsWeb) {
      xfileToUpload =
          XFile.fromData(croppedBytes, name: fileName, mimeType: 'image/png');
    } else {
      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/$fileName');
      await file.writeAsBytes(croppedBytes);
      xfileToUpload = XFile(file.path, name: fileName, mimeType: 'image/png');
    }

    setState(() => _isUploadingLogo = true);
    try {
      final res = await ref
          .read(mediaServiceProvider)
          .uploadXFile(xfileToUpload, folder: 'logos');
      if (res != null && mounted) {
        setState(() => _logoUrl = res.url);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(context.l10n.failedToUpdateLogo(e.toString()))),
        );
      }
    } finally {
      if (mounted) setState(() => _isUploadingLogo = false);
    }
  }

  Future<void> _fetchCurrentLocation({bool autoFill = true}) async {
    if (mounted) setState(() => _isLoadingLocation = true);
    try {
      final pos =
          await ref.read(locationServiceProvider.notifier).switchToLiveGps();
      if (!mounted) return;
      if (pos != null &&
          LocationService.isValidCoordinate(pos.latitude, pos.longitude) &&
          !LocationService.isDefaultLocation(pos.latitude, pos.longitude)) {
        setState(() {
          _lat = pos.latitude;
          _lng = pos.longitude;
          _locationAccuracyMeters = pos.accuracy;
          _isManualPin = false;
          _liveGpsLat = pos.latitude;
          _liveGpsLng = pos.longitude;
          _liveGpsAccuracy = pos.accuracy;
        });

        if (autoFill && mounted) {
          await _reverseGeocodeAndAutoFill(_lat!, _lng!);
        }
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l10n.gpsWeakIndoors),
            duration: const Duration(seconds: 4),
          ),
        );
      }
    } catch (e) {
      debugPrint('Error getting location: $e');
    } finally {
      if (mounted) {
        setState(() => _isLoadingLocation = false);
      }
    }
  }

  Future<void> _openMapPinPicker() async {
    final picked = await LocationTestScreen.showModalPicker(
      context,
      initialLat: _lat ?? _liveGpsLat,
      initialLng: _lng ?? _liveGpsLng,
    );

    if (picked == null || !mounted) return;

    setState(() {
      _lat = picked.latitude;
      _lng = picked.longitude;
      _isManualPin = true;
      _locationAccuracyMeters = 5.0;
      final pin = picked.addressDetails['postcode']?.toString();
      if (pin != null && pin.isNotEmpty) {
        _pincodeController.text = pin;
        _onPincodeChanged(pin);
      }
    });

    await _reverseGeocodeAndAutoFill(picked.latitude, picked.longitude,
        forceOverwrite: !_userEditedAddressFields);
  }

  void _applyGeocodedAddress(GeocodedAddress geocoded,
      {bool forceOverwrite = false}) {
    void setField(TextEditingController ctrl, String? val) {
      if (val == null || val.trim().isEmpty) return;
      if (forceOverwrite || ctrl.text.trim().isEmpty) {
        ctrl.text = val.trim();
      }
    }

    setState(() {
      _detectedAddress = geocoded;
      _isAddressAutoFilled = true;

      setField(_villageController, geocoded.village);
      setField(_blockController, geocoded.block);
      setField(_districtController, geocoded.district);
      setField(_stateController, geocoded.state);
      setField(_countryController, geocoded.country);
      setField(_pincodeController, geocoded.pincode);
    });
  }

  Future<void> _onPincodeChanged(String value) async {
    _userEditedAddressFields = true;
    final clean = value.trim();
    if (!RegExp(r'^\d{6}$').hasMatch(clean)) return;
    final info =
        await ref.read(geocodingServiceProvider).lookupIndianPincode(clean);
    if (info == null || !mounted) return;
    setState(() {
      if (_blockController.text.trim().isEmpty && info.block != null) {
        _blockController.text = info.block!;
      }
      if (_districtController.text.trim().isEmpty && info.district != null) {
        _districtController.text = info.district!;
      }
      if (_stateController.text.trim().isEmpty && info.state != null) {
        _stateController.text = info.state!;
      }
    });
  }

  Future<void> _reverseGeocodeAndAutoFill(double lat, double lng,
      {bool forceOverwrite = true}) async {
    setState(() => _isLoadingAddress = true);
    try {
      final geocoded =
          await ref.read(geocodingServiceProvider).reverseGeocode(lat, lng);
      if (geocoded != null && mounted) {
        _applyGeocodedAddress(geocoded, forceOverwrite: forceOverwrite);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle,
                    color: Colors.greenAccent, size: 20),
                const SizedBox(width: 8),
                Expanded(child: Text(context.l10n.addressAutoDetectedGps)),
              ],
            ),
            duration: const Duration(seconds: 3),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      debugPrint('Error auto-filling address: $e');
    } finally {
      if (mounted) {
        setState(() => _isLoadingAddress = false);
      }
    }
  }

  String _formatTime(TimeOfDay time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute:00';
  }

  Future<String?> _showMismatchDialog(LocationValidationResult validation) {
    final theme = Theme.of(context);
    return showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: Colors.orange, size: 28),
            SizedBox(width: 8),
            Expanded(
                child: Text('Location & Address Mismatch',
                    style:
                        TextStyle(fontSize: 17, fontWeight: FontWeight.bold))),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              validation.message ??
                  'The entered address does not match your physical GPS coordinates.',
              style:
                  TextStyle(color: theme.colorScheme.onSurface, fontSize: 14),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.amber.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.amber.withValues(alpha: 0.35)),
              ),
              child: const Text(
                'Customers search and calculate distance to your shop using physical GPS coordinates. Having a mismatched address causes your shop to appear in the wrong location.',
                style: TextStyle(fontSize: 12, color: Colors.brown),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, 'CANCEL'),
            child: Text(context.l10n.editAddress),
          ),
          if (validation.enteredAddressGeocoded?.latitude != null)
            OutlinedButton(
              onPressed: () => Navigator.pop(ctx, 'UPDATE_GPS_TO_ADDRESS'),
              child: Text(context.l10n.movePinToAddress),
            ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, 'USE_GPS_ADDRESS'),
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.colorScheme.primary,
              foregroundColor: theme.colorScheme.onPrimary,
            ),
            child: Text(context.l10n.autoFillFromGps),
          ),
        ],
      ),
    );
  }

  Future<bool?> _showWarningConfirmationDialog(
      LocationValidationResult validation) {
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.info_outline, color: Colors.blue, size: 26),
            SizedBox(width: 8),
            Text('Notice',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
        content: Text(
          validation.message ??
              'Please ensure your address and coordinates are accurate.',
          style: const TextStyle(fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(context.l10n.reviewBtn),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(context.l10n.proceedBtn),
          ),
        ],
      ),
    );
  }

  bool _hasCoreDetailsChanged() {
    if (!_isEditMode) return false;
    final currPhone = _normalizePhone(_phoneController.text);
    final latChanged = (_origLat != null && _lat != null) &&
        ((_origLat! - _lat!).abs() > 0.00001);
    final lngChanged = (_origLng != null && _lng != null) &&
        ((_origLng! - _lng!).abs() > 0.00001);
    return _nameController.text.trim() != _origName ||
        currPhone != _origPhone ||
        _villageController.text.trim() != _origVillage ||
        _blockController.text.trim() != _origBlock ||
        _districtController.text.trim() != _origDistrict ||
        _stateController.text.trim() != _origState ||
        _countryController.text.trim() != _origCountry ||
        _pincodeController.text.trim() != _origPincode ||
        latChanged ||
        lngChanged;
  }

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final l10n = context.l10n;
    if (_bannerUrl == null || _bannerUrl!.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.uploadShopBannerRequired)),
      );
      return;
    }

    if (_lat == null || _lng == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.locationPermissionRequired)),
      );
      return;
    }

    if (LocationService.isDefaultLocation(_lat, _lng)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.tapGpsButtonToDetect)),
      );
      return;
    }

    final coreChanged = _hasCoreDetailsChanged();
    final isStreetVendor = _businessType == 'STREET_VENDOR';

    // Validate address-GPS match when creating OR when core address/coordinates changed (skip for STREET_VENDOR)
    if ((!_isEditMode || coreChanged) && !isStreetVendor) {
      setState(() => _isCheckingMismatch = true);
      LocationValidationResult validation;
      try {
        validation = await ref
            .read(geocodingServiceProvider)
            .validateAddressCoordinatesMatch(
              l10n: context.l10n,
              gpsLat: _lat!,
              gpsLng: _lng!,
              enteredVillage: _villageController.text,
              enteredBlock: _blockController.text,
              enteredDistrict: _districtController.text,
              enteredState: _stateController.text,
              enteredPincode: _pincodeController.text,
              cachedDetectedAddress: _detectedAddress,
              isManualPin: _isManualPin,
              gpsLatForDriftCheck: _liveGpsLat,
              gpsLngForDriftCheck: _liveGpsLng,
              gpsAccuracyMeters: _liveGpsAccuracy,
            );
      } catch (e) {
        debugPrint('Validation check error: $e');
        validation = const LocationValidationResult(
            isValid: true, severity: LocationMismatchSeverity.none);
      } finally {
        if (mounted) setState(() => _isCheckingMismatch = false);
      }

      if (!mounted) return;

      if (validation.severity == LocationMismatchSeverity.criticalMismatch) {
        final choice = await _showMismatchDialog(validation);
        if (choice == 'USE_GPS_ADDRESS') {
          await _reverseGeocodeAndAutoFill(_lat!, _lng!);
          return;
        } else if (choice == 'UPDATE_GPS_TO_ADDRESS' &&
            validation.enteredAddressGeocoded?.latitude != null) {
          setState(() {
            _lat = validation.enteredAddressGeocoded!.latitude;
            _lng = validation.enteredAddressGeocoded!.longitude;
          });
        } else {
          return;
        }
      } else if (validation.severity == LocationMismatchSeverity.minorWarning) {
        final proceed = await _showWarningConfirmationDialog(validation);
        if (proceed != true) return;
      }
    }

    final user = ref.read(authControllerProvider).value;
    if (user == null) return;

    final addressParts = [
      _villageController.text.trim(),
      _blockController.text.trim(),
      _districtController.text.trim(),
      _stateController.text.trim(),
      _pincodeController.text.trim(),
      _countryController.text.trim(),
    ].where((s) => s.isNotEmpty).toList();
    final address = addressParts.join(', ');

    await ref.read(shopManagementControllerProvider.notifier).updateShopDetails(
          shopId: _shopId,
          email: user.email,
          fullName: _nameController.text.trim(),
          phone: _normalizePhone(_phoneController.text),
          address: address,
          village: _villageController.text.trim(),
          block: _blockController.text.trim(),
          district: _districtController.text.trim(),
          regionState: _stateController.text.trim(),
          country: _countryController.text.trim(),
          pincode: _pincodeController.text.trim(),
          latitude: _lat!,
          longitude: _lng!,
          logoUrl: _logoUrl,
          bannerUrl: _bannerUrl,
          status: _status,
          businessType: _businessType,
          acceptingOrders: _acceptingOrders,
          hideProductsWhenClosed: _hideProductsWhenClosed,
          autoMode: _autoMode,
          openingTime: _formatTime(_openingTime),
          closingTime: _formatTime(_closingTime),
          existingBusinessName: _isEditMode ? _origName : null,
          existingMobileNumber: _isEditMode ? _origPhone : null,
          submitChangeRequestForCoreDetails: coreChanged,
        );

    final state = ref.read(shopManagementControllerProvider);
    if (!state.hasError) {
      if (mounted) {
        if (widget.initialData != null) {
          final oldBanner = widget.initialData!['bannerUrl']?.toString();
          if (oldBanner != null &&
              oldBanner.isNotEmpty &&
              oldBanner != _bannerUrl) {
            ref.read(mediaServiceProvider).deleteMedia(oldBanner);
          }
          final oldLogo = (widget.initialData!['businessLogoUrl'] ??
                  widget.initialData!['logoUrl'])
              ?.toString();
          if (oldLogo != null && oldLogo.isNotEmpty && oldLogo != _logoUrl) {
            ref.read(mediaServiceProvider).deleteMedia(oldLogo);
          }
        }
        final msg = _isEditMode
            ? (coreChanged
                ? 'Operational settings saved & details change request submitted for approval'
                : l10n.shopUpdated)
            : l10n.shopCreated;
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(msg)));
        Navigator.pop(context);
      }
    } else {
      if (mounted) {
        final errorText = getDioError(state.error!);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.error_outline, color: Colors.white, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    errorText,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontSize: 13),
                  ),
                ),
              ],
            ),
            backgroundColor: Colors.red.shade800,
            duration: const Duration(seconds: 5),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  Future<void> _confirmAndDeleteShop() async {
    if (!_isEditMode || _shopId == null) return;
    final shopName = _nameController.text.trim().isNotEmpty
        ? _nameController.text.trim()
        : 'this shop';

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Shop',
            style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
        content: Text(
          'Are you sure you want to permanently delete "$shopName"? '
          'All products, services, and reels linked to this shop will also be removed.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(context.l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red, foregroundColor: Colors.white),
            child: Text(context.l10n.delete),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    setState(() => _isDeletingShop = true);
    try {
      await ref
          .read(shopManagementControllerProvider.notifier)
          .deleteShop(_shopId!);
      final state = ref.read(shopManagementControllerProvider);
      if (state.hasError) {
        throw state.error!;
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Shop deleted successfully')),
        );
        context.go(AppRoutes.account);
      }
    } catch (e) {
      if (mounted) {
        final errorText = getDioError(e);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.error_outline, color: Colors.white, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    errorText,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontSize: 13),
                  ),
                ),
              ],
            ),
            backgroundColor: Colors.red.shade800,
            duration: const Duration(seconds: 4),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isDeletingShop = false);
    }
  }

  Future<void> _selectTime(BuildContext context, bool isOpening) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: isOpening ? _openingTime : _closingTime,
    );
    if (picked != null) {
      setState(() {
        if (isOpening) {
          _openingTime = picked;
        } else {
          _closingTime = picked;
        }
      });
    }
  }

  Widget _buildDesktopLocationNotice(BuildContext context) {
    final isDesktopOrWeb = kIsWeb ||
        defaultTargetPlatform == TargetPlatform.windows ||
        defaultTargetPlatform == TargetPlatform.macOS ||
        defaultTargetPlatform == TargetPlatform.linux;
    final isCoarseOrNoGps = !_isManualPin &&
        (_locationAccuracyMeters == null || _locationAccuracyMeters! > 35);

    if (!isDesktopOrWeb && !isCoarseOrNoGps) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.amber.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.amber.shade300, width: 1.5),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.warning_amber_rounded,
              color: Colors.amber.shade900, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Location Accuracy Notice / स्थान सटीकता सूचना',
                  style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Colors.amber.shade900),
                ),
                const SizedBox(height: 4),
                const Text(
                  'For the most accurate shop location, create your shop on a mobile phone with GPS enabled, or manually adjust your pin on the map / enter exact coordinates below.\n'
                  'सबसे सटीक दुकान स्थान के लिए, GPS सक्षम मोबाइल फोन पर दुकान बनाएं, या नीचे नक्शे पर अपनी पिन को मैन्युअल रूप से समायोजित करें।',
                  style: TextStyle(
                      fontSize: 11, height: 1.4, color: Colors.black87),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final authState = ref.watch(shopManagementControllerProvider);
    final l10n = context.l10n;

    InputDecoration inputDecoration(String label, IconData icon) {
      return InputDecoration(
        labelText: label,
        labelStyle:
            TextStyle(color: isDark ? Colors.grey[400] : Colors.grey[700]),
        prefixIcon:
            Icon(icon, color: isDark ? Colors.grey[400] : Colors.black54),
        filled: true,
        fillColor: isDark ? Colors.grey[900] : Colors.grey[50],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:
              isDark ? BorderSide(color: Colors.grey[800]!) : BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:
              BorderSide(color: isDark ? Colors.grey[800]! : Colors.grey[200]!),
        ),
      );
    }

    final statusItems = _isEditMode ? _editStatuses : _createStatuses;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          _isEditMode ? l10n.editDetails : l10n.createShop,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: theme.scaffoldBackgroundColor,
        foregroundColor: theme.colorScheme.onSurface,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildDesktopLocationNotice(context),
              if (_isEditMode)
                Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                        color:
                            theme.colorScheme.primary.withValues(alpha: 0.25)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.info_outline,
                          size: 18, color: theme.colorScheme.primary),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          'Operational settings, timings & business type update immediately. Changes to business name, mobile number, address, or GPS are sent for review.',
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ),

              // 1. Shop Banner (Required)
              const Text(
                'Shop Banner (16:9) *',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              InkWell(
                onTap: _isUploadingBanner ? null : _pickBanner,
                borderRadius: BorderRadius.circular(12),
                child: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Container(
                    decoration: BoxDecoration(
                      color: isDark ? Colors.grey[900] : Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color:
                              isDark ? Colors.grey[800]! : Colors.grey[300]!),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: _isUploadingBanner
                        ? const Center(child: CircularProgressIndicator())
                        : (_bannerUrl != null && _bannerUrl!.isNotEmpty)
                            ? Stack(
                                fit: StackFit.expand,
                                children: [
                                  CommonNetworkImage(
                                      imageUrl: _bannerUrl, fit: BoxFit.cover),
                                  Positioned(
                                    top: 8,
                                    right: 8,
                                    child: Row(
                                      children: [
                                        InkWell(
                                          onTap: _pickBanner,
                                          child: const CircleAvatar(
                                            radius: 14,
                                            backgroundColor: Colors.black54,
                                            child: Icon(Icons.edit,
                                                size: 15, color: Colors.white),
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        InkWell(
                                          onTap: () =>
                                              setState(() => _bannerUrl = null),
                                          child: const CircleAvatar(
                                            radius: 14,
                                            backgroundColor: Colors.black54,
                                            child: Icon(Icons.close,
                                                size: 15, color: Colors.white),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              )
                            : Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.add_photo_alternate_outlined,
                                      size: 38,
                                      color: theme.colorScheme.primary),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Upload Storefront Banner *',
                                    style: TextStyle(
                                        color: theme.colorScheme.primary,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 2),
                                  const Text('Required (16:9 landscape)',
                                      style: TextStyle(
                                          fontSize: 11, color: Colors.grey)),
                                ],
                              ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
              // 2. Shop Logo (Optional)
              const Text(
                'Shop Logo (Optional)',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  InkWell(
                    onTap: _isUploadingLogo ? null : _pickLogo,
                    borderRadius: BorderRadius.circular(44),
                    child: Container(
                      width: 84,
                      height: 84,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isDark ? Colors.grey[900] : Colors.grey[100],
                        border: Border.all(
                          color: isDark ? Colors.grey[800]! : Colors.grey[300]!,
                          width: 1.5,
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: _isUploadingLogo
                          ? const Center(
                              child: CircularProgressIndicator(strokeWidth: 2))
                          : (_logoUrl != null && _logoUrl!.isNotEmpty)
                              ? CommonNetworkImage(
                                  imageUrl: _logoUrl, fit: BoxFit.cover)
                              : Icon(Icons.add_a_photo_outlined,
                                  size: 28, color: theme.colorScheme.primary),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        OutlinedButton.icon(
                          onPressed: _isUploadingLogo ? null : _pickLogo,
                          icon: const Icon(Icons.upload_outlined, size: 18),
                          label: Text(_logoUrl != null && _logoUrl!.isNotEmpty
                              ? 'Change Logo'
                              : 'Upload Logo'),
                        ),
                        if (_logoUrl != null && _logoUrl!.isNotEmpty)
                          TextButton.icon(
                            onPressed: _isUploadingLogo
                                ? null
                                : () => setState(() => _logoUrl = null),
                            icon: const Icon(Icons.delete_outline,
                                size: 16, color: Colors.red),
                            label: const Text('Remove Logo',
                                style:
                                    TextStyle(color: Colors.red, fontSize: 12)),
                          ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),
              Text(l10n.shopDetails,
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.onSurface)),
              const SizedBox(height: 16),
              AutoSemantics(
                label: 'shop_name_input',
                isTextField: true,
                child: TextFormField(
                  controller: _nameController,
                  style: TextStyle(color: theme.colorScheme.onSurface),
                  decoration: inputDecoration('${l10n.shop} *', Icons.store),
                  maxLength: 150,
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return l10n.required;
                    if (v.trim().length < 3)
                      return 'Shop name must be at least 3 characters';
                    return null;
                  },
                ),
              ),
              const SizedBox(height: 12),
              AutoSemantics(
                label: 'shop_phone_input',
                isTextField: true,
                child: TextFormField(
                  controller: _phoneController,
                  style: TextStyle(color: theme.colorScheme.onSurface),
                  decoration:
                      inputDecoration('${l10n.mobileNumber} *', Icons.phone),
                  keyboardType: TextInputType.phone,
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return l10n.required;
                    final phone = _normalizePhone(v);
                    if (phone.length != 10)
                      return 'Enter a valid 10-digit mobile number';
                    return null;
                  },
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _businessType,
                isExpanded: true,
                style: TextStyle(color: theme.colorScheme.onSurface),
                dropdownColor: isDark ? Colors.grey[900] : Colors.white,
                decoration:
                    inputDecoration('Business Type *', Icons.category_outlined),
                items: _businessTypes
                    .map(
                      (t) => DropdownMenuItem(
                        value: t['value'],
                        child: Text(t['label']!,
                            maxLines: 1, overflow: TextOverflow.ellipsis),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) setState(() => _businessType = v);
                },
              ),

              const SizedBox(height: 32),
              Text(l10n.addressInformation,
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.onSurface)),
              const SizedBox(height: 8),
              AppLocationSelectorHeader(
                onTap: _openMapPinPicker,
              ),
              if (_isLoadingAddress)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      LinearProgressIndicator(
                        backgroundColor: Colors.grey.withValues(alpha: 0.2),
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(height: 4),
                      Text('Auto-detecting address from GPS coordinates...',
                          style: TextStyle(
                              fontSize: 11, color: theme.colorScheme.primary)),
                    ],
                  ),
                ),
              if (_isAddressAutoFilled &&
                  _detectedAddress != null &&
                  !_isLoadingAddress)
                Container(
                  margin: const EdgeInsets.only(top: 6, bottom: 12),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.green.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                    border:
                        Border.all(color: Colors.green.withValues(alpha: 0.3)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.check_circle_outline,
                          color: Colors.green, size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Address auto-detected from physical GPS (${_detectedAddress!.district ?? _detectedAddress!.state ?? 'Detected'})',
                          style: const TextStyle(
                              fontSize: 12,
                              color: Colors.green,
                              fontWeight: FontWeight.w500),
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _villageController,
                      onChanged: (_) => _userEditedAddressFields = true,
                      style: TextStyle(color: theme.colorScheme.onSurface),
                      decoration:
                          inputDecoration('${l10n.village} *', Icons.home_work),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? l10n.required
                          : null,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _blockController,
                      onChanged: (_) => _userEditedAddressFields = true,
                      style: TextStyle(color: theme.colorScheme.onSurface),
                      decoration:
                          inputDecoration('${l10n.block} *', Icons.business),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? l10n.required
                          : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _districtController,
                      onChanged: (_) => _userEditedAddressFields = true,
                      style: TextStyle(color: theme.colorScheme.onSurface),
                      decoration: inputDecoration(
                          '${l10n.district} *', Icons.location_city),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? l10n.required
                          : null,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _stateController,
                      onChanged: (_) => _userEditedAddressFields = true,
                      style: TextStyle(color: theme.colorScheme.onSurface),
                      decoration: inputDecoration('${l10n.state} *', Icons.map),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? l10n.required
                          : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _countryController,
                      onChanged: (_) => _userEditedAddressFields = true,
                      style: TextStyle(color: theme.colorScheme.onSurface),
                      decoration:
                          inputDecoration('${l10n.country} *', Icons.public),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? l10n.required
                          : null,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _pincodeController,
                      onChanged: _onPincodeChanged,
                      style: TextStyle(color: theme.colorScheme.onSurface),
                      decoration:
                          inputDecoration('${l10n.pincode} *', Icons.pin_drop),
                      keyboardType: TextInputType.number,
                      maxLength: 6,
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) return l10n.required;
                        if (!RegExp(r'^\d{6}$').hasMatch(v.trim()))
                          return '6-digit pincode required';
                        return null;
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),
              Text(l10n.operationalSettings,
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.onSurface)),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue:
                    statusItems.contains(_status) ? _status : statusItems.first,
                isExpanded: true,
                style: TextStyle(color: theme.colorScheme.onSurface),
                dropdownColor: isDark ? Colors.grey[900] : Colors.white,
                decoration: inputDecoration(
                    l10n.manualOverrideStatus, Icons.settings_remote),
                items: statusItems.map((s) {
                  String label;
                  switch (s) {
                    case 'OPEN':
                      label = l10n.open;
                      break;
                    case 'CLOSED':
                      label = l10n.closed;
                      break;
                    case 'AUTO':
                      label = l10n.autoTimeBased;
                      break;
                    case 'ACTIVE':
                      label = l10n.active;
                      break;
                    default:
                      label = s;
                  }
                  return DropdownMenuItem(
                    value: s,
                    child: Text(label,
                        maxLines: 1, overflow: TextOverflow.ellipsis),
                  );
                }).toList(),
                onChanged: (v) {
                  if (v != null) setState(() => _status = v);
                },
              ),
              const SizedBox(height: 16),
              SwitchListTile(
                title: Text(l10n.acceptingOrders,
                    style: TextStyle(
                        color: theme.colorScheme.onSurface,
                        fontWeight: FontWeight.bold)),
                subtitle: Text(l10n.allowPlaceOrders,
                    style: const TextStyle(color: Colors.grey, fontSize: 12)),
                value: _acceptingOrders,
                activeThumbColor: theme.colorScheme.primary,
                onChanged: (v) => setState(() => _acceptingOrders = v),
              ),
              if (_isEditMode)
                SwitchListTile(
                  title: Text('Hide Products When Closed',
                      style: TextStyle(
                          color: theme.colorScheme.onSurface,
                          fontWeight: FontWeight.bold)),
                  subtitle: const Text(
                      'Hide catalog from public discovery when store status is CLOSED',
                      style: TextStyle(color: Colors.grey, fontSize: 12)),
                  value: _hideProductsWhenClosed,
                  activeThumbColor: theme.colorScheme.primary,
                  onChanged: (v) => setState(() => _hideProductsWhenClosed = v),
                ),
              SwitchListTile(
                title: Text(l10n.autoMode,
                    style: TextStyle(
                        color: theme.colorScheme.onSurface,
                        fontWeight: FontWeight.bold)),
                subtitle: Text(l10n.autoModeDescription,
                    style: const TextStyle(color: Colors.grey, fontSize: 12)),
                value: _autoMode,
                activeThumbColor: theme.colorScheme.primary,
                onChanged: (v) => setState(() => _autoMode = v),
              ),

              const SizedBox(height: 16),
              Text(l10n.shopTimings,
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color:
                          theme.colorScheme.onSurface.withValues(alpha: 0.6))),
              const SizedBox(height: 8),
              Material(
                color: isDark ? Colors.grey[900] : Colors.grey[50],
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                      color: isDark ? Colors.grey[800]! : Colors.grey[200]!),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: ListTile(
                        title: Text(l10n.opening,
                            style: const TextStyle(
                                fontSize: 12, color: Colors.grey)),
                        subtitle: Text(_openingTime.format(context),
                            style: TextStyle(
                                color: theme.colorScheme.onSurface,
                                fontWeight: FontWeight.bold)),
                        onTap: () => _selectTime(context, true),
                      ),
                    ),
                    Container(
                        width: 1,
                        height: 40,
                        color: isDark ? Colors.grey[800] : Colors.grey[200]),
                    Expanded(
                      child: ListTile(
                        title: Text(l10n.closing,
                            style: const TextStyle(
                                fontSize: 12, color: Colors.grey)),
                        subtitle: Text(_closingTime.format(context),
                            style: TextStyle(
                                color: theme.colorScheme.onSurface,
                                fontWeight: FontWeight.bold)),
                        onTap: () => _selectTime(context, false),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(l10n.location,
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: theme.colorScheme.onSurface)),
                  if (_lat != null && _lng != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: (_isManualPin ||
                                (_locationAccuracyMeters ?? 999) <= 25)
                            ? Colors.green.withValues(alpha: 0.14)
                            : Colors.orange.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        _isManualPin
                            ? 'Exact Map Pin'
                            : (_locationAccuracyMeters != null
                                ? 'GPS ±${_locationAccuracyMeters!.round()}m'
                                : 'GPS Ready'),
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: (_isManualPin ||
                                  (_locationAccuracyMeters ?? 999) <= 25)
                              ? Colors.green[700]
                              : Colors.orange[800],
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isDark ? Colors.grey[900] : Colors.grey[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                      color: isDark ? Colors.grey[800]! : Colors.grey[200]!),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          _isManualPin
                              ? Icons.push_pin_rounded
                              : Icons.location_on,
                          color: _isManualPin ? Colors.green : Colors.red,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _isLoadingLocation
                              ? Text(l10n.fetchingLocation,
                                  style: TextStyle(
                                      color: theme.colorScheme.onSurface
                                          .withValues(alpha: 0.5)))
                              : Text(
                                  _lat != null
                                      ? l10n.coordinates(
                                          _lat!.toStringAsFixed(6),
                                          _lng!.toStringAsFixed(6))
                                      : l10n.locationNotDetected,
                                  style: TextStyle(
                                      color: theme.colorScheme.onSurface,
                                      fontWeight: FontWeight.w500),
                                ),
                        ),
                        IconButton(
                          tooltip: 'Refresh Live GPS',
                          icon: _isLoadingLocation
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child:
                                      CircularProgressIndicator(strokeWidth: 2))
                              : Icon(Icons.my_location,
                                  color: theme.colorScheme.primary),
                          onPressed: _isLoadingLocation
                              ? null
                              : () => _fetchCurrentLocation(autoFill: true),
                        ),
                      ],
                    ),
                    if (!_isManualPin &&
                        _locationAccuracyMeters != null &&
                        _locationAccuracyMeters! > 40) ...[
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.orange.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'Indoor GPS accuracy is ±${_locationAccuracyMeters!.round()}m. Use Satellite Map Pin below to mark your exact shop door.',
                          style: TextStyle(
                              fontSize: 11, color: Colors.orange[900]),
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: _openMapPinPicker,
                        icon: const Icon(Icons.satellite_alt_rounded, size: 18),
                        label: Text(
                          _lat == null
                              ? 'Pinpoint Shop on Map (Satellite)'
                              : 'Adjust Exact Pin on Map (Satellite)',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                      ),
                    ),
                    if (_detectedAddress?.displayName != null &&
                        !_isLoadingLocation) ...[
                      const Divider(height: 16),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.place_outlined,
                              size: 16, color: Colors.grey),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _detectedAddress!.displayName!,
                              style: TextStyle(
                                  fontSize: 12,
                                  color: isDark
                                      ? Colors.grey[400]
                                      : Colors.grey[600]),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 40),
              AutoSemantics(
                label: 'create_shop_submit_button',
                isButton: true,
                child: ElevatedButton(
                  onPressed: (authState.isLoading ||
                          _isCheckingMismatch ||
                          _isUploadingBanner ||
                          _isUploadingLogo ||
                          _isDeletingShop)
                      ? null
                      : _submit,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    backgroundColor: theme.colorScheme.onSurface,
                    foregroundColor: theme.colorScheme.surface,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    elevation: 0,
                  ),
                  child: (authState.isLoading || _isCheckingMismatch)
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                    strokeWidth: 2, color: Colors.white)),
                            const SizedBox(width: 12),
                            Text(
                              _isCheckingMismatch
                                  ? 'Verifying location...'
                                  : 'Saving shop...',
                              style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),
                            ),
                          ],
                        )
                      : Text(_isEditMode ? l10n.updateShop : l10n.createShop,
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
              if (_isEditMode) ...[
                const SizedBox(height: 16),
                AutoSemantics(
                  label: 'delete_shop_button',
                  isButton: true,
                  child: OutlinedButton.icon(
                    onPressed: (_isDeletingShop || authState.isLoading)
                        ? null
                        : _confirmAndDeleteShop,
                    icon: _isDeletingShop
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: Colors.red))
                        : const Icon(Icons.delete_forever_outlined,
                            color: Colors.red),
                    label: Text(
                      _isDeletingShop ? 'Deleting Shop...' : 'Delete Shop',
                      style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.red),
                    ),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: const BorderSide(color: Colors.red, width: 1.5),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _villageController.dispose();
    _blockController.dispose();
    _districtController.dispose();
    _stateController.dispose();
    _countryController.dispose();
    _pincodeController.dispose();
    super.dispose();
  }
}
