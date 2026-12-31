import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/error/error_translator.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/media/widgets/media_source_bottom_sheet.dart';
import 'package:locato/core/services/location_service.dart';
import 'package:locato/core/services/media_service.dart';
import 'package:locato/core/widgets/interactive_square_cropper_dialog.dart';
import 'package:locato/features/auth/presentation/controllers/auth_controller.dart';
import 'package:locato/features/forms/common/form_common_header.dart';
import 'package:locato/features/forms/common/form_storage_cleaner_service.dart';
import 'package:locato/features/forms/shop/widgets/shop_step_info.dart';
import 'package:locato/features/forms/shop/widgets/shop_step_location.dart';
import 'package:locato/features/forms/shop/widgets/shop_step_media.dart';
import 'package:locato/features/forms/shop/widgets/shop_step_progress_bar.dart';
import 'package:locato/features/shop/data/repositories/shop_repository_impl.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';

/// Next-Gen Guided Shop Creation Studio Screen (17-Field Spring Boot DTO Validation & Deferred R2 Upload)
class ShopFormScreen extends ConsumerStatefulWidget {
  final Map<String, dynamic>? initialData;

  const ShopFormScreen({super.key, this.initialData});

  @override
  ConsumerState<ShopFormScreen> createState() => _ShopFormScreenState();
}

