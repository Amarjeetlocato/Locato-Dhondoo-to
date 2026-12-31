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
import 'package:locato/core/services/media_service.dart';
import 'package:locato/core/widgets/interactive_square_cropper_dialog.dart';
import 'package:locato/features/forms/common/form_common_header.dart';
import 'package:locato/features/forms/common/form_storage_cleaner_service.dart';
import 'package:locato/features/forms/services/widgets/service_step_media.dart';
import 'package:locato/features/forms/services/widgets/service_step_pricing.dart';
import 'package:locato/features/forms/services/widgets/service_step_progress_bar.dart';
import 'package:locato/features/forms/services/widgets/service_step_review.dart';
import 'package:locato/features/services/data/repositories/service_repository_impl.dart';
import 'package:locato/features/services/domain/entities/service_model.dart';
import 'package:locato/features/services/presentation/controllers/service_controller.dart';
import 'package:locato/features/shop/data/repositories/shop_repository_impl.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';

/// Next-Gen Guided Service Creation Studio Screen (Deferred Upload & Clock Duration Flow)
class ServiceFormScreen extends ConsumerStatefulWidget {
  final Map<String, dynamic>? initialData;

  const ServiceFormScreen({super.key, this.initialData});

  @override
  ConsumerState<ServiceFormScreen> createState() => _ServiceFormScreenState();
}

