import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/media/services/media_picker_service.dart';
import 'package:locato/core/media/widgets/media_source_bottom_sheet.dart';
import 'package:locato/core/media/widgets/image_preview_screen.dart';
import 'package:locato/core/media/widgets/video_preview_screen.dart';
import 'package:locato/core/media/models/media_file.dart';
import 'package:locato/core/media/enums/media_type.dart' as core_media;
import 'package:locato/core/services/location_service.dart';
import 'package:locato/core/services/media_service.dart';
import 'package:locato/core/widgets/form_components.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';

import 'package:locato/core/api/api_client.dart';
import 'package:locato/core/error/error_translator.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'package:locato/features/billing/presentation/pages/subscription_plans_page.dart';
import 'package:locato/l10n/app_localizations.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

class AddReelsPage extends ConsumerStatefulWidget {
  final Map<String, dynamic>? initialData;
  const AddReelsPage({super.key, this.initialData});

  @override
  ConsumerState<AddReelsPage> createState() => _AddReelsPageState();
}

class _AddReelsPageState extends ConsumerState<AddReelsPage> {
  String? _videoUrl, _thumbnailUrl;
  bool _isUploadingVideo = false, _isUploadingThumbnail = false;
  final _captionController = TextEditingController(), _categoryController = TextEditingController();
  double? _lat, _lng;
  String? _backendError, _captionError, _shopId;

  @override
  void initState() {
    super.initState();
    _initForm();
  }

  void _initForm() {
    if (widget.initialData != null) {
      final d = widget.initialData!;
      _captionController.text = d['reelDescription']?.toString() ?? d['caption']?.toString() ?? '';
      _categoryController.text = d['category']?.toString() ?? '';
      _videoUrl = d['reelVideo']?.toString() ?? d['videoUrl']?.toString();
      _thumbnailUrl = d['reelThumbnail']?.toString() ?? d['thumbnail']?.toString();
      _shopId = (d['shopId'] ?? d['businessId'])?.toString();
      _lat = d['latitude'] as double?;
      _lng = d['longitude'] as double?;
    } else {
      final d = ref.read(shopkeeperDashboardControllerProvider).value;
      if (d != null) {
        _lat = d['latitude'] as double?;
        _lng = d['longitude'] as double?;
        _shopId = (d['shopId'] ?? d['businessId'])?.toString();
      }
    }
  }

