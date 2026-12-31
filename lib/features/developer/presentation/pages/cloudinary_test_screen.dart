import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';
import 'package:locato/core/services/media_service.dart';
import 'package:locato/core/media/camera/camera_service.dart';
import 'package:locato/core/media/camera/camera_screen.dart';
import 'package:locato/core/media/camera/camera_result.dart';
import 'package:locato/core/media/camera/camera_controller.dart';
import 'package:locato/core/media/enums/media_type.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/config/environment_config.dart';

class CloudinaryTestScreen extends ConsumerStatefulWidget {
  const CloudinaryTestScreen({super.key});

  @override
  ConsumerState<CloudinaryTestScreen> createState() =>
      _CloudinaryTestScreenState();
}

class _CloudinaryTestScreenState extends ConsumerState<CloudinaryTestScreen> {
  CameraResult? _capturedMedia;
  VideoPlayerController? _videoController;
  bool _isUploading = false;
  bool _isDeleting = false;
  Map<String, dynamic>? _uploadResult;
  String _selectedFolder = 'product';

  final List<String> _folders = const [
    'Banner',
    'Document',
    'Logo',
    'Product',
    'QR Code',
    'Reel',
    'Service',
    'Verification_Video',
  ];

  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _handleLostData();
  }

  Future<void> _handleLostData() async {
    if (kIsWeb) return;
    try {
      final response = await _picker.retrieveLostData();
      if (response.isEmpty || response.file == null) return;
      final file = response.file!;
      final stats = await File(file.path).stat();
      final isVideo = response.type == RetrieveType.video;
      final result = CameraResult(
        path: file.path,
        name: file.name.isNotEmpty
            ? file.name
            : 'upload_${DateTime.now().millisecondsSinceEpoch}.${isVideo ? 'mp4' : 'jpg'}',
        type: isVideo ? MediaType.video : MediaType.image,
        size: stats.size,
        captureTime: DateTime.now(),
      );
      if (mounted) {
        setState(() {
          _capturedMedia = result;
          _uploadResult = null;
        });
        if (isVideo) {
          _videoController?.dispose();
          _videoController = VideoPlayerController.file(File(result.path));
          await _videoController!.initialize();
          setState(() {});
        }
      }
    } catch (e) {
      debugPrint('Error retrieving lost data: $e');
    }
  }

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }

  Future<void> _pickNative(bool isVideo) async {
    if (!kIsWeb) {
      await _capture(isVideo ? CameraMode.video : CameraMode.photo);
      return;
    }

    final XFile? file = isVideo
        ? await _picker.pickVideo(
            source: ImageSource.camera, maxDuration: const Duration(minutes: 1))
        : await _picker.pickImage(
            source: ImageSource.camera,
            maxWidth: 1280,
            maxHeight: 1280,
            imageQuality: 75);

    if (file != null) {
      int fileSize = 0;
      if (!kIsWeb) {
        final stats = await File(file.path).stat();
        fileSize = stats.size;
      } else {
        final bytes = await file.readAsBytes();
        fileSize = bytes.length;
      }

      final result = CameraResult(
        path: file.path,
        name: file.name.isNotEmpty
            ? file.name
            : 'upload_${DateTime.now().millisecondsSinceEpoch}.${isVideo ? 'mp4' : 'jpg'}',
        type: isVideo ? MediaType.video : MediaType.image,
        size: fileSize,
        captureTime: DateTime.now(),
      );
      setState(() {
        _capturedMedia = result;
        _uploadResult = null;
      });
      if (isVideo) {
        _videoController?.dispose();
        if (kIsWeb) {
          _videoController =
              VideoPlayerController.networkUrl(Uri.parse(file.path));
        } else {
          _videoController = VideoPlayerController.file(File(result.path));
        }
        await _videoController!.initialize();
        setState(() {});
      }
    }
  }

  Future<void> _capture(CameraMode mode) async {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => CameraScreen(
          initialMode: mode,
          onMediaCaptured: (result) async {
            setState(() {
              _capturedMedia = result;
              _uploadResult = null;
            });
            if (result.type == MediaType.video) {
              _videoController?.dispose();
              if (kIsWeb) {
                _videoController =
                    VideoPlayerController.networkUrl(Uri.parse(result.path));
              } else {
                _videoController =
                    VideoPlayerController.file(File(result.path));
              }
              await _videoController!.initialize();
              setState(() {});
            }
            if (mounted) Navigator.of(context).pop();
          },
        ),
      ),
    );
  }

  Future<void> _upload() async {
    if (_capturedMedia == null) return;
    final l10n = context.l10n;
    setState(() => _isUploading = true);

    final service = ref.read(cameraServiceProvider);
    service.logEvent('Upload Started', data: {
      'file': _capturedMedia!.name,
      'type': _capturedMedia!.type.name,
      'folder': _selectedFolder,
    });

    final stopwatch = Stopwatch()..start();

    try {
      final mediaService = ref.read(mediaServiceProvider);
      final xFile = XFile(_capturedMedia!.path, name: _capturedMedia!.name);

      final result = await mediaService.uploadXFile(
        xFile,
        folder: _selectedFolder,
        isVideo: _capturedMedia!.type == MediaType.video,
      );
      stopwatch.stop();

      if (result != null) {
        service.logEvent('Upload Completed', data: {
          'url': result.url,
          'publicId': result.publicId,
          'provider': result.provider,
        });
        setState(() {
          _uploadResult = {
            l10n.status: l10n.success,
            'Provider': result.provider.toUpperCase(),
            'Target Folder': _selectedFolder,
            'Public URL': result.url,
            'R2 Key / ID': result.publicId,
            l10n.duration: '${stopwatch.elapsed.inSeconds} ${l10n.seconds}',
          };
        });
      } else {
        service
            .logEvent('Upload Failed', data: {'error': 'Upload returned null'});
        setState(() => _uploadResult = {
              l10n.status: l10n.failed,
              'Error': 'Upload returned null'
            });
      }
    } catch (e, stack) {
      service.logError('Upload Failed', e, stack);
      setState(() =>
          _uploadResult = {l10n.status: 'Error', 'Exception': e.toString()});
    } finally {
      setState(() => _isUploading = false);
    }
  }

  Future<void> _deleteUploaded() async {
    final key = _uploadResult?['R2 Key / ID'] as String?;
    if (key == null || key.isEmpty) return;

    setState(() => _isDeleting = true);
    try {
      final mediaService = ref.read(mediaServiceProvider);
      final ok = await mediaService.deleteMedia(key);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(ok
                ? 'Deleted successfully from R2: $key'
                : 'Failed to delete key: $key'),
            backgroundColor: ok ? Colors.green : Colors.red,
          ),
        );
      }
      if (ok) {
        setState(() {
          _uploadResult?['Deleted'] = 'YES';
        });
      }
    } finally {
      if (mounted) setState(() => _isDeleting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: const Text('Media & Cloudflare R2 Upload')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Destination info card
            Card(
              elevation: 0,
              color: Colors.blue.shade50,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: Colors.blue.shade200),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.cloud_done, color: Colors.blue, size: 20),
                        SizedBox(width: 8),
                        Text(
                          'Upload Destination: Cloudflare R2',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, color: Colors.blue),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'API Worker: ${EnvironmentConfig.mediaApiUrl}',
                      style:
                          const TextStyle(fontSize: 12, color: Colors.black87),
                    ),
                    Text(
                      'Public CDN: ${EnvironmentConfig.mediaCdnUrl}',
                      style:
                          const TextStyle(fontSize: 12, color: Colors.black87),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Target Folder Selector
            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: Colors.grey.shade300),
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    const Icon(Icons.folder_outlined, color: Colors.deepPurple),
                    const SizedBox(width: 12),
                    const Text('Target Folder:',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    const Spacer(),
                    DropdownButton<String>(
                      value: _selectedFolder,
                      underline: const SizedBox(),
                      items: _folders.map((f) {
                        return DropdownMenuItem(
                          value: f,
                          child: Text(
                            f,
                            style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                color: Colors.deepPurple),
                          ),
                        );
                      }).toList(),
                      onChanged: (val) {
                        if (val != null) setState(() => _selectedFolder = val);
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            if (_capturedMedia == null)
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.cloud_upload_outlined,
                        size: 64, color: Colors.grey),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: () => _pickNative(false),
                      icon: const Icon(Icons.camera_alt),
                      label: Text(kIsWeb
                          ? 'Take Photo / Pick Image'
                          : 'Capture Photo (Native Camera)'),
                      style: ElevatedButton.styleFrom(
                          minimumSize: const Size(260, 50)),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      onPressed: () => _pickNative(true),
                      icon: const Icon(Icons.videocam),
                      label: Text(kIsWeb
                          ? 'Record / Pick Video'
                          : 'Record Video (Native Camera)'),
                      style: ElevatedButton.styleFrom(
                          minimumSize: const Size(260, 50)),
                    ),
                    if (!kIsWeb) ...[
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: () => _capture(CameraMode.photo),
                        icon: const Icon(Icons.camera),
                        label: const Text('Capture with CamerAwesome'),
                        style: OutlinedButton.styleFrom(
                            minimumSize: const Size(260, 44)),
                      ),
                    ],
                  ],
                ),
              )
            else ...[
              _buildPreview(),
              const SizedBox(height: 16),
              if (!_isUploading && _uploadResult == null)
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => setState(() {
                          _capturedMedia = null;
                          _videoController?.dispose();
                          _videoController = null;
                        }),
                        child: Text(l10n.retake),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _upload,
                        icon: const Icon(Icons.cloud_upload),
                        label: const Text('Upload to R2'),
                      ),
                    ),
                  ],
                ),
              if (_isUploading)
                Column(
                  children: const [
                    CircularProgressIndicator(),
                    SizedBox(height: 8),
                    Text('Uploading media to Cloudflare R2...'),
                  ],
                ),
              if (_uploadResult != null) ...[
                const SizedBox(height: 24),
                Text(l10n.uploadResult,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 18)),
                const Divider(),
                ..._uploadResult!.entries
                    .map((e) => _buildResultItem(e.key, e.value.toString())),
                const SizedBox(height: 16),
                if (_uploadResult?['R2 Key / ID'] != null &&
                    _uploadResult?['Deleted'] != 'YES') ...[
                  ElevatedButton.icon(
                    onPressed: _isDeleting ? null : _deleteUploaded,
                    icon: _isDeleting
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: Colors.white))
                        : const Icon(Icons.delete_outline),
                    label: const Text('Delete from R2 Storage'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade700,
                      foregroundColor: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => setState(() {
                      _capturedMedia = null;
                      _uploadResult = null;
                      _videoController?.dispose();
                      _videoController = null;
                    }),
                    child: Text(l10n.startNewTest),
                  ),
                ),
              ]
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildPreview() {
    if (_capturedMedia!.type == MediaType.image) {
      return Container(
        height: 300,
        width: double.infinity,
        decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(12)),
        clipBehavior: Clip.antiAlias,
        child: kIsWeb
            ? Image.network(_capturedMedia!.path, fit: BoxFit.contain)
            : Image.file(File(_capturedMedia!.path), fit: BoxFit.contain),
      );
    } else {
      if (_videoController != null && _videoController!.value.isInitialized) {
        return Container(
          height: 300,
          width: double.infinity,
          decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12)),
          clipBehavior: Clip.antiAlias,
          child: AspectRatio(
            aspectRatio: _videoController!.value.aspectRatio,
            child: VideoPlayer(_videoController!),
          ),
        );
      }
      return const SizedBox(
          height: 300, child: Center(child: CircularProgressIndicator()));
    }
  }

  Widget _buildResultItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 2),
          SelectableText(value, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}