class _ServiceFormScreenState extends ConsumerState<ServiceFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  final _priceController = TextEditingController();
  final _categoryController = TextEditingController();

  int _currentStep =
      0; // 0: Video & Photo, 1: Pricing & Duration, 2: Details & Review
  String? _editingServiceId;
  String? _initialBusinessId;
  String? _thumbnailUrl;
  String? _localThumbnailPath;
  String? _videoUrl;
  String? _localVideoPath;
  String? _originalThumbnailUrl;
  String? _originalVideoUrl;

  String _duration = '1 Hour';
  String _orderType = 'ON_SITE';
  String _suggestion = 'RECOMMENDED';
  String _visibility = 'PUBLIC';
  String _badges = 'TOP_RATED';

  bool _isSaving = false;

  static const String _formId = 'service_creation_form';
  bool get _isEditMode =>
      _editingServiceId != null && _editingServiceId!.isNotEmpty;

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      _loadInitialData();
    } else {
      _loadLocalDraft();
    }
  }

  void _loadInitialData() {
    final d = widget.initialData!;
    final parsed = ServiceModel.fromJson(d);
    _editingServiceId = (parsed.serviceId.isNotEmpty)
        ? parsed.serviceId
        : (d['serviceId'] ?? d['id'])?.toString();
    _initialBusinessId =
        parsed.businessId.isNotEmpty ? parsed.businessId : null;

    _nameController.text = parsed.name;
    if (d['price'] != null) {
      _priceController.text = parsed.price.toString();
    }
    _descController.text = parsed.description;
    _categoryController.text = parsed.category;
    _duration = parsed.duration.isNotEmpty ? parsed.duration : '1 Hour';

    _thumbnailUrl = parsed.thumbnailUrl.isNotEmpty ? parsed.thumbnailUrl : null;
    _videoUrl = parsed.videoUrl.isNotEmpty ? parsed.videoUrl : null;
    _originalThumbnailUrl = _thumbnailUrl;
    _originalVideoUrl = _videoUrl;

    _orderType = parsed.orderType.isNotEmpty
        ? parsed.orderType.toUpperCase()
        : 'ON_SITE';
    _suggestion = parsed.suggestion.isNotEmpty
        ? parsed.suggestion.toUpperCase()
        : 'RECOMMENDED';
    _visibility = parsed.visibility.isNotEmpty
        ? parsed.visibility.toUpperCase()
        : 'PUBLIC';
    _badges =
        parsed.badges.isNotEmpty ? parsed.badges.toUpperCase() : 'TOP_RATED';
  }

  Future<void> _loadLocalDraft() async {
    final cleaner = ref.read(formStorageCleanerServiceProvider);
    final draft = await cleaner.loadFormDraft(_formId);
    if (draft != null && mounted) {
      setState(() {
        _nameController.text = draft['name'] ?? '';
        _descController.text = draft['description'] ?? '';
        _priceController.text = draft['price'] ?? '';
        _categoryController.text = draft['category'] ?? '';
        _duration = draft['duration'] ?? '1 Hour';
        _videoUrl = draft['videoUrl'];
        _localVideoPath = draft['localVideoPath'];
        _thumbnailUrl = draft['thumbnailUrl'];
        _localThumbnailPath = draft['localThumbnailPath'];
      });
    }
  }

  Future<void> _saveLocalDraft() async {
    final cleaner = ref.read(formStorageCleanerServiceProvider);
    final uploadedUrls = <String>[];
    if (_videoUrl != null) uploadedUrls.add(_videoUrl!);
    if (_thumbnailUrl != null) uploadedUrls.add(_thumbnailUrl!);

    await cleaner.saveFormDraft(
      formId: _formId,
      data: {
        'name': _nameController.text,
        'description': _descController.text,
        'price': _priceController.text,
        'category': _categoryController.text,
        'duration': _duration,
        'videoUrl': _videoUrl,
        'localVideoPath': _localVideoPath,
        'thumbnailUrl': _thumbnailUrl,
        'localThumbnailPath': _localThumbnailPath,
      },
      uploadedR2Urls: uploadedUrls,
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    _priceController.dispose();
    _categoryController.dispose();
    super.dispose();
  }

  Future<void> _pickVideo() async {
    final media = await MediaSourceBottomSheet.show(
      context,
      allowVideo: true,
      allowImage: false,
    );
    if (media == null || !mounted) return;

    setState(() {
      _localVideoPath = media.path;
    });
    _saveLocalDraft();
  }

  Future<void> _pickThumbnail() async {
    final media = await MediaSourceBottomSheet.show(
      context,
      allowVideo: false,
      allowImage: true,
    );
    if (media == null || !mounted) return;

    final rawBytes = await XFile(media.path).readAsBytes();
    if (!mounted) return;

    final croppedBytes = await InteractiveSquareCropperDialog.show(
      context,
      rawBytes,
      shape: CropShape.square,
      title: 'Adjust Service Photo (1:1)',
      subtitle:
          'Position service photo inside the square for catalog thumbnail.',
    );
    if (croppedBytes == null || !mounted) return;

    final fileName =
        'service_thumb_${DateTime.now().millisecondsSinceEpoch}.png';
    if (kIsWeb) {
      final xfile =
          XFile.fromData(croppedBytes, name: fileName, mimeType: 'image/png');
      setState(() {
        _localThumbnailPath = xfile.path;
      });
    } else {
      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/$fileName');
      await file.writeAsBytes(croppedBytes);
      setState(() {
        _localThumbnailPath = file.path;
      });
    }

    _saveLocalDraft();
  }

  /// Step 1 Next Auto-Validation & Auto-Picker Launch
  void _onStep1Next() {
    final l10n = context.l10n;
    final hasVideo = (_localVideoPath != null && _localVideoPath!.isNotEmpty) ||
        (_videoUrl != null && _videoUrl!.isNotEmpty);

    if (!hasVideo) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.uploadVideoRequired),
          backgroundColor: Colors.teal,
          duration: const Duration(seconds: 2),
        ),
      );
      _pickVideo();
      return;
    }

    final hasCover =
        (_localThumbnailPath != null && _localThumbnailPath!.isNotEmpty) ||
            (_thumbnailUrl != null && _thumbnailUrl!.isNotEmpty);

    if (!hasCover) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.uploadServiceThumbnailRequired),
          backgroundColor: Colors.teal,
          duration: const Duration(seconds: 2),
        ),
      );
      _pickThumbnail();
      return;
    }

    setState(() => _currentStep = 1);
  }

  /// Step 2 Next Validation (Price check before advancing to Step 3)
  void _onStep2Next() {
    final l10n = context.l10n;
    final priceStr = _priceController.text.trim();
    if (priceStr.isEmpty || (double.tryParse(priceStr) ?? -1) < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.startingPriceRupeesRequired),
          backgroundColor: Colors.teal,
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }

    setState(() => _currentStep = 2);
  }

  bool _validateForm() {
    final l10n = context.l10n;
    final hasVideo = (_localVideoPath != null && _localVideoPath!.isNotEmpty) ||
        (_videoUrl != null && _videoUrl!.isNotEmpty);

    if (!hasVideo) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.uploadVideoRequired),
          backgroundColor: Colors.teal,
          duration: const Duration(seconds: 2),
        ),
      );
      setState(() => _currentStep = 0);
      _pickVideo();
      return false;
    }

    final hasCover =
        (_localThumbnailPath != null && _localThumbnailPath!.isNotEmpty) ||
            (_thumbnailUrl != null && _thumbnailUrl!.isNotEmpty);

    if (!hasCover) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.uploadServiceThumbnailRequired),
          backgroundColor: Colors.teal,
          duration: const Duration(seconds: 2),
        ),
      );
      setState(() => _currentStep = 0);
      _pickThumbnail();
      return false;
    }

    if (_priceController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.startingPriceRupeesRequired)),
      );
      setState(() => _currentStep = 1);
      return false;
    }

    if (_nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.serviceNameRequired)),
      );
      setState(() => _currentStep = 2);
      return false;
    }

    return true;
  }

  /// Deferred Upload Flow: Uploads local video & photo to R2 only when user clicks Publish!
  Future<void> _submitService() async {
    if (!_validateForm()) return;

    final dashboard = ref.read(shopkeeperDashboardControllerProvider).value;
    final currentBusinessId = _initialBusinessId ??
        widget.initialData?['businessId']?.toString() ??
        widget.initialData?['shopId']?.toString() ??
        dashboard?['businessId']?.toString() ??
        dashboard?['shopId']?.toString();

    if (currentBusinessId == null || currentBusinessId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.businessIdMissing)),
      );
      return;
    }

    setState(() => _isSaving = true);

    try {
      final mediaService = ref.read(mediaServiceProvider);

      // 1. Upload video if local video path is present and network URL is null
      if ((_videoUrl == null || _videoUrl!.isEmpty) &&
          _localVideoPath != null) {
        final videoXFile = XFile(_localVideoPath!);
        final uploadRes = await mediaService.uploadXFile(
          videoXFile,
          folder: 'services',
          isVideo: true,
        );
        if (uploadRes != null) {
          _videoUrl = uploadRes.url;
        }
      }

      // 2. Upload photo thumbnail if local thumbnail path is present and network URL is null
      if ((_thumbnailUrl == null || _thumbnailUrl!.isEmpty) &&
          _localThumbnailPath != null) {
        final thumbXFile = XFile(_localThumbnailPath!);
        final uploadRes = await mediaService.uploadXFile(
          thumbXFile,
          folder: 'services',
          isVideo: false,
        );
        if (uploadRes != null) {
          _thumbnailUrl = uploadRes.url;
        }
      }

      if (_videoUrl == null || _thumbnailUrl == null) {
        throw 'Failed to upload Service media. Please try again.';
      }

      final parsedPrice = double.tryParse(_priceController.text.trim()) ?? 0.0;

      // 3. Construct ServiceModel backend payload
      final serviceModel = ServiceModel(
        id: _editingServiceId ?? '',
        serviceId: _editingServiceId ?? '',
        businessId: currentBusinessId,
        name: _nameController.text.trim(),
        thumbnailUrl: _thumbnailUrl!.trim(),
        videoUrl: _videoUrl!.trim(),
        description: _descController.text.trim(),
        price: parsedPrice,
        duration: _duration,
        orderType: _orderType,
        suggestion: _suggestion,
        visibility: _visibility,
        badges: _badges,
        category: _categoryController.text.trim(),
      );

      final payload = serviceModel.toBackendPayload();

      // 4. Submit to Spring Boot Backend API
      if (_isEditMode) {
        await ref
            .read(serviceRepositoryProvider)
            .updateService(_editingServiceId!, payload);
      } else {
        await ref.read(serviceRepositoryProvider).addService(payload);
      }

      // 5. Cleanup local draft & replaced remote media files
      final cleaner = ref.read(formStorageCleanerServiceProvider);
      await cleaner.clearFormDraft(_formId);
      if (_localVideoPath != null || _localThumbnailPath != null) {
        await cleaner.cleanupLocalTempFiles(
          [_localVideoPath ?? '', _localThumbnailPath ?? '']
              .where((e) => e.isNotEmpty)
              .toList(),
        );
      }

      if (_originalVideoUrl != null && _originalVideoUrl != _videoUrl) {
        mediaService.deleteMedia(_originalVideoUrl!);
      }
      if (_originalThumbnailUrl != null &&
          _originalThumbnailUrl != _thumbnailUrl) {
        mediaService.deleteMedia(_originalThumbnailUrl!);
      }

      ShopRepositoryImpl.invalidateShopCache(currentBusinessId);

      if (mounted) {
        final container = ProviderScope.containerOf(context, listen: false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_isEditMode
                ? 'Service updated successfully'
                : '🛠️ Service published successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          container.invalidate(shopkeeperDashboardControllerProvider);
          container.invalidate(serviceDetailProvider(_editingServiceId ?? ''));
          container.invalidate(businessServicesProvider(currentBusinessId));
          container.invalidate(shopControllerProvider);
          container.invalidate(shopDetailControllerProvider(currentBusinessId));
        });
      }
    } catch (e) {
      if (mounted) {
        final errText = getDioError(e);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                'Failed to post Service: ${ErrorTranslator.translate(context, errText)}'),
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
    final dashboard = ref.watch(shopkeeperDashboardControllerProvider).value;
    final shopName =
        (dashboard?['name'] ?? dashboard?['businessName'])?.toString() ??
            'My Shop';
    final shopLogoUrl =
        (dashboard?['logoUrl'] ?? dashboard?['bannerUrl'])?.toString();

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: FormCommonHeader(
        formKey: _formKey,
        headerType: FormHeaderType.auto,
        isPosting: _isSaving,
        postButtonText: _isEditMode ? 'Update' : 'Publish',
        onValidate: _validateForm,
        onPost: _submitService,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Step Progress Indicator
            ServiceStepProgressBar(
              currentStep: _currentStep,
              hasMedia:
                  (_localVideoPath != null && _localVideoPath!.isNotEmpty) ||
                      (_videoUrl != null && _videoUrl!.isNotEmpty),
              hasPricing: _priceController.text.isNotEmpty,
              hasTitle: _nameController.text.isNotEmpty,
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
                    // Step 1: Video & Photo Picker Component
                    ServiceStepMedia(
                      videoUrl: _videoUrl,
                      localVideoPath: _localVideoPath,
                      thumbnailUrl: _thumbnailUrl,
                      localThumbnailPath: _localThumbnailPath,
                      isCurrentStep: _currentStep == 0,
                      onPickVideo: _pickVideo,
                      onClearVideo: () => setState(() {
                        _videoUrl = null;
                        _localVideoPath = null;
                      }),
                      onPickThumbnail: _pickThumbnail,
                      onClearThumbnail: () => setState(() {
                        _thumbnailUrl = null;
                        _localThumbnailPath = null;
                      }),
                      onNextStep: _onStep1Next,
                    ),

                    // Step 2: Price & Clock Duration Selector Component
                    ServiceStepPricing(
                      priceController: _priceController,
                      categoryController: _categoryController,
                      currentDuration: _duration,
                      orderType: _orderType,
                      suggestion: _suggestion,
                      badges: _badges,
                      visibility: _visibility,
                      onDurationChanged: (val) {
                        setState(() => _duration = val);
                        _saveLocalDraft();
                      },
                      onOrderTypeChanged: (val) =>
                          setState(() => _orderType = val),
                      onSuggestionChanged: (val) =>
                          setState(() => _suggestion = val),
                      onBadgesChanged: (val) => setState(() => _badges = val),
                      onVisibilityChanged: (val) =>
                          setState(() => _visibility = val),
                      onBackStep: () => setState(() => _currentStep = 0),
                      onNextStep: _onStep2Next,
                    ),

                    // Step 3: Details & Live Customer Booking Card Component
                    ServiceStepReview(
                      nameController: _nameController,
                      descController: _descController,
                      price: _priceController.text,
                      duration: _duration,
                      orderType: _orderType,
                      suggestion: _suggestion,
                      badges: _badges,
                      thumbnailUrl: _thumbnailUrl,
                      localThumbnailPath: _localThumbnailPath,
                      videoUrl: _videoUrl,
                      localVideoPath: _localVideoPath,
                      shopName: shopName,
                      shopLogoUrl: shopLogoUrl,
                      isSaving: _isSaving,
                      isEditMode: _isEditMode,
                      onBackStep: () => setState(() => _currentStep = 1),
                      onSubmit: _submitService,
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
