import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/core/error/error_translator.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/media/enums/media_type.dart' as core_media;
import 'package:locato/core/media/models/media_file.dart';
import 'package:locato/core/media/widgets/media_source_bottom_sheet.dart';
import 'package:locato/core/media/widgets/video_preview_screen.dart';
import 'package:locato/core/services/media_service.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/core/widgets/interactive_square_cropper_dialog.dart';
import 'package:locato/features/services/data/repositories/service_repository_impl.dart';
import 'package:locato/features/services/domain/entities/service_model.dart';
import 'package:locato/features/shop/data/repositories/shop_repository_impl.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';

class AddServicePage extends ConsumerStatefulWidget {
  final Map<String, dynamic>? initialData;
  const AddServicePage({super.key, this.initialData});

  @override
  ConsumerState<AddServicePage> createState() => _AddServicePageState();
}

class _AddServicePageState extends ConsumerState<AddServicePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _descController = TextEditingController();
  final _categoryController = TextEditingController();
  final _durationController = TextEditingController(text: '1 Hour');

  String? _editingServiceId;
  String? _initialBusinessId;
  String? _thumbnailUrl;
  String? _videoUrl;
  String? _originalThumbnailUrl;
  String? _originalVideoUrl;

  bool _isUploadingThumbnail = false;
  bool _isUploadingVideo = false;
  bool _isSaving = false;

  String _orderType = 'STANDARD';
  String _suggestion = 'DEFAULT';
  String _visibility = 'PUBLIC';
  String _badges = 'REGULAR';

  static const List<String> _orderTypeOptions = [
    'STANDARD',
    'BOOKING',
    'ON_SITE',
    'REMOTE'
  ];
  static const List<String> _suggestionOptions = [
    'DEFAULT',
    'RECOMMENDED',
    'POPULAR',
    'BEST_VALUE'
  ];
  static const List<String> _visibilityOptions = [
    'PUBLIC',
    'PRIVATE',
    'HIDDEN'
  ];
  static const List<String> _badgeOptions = [
    'REGULAR',
    'FEATURED',
    'TOP_RATED',
    'NEW'
  ];

  bool get _isEditMode =>
      _editingServiceId != null && _editingServiceId!.isNotEmpty;

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      final parsed = ServiceModel.fromJson(widget.initialData!);
      _editingServiceId = parsed.serviceId.isNotEmpty
          ? parsed.serviceId
          : (widget.initialData!['serviceId'] ?? widget.initialData!['id'])
              ?.toString();
      _initialBusinessId =
          parsed.businessId.isNotEmpty ? parsed.businessId : null;

      _nameController.text = parsed.name;
      if (widget.initialData!['price'] != null) {
        _priceController.text = parsed.price.toString();
      }
      _descController.text = parsed.description;
      _categoryController.text = parsed.category;
      _durationController.text =
          parsed.duration.isNotEmpty ? parsed.duration : '1 Hour';

      _thumbnailUrl =
          parsed.thumbnailUrl.isNotEmpty ? parsed.thumbnailUrl : null;
      _videoUrl = parsed.videoUrl.isNotEmpty ? parsed.videoUrl : null;
      _originalThumbnailUrl = _thumbnailUrl;
      _originalVideoUrl = _videoUrl;

      _orderType = parsed.orderType.isNotEmpty
          ? parsed.orderType.toUpperCase()
          : 'STANDARD';
      _suggestion = parsed.suggestion.isNotEmpty
          ? parsed.suggestion.toUpperCase()
          : 'DEFAULT';
      _visibility = _visibilityOptions.contains(parsed.visibility)
          ? parsed.visibility
          : 'PUBLIC';
      _badges =
          parsed.badges.isNotEmpty ? parsed.badges.toUpperCase() : 'REGULAR';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _descController.dispose();
    _categoryController.dispose();
    _durationController.dispose();
    super.dispose();
  }

  Future<void> _pickMedia(bool isVideo) async {
    final media = await (isVideo
        ? MediaSourceBottomSheet.show(context,
            allowVideo: true, allowImage: false)
        : MediaSourceBottomSheet.show(context,
            allowVideo: false, allowImage: true));

    if (media == null || !mounted) return;

    if (media.type == core_media.MediaType.image) {
      final rawBytes = await XFile(media.path).readAsBytes();
      if (!mounted) return;

      final croppedBytes = await InteractiveSquareCropperDialog.show(
        context,
        rawBytes,
        shape: CropShape.square,
        title: 'Adjust Service Photo (1:1)',
        subtitle:
            'Position service photo inside the square. What you see is exactly what gets cut and uploaded.',
      );
      if (croppedBytes == null || !mounted) return;

      final fileName = 'service_${DateTime.now().millisecondsSinceEpoch}.png';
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

      await _uploadXFileMedia(xfileToUpload, false);
    } else {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => VideoPreviewScreen(
            videoPath: media.path,
            onConfirm: () => _uploadMediaFile(media, true),
          ),
        ),
      );
    }
  }

  Future<void> _uploadXFileMedia(XFile xFile, bool isVideo) async {
    setState(() =>
        isVideo ? _isUploadingVideo = true : _isUploadingThumbnail = true);
    try {
      final res = await ref.read(mediaServiceProvider).uploadXFile(
            xFile,
            folder: 'services',
            isVideo: isVideo,
          );
      if (res != null && mounted) {
        setState(() {
          if (isVideo) {
            _videoUrl = res.url;
          } else {
            _thumbnailUrl = res.url;
          }
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(ErrorTranslator.translate(context, e.toString()))),
        );
      }
    } finally {
      if (mounted) {
        setState(() => isVideo
            ? _isUploadingVideo = false
            : _isUploadingThumbnail = false);
      }
    }
  }

  Future<void> _uploadMediaFile(MediaFile media, bool isVideo) async {
    setState(() =>
        isVideo ? _isUploadingVideo = true : _isUploadingThumbnail = true);
    try {
      final res = await ref.read(mediaServiceProvider).uploadXFile(
            XFile(media.path, name: media.fileName),
            folder: 'services',
            isVideo: isVideo,
          );
      if (res != null && mounted) {
        setState(() {
          if (isVideo) {
            _videoUrl = res.url;
          } else {
            _thumbnailUrl = res.url;
          }
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(ErrorTranslator.translate(context, e.toString()))),
        );
      }
    } finally {
      if (mounted) {
        setState(() => isVideo
            ? _isUploadingVideo = false
            : _isUploadingThumbnail = false);
      }
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    if (_thumbnailUrl == null || _thumbnailUrl!.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.uploadServiceThumbnailRequired)),
      );
      return;
    }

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

    final service = ServiceModel(
      id: _editingServiceId ?? '',
      serviceId: _editingServiceId ?? '',
      businessId: currentBusinessId,
      name: _nameController.text.trim(),
      thumbnailUrl: _thumbnailUrl!.trim(),
      videoUrl: (_videoUrl ?? '').trim(),
      description: _descController.text.trim(),
      price: double.tryParse(_priceController.text.trim()) ?? 0.0,
      duration: _durationController.text.trim(),
      orderType: _orderType,
      suggestion: _suggestion,
      visibility: _visibility,
      badges: _badges,
      category: _categoryController.text.trim(),
    );

    final payload = service.toBackendPayload();

    setState(() => _isSaving = true);
    try {
      if (_isEditMode) {
        await ref
            .read(serviceRepositoryProvider)
            .updateService(_editingServiceId!, payload);
      } else {
        await ref.read(serviceRepositoryProvider).addService(payload);
      }

      // Clean up replaced media from R2 after successful save
      final mediaService = ref.read(mediaServiceProvider);
      if (_originalThumbnailUrl != null &&
          _originalThumbnailUrl != _thumbnailUrl) {
        mediaService.deleteMedia(_originalThumbnailUrl!);
      }
      if (_originalVideoUrl != null && _originalVideoUrl != _videoUrl) {
        mediaService.deleteMedia(_originalVideoUrl!);
      }

      ShopRepositoryImpl.invalidateShopCache(currentBusinessId);

      if (mounted) {
        final container = ProviderScope.containerOf(context, listen: false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(_isEditMode
                  ? 'Service updated successfully'
                  : 'Service added successfully')),
        );
        Navigator.pop(context);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          container.invalidate(shopkeeperDashboardControllerProvider);
          container.invalidate(nearbyServicesControllerProvider);
          container.invalidate(shopControllerProvider);
          container.invalidate(shopDetailControllerProvider(currentBusinessId));
        });
      }
    } catch (e) {
      if (mounted) {
        final errText = getDioError(e);
        final lower = errText.toLowerCase();
        final isLimitError = lower.contains('limit') ||
            lower.contains('subscrib') ||
            lower.contains('plan') ||
            errText.toUpperCase().contains('LIMIT');

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                '${context.l10n.failedToSaveService}: ${ErrorTranslator.translate(context, errText)}'),
            backgroundColor: isLimitError ? Colors.amber.shade900 : null,
            action: isLimitError
                ? SnackBarAction(
                    label: 'UPGRADE PLAN ⚡',
                    textColor: Colors.amber.shade100,
                    onPressed: () => context.push(AppRoutes.subscriptionPlans),
                  )
                : null,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  List<DropdownMenuItem<String>> _buildDynamicItems(
      List<String> base, String current) {
    final items = {...base, if (current.isNotEmpty) current}.toList();
    return items
        .map(
          (v) => DropdownMenuItem(
            value: v,
            child: Text(
              v.replaceAll('_', ' '),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEditMode ? 'Edit Service' : l10n.addService,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Service Thumbnail (Photo) *',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              InkWell(
                onTap: _isUploadingThumbnail ? null : () => _pickMedia(false),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  height: 150,
                  decoration: BoxDecoration(
                    color: isDark ? Colors.grey[900] : Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                    border:
                        Border.all(color: Colors.grey.withValues(alpha: 0.3)),
                  ),
                  child: _isUploadingThumbnail
                      ? const Center(child: CircularProgressIndicator())
                      : (_thumbnailUrl != null && _thumbnailUrl!.isNotEmpty)
                          ? Stack(
                              fit: StackFit.expand,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: CommonNetworkImage(
                                      imageUrl: _thumbnailUrl,
                                      fit: BoxFit.cover),
                                ),
                                Positioned(
                                  top: 8,
                                  right: 8,
                                  child: InkWell(
                                    onTap: () =>
                                        setState(() => _thumbnailUrl = null),
                                    child: const CircleAvatar(
                                      radius: 14,
                                      backgroundColor: Colors.black54,
                                      child: Icon(Icons.close,
                                          size: 15, color: Colors.white),
                                    ),
                                  ),
                                ),
                              ],
                            )
                          : Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.add_photo_alternate,
                                    size: 36, color: theme.colorScheme.primary),
                                const SizedBox(height: 8),
                                Text('Upload Service Photo',
                                    style: TextStyle(
                                        color: theme.colorScheme.primary,
                                        fontWeight: FontWeight.bold)),
                              ],
                            ),
                ),
              ),
              const SizedBox(height: 20),
              const Text('Service Promo Video (Optional)',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              InkWell(
                onTap: _isUploadingVideo ? null : () => _pickMedia(true),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  height: 96,
                  decoration: BoxDecoration(
                    color: isDark ? Colors.grey[900] : Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                    border:
                        Border.all(color: Colors.grey.withValues(alpha: 0.3)),
                  ),
                  child: _isUploadingVideo
                      ? const Center(child: CircularProgressIndicator())
                      : (_videoUrl != null && _videoUrl!.isNotEmpty)
                          ? Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.video_file,
                                    color: Colors.green, size: 32),
                                const SizedBox(width: 8),
                                const Text('Video Uploaded',
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold)),
                                IconButton(
                                  icon: const Icon(Icons.delete,
                                      color: Colors.red),
                                  onPressed: () =>
                                      setState(() => _videoUrl = null),
                                ),
                              ],
                            )
                          : Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.video_call,
                                    size: 32, color: theme.colorScheme.primary),
                                const SizedBox(height: 6),
                                Text('Add Short Video',
                                    style: TextStyle(
                                        color: theme.colorScheme.primary)),
                              ],
                            ),
                ),
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _nameController,
                maxLength: 150,
                decoration: InputDecoration(
                  labelText: 'Service Name *',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                validator: (v) => (v == null || v.trim().length < 2)
                    ? 'Service name must be at least 2 characters'
                    : null,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _priceController,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        labelText: 'Starting Price (₹) *',
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      validator: (v) {
                        final val = double.tryParse(v?.trim() ?? '');
                        if (val == null || val < 0)
                          return 'Valid price required';
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _durationController,
                      decoration: InputDecoration(
                        labelText: 'Duration * (e.g. 1 Hour)',
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Duration is required'
                          : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _categoryController,
                decoration: InputDecoration(
                  labelText: 'Category *',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Category is required'
                    : null,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _orderType,
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: 'Order Type *',
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 14),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      items: _buildDynamicItems(_orderTypeOptions, _orderType),
                      onChanged: (v) {
                        if (v != null) setState(() => _orderType = v);
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _visibility,
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: 'Visibility *',
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 14),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      items:
                          _buildDynamicItems(_visibilityOptions, _visibility),
                      onChanged: (v) {
                        if (v != null) setState(() => _visibility = v);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _suggestion,
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: 'Suggestion *',
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 14),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      items:
                          _buildDynamicItems(_suggestionOptions, _suggestion),
                      onChanged: (v) {
                        if (v != null) setState(() => _suggestion = v);
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _badges,
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: 'Badge *',
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 14),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      items: _buildDynamicItems(_badgeOptions, _badges),
                      onChanged: (v) {
                        if (v != null) setState(() => _badges = v);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Service Description *',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Description is required'
                    : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed:
                    (_isSaving || _isUploadingThumbnail || _isUploadingVideo)
                        ? null
                        : _submit,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: _isSaving
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(
                        _isEditMode ? 'Update Service' : l10n.addService,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
