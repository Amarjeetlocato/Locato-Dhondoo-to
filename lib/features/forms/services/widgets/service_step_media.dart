import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:locato/core/widgets/common_network_image.dart';

/// Step 1 Component: Service Demo Video Player (Play/Pause & Mute) + Photo Thumbnail Picker
class ServiceStepMedia extends StatelessWidget {
  final String? videoUrl;
  final String? localVideoPath;
  final String? thumbnailUrl;
  final String? localThumbnailPath;
  final bool isCurrentStep;
  final VoidCallback onPickVideo;
  final VoidCallback onClearVideo;
  final VoidCallback onPickThumbnail;
  final VoidCallback onClearThumbnail;
  final VoidCallback onNextStep;

  const ServiceStepMedia({
    super.key,
    required this.videoUrl,
    required this.localVideoPath,
    required this.thumbnailUrl,
    required this.localThumbnailPath,
    this.isCurrentStep = true,
    required this.onPickVideo,
    required this.onClearVideo,
    required this.onPickThumbnail,
    required this.onClearThumbnail,
    required this.onNextStep,
  });

  String? get _activeVideoSource =>
      (localVideoPath != null && localVideoPath!.isNotEmpty)
          ? localVideoPath
          : (videoUrl != null && videoUrl!.isNotEmpty ? videoUrl : null);

  String? get _activeCoverSource =>
      (localThumbnailPath != null && localThumbnailPath!.isNotEmpty)
          ? localThumbnailPath
          : (thumbnailUrl != null && thumbnailUrl!.isNotEmpty
              ? thumbnailUrl
              : null);

  @override
  Widget build(BuildContext context) {
    final activeVideo = _activeVideoSource;
    final activeCover = _activeCoverSource;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Service Demo Video Player Card
          Text('1. Service Demo Video *',
              style: Theme.of(context)
                  .textTheme
                  .titleSmall
                  ?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Container(
            height: 190,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.teal.shade300, width: 1.5),
            ),
            clipBehavior: Clip.antiAlias,
            child: activeVideo != null
                ? _InlineVideoPreviewPlayer(
                    videoSource: activeVideo,
                    isCurrentStep: isCurrentStep,
                    onClearVideo: onClearVideo,
                  )
                : InkWell(
                    onTap: onPickVideo,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.video_call_outlined,
                            size: 44, color: Colors.teal.shade300),
                        const SizedBox(height: 8),
                        Text(
                          'Select or Record Service Video *',
                          style: TextStyle(
                              color: Colors.teal.shade100,
                              fontWeight: FontWeight.bold,
                              fontSize: 14),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Upload promo video showing your work/service.',
                          style: TextStyle(fontSize: 11, color: Colors.white60),
                        ),
                      ],
                    ),
                  ),
          ),
          const SizedBox(height: 20),

          // 2. Service Cover Photo Thumbnail Card
          Text('2. Service Photo / Thumbnail *',
              style: Theme.of(context)
                  .textTheme
                  .titleSmall
                  ?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          InkWell(
            onTap: onPickThumbnail,
            borderRadius: BorderRadius.circular(16),
            child: Container(
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.teal.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.teal.shade300, width: 1.5),
              ),
              clipBehavior: Clip.antiAlias,
              child: activeCover != null
                  ? Stack(
                      fit: StackFit.expand,
                      children: [
                        activeCover.startsWith('http')
                            ? CommonNetworkImage(
                                imageUrl: activeCover, fit: BoxFit.cover)
                            : (kIsWeb
                                ? Image.network(activeCover, fit: BoxFit.cover)
                                : Image.file(File(activeCover),
                                    fit: BoxFit.cover)),
                        Positioned(
                          top: 8,
                          right: 8,
                          child: CircleAvatar(
                            backgroundColor: Colors.black54,
                            radius: 14,
                            child: IconButton(
                              padding: EdgeInsets.zero,
                              icon: const Icon(Icons.close,
                                  color: Colors.white, size: 16),
                              onPressed: onClearThumbnail,
                            ),
                          ),
                        ),
                      ],
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add_photo_alternate_outlined,
                            size: 40, color: Colors.teal.shade700),
                        const SizedBox(height: 6),
                        Text(
                          'Select Service Photo *',
                          style: TextStyle(
                              color: Colors.teal.shade900,
                              fontWeight: FontWeight.bold,
                              fontSize: 14),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          'Position 1:1 square photo for catalog listing.',
                          style: TextStyle(fontSize: 11, color: Colors.grey),
                        ),
                      ],
                    ),
            ),
          ),
          const SizedBox(height: 24),

          // Next Step Action Button
          SizedBox(
            width: double.infinity,
            height: 46,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: onNextStep,
              icon: const Icon(Icons.arrow_forward),
              label: const Text(
                'Next: Pricing & Duration',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Inline Video Player Preview Widget for Step 1
class _InlineVideoPreviewPlayer extends StatefulWidget {
  final String videoSource;
  final bool isCurrentStep;
  final VoidCallback onClearVideo;

  const _InlineVideoPreviewPlayer({
    required this.videoSource,
    this.isCurrentStep = true,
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
    } else if (oldWidget.isCurrentStep != widget.isCurrentStep) {
      if (!widget.isCurrentStep &&
          _controller != null &&
          _controller!.value.isInitialized &&
          _controller!.value.isPlaying) {
        _controller!.pause();
        setState(() => _isPlaying = false);
      } else if (widget.isCurrentStep &&
          _controller != null &&
          _controller!.value.isInitialized &&
          !_controller!.value.isPlaying) {
        _controller!.play();
        setState(() => _isPlaying = true);
      }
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
      if (widget.isCurrentStep) {
        await controller.play();
      }
      if (mounted) {
        setState(() {
          _controller = controller;
          _isPlaying = widget.isCurrentStep;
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
          child: CircularProgressIndicator(color: Colors.white));
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        FittedBox(
          fit: BoxFit.cover,
          clipBehavior: Clip.hardEdge,
          child: SizedBox(
            width: _controller!.value.size.width,
            height: _controller!.value.size.height,
            child: VideoPlayer(_controller!),
          ),
        ),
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
                playedColor: Colors.tealAccent,
                bufferedColor: Colors.white30,
                backgroundColor: Colors.white12,
              ),
            ),
          ),
        ),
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
                    size: 28),
                onPressed: _togglePlayPause,
              ),
              const SizedBox(width: 8),
              IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                icon: Icon(
                    _isMuted
                        ? Icons.volume_off_rounded
                        : Icons.volume_up_rounded,
                    color: Colors.white,
                    size: 24),
                onPressed: _toggleMute,
              ),
              const SizedBox(width: 10),
              ValueListenableBuilder(
                valueListenable: _controller!,
                builder: (context, VideoPlayerValue val, _) {
                  return Text(
                    '${_formatDuration(val.position)} / ${_formatDuration(val.duration)}',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold),
                  );
                },
              ),
              const Spacer(),
            ],
          ),
        ),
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