class _ShopFormScreenState extends ConsumerState<ShopFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();

  final _villageController = TextEditingController();
  final _blockController = TextEditingController();
  final _districtController = TextEditingController();
  final _stateController = TextEditingController();
  final _countryController = TextEditingController(text: 'India');
  final _pincodeController = TextEditingController();

  int _currentStep =
      0; // 0: Media (Logo & Banner), 1: Info & Hours, 2: Location & Review
  String? _shopId;

  String? _logoUrl;
  String? _localLogoPath;
  String? _bannerUrl;
  String? _localBannerPath;
  String? _originalLogoUrl;
  String? _originalBannerUrl;

  String _businessType = 'RETAIL';
  TimeOfDay _openingTime = const TimeOfDay(hour: 9, minute: 0);
  TimeOfDay _closingTime = const TimeOfDay(hour: 21, minute: 0);
  bool _acceptingOrders = true;
  bool _autoMode = false;

  double? _lat;
  double? _lng;
  bool _isLoadingLocation = false;
  bool _isSaving = false;

  static const String _formId = 'shop_creation_form';
  bool get _isEditMode => _shopId != null && _shopId!.isNotEmpty;

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      _loadInitialData();
    } else {
      _loadLocalDraft();
      _fetchCurrentLocation();
    }
  }

  void _loadInitialData() {
    final d = widget.initialData!;
    _shopId = (d['businessId'] ?? d['shopId'] ?? d['id'])?.toString();

    _nameController.text =
        (d['businessName'] ?? d['shopName'] ?? d['name'] ?? '').toString();
    _phoneController.text = (d['mobileNumber'] ?? d['phone'] ?? '').toString();

    _villageController.text = (d['village'] ?? '').toString();
    _blockController.text = (d['block'] ?? '').toString();
    _districtController.text = (d['district'] ?? '').toString();
    _stateController.text = (d['state'] ?? '').toString();
    _countryController.text = (d['country'] ?? 'India').toString();
    _pincodeController.text = (d['pincode'] ?? '').toString();

    _lat = double.tryParse((d['latitude'] ?? d['lat'] ?? '').toString());
    _lng = double.tryParse((d['longitude'] ?? d['lng'] ?? '').toString());

    _logoUrl = (d['businessLogoUrl'] ?? d['logoUrl'])?.toString();
    _bannerUrl = (d['bannerUrl'])?.toString();
    _originalLogoUrl = _logoUrl;
    _originalBannerUrl = _bannerUrl;

    _businessType = (d['businessType'] ?? 'RETAIL').toString().toUpperCase();
    _acceptingOrders = d['acceptingOrders'] == true;
    _autoMode = d['autoMode'] == true;
  }

  Future<void> _loadLocalDraft() async {
    final cleaner = ref.read(formStorageCleanerServiceProvider);
    final draft = await cleaner.loadFormDraft(_formId);
    if (draft != null && mounted) {
      setState(() {
        _nameController.text = draft['businessName'] ?? '';
        _phoneController.text = draft['mobileNumber'] ?? '';
        _villageController.text = draft['village'] ?? '';
        _blockController.text = draft['block'] ?? '';
        _districtController.text = draft['district'] ?? '';
        _stateController.text = draft['state'] ?? '';
        _pincodeController.text = draft['pincode'] ?? '';
        _businessType = draft['businessType'] ?? 'RETAIL';
        _logoUrl = draft['logoUrl'];
        _localLogoPath = draft['localLogoPath'];
        _bannerUrl = draft['bannerUrl'];
        _localBannerPath = draft['localBannerPath'];
        _lat = draft['latitude'];
        _lng = draft['longitude'];
      });
    }
  }

  Future<void> _saveLocalDraft() async {
    final cleaner = ref.read(formStorageCleanerServiceProvider);
    final uploadedUrls = <String>[];
    if (_logoUrl != null) uploadedUrls.add(_logoUrl!);
    if (_bannerUrl != null) uploadedUrls.add(_bannerUrl!);

    await cleaner.saveFormDraft(
      formId: _formId,
      data: {
        'businessName': _nameController.text,
        'mobileNumber': _phoneController.text,
        'village': _villageController.text,
        'block': _blockController.text,
        'district': _districtController.text,
        'state': _stateController.text,
        'pincode': _pincodeController.text,
        'businessType': _businessType,
        'logoUrl': _logoUrl,
        'localLogoPath': _localLogoPath,
        'bannerUrl': _bannerUrl,
        'localBannerPath': _localBannerPath,
        'latitude': _lat,
        'longitude': _lng,
      },
      uploadedR2Urls: uploadedUrls,
    );
  }

  Future<void> _fetchCurrentLocation() async {
    setState(() => _isLoadingLocation = true);
    try {
      final loc =
          await ref.read(locationServiceProvider.notifier).getCurrentLocation();
      if (loc != null && mounted) {
        setState(() {
          _lat = loc.latitude;
          _lng = loc.longitude;
        });
        _saveLocalDraft();
      }
    } catch (e) {
      debugPrint('⚠️ Error fetching location: $e');
    } finally {
      if (mounted) setState(() => _isLoadingLocation = false);
    }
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

  Future<void> _pickLogo() async {
    final media = await MediaSourceBottomSheet.show(context, allowVideo: false);
    if (media == null || !mounted) return;

    final rawBytes = await XFile(media.path).readAsBytes();
    if (!mounted) return;

    final croppedBytes = await InteractiveSquareCropperDialog.show(
      context,
      rawBytes,
      shape: CropShape.square,
      title: 'Adjust Shop Logo (1:1)',
      subtitle: 'Position logo avatar for storefront.',
    );
    if (croppedBytes == null || !mounted) return;

    final fileName = 'logo_${DateTime.now().millisecondsSinceEpoch}.png';
    if (kIsWeb) {
      final xfile =
          XFile.fromData(croppedBytes, name: fileName, mimeType: 'image/png');
      setState(() {
        _localLogoPath = xfile.path;
      });
    } else {
      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/$fileName');
      await file.writeAsBytes(croppedBytes);
      setState(() {
        _localLogoPath = file.path;
      });
    }
    _saveLocalDraft();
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
      subtitle: 'Position header banner image for storefront.',
    );
    if (croppedBytes == null || !mounted) return;

    final fileName = 'banner_${DateTime.now().millisecondsSinceEpoch}.png';
    if (kIsWeb) {
      final xfile =
          XFile.fromData(croppedBytes, name: fileName, mimeType: 'image/png');
      setState(() {
        _localBannerPath = xfile.path;
      });
    } else {
      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/$fileName');
      await file.writeAsBytes(croppedBytes);
      setState(() {
        _localBannerPath = file.path;
      });
    }
    _saveLocalDraft();
  }

  /// Step 1 Next Auto-Validation & Auto-Picker Launch
  void _onStep1Next() {
    final hasLogo = (_localLogoPath != null && _localLogoPath!.isNotEmpty) ||
        (_logoUrl != null && _logoUrl!.isNotEmpty);

    if (!hasLogo) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Shop Logo is required! Launching logo cropper...'),
          backgroundColor: Colors.orange,
          duration: Duration(seconds: 2),
        ),
      );
      _pickLogo();
      return;
    }

    final hasBanner =
        (_localBannerPath != null && _localBannerPath!.isNotEmpty) ||
            (_bannerUrl != null && _bannerUrl!.isNotEmpty);

    if (!hasBanner) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Shop Banner is required! Launching banner cropper...'),
          backgroundColor: Colors.orange,
          duration: Duration(seconds: 2),
        ),
      );
      _pickBanner();
      return;
    }

    setState(() => _currentStep = 1);
  }

  /// Step 2 Next Validation
  void _onStep2Next() {
    if (_nameController.text.trim().length < 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Business Name must be between 3 and 150 characters!'),
          backgroundColor: Colors.orange,
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    final phone = _phoneController.text.trim();
    if (!RegExp(r'^[0-9]{10}$').hasMatch(phone)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Valid 10-digit mobile contact number is required!'),
          backgroundColor: Colors.orange,
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    setState(() => _currentStep = 2);
  }

  bool _validateForm() {
    final hasLogo = (_localLogoPath != null && _localLogoPath!.isNotEmpty) ||
        (_logoUrl != null && _logoUrl!.isNotEmpty);

    if (!hasLogo) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Shop Logo is required! Launching logo cropper...'),
          backgroundColor: Colors.orange,
          duration: Duration(seconds: 2),
        ),
      );
      setState(() => _currentStep = 0);
      _pickLogo();
      return false;
    }

    final hasBanner =
        (_localBannerPath != null && _localBannerPath!.isNotEmpty) ||
            (_bannerUrl != null && _bannerUrl!.isNotEmpty);

    if (!hasBanner) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Shop Banner is required! Launching banner cropper...'),
          backgroundColor: Colors.orange,
          duration: Duration(seconds: 2),
        ),
      );
      setState(() => _currentStep = 0);
      _pickBanner();
      return false;
    }

    if (_nameController.text.trim().length < 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content:
                Text('Business Name must be between 3 and 150 characters')),
      );
      setState(() => _currentStep = 1);
      return false;
    }

    final phone = _phoneController.text.trim();
    if (!RegExp(r'^[0-9]{10}$').hasMatch(phone)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Valid 10-digit mobile number is required')),
      );
      setState(() => _currentStep = 1);
      return false;
    }

    if (_villageController.text.trim().isEmpty ||
        _blockController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Village and Block are required')),
      );
      setState(() => _currentStep = 2);
      return false;
    }

    final pin = _pincodeController.text.trim();
    if (!RegExp(r'^\d{6}$').hasMatch(pin)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pincode must be 6 digits')),
      );
      setState(() => _currentStep = 2);
      return false;
    }

    if (_lat == null || _lng == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fetch live GPS location')),
      );
      setState(() => _currentStep = 2);
      _fetchCurrentLocation();
      return false;
    }

    return true;
  }

  String _formatTimeOfDay(TimeOfDay time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  /// Deferred Upload Flow: Uploads local logo & banner to R2 only when user clicks Publish!
  Future<void> _submitShop() async {
    if (!_validateForm()) return;

    final user = ref.read(authControllerProvider).value;
    final currentUserId = user?.userId ?? '';

    if (currentUserId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('User session expired. Please log in again.')),
      );
      return;
    }

    setState(() => _isSaving = true);

    try {
      final mediaService = ref.read(mediaServiceProvider);

      // 1. Upload Logo if local logo path is present
      if ((_logoUrl == null || _logoUrl!.isEmpty) && _localLogoPath != null) {
        final xfile = XFile(_localLogoPath!);
        final uploadRes = await mediaService.uploadXFile(xfile,
            folder: 'logos', isVideo: false);
        if (uploadRes != null) _logoUrl = uploadRes.url;
      }

      // 2. Upload Banner if local banner path is present
      if ((_bannerUrl == null || _bannerUrl!.isEmpty) &&
          _localBannerPath != null) {
        final xfile = XFile(_localBannerPath!);
        final uploadRes = await mediaService.uploadXFile(xfile,
            folder: 'banners', isVideo: false);
        if (uploadRes != null) _bannerUrl = uploadRes.url;
      }

      final fullAddress =
          '${_villageController.text.trim()}, ${_blockController.text.trim()}, ${_districtController.text.trim()}, ${_stateController.text.trim()} - ${_pincodeController.text.trim()}';

      // 3. Construct 17-field backend payload matching CreateBusinessRequestDTO
      final Map<String, dynamic> payload = {
        'userId': currentUserId,
        'businessName': _nameController.text.trim(),
        'mobileNumber': _phoneController.text.trim(),
        'address': fullAddress,
        'village': _villageController.text.trim(),
        'block': _blockController.text.trim(),
        'district': _districtController.text.trim(),
        'state': _stateController.text.trim(),
        'country': _countryController.text.trim(),
        'pincode': _pincodeController.text.trim(),
        'latitude': _lat,
        'longitude': _lng,
        'businessType': _businessType,
        'openingTime': _formatTimeOfDay(_openingTime),
        'closingTime': _formatTimeOfDay(_closingTime),
        'acceptingOrders': _acceptingOrders,
        'autoMode': _autoMode,
        'businessLogoUrl': _logoUrl ?? '',
        'bannerUrl': _bannerUrl ?? '',
      };

      // 4. Submit to Spring Boot Backend API
      if (_isEditMode) {
        await ref
            .read(shopManagementControllerProvider.notifier)
            .patchShop(shopId: _shopId!, details: payload);
      } else {
        await ref.read(shopRepositoryProvider).createShop(payload);
      }

      // 5. Cleanup local draft & replaced remote media files
      final cleaner = ref.read(formStorageCleanerServiceProvider);
      await cleaner.clearFormDraft(_formId);
      if (_localLogoPath != null || _localBannerPath != null) {
        await cleaner.cleanupLocalTempFiles(
          [_localLogoPath ?? '', _localBannerPath ?? '']
              .where((e) => e.isNotEmpty)
              .toList(),
        );
      }

      if (_originalBannerUrl != null && _originalBannerUrl != _bannerUrl) {
        mediaService.deleteMedia(_originalBannerUrl!);
      }
      if (_originalLogoUrl != null && _originalLogoUrl != _logoUrl) {
        mediaService.deleteMedia(_originalLogoUrl!);
      }

      if (mounted) {
        final container = ProviderScope.containerOf(context, listen: false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_isEditMode
                ? 'Shop updated successfully'
                : '🏪 Shop published successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          container.invalidate(shopkeeperDashboardControllerProvider);
          container.invalidate(shopControllerProvider);
          if (_shopId != null)
            container.invalidate(shopDetailControllerProvider(_shopId!));
        });
      }
    } catch (e) {
      if (mounted) {
        final errText = getDioError(e);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                'Failed to post Shop: ${ErrorTranslator.translate(context, errText)}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: FormCommonHeader(
        formKey: _formKey,
        headerType: FormHeaderType.auto,
        isPosting: _isSaving,
        postButtonText: _isEditMode ? 'Update' : 'Publish',
        onValidate: _validateForm,
        onPost: _submitShop,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Step Progress Indicator
            ShopStepProgressBar(
              currentStep: _currentStep,
              hasMedia: (_logoUrl != null || _localLogoPath != null) &&
                  (_bannerUrl != null || _localBannerPath != null),
              hasInfo: _nameController.text.isNotEmpty &&
                  _phoneController.text.isNotEmpty,
              hasLocation: _lat != null && _lng != null,
              onStepSelected: (step) => setState(() => _currentStep = step),
            ),
            const Divider(height: 1),

            // Step Content Indexed Stack
            Expanded(
              child: Form(
                key: _formKey,
                child: IndexedStack(
                  index: _currentStep,
                  children: [
                    // Step 1: Shop Logo & Banner Croppers
                    ShopStepMedia(
                      logoUrl: _logoUrl,
                      localLogoPath: _localLogoPath,
                      bannerUrl: _bannerUrl,
                      localBannerPath: _localBannerPath,
                      onPickLogo: _pickLogo,
                      onClearLogo: () => setState(() {
                        _logoUrl = null;
                        _localLogoPath = null;
                      }),
                      onPickBanner: _pickBanner,
                      onClearBanner: () => setState(() {
                        _bannerUrl = null;
                        _localBannerPath = null;
                      }),
                      onNextStep: _onStep1Next,
                    ),

                    // Step 2: Info & Hours Component
                    ShopStepInfo(
                      nameController: _nameController,
                      phoneController: _phoneController,
                      businessType: _businessType,
                      openingTime: _openingTime,
                      closingTime: _closingTime,
                      acceptingOrders: _acceptingOrders,
                      autoMode: _autoMode,
                      onBusinessTypeChanged: (val) =>
                          setState(() => _businessType = val),
                      onOpeningTimeChanged: (val) =>
                          setState(() => _openingTime = val),
                      onClosingTimeChanged: (val) =>
                          setState(() => _closingTime = val),
                      onAcceptingOrdersChanged: (val) =>
                          setState(() => _acceptingOrders = val),
                      onAutoModeChanged: (val) =>
                          setState(() => _autoMode = val),
                      onBackStep: () => setState(() => _currentStep = 0),
                      onNextStep: _onStep2Next,
                    ),

                    // Step 3: Location, GPS & Customer Header Simulator
                    ShopStepLocation(
                      villageController: _villageController,
                      blockController: _blockController,
                      districtController: _districtController,
                      stateController: _stateController,
                      countryController: _countryController,
                      pincodeController: _pincodeController,
                      latitude: _lat,
                      longitude: _lng,
                      isLoadingLocation: _isLoadingLocation,
                      shopName: _nameController.text,
                      mobileNumber: _phoneController.text,
                      businessType: _businessType,
                      logoUrl: _logoUrl,
                      localLogoPath: _localLogoPath,
                      bannerUrl: _bannerUrl,
                      localBannerPath: _localBannerPath,
                      isSaving: _isSaving,
                      isEditMode: _isEditMode,
                      onFetchGpsLocation: _fetchCurrentLocation,
                      onBackStep: () => setState(() => _currentStep = 1),
                      onSubmit: _submitShop,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
