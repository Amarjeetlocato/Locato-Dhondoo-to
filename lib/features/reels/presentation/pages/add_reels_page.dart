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
import 'package:locato/core/media/models/media_file.dart';
import 'package:locato/core/media/widgets/media_source_bottom_sheet.dart';
import 'package:locato/core/media/widgets/video_preview_screen.dart';
import 'package:locato/core/services/media_service.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/core/widgets/interactive_square_cropper_dialog.dart';
import 'package:locato/features/reels/data/repositories/reels_repository_impl.dart';
import 'package:locato/features/reels/domain/entities/reel.dart';
import 'package:locato/features/reels/presentation/controllers/reels_controller.dart';
import 'package:locato/features/shop/data/repositories/shop_repository_impl.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';

class AddReelsPage extends ConsumerStatefulWidget {
  final Map<String, dynamic>? initialData;
  const AddReelsPage({super.key, this.initialData});

  @override
  ConsumerState<AddReelsPage> createState() => _AddReelsPageState();
}

class _AddReelsPageState extends ConsumerState<AddReelsPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();

  String? _editingReelId;
  String? _initialBusinessId;
  String? _videoUrl;
  String? _thumbnailUrl;
  String? _originalVideoUrl;
  String? _originalThumbnailUrl;
  double _ratings = 0.0;
  int _reelLikes = 0;

  bool _isUploadingVideo = false;
  bool _isUploadingThumbnail = false;
  bool _isSaving = false;

  bool get _isEditMode => _editingReelId != null && _editingReelId!.isNotEmpty;

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      final parsed = Reel.fromJson(widget.initialData!);
      _editingReelId = (parsed.id != null && parsed.id!.isNotEmpty)
          ? parsed.id
          : (widget.initialData!['reelId'] ?? widget.initialData!['id'])
              ?.toString();
      _initialBusinessId = parsed.businessId;

      _titleController.text = parsed.title ?? parsed.caption ?? '';
      _descController.text = parsed.description ?? '';
      _videoUrl = (parsed.videoUrl != null && parsed.videoUrl!.isNotEmpty)
          ? parsed.videoUrl
          : null;
      _thumbnailUrl =
          (parsed.thumbnailUrl != null && parsed.thumbnailUrl!.isNotEmpty)
              ? parsed.thumbnailUrl
              : null;
      _originalVideoUrl = _videoUrl;
      _originalThumbnailUrl = _thumbnailUrl;
      _ratings = parsed.ratings;
      _reelLikes = parsed.reelLikes;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  Future<void> _pickVideo() async {
    final media = await MediaSourceBottomSheet.show(
      context,
      allowVideo: true,
      allowImage: false,
    );
    if (media == null || !mounted) return;

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => VideoPreviewScreen(
          videoPath: media.path,
          onConfirm: () => _uploadVideoFile(media),
        ),
      ),
    );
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
      subtitle:
          'Position vertical cover inside the 9:16 frame for reel preview.',
    );
    if (croppedBytes == null || !mounted) return;

    final fileName = 'reel_thumb_${DateTime.now().millisecondsSinceEpoch}.png';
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

    await _uploadThumbnailXFile(xfileToUpload);
  }

  Future<void> _uploadThumbnailXFile(XFile xFile) async {
    setState(() => _isUploadingThumbnail = true);
    try {
      final res = await ref.read(mediaServiceProvider).uploadXFile(
            xFile,
            folder: 'reels',
            isVideo: false,
          );
      if (res != null && mounted) {
        setState(() => _thumbnailUrl = res.url);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(ErrorTranslator.translate(context, e.toString()))),
        );
      }
    } finally {
      if (mounted) setState(() => _isUploadingThumbnail = false);
    }
  }

  Future<void> _uploadVideoFile(MediaFile media) async {
    setState(() => _isUploadingVideo = true);
    try {
      final res = await ref.read(mediaServiceProvider).uploadXFile(
            XFile(media.path, name: media.fileName),
            folder: 'reels',
            isVideo: true,
          );
      if (res != null && mounted) {
        setState(() => _videoUrl = res.url);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(ErrorTranslator.translate(context, e.toString()))),
        );
      }
    } finally {
      if (mounted) setState(() => _isUploadingVideo = false);
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    if (_videoUrl == null || _videoUrl!.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.uploadReelVideoRequired)),
      );
      return;
    }

    if (_thumbnailUrl == null || _thumbnailUrl!.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.uploadReelCoverRequired)),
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

    final reel = Reel(
      id: _editingReelId,
      businessId: currentBusinessId,
      title: _titleController.text.trim(),
      description: _descController.text.trim(),
      videoUrl: _videoUrl!.trim(),
      thumbnailUrl: _thumbnailUrl!.trim(),
      ratings: _ratings,
      reelLikes: _reelLikes,
    );

    final payload = reel.toBackendPayload();

    setState(() => _isSaving = true);
    try {
      if (_isEditMode) {
        await ref
            .read(reelsRepositoryProvider)
            .updateReel(_editingReelId!, payload);
      } else {
        await ref
            .read(reelsRepositoryProvider)
            .createReel(currentBusinessId, payload);
      }

      // Clean up replaced media from R2 after successful save
      final mediaService = ref.read(mediaServiceProvider);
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
                  : 'Reel published successfully')),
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
        final lower = errText.toLowerCase();
        final isLimitError = lower.contains('limit') ||
            lower.contains('subscrib') ||
            lower.contains('plan') ||
            errText.toUpperCase().contains('LIMIT');

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                '${context.l10n.failedToPostReel}: ${ErrorTranslator.translate(context, errText)}'),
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

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEditMode ? 'Edit Reel' : l10n.addReel,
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
              // 1. Reel Video & Cover Thumbnail side-by-side cards
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Reel Video *',
                            style: TextStyle(
                                fontSize: 14, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        InkWell(
                          onTap: _isUploadingVideo ? null : _pickVideo,
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            height: 170,
                            decoration: BoxDecoration(
                              color:
                                  isDark ? Colors.grey[900] : Colors.grey[100],
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                  color: Colors.grey.withValues(alpha: 0.3)),
                            ),
                            child: _isUploadingVideo
                                ? const Center(
                                    child: CircularProgressIndicator())
                                : (_videoUrl != null && _videoUrl!.isNotEmpty)
                                    ? Stack(
                                        fit: StackFit.expand,
                                        children: [
                                          const Center(
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                    Icons
                                                        .video_collection_rounded,
                                                    size: 42,
                                                    color: Colors.green),
                                                SizedBox(height: 8),
                                                Text('Video Ready',
                                                    style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.green)),
                                              ],
                                            ),
                                          ),
                                          Positioned(
                                            top: 6,
                                            right: 6,
                                            child: InkWell(
                                              onTap: () => setState(
                                                  () => _videoUrl = null),
                                              child: const CircleAvatar(
                                                radius: 13,
                                                backgroundColor: Colors.black54,
                                                child: Icon(Icons.close,
                                                    size: 14,
                                                    color: Colors.white),
                                              ),
                                            ),
                                          ),
                                        ],
                                      )
                                    : Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(Icons.video_call_outlined,
                                              size: 38,
                                              color: theme.colorScheme.primary),
                                          const SizedBox(height: 8),
                                          Text('Upload Video *',
                                              style: TextStyle(
                                                  color:
                                                      theme.colorScheme.primary,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 13)),
                                        ],
                                      ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Cover (9:16) *',
                            style: TextStyle(
                                fontSize: 14, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        InkWell(
                          onTap: _isUploadingThumbnail ? null : _pickThumbnail,
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            height: 170,
                            decoration: BoxDecoration(
                              color:
                                  isDark ? Colors.grey[900] : Colors.grey[100],
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                  color: Colors.grey.withValues(alpha: 0.3)),
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: _isUploadingThumbnail
                                ? const Center(
                                    child: CircularProgressIndicator())
                                : (_thumbnailUrl != null &&
                                        _thumbnailUrl!.isNotEmpty)
                                    ? Stack(
                                        fit: StackFit.expand,
                                        children: [
                                          CommonNetworkImage(
                                              imageUrl: _thumbnailUrl,
                                              fit: BoxFit.cover),
                                          Positioned(
                                            top: 6,
                                            right: 6,
                                            child: InkWell(
                                              onTap: () => setState(
                                                  () => _thumbnailUrl = null),
                                              child: const CircleAvatar(
                                                radius: 13,
                                                backgroundColor: Colors.black54,
                                                child: Icon(Icons.close,
                                                    size: 14,
                                                    color: Colors.white),
                                              ),
                                            ),
                                          ),
                                        ],
                                      )
                                    : Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                              Icons
                                                  .add_photo_alternate_outlined,
                                              size: 36,
                                              color: theme.colorScheme.primary),
                                          const SizedBox(height: 8),
                                          Text('Upload Cover *',
                                              style: TextStyle(
                                                  color:
                                                      theme.colorScheme.primary,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 13)),
                                        ],
                                      ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _titleController,
                maxLength: 150,
                decoration: InputDecoration(
                  labelText: 'Reel Title *',
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                validator: (v) => (v == null || v.trim().length < 2)
                    ? 'Reel title must be at least 2 characters'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Description / Caption *',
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
                    (_isSaving || _isUploadingVideo || _isUploadingThumbnail)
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
                        _isEditMode ? 'Update Reel' : 'Publish Reel',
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
