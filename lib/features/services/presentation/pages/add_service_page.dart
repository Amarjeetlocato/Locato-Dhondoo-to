import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/media/widgets/media_source_bottom_sheet.dart';
import 'package:locato/core/media/widgets/video_preview_screen.dart';
import 'package:locato/core/media/models/media_file.dart';
import 'package:locato/core/media/enums/media_type.dart' as core_media;
import 'package:locato/core/services/media_service.dart';
import 'package:locato/core/widgets/interactive_square_cropper_dialog.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/features/services/data/repositories/service_repository_impl.dart';
import 'package:locato/core/error/error_translator.dart';
import 'package:locato/features/billing/presentation/pages/subscription_plans_page.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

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
  final _durationController = TextEditingController();
  String? _thumbnailUrl;
  String? _videoUrl;
  bool _isUploadingThumbnail = false;
  bool _isUploadingVideo = false;
  String _visibilityStatus = 'PUBLIC';

  @override
  void initState() {
    super.initState();
    if (widget.initialData != null) {
      final d = widget.initialData!;
      _nameController.text = d['serviceName'] ?? d['name'] ?? '';
      _priceController.text = (d['price'] ?? '').toString();
      _descController.text = d['description'] ?? '';
      _categoryController.text = d['category'] ?? '';
      _durationController.text = d['duration'] ?? '1 Hour';
      _thumbnailUrl = d['thumbnailUrl'] ?? d['imageUrl'];
      _videoUrl = d['videoUrl'] ?? d['promoVideoUrl'];
      _visibilityStatus = d['visibility']?.toString() ?? 'PUBLIC';
    } else {
      _durationController.text = '1 Hour';
    }
  }

  Future<void> _pickMedia(bool isVideo) async {
    debugPrint('🛠️ [ADD SERVICE] Picking ${isVideo ? 'Video' : 'Thumbnail'}...');
    final media = await (isVideo
      ? MediaSourceBottomSheet.show(context, allowVideo: true, allowImage: false)
      : MediaSourceBottomSheet.show(context, allowVideo: false, allowImage: true));

    if (media == null || !mounted) {
      debugPrint('🛠️ [ADD SERVICE] Picker cancelled');
      return;
    }

    if (media.type == core_media.MediaType.image) {
      final rawBytes = await XFile(media.path).readAsBytes();
      if (!mounted) return;

      // Interactive 1:1 Square Cropper for Service Thumbnail
      final croppedBytes = await InteractiveSquareCropperDialog.show(
        context,
        rawBytes,
        shape: CropShape.square,
        title: 'Adjust Service Photo (1:1)',
        subtitle: 'Position service photo inside the square. What you see is exactly what gets cut and uploaded.',
      );
      if (croppedBytes == null) return;

      final fileName = 'service_${DateTime.now().millisecondsSinceEpoch}.png';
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
    debugPrint('🛠️ [ADD SERVICE] Uploading cropped media: ${xFile.name} (Video: $isVideo)');
    setState(() => isVideo ? _isUploadingVideo = true : _isUploadingThumbnail = true);
    try {
      final res = await ref.read(mediaServiceProvider).uploadXFile(
        xFile,
        folder: 'services',
        isVideo: isVideo,
      );
      if (res != null) {
        debugPrint('🛠️ [ADD SERVICE] Upload success: ${res.url}');
        setState(() {
          if (isVideo) {
            _videoUrl = res.url;
          } else {
            _thumbnailUrl = res.url;
          }
        });
      } else {
        debugPrint('🛠️ [ADD SERVICE] Upload returned null');
      }
    } catch (e, stack) {
      debugPrint('❌ [ADD SERVICE] Upload error: $e');
      debugPrint('❌ [ADD SERVICE] Stack: $stack');
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(ErrorTranslator.translate(context, e.toString()))));
    } finally {
      if (mounted) setState(() => isVideo ? _isUploadingVideo = false : _isUploadingThumbnail = false);
    }
  }

  Future<void> _uploadMediaFile(MediaFile media, bool isVideo) async {
    debugPrint('🛠️ [ADD SERVICE] Uploading: ${media.fileName} (Video: $isVideo)');
    setState(() => isVideo ? _isUploadingVideo = true : _isUploadingThumbnail = true);
    try {
      final res = await ref.read(mediaServiceProvider).uploadXFile(
        XFile(media.path, name: media.fileName),
        folder: 'services',
        isVideo: isVideo,
      );
      if (res != null) {
        debugPrint('🛠️ [ADD SERVICE] Upload success: ${res.url}');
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
      if (_thumbnailUrl == null || _thumbnailUrl!.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please upload a service photo')));
        return;
      }

      final dashboard = ref.read(shopkeeperDashboardControllerProvider).value;
      final currentBusinessId = widget.initialData?['businessId'] ??
          widget.initialData?['shopId'] ??
          dashboard?['businessId'] ??
          dashboard?['shopId'];

      if (currentBusinessId == null || currentBusinessId.toString().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Business ID is missing. Please create or select shop first.')));
        return;
      }

      final data = {
        'businessId': currentBusinessId.toString(),
        'name': _nameController.text.trim(),
        'serviceName': _nameController.text.trim(),
        'price': double.tryParse(_priceController.text.trim()) ?? 0.0,
        'description': _descController.text.trim(),
        'category': _categoryController.text.trim(),
        'duration': _durationController.text.trim(),
        'thumbnailUrl': _thumbnailUrl,
        'videoUrl': _videoUrl ?? '',
        'orderType': 'STANDARD',
        'suggestion': 'DEFAULT',
        'visibility': _visibilityStatus,
        'badges': 'REGULAR',
      };

      try {
        if (widget.initialData != null && widget.initialData!['id'] != null) {
          final sid = widget.initialData!['id'].toString();
          await ref.read(serviceRepositoryProvider).updateService(sid, data);
        } else {
          await ref.read(serviceRepositoryProvider).addService(data);
        }
        ref.invalidate(shopkeeperDashboardControllerProvider);
        if (mounted) Navigator.pop(context);
      } catch (e) {
        if (mounted) {
          if (e.toString().contains('403') || e.toString().contains('FORBIDDEN') || e.toString().contains('LIMIT_EXCEEDED')) {
            SubscriptionPlansModal.show(context, dashboard: const {});
          } else {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Failed to save service: $e')));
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
        title: Text(widget.initialData != null ? 'Edit Service' : 'Add Service', style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Service Thumbnail (Photo) *', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              InkWell(
                onTap: () => _pickMedia(false),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  height: 140,
                  decoration: BoxDecoration(
                    color: isDark ? Colors.grey[900] : Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
                  ),
                  child: _isUploadingThumbnail
                      ? const Center(child: CircularProgressIndicator())
                      : _thumbnailUrl != null
                          ? Stack(
                              fit: StackFit.expand,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.network(_thumbnailUrl!, fit: BoxFit.cover),
                                ),
                                Positioned(
                                  top: 8,
                                  right: 8,
                                  child: InkWell(
                                    onTap: () {
                                      setState(() => _thumbnailUrl = null);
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
                                Icon(Icons.add_photo_alternate, size: 36, color: theme.colorScheme.primary),
                                const SizedBox(height: 8),
                                Text('Upload Service Photo', style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.bold)),
                              ],
                            ),
                ),
              ),
              const SizedBox(height: 24),
              const Text('Service Video (Optional)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              InkWell(
                onTap: () => _pickMedia(true),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  height: 100,
                  decoration: BoxDecoration(
                    color: isDark ? Colors.grey[900] : Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
                  ),
                  child: _isUploadingVideo
                      ? const Center(child: CircularProgressIndicator())
                      : _videoUrl != null
                          ? Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.video_file, color: Colors.green, size: 32),
                                const SizedBox(width: 8),
                                const Text('Video Uploaded', style: TextStyle(fontWeight: FontWeight.bold)),
                                IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.red),
                                  onPressed: () => setState(() => _videoUrl = null),
                                ),
                              ],
                            )
                          : Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.video_call, size: 32, color: theme.colorScheme.primary),
                                const SizedBox(height: 6),
                                Text('Add Short Video', style: TextStyle(color: theme.colorScheme.primary)),
                              ],
                            ),
                ),
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(labelText: 'Service Name *', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                validator: (v) => (v == null || v.trim().length < 2) ? 'Service name must be at least 2 characters' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _priceController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(labelText: 'Starting Price (₹) *', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                validator: (v) => (v == null || double.tryParse(v.trim()) == null || double.parse(v.trim()) < 0) ? 'Valid starting price is required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _durationController,
                decoration: InputDecoration(labelText: 'Duration * (e.g. 1 Hour, 30 Mins)', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Duration is required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _categoryController,
                decoration: InputDecoration(labelText: 'Category *', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Category is required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descController,
                maxLines: 3,
                decoration: InputDecoration(labelText: 'Service Description *', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Description is required' : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(widget.initialData != null ? 'Update Service' : 'Add Service', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
