import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:io' show File;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';
import 'package:locato/core/media/camera/camera_service.dart';
import 'package:locato/core/widgets/common_network_image.dart';

import 'package:locato/core/l10n/l10n_extension.dart';

class GalleryTestScreen extends ConsumerStatefulWidget {
  final bool isVideo;
  const GalleryTestScreen({super.key, required this.isVideo});

  @override
  ConsumerState<GalleryTestScreen> createState() => _GalleryTestScreenState();
}

class _GalleryTestScreenState extends ConsumerState<GalleryTestScreen> {
  XFile? _pickedFile;
  VideoPlayerController? _videoController;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickMedia() async {
    final service = ref.read(cameraServiceProvider);
    service.logEvent('Gallery Opened');

    final file = await (widget.isVideo
        ? _picker.pickVideo(source: ImageSource.gallery)
        : _picker.pickImage(source: ImageSource.gallery));

    if (file != null) {
      service.logEvent('Media Selected',
          data: {'name': file.name, 'path': file.path});
      setState(() => _pickedFile = file);
      if (widget.isVideo) {
        _videoController?.dispose();
        if (kIsWeb) {
          _videoController =
              VideoPlayerController.networkUrl(Uri.parse(file.path));
        } else {
          _videoController = VideoPlayerController.file(File(file.path));
        }
        await _videoController!.initialize();
        setState(() {});
      }
    }
  }

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
          title:
              Text(widget.isVideo ? l10n.galleryVideo : l10n.galleryImageTest)),
      body: _pickedFile == null
          ? Center(
              child: ElevatedButton.icon(
                onPressed: _pickMedia,
                icon: const Icon(Icons.photo_library),
                label: Text(widget.isVideo ? l10n.pickVideo : l10n.pickImage),
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (widget.isVideo &&
                      _videoController != null &&
                      _videoController!.value.isInitialized)
                    AspectRatio(
                      aspectRatio: _videoController!.value.aspectRatio,
                      child: VideoPlayer(_videoController!),
                    )
                  else if (!widget.isVideo)
                    (kIsWeb ||
                            _pickedFile!.path.startsWith('http') ||
                            _pickedFile!.path.startsWith('blob:'))
                        ? CommonNetworkImage(
                            imageUrl: _pickedFile!.path,
                            height: 300,
                            width: double.infinity,
                            fit: BoxFit.contain)
                        : Image.file(File(_pickedFile!.path),
                            height: 300,
                            width: double.infinity,
                            fit: BoxFit.contain),
                  const SizedBox(height: 16),
                  Text(l10n.metadata,
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),
                  const Divider(),
                  _buildMetaItem(l10n.fileName, _pickedFile!.name),
                  _buildMetaItem(l10n.filePath, _pickedFile!.path),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => setState(() => _pickedFile = null),
                      child: Text(l10n.reset),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildMetaItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          Text(value, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}
