import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:io' show File;
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:image_picker/image_picker.dart';
import 'package:locato/core/media/camera/camera_screen.dart';
import 'package:locato/core/media/camera/camera_controller.dart';
import 'package:locato/core/media/enums/media_type.dart';
import 'package:locato/core/media/camera/camera_result.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

class VideoTestScreen extends StatefulWidget {
  const VideoTestScreen({super.key});

  @override
  State<VideoTestScreen> createState() => _VideoTestScreenState();
}

class _VideoTestScreenState extends State<VideoTestScreen> {
  final ImagePicker _picker = ImagePicker();
  CameraResult? _result;
  VideoPlayerController? _videoController;
  bool _isLoading = false;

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
      final result = CameraResult(
        path: file.path,
        name: file.name.isNotEmpty ? file.name : 'video_${DateTime.now().millisecondsSinceEpoch}.mp4',
        type: MediaType.video,
        size: stats.size,
        captureTime: DateTime.now(),
      );
      if (mounted) {
        setState(() => _result = result);
        await _initVideo(result.path);
      }
    } catch (e) {
      debugPrint('Error retrieving lost video data: $e');
    }
  }

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }

  Future<void> _initVideo(String path) async {
    if (kIsWeb) {
      _videoController = VideoPlayerController.networkUrl(Uri.parse(path));
    } else {
      _videoController = VideoPlayerController.file(File(path));
    }
    await _videoController!.initialize();
    setState(() {});
  }

  Future<void> _recordVideo() async {
    if (kIsWeb) {
      // Fallback for Web
      setState(() => _isLoading = true);
      try {
        final XFile? file = await _picker.pickVideo(
          source: ImageSource.camera,
          maxDuration: const Duration(minutes: 1),
        );
        if (file != null) {
          final bytes = await file.readAsBytes();
          final result = CameraResult(
            path: file.path,
            name: file.name.isNotEmpty ? file.name : 'video_${DateTime.now().millisecondsSinceEpoch}.mp4',
            type: MediaType.video,
            size: bytes.length,
            captureTime: DateTime.now(),
          );
          setState(() => _result = result);
          await _initVideo(result.path);
        }
      } catch (e) {
        debugPrint('Web video error: $e');
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
      return;
    }

    // On Android/iOS: Open CamerAwesome embedded in-app video recorder
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => CameraScreen(
          initialMode: CameraMode.video,
          onMediaCaptured: (CameraResult result) async {
            Navigator.of(context).pop();
            setState(() => _result = result);
            await _initVideo(result.path);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.videoRecordingTest)),
      body: _isLoading
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 12),
                  Text('Processing recorded video...'),
                ],
              ),
            )
          : _result == null
              ? Center(
                  child: ElevatedButton.icon(
                    onPressed: _recordVideo,
                    icon: const Icon(Icons.videocam),
                    label: Text(l10n.recordVideo),
                  ),
                )
              : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (_videoController != null && _videoController!.value.isInitialized)
                    AspectRatio(
                      aspectRatio: _videoController!.value.aspectRatio,
                      child: Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          VideoPlayer(_videoController!),
                          VideoProgressIndicator(_videoController!, allowScrubbing: true),
                          Center(
                            child: IconButton(
                              icon: Icon(
                                _videoController!.value.isPlaying ? Icons.pause : Icons.play_arrow,
                                size: 50,
                                color: Colors.white,
                              ),
                              onPressed: () {
                                setState(() {
                                  _videoController!.value.isPlaying 
                                      ? _videoController!.pause() 
                                      : _videoController!.play();
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    const Center(child: CircularProgressIndicator()),
                  const SizedBox(height: 16),
                  Text(l10n.metadata, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const Divider(),
                  _buildMetaItem(l10n.fileName, _result!.name),
                  _buildMetaItem(l10n.filePath, _result!.path),
                  _buildMetaItem(l10n.fileSize, '${(_result!.size / (1024 * 1024)).toStringAsFixed(2)} MB'),
                  _buildMetaItem(l10n.captureTime, _result!.captureTime.toString()),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        _videoController?.dispose();
                        _videoController = null;
                        setState(() => _result = null);
                      },
                      child: Text(l10n.recordAgain),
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
