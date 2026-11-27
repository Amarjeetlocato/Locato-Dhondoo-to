import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/media/services/media_picker_service.dart';
import 'package:locato/core/media/widgets/media_source_bottom_sheet.dart';
import 'package:locato/core/media/widgets/video_preview_screen.dart';
import 'package:locato/core/media/models/media_file.dart';
import 'package:locato/core/media/enums/media_type.dart' as core_media;
import 'package:locato/core/services/location_service.dart';
import 'package:locato/core/services/media_service.dart';
import 'package:locato/core/widgets/interactive_square_cropper_dialog.dart';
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
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  String? _videoUrl;
  String? _thumbnailUrl;
  bool _isUploadingVideo = false;
  bool _isUploadingThumbnail = false;
  String _visibilityStatus = 'AVAILABLE';

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      final d = widget.initialData!;
      _titleController.text = d['title'] ?? '';
      _descController.text = d['description'] ?? '';
      _videoUrl = d['videoUrl'];
      _thumbnailUrl = d['thumbnailUrl'];
      _visibilityStatus = d['visibility']?.toString() ?? 'AVAILABLE';
    }
  }

  Future<void> _pickMedia() async {
    debugPrint('🎬 [ADD REEL] Opening picker...');
    final media = await MediaSourceBottomSheet.show(context, allowVideo: true);
    
    if (media == null || !mounted) {
      debugPrint('🎬 [ADD REEL] Picker cancelled');
      return;
    }

    if (media.type == core_media.MediaType.image) {
      final rawBytes = await XFile(media.path).readAsBytes();
      if (!mounted) return;

      // Interactive 9:16 Vertical Cropper for Reel Covers
      final croppedBytes = await InteractiveSquareCropperDialog.show(
        context,
        rawBytes,
        shape: CropShape.reelCover,
        title: 'Adjust Reel Cover (9:16)',
        subtitle: 'Position vertical cover inside the 9:16 frame for reel preview.',
      );
      if (croppedBytes == null) return;

      final fileName = 'reel_thumb_${DateTime.now().millisecondsSinceEpoch}.png';
      XFile xfileToUpload;
      if (kIsWeb) {
        xfileToUpload = XFile.fromData(croppedBytes, name: fileName, mimeType: 'image/png');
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
    debugPrint('🎬 [ADD REEL] Uploading cropped cover: ${xFile.name} (Video: $isVideo)');
    setState(() => isVideo ? _isUploadingVideo = true : _isUploadingThumbnail = true);
    try {
      final res = await ref.read(mediaServiceProvider).uploadXFile(
        xFile, 
        folder: 'reels', 
        isVideo: isVideo,
      );
      if (res != null) {
        debugPrint('🎬 [ADD REEL] Upload success: ${res.url}');
        setState(() {
          if (isVideo) {
            _videoUrl = res.url;
          } else {
            _thumbnailUrl = res.url;
          }
        });
      }
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(ErrorTranslator.translate(context, e.toString()))));
    } finally {
      if (mounted) setState(() => isVideo ? _isUploadingVideo = false : _isUploadingThumbnail = false);
    }
  }

  Future<void> _uploadMediaFile(MediaFile media, bool isVideo) async {
    debugPrint('🎬 [ADD REEL] Uploading: ${media.fileName} (Video: $isVideo)');
    setState(() => isVideo ? _isUploadingVideo = true : _isUploadingThumbnail = true);
    try {
      final res = await ref.read(mediaServiceProvider).uploadXFile(
        XFile(media.path, name: media.fileName), 
        folder: 'reels', 
        isVideo: isVideo,
      );
      if (res != null) {
        debugPrint('🎬 [ADD REEL] Upload success: ${res.url}');
        setState(() {
          if (isVideo) {
            _videoUrl = res.url;
          } else {
            _thumbnailUrl = res.url;
          }
        });
      }
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(ErrorTranslator.translate(context, e.toString()))));
    } finally {
      if (mounted) setState(() => isVideo ? _isUploadingVideo = false : _isUploadingThumbnail = false);
    }
  }

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      if (_videoUrl == null) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please upload a video for the reel')));
        return;
      }

      final dashboard = ref.read(shopkeeperDashboardControllerProvider).value;
      final currentBusinessId = widget.initialData?['businessId'] ??
          widget.initialData?['shopId'] ??
          dashboard?['businessId'] ??
          dashboard?['shopId'];

      final data = {
        if (currentBusinessId != null) 'businessId': currentBusinessId,
        'title': _titleController.text.trim(),
        'description': _descController.text.trim(),
        'videoUrl': _videoUrl,
        'reelVideo': _videoUrl,
        'thumbnailUrl': _thumbnailUrl,
        'reelThumbnail': _thumbnailUrl,
        'visibility': _visibilityStatus,
      };

      try {
        if (widget.initialData != null && widget.initialData!['id'] != null) {
          final rid = widget.initialData!['id'].toString();
          await ref.read(shopRepositoryProvider).updateReel(rid, data);
        } else {
          await ref.read(shopRepositoryProvider).addReel(data);
        }
        ref.invalidate(shopkeeperDashboardControllerProvider);
        if (mounted) Navigator.pop(context);
      } catch (e) {
        if (mounted) {
          if (e.toString().contains('403') || e.toString().contains('FORBIDDEN') || e.toString().contains('LIMIT_EXCEEDED')) {
            SubscriptionPlansModal.show(context, dashboard: const {});
          } else {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to save reel: $e')));
          }
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.initialData != null ? 'Edit Reel' : 'Add Reel', style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Reel Media & Video', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              InkWell(
                onTap: _pickMedia,
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  height: 180,
                  decoration: BoxDecoration(
                    color: isDark ? Colors.grey[900] : Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
                  ),
                  child: (_isUploadingVideo || _isUploadingThumbnail)
                      ? const Center(child: CircularProgressIndicator())
                      : (_videoUrl != null || _thumbnailUrl != null)
                          ? Stack(
                              fit: StackFit.expand,
                              children: [
                                if (_thumbnailUrl != null)
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.network(_thumbnailUrl!, fit: BoxFit.cover),
                                  )
                                else
                                  const Center(
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.video_collection_rounded, size: 48, color: Colors.green),
                                        SizedBox(height: 8),
                                        Text('Reel Video Ready', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
                                      ],
                                    ),
                                  ),
                                Positioned(
                                  top: 8,
                                  right: 8,
                                  child: InkWell(
                                    onTap: () {
                                      setState(() {
                                        _videoUrl = null;
                                        _thumbnailUrl = null;
                                      });
                                    },
                                    child: const CircleAvatar(
                                      radius: 12,
                                      backgroundColor: Colors.black54,
                                      child: Icon(Icons.close, size: 14, color: Colors.white),
                                    ),
                                  ),
                                ),
                              ],
                            )
                          : Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.video_library_outlined, size: 48, color: theme.colorScheme.primary),
                                const SizedBox(height: 8),
                                Text('Upload Reel Video or Cover', style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.bold)),
                              ],
                            ),
                ),
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(labelText: 'Reel Title *', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                validator: (v) => v!.isEmpty ? 'Reel title is required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descController,
                maxLines: 3,
                decoration: InputDecoration(labelText: 'Description / Caption', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(widget.initialData != null ? 'Update Reel' : 'Publish Reel', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
