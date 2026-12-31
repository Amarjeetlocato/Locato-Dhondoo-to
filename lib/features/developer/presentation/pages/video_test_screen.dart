import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:locato/core/media/camera/camera_screen.dart';
import 'package:locato/core/media/camera/camera_controller.dart';
import 'package:locato/core/media/camera/camera_result.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

class VideoTestScreen extends StatefulWidget {
  const VideoTestScreen({super.key});

  @override
  State<VideoTestScreen> createState() => _VideoTestScreenState();
}

class _VideoTestScreenState extends State<VideoTestScreen> {
  CameraResult? _result;
  VideoPlayerController? _videoController;
  final bool _isLoading = false;

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }

  Future<void> _initVideo(String path) async {
    _videoController?.dispose();
    if (kIsWeb) {
      _videoController = VideoPlayerController.networkUrl(Uri.parse(path));
    } else {
      _videoController = VideoPlayerController.file(File(path));
    }
    await _videoController!.initialize();
    setState(() {});
  }

  Future<void> _recordVideo() async {
    // Both Android/iOS & Web/PWA open in-app video recorder (Never launches system OS camera)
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
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (_videoController != null &&
                          _videoController!.value.isInitialized)
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: AspectRatio(
                            aspectRatio: _videoController!.value.aspectRatio,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                VideoPlayer(_videoController!),
                                IconButton(
                                  icon: Icon(
                                    _videoController!.value.isPlaying
                                        ? Icons.pause
                                        : Icons.play_arrow,
                                    size: 64,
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
                              ],
                            ),
                          ),
                        ),
                      if (_videoController != null &&
                          _videoController!.value.isInitialized)
                        VideoProgressIndicator(_videoController!,
                            allowScrubbing: true),
                      const SizedBox(height: 16),
                      Text(
                        l10n.metadata,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                      ),
                      const SizedBox(height: 8),
                      _buildMetadataTile(context, l10n.fileName, _result!.name),
                      _buildMetadataTile(context, l10n.filePath, _result!.path),
                      _buildMetadataTile(context, l10n.fileSize,
                          '${(_result!.size / 1024).toStringAsFixed(2)} KB'),
                      _buildMetadataTile(context, l10n.captureTime,
                          _result!.captureTime.toString()),
                      if (_result!.duration != null)
                        _buildMetadataTile(context, l10n.duration,
                            '${_result!.duration!.inSeconds} seconds'),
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

  Widget _buildMetadataTile(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey[600],
                ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
          ),
        ],
      ),
    );
  }
}