  Future<void> _pickMedia(bool isVideo) async {
    debugPrint('🎬 [ADD REEL] Picking ${isVideo ? 'Video' : 'Thumbnail'}...');
    final media = await (isVideo 
      ? MediaSourceBottomSheet.show(context, allowVideo: true, allowImage: false) 
      : MediaSourceBottomSheet.show(context, allowVideo: false, allowImage: true));
    
    if (media == null || !mounted) {
      debugPrint('🎬 [ADD REEL] Picker cancelled');
      return;
    }

    if (media.type == core_media.MediaType.image) {
      String? finalPath = media.path;
      if (!kIsWeb) {
        finalPath = await ref.read(mediaServiceProvider).cropImage(
          media.path,
          cropStyle: CropStyle.rectangle,
          aspectRatio: const CropAspectRatio(ratioX: 9, ratioY: 16),
          title: 'Crop Reel Cover (9:16 Vertical)',
        );
        if (finalPath == null) return;
      }

      if (!mounted) return;
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => ImagePreviewScreen(
            imagePath: finalPath!,
            onConfirm: () => _uploadMedia(MediaFile(
              path: finalPath!,
              fileName: media.fileName,
              extension: media.extension,
              type: media.type,
              fileSize: media.fileSize,
            ), false),
          ),
        ),
      );
    } else {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => VideoPreviewScreen(
            videoPath: media.path,
            onConfirm: () => _uploadMedia(media, true),
          ),
        ),
      );
    }
  }

  Future<void> _uploadMedia(MediaFile media, bool isVideo) async {
    debugPrint('🎬 [ADD REEL] Uploading: ${media.fileName} (Video: $isVideo)');
    setState(() => isVideo ? _isUploadingVideo = true : _isUploadingThumbnail = true);
    try {
      final res = await ref.read(mediaServiceProvider).uploadXFile(
        XFile(media.path, name: media.fileName), 
        folder: 'reels', 
        isVideo: isVideo
      );
      if (res != null) {
        debugPrint('🎬 [ADD REEL] Upload success: ${res.url}');
        setState(() => isVideo ? _videoUrl = res.url : _thumbnailUrl = res.url);
      } else {
        debugPrint('🎬 [ADD REEL] Upload returned null');
      }
    } catch (e, stack) {
      debugPrint('❌ [ADD REEL] Upload error: $e');
      debugPrint('❌ [ADD REEL] Stack: $stack');
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(ErrorTranslator.translate(context, e.toString()))));
    } finally {
      setState(() => isVideo ? _isUploadingVideo = false : _isUploadingThumbnail = false);
    }
  }

  Future<void> _save() async {
    final l10n = context.l10n;
    if (_videoUrl == null || _captionController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.videoAndCaptionRequired)));
      return;
    }
    if (_lat == null || _lng == null) {
       final pos = await ref.read(locationServiceProvider.notifier).getCurrentLocation();
       if (pos != null) { _lat = pos.latitude; _lng = pos.longitude; }
       else return;
    }
    setState(() { _backendError = _captionError = null; });
    final notifier = ref.read(shopManagementControllerProvider.notifier);
    if (widget.initialData != null) {
      final oldVideo = (widget.initialData!['videoUrl'] ?? widget.initialData!['reelVideo'])?.toString();
      final oldThumb = widget.initialData!['thumbnailUrl']?.toString();
      await notifier.updateReel(id: widget.initialData!['id'].toString(), videoUrl: _videoUrl!, thumbnail: _thumbnailUrl, caption: _captionController.text, shopId: _shopId, category: _categoryController.text.isEmpty ? 'general' : _categoryController.text, latitude: _lat!, longitude: _lng!);
      // Clean previous media from Cloudflare R2 if replaced
      final mediaService = ref.read(mediaServiceProvider);
      if (oldVideo != null && oldVideo.isNotEmpty && oldVideo != _videoUrl) {
        mediaService.deleteMedia(oldVideo);
      }
      if (oldThumb != null && oldThumb.isNotEmpty && oldThumb != _thumbnailUrl) {
        mediaService.deleteMedia(oldThumb);
      }
    } else {
      await notifier.addReel(videoUrl: _videoUrl!, thumbnail: _thumbnailUrl, caption: _captionController.text, shopId: _shopId, category: _categoryController.text.isEmpty ? 'general' : _categoryController.text, latitude: _lat!, longitude: _lng!);
    }
    if (mounted && !ref.read(shopManagementControllerProvider).hasError) {
      Navigator.pop(context);
    } else {
      final error = ref.read(shopManagementControllerProvider).error;
      final errStr = error != null ? ErrorTranslator.translate(context, getDioError(error)) : l10n.failedToPostReel;
      setState(() => _backendError = errStr);

      final currentShopData = ref.read(shopkeeperDashboardControllerProvider).value ?? {};
      if (errStr.toLowerCase().contains('limit') || errStr.toLowerCase().contains('subscription') || errStr.toLowerCase().contains('upgrade')) {
        ModularLogic.showCustomSnackBar(
          context: context,
          message: errStr,
          icon: Icons.workspace_premium,
          iconColor: Colors.amber,
          actionLabel: 'UPGRADE',
          onActionPressed: () {
            SubscriptionPlansModal.show(context, dashboard: currentShopData);
          },
          duration: const Duration(seconds: 8),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final state = ref.watch(shopManagementControllerProvider);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor, 
        elevation: 0, 
        leading: BackButton(color: theme.colorScheme.onSurface), 
        title: Text(widget.initialData != null ? l10n.editReel : l10n.newReel, style: TextStyle(color: theme.colorScheme.onSurface)), 
        actions: [TextButton(onPressed: (state.isLoading || _isUploadingVideo || _isUploadingThumbnail) ? null : _save, child: Text(widget.initialData != null ? l10n.save.toUpperCase() : l10n.share.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)))]
      ),
      body: Stack(children: [
        SingleChildScrollView(padding: const EdgeInsets.all(20), child: Column(children: [
          FormErrorBanner(message: _backendError),
          Row(children: [
            Expanded(flex: 2, child: FormMediaPicker(label: l10n.selectVideo, url: _videoUrl, isUploading: _isUploadingVideo, onTap: () => _pickMedia(true), isVideo: true, icon: Icons.video_library_outlined)),
            const SizedBox(width: 15),
            Expanded(flex: 1, child: FormMediaPicker(label: l10n.thumbnail, url: _thumbnailUrl, isUploading: _isUploadingThumbnail, onTap: () => _pickMedia(false), icon: Icons.add_a_photo_outlined)),
          ]),
          const SizedBox(height: 25),
          FormInputField(hint: l10n.writeCaption, icon: Icons.closed_caption_off_outlined, controller: _captionController, errorText: _captionError, maxLines: 3),
          const SizedBox(height: 15),
          FormInputField(hint: l10n.category, icon: Icons.category_outlined, controller: _categoryController),
        ])),
        if (_isUploadingVideo || _isUploadingThumbnail || state.isLoading) Container(color: Colors.black26, child: const Center(child: CircularProgressIndicator()))
      ]),
    );
  }
}
