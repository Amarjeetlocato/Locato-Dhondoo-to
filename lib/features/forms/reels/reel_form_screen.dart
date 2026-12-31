import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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
import 'package:locato/features/forms/reels/reel_product_tagger_dialog.dart';
import 'package:locato/features/forms/reels/reel_templates.dart';
import 'package:locato/features/forms/reels/widgets/reel_step_caption.dart';
import 'package:locato/features/forms/reels/widgets/reel_step_media.dart';
import 'package:locato/features/forms/reels/widgets/reel_step_progress_bar.dart';
import 'package:locato/features/forms/reels/widgets/reel_step_review.dart';
import 'package:locato/features/reels/data/repositories/reels_repository_impl.dart';
import 'package:locato/features/reels/domain/entities/reel.dart';
import 'package:locato/features/shop/data/repositories/shop_repository_impl.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';

/// Next-Gen Guided Reel Creation Studio Screen (Deferred Upload & Validation-Auto-Picker Flow)
class ReelFormScreen extends ConsumerStatefulWidget {
  final Map<String, dynamic>? initialData;

  const ReelFormScreen({super.key, this.initialData});

  @override
  ConsumerState<ReelFormScreen> createState() => _ReelFormScreenState();
}

class _ReelFormScreenState extends ConsumerState<ReelFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _captionController = TextEditingController();

  int _currentStep =
      0; // 0: Media & Cover, 1: Caption & Template, 2: Tag & Review
  String? _editingReelId;
  String? _initialBusinessId;
  String? _videoUrl;
  String? _localVideoPath;
  String? _thumbnailUrl;
  String? _localThumbnailPath;
  String? _originalVideoUrl;
  String? _originalThumbnailUrl;

  TaggedItem? _taggedItem;
  bool _isSaving = false;

  static const String _formId = 'reel_creation_form';
  bool get _isEditMode => _editingReelId != null && _editingReelId!.isNotEmpty;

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
    final parsed = Reel.fromJson(d);
    _editingReelId = (parsed.id != null && parsed.id!.isNotEmpty)
        ? parsed.id
        : (d['reelId'] ?? d['id'])?.toString();
    _initialBusinessId = parsed.businessId;

    _titleController.text = parsed.title ?? parsed.caption ?? '';
    _captionController.text = parsed.description ?? '';
    _videoUrl = (parsed.videoUrl != null && parsed.videoUrl!.isNotEmpty)
        ? parsed.videoUrl
        : null;
    _thumbnailUrl =
        (parsed.thumbnailUrl != null && parsed.thumbnailUrl!.isNotEmpty)
            ? parsed.thumbnailUrl
            : null;
    _originalVideoUrl = _videoUrl;
    _originalThumbnailUrl = _thumbnailUrl;
  }

  Future<void> _loadLocalDraft() async {
    final cleaner = ref.read(formStorageCleanerServiceProvider);
    final draft = await cleaner.loadFormDraft(_formId);
    if (draft != null && mounted) {
      setState(() {
        _titleController.text = draft['title'] ?? '';
        _captionController.text = draft['caption'] ?? '';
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
        'title': _titleController.text,
        'caption': _captionController.text,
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
    _titleController.dispose();
    _captionController.dispose();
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
      shape: CropShape.reelCover,
      title: 'Adjust Reel Cover (9:16)',
      subtitle: 'Position vertical cover frame for reel preview.',
    );
    if (croppedBytes == null || !mounted) return;

    final fileName = 'reel_thumb_${DateTime.now().millisecondsSinceEpoch}.png';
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

  /// Auto-validation when pressing Next from Step 1:
  /// Auto-launches video or cover picker if missing!
  void _onStep1Next() {
    final l10n = context.l10n;
    final hasVideo = (_localVideoPath != null && _localVideoPath!.isNotEmpty) ||
        (_videoUrl != null && _videoUrl!.isNotEmpty);

    if (!hasVideo) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.uploadReelVideoRequired),
          backgroundColor: Colors.orange,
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
          content: Text(l10n.uploadReelCoverRequired),
          backgroundColor: Colors.orange,
          duration: const Duration(seconds: 2),
        ),
      );
      _pickThumbnail();
      return;
    }

    setState(() => _currentStep = 1);
  }

  void _applyTemplate(ReelTemplateItem template) {
    setState(() {
      if (_titleController.text.trim().isEmpty) {
        _titleController.text = template.title;
      }
      final hashtagsStr = template.hashtags.join(' ');
      _captionController.text = '${template.defaultCaption}\n\n$hashtagsStr';
    });
    _saveLocalDraft();
  }

  void _addHashtag(String tag) {
    if (!_captionController.text.contains(tag)) {
      setState(() {
        _captionController.text = '${_captionController.text.trim()} $tag';
      });
      _saveLocalDraft();
    }
  }

  /// Step 2 Next Validation (Title & Caption check before advancing to Step 3)
  void _onStep2Next() {
    final l10n = context.l10n;
    if (_titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.reelTitleRequired),
          backgroundColor: Colors.purple,
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }

    if (_captionController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.descriptionCaptionRequired),
          backgroundColor: Colors.purple,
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
          content: Text(l10n.uploadReelVideoRequired),
          backgroundColor: Colors.purple,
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
          content: Text(l10n.uploadReelCoverRequired),
          backgroundColor: Colors.purple,
          duration: const Duration(seconds: 2),
        ),
      );
      setState(() => _currentStep = 0);
      _pickThumbnail();
      return false;
    }

    if (_titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.reelTitleRequired)),
      );
      setState(() => _currentStep = 1);
      return false;
    }

    if (_captionController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.descriptionCaptionRequired)),
      );
      setState(() => _currentStep = 1);
      return false;
    }

    return true;
  }

  /// Deferred Upload Flow: Uploads local video & cover to R2 only when user clicks Publish!
  Future<void> _submitReel() async {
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
          folder: 'reels',
          isVideo: true,
        );
        if (uploadRes != null) {
          _videoUrl = uploadRes.url;
        }
      }

      // 2. Upload thumbnail cover if local thumbnail path is present and network URL is null
      if ((_thumbnailUrl == null || _thumbnailUrl!.isEmpty) &&
          _localThumbnailPath != null) {
        final thumbXFile = XFile(_localThumbnailPath!);
        final uploadRes = await mediaService.uploadXFile(
          thumbXFile,
          folder: 'reels',
          isVideo: false,
        );
        if (uploadRes != null) {
          _thumbnailUrl = uploadRes.url;
        }
      }

      if (_videoUrl == null || _thumbnailUrl == null) {
        throw 'Failed to upload Reel media. Please try again.';
      }

      // 3. Construct Reel backend payload
      final reel = Reel(
        id: _editingReelId,
        businessId: currentBusinessId,
        title: _titleController.text.trim(),
        description: _captionController.text.trim(),
        videoUrl: _videoUrl!.trim(),
        thumbnailUrl: _thumbnailUrl!.trim(),
      );

      final payload = reel.toBackendPayload();
      if (_taggedItem != null) {
        payload['productId'] = _taggedItem!.id;
        payload['taggedItemType'] = _taggedItem!.type;
      }

      // 4. Submit to Spring Boot Backend API
      if (_isEditMode) {
        await ref
            .read(reelsRepositoryProvider)
            .updateReel(_editingReelId!, payload);
      } else {
        await ref
            .read(reelsRepositoryProvider)
            .createReel(currentBusinessId, payload);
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
                ? 'Reel updated successfully'
                : '🎬 Reel published successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          container.invalidate(shopkeeperDashboardControllerProvider);
          container.invalidate(reelsControllerProvider);
          container.invalidate(nearbyReelsControllerProvider);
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
                'Failed to post Reel: ${ErrorTranslator.translate(context, errText)}'),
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
        onPost: _submitReel,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Step Progress Indicator
            ReelStepProgressBar(
              currentStep: _currentStep,
              hasVideo:
                  (_localVideoPath != null && _localVideoPath!.isNotEmpty) ||
                      (_videoUrl != null && _videoUrl!.isNotEmpty),
              hasTitle: _titleController.text.isNotEmpty,
              hasTag: _taggedItem != null,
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
                    // Step 1: Media Selection & Cover Scrubber Widget
                    ReelStepMedia(
                      videoUrl: _videoUrl,
                      localVideoPath: _localVideoPath,
                      thumbnailUrl: _thumbnailUrl,
                      localThumbnailPath: _localThumbnailPath,
                      isUploadingVideo: false,
                      isUploadingThumbnail: false,
                      onPickVideo: _pickVideo,
                      onClearVideo: () => setState(() {
                        _videoUrl = null;
                        _localVideoPath = null;
                      }),
                      onPickCustomCover: _pickThumbnail,
                      onNextStep: _onStep1Next,
                    ),

                    // Step 2: Templates & Caption Input Widget
                    ReelStepCaption(
                      titleController: _titleController,
                      captionController: _captionController,
                      onApplyTemplate: _applyTemplate,
                      onAddHashtag: _addHashtag,
                      onBackStep: () => setState(() => _currentStep = 0),
                      onNextStep: _onStep2Next,
                    ),

                    // Step 3: Product Tagging & Final Live Preview Widget
                    ReelStepReview(
                      taggedItem: _taggedItem,
                      thumbnailUrl: _thumbnailUrl,
                      localThumbnailPath: _localThumbnailPath,
                      videoUrl: _videoUrl,
                      localVideoPath: _localVideoPath,
                      title: _titleController.text,
                      caption: _captionController.text,
                      shopName: shopName,
                      shopLogoUrl: shopLogoUrl,
                      isSaving: _isSaving,
                      isEditMode: _isEditMode,
                      onOpenTagger: () async {
                        final item = await ReelProductTaggerDialog.show(
                          context,
                          initialTaggedItem: _taggedItem,
                        );
                        if (mounted) setState(() => _taggedItem = item);
                      },
                      onSubmit: _submitReel,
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
