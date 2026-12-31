import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:locato/features/forms/reels/reel_frame_scrubber.dart';

/// Step 1 Component: Video Picker Card with Live Video Player & Controls + 9:16 Cover Scrubber
class ReelStepMedia extends StatelessWidget {
  final String? videoUrl;
  final String? localVideoPath;
  final String? thumbnailUrl;
  final String? localThumbnailPath;
  final bool isUploadingVideo;
  final bool isUploadingThumbnail;
  final VoidCallback onPickVideo;
  final VoidCallback onClearVideo;
  final VoidCallback onPickCustomCover;
  final VoidCallback onNextStep;

  const ReelStepMedia({
    super.key,
    required this.videoUrl,
    required this.localVideoPath,
    required this.thumbnailUrl,
    required this.localThumbnailPath,
    required this.isUploadingVideo,
    required this.isUploadingThumbnail,
    required this.onPickVideo,
    required this.onClearVideo,
    required this.onPickCustomCover,
    required this.onNextStep,
  });

  String? get _activeVideoSource =>
      (localVideoPath != null && localVideoPath!.isNotEmpty)
          ? localVideoPath
          : (videoUrl != null && videoUrl!.isNotEmpty ? videoUrl : null);

  @override
  Widget build(BuildContext context) {
    final activeVideo = _activeVideoSource;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Live Video Container Card (With Play/Pause/Mute Controls & Timeline Progress Indicator)
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.purple.shade300, width: 1.5),
            ),
            clipBehavior: Clip.antiAlias,
            child: isUploadingVideo
                ? const Center(child: CircularProgressIndicator())
                : activeVideo != null
                    ? _InlineVideoPreviewPlayer(
                        videoSource: activeVideo,
                        onClearVideo: onClearVideo,
                      )
                    : InkWell(
                        onTap: onPickVideo,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.video_call_outlined,
                                size: 48, color: Colors.purple.shade300),
                            const SizedBox(height: 8),
                            Text(
                              'Tap to Select or Record Video *',
                              style: TextStyle(
                                color: Colors.purple.shade100,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Supports MP4, MOV up to 60 seconds',
                              style: TextStyle(
                                  fontSize: 11, color: Colors.white60),
                            ),
                          ],
                        ),
                      ),
          ),
          const SizedBox(height: 16),

          // Cover Scrubber & Selection
          ReelFrameScrubber(
            videoPath: localVideoPath,
            currentCoverUrl: thumbnailUrl ?? localThumbnailPath,
            onPickCustomCover: onPickCustomCover,
          ),
          const SizedBox(height: 20),

          // Next Step Action Button
          SizedBox(
            width: double.infinity,
            height: 46,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: onNextStep,
              icon: const Icon(Icons.arrow_forward),
              label: const Text(
                'Next: Caption & Templates',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Helper widget to play video preview with Play/Pause/Mute controls, live timestamp & timeline progress indicator
class _InlineVideoPreviewPlayer extends StatefulWidget {
  final String videoSource;
  final VoidCallback onClearVideo;

  const _InlineVideoPreviewPlayer({
    required this.videoSource,
    required this.onClearVideo,
  });

  @override
  State<_InlineVideoPreviewPlayer> createState() =>
      __InlineVideoPreviewPlayerState();
}

class __InlineVideoPreviewPlayerState extends State<_InlineVideoPreviewPlayer> {
  VideoPlayerController? _controller;
  bool _isPlaying = true;
  bool _isMuted = false;

  @override
  void initState() {
    super.initState();
    _initPlayer();
  }

  @override
  void didUpdateWidget(covariant _InlineVideoPreviewPlayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.videoSource != widget.videoSource) {
      _initPlayer();
    }
  }

  Future<void> _initPlayer() async {
    await _controller?.dispose();
    final isNetwork = kIsWeb || widget.videoSource.startsWith('http');
    final controller = isNetwork
        ? VideoPlayerController.networkUrl(Uri.parse(widget.videoSource))
        : VideoPlayerController.file(File(widget.videoSource));

    try {
      await controller.initialize();
      await controller.setLooping(true);
      await controller.play();
      if (mounted) {
        setState(() {
          _controller = controller;
          _isPlaying = true;
        });
      }
    } catch (e) {
      debugPrint('⚠️ Error initializing inline video player: $e');
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    if (_controller == null || !_controller!.value.isInitialized) return;
    setState(() {
      if (_controller!.value.isPlaying) {
        _controller!.pause();
        _isPlaying = false;
      } else {
        _controller!.play();
        _isPlaying = true;
      }
    });
  }

  void _toggleMute() {
    if (_controller == null || !_controller!.value.isInitialized) return;
    setState(() {
      _isMuted = !_isMuted;
      _controller!.setVolume(_isMuted ? 0.0 : 1.0);
    });
  }

  String _formatDuration(Duration duration) {
    final mins = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final secs = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  @override
  Widget build(BuildContext context) {
    if (_controller == null || !_controller!.value.isInitialized) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.white),
      );
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        // Video Viewfinder
        FittedBox(
          fit: BoxFit.cover,
          clipBehavior: Clip.hardEdge,
          child: SizedBox(
            width: _controller!.value.size.width,
            height: _controller!.value.size.height,
            child: VideoPlayer(_controller!),
          ),
        ),

        // Controls Gradient Overlay
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.6)
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ),

        // Bottom Timeline Scrubber Progress Line
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: SizedBox(
            height: 4,
            child: VideoProgressIndicator(
              _controller!,
              allowScrubbing: true,
              colors: const VideoProgressColors(
                playedColor: Colors.purpleAccent,
                bufferedColor: Colors.white30,
                backgroundColor: Colors.white12,
              ),
            ),
          ),
        ),

        // Bottom Controls Bar (Play/Pause & Mute/Unmute & Timestamp)
        Positioned(
          left: 8,
          bottom: 8,
          right: 8,
          child: Row(
            children: [
              IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                icon: Icon(
                  _isPlaying
                      ? Icons.pause_circle_filled
                      : Icons.play_circle_fill,
                  color: Colors.white,
                  size: 28,
                ),
                onPressed: _togglePlayPause,
              ),
              const SizedBox(width: 8),
              IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                icon: Icon(
                  _isMuted ? Icons.volume_off_rounded : Icons.volume_up_rounded,
                  color: Colors.white,
                  size: 24,
                ),
                onPressed: _toggleMute,
              ),
              const SizedBox(width: 10),

              // Live Timestamp Tracker
              ValueListenableBuilder(
                valueListenable: _controller!,
                builder: (context, VideoPlayerValue value, _) {
                  final positionStr = _formatDuration(value.position);
                  final durationStr = _formatDuration(value.duration);
                  return Text(
                    '$positionStr / $durationStr',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  );
                },
              ),
              const Spacer(),
            ],
          ),
        ),

        // Top Right Delete/Change Button
        Positioned(
          top: 8,
          right: 8,
          child: CircleAvatar(
            backgroundColor: Colors.black54,
            radius: 14,
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: const Icon(Icons.close, color: Colors.white, size: 16),
              onPressed: widget.onClearVideo,
            ),
          ),
        ),
      ],
    );
  }
}
