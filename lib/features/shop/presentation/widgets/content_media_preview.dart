import 'dart:async';
import 'package:flutter/material.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:video_player/video_player.dart';

class ContentMediaPreview extends StatefulWidget {
  final List<String> media;
  final double height;
  final double width;
  final BoxFit fit;
  final bool autoPlayVideo;
  final bool showVideoControls;
  final bool startMuted;
  final String placeholderAsset;

  const ContentMediaPreview({
    super.key,
    required this.media,
    this.height = double.infinity,
    this.width = double.infinity,
    this.fit = BoxFit.cover,
    this.autoPlayVideo = false,
    this.showVideoControls = false,
    this.startMuted = true,
    this.placeholderAsset = 'assets/images/product.png',
  });

  @override
  State<ContentMediaPreview> createState() => _ContentMediaPreviewState();
}

class _ContentMediaPreviewState extends State<ContentMediaPreview> {
  late final PageController _pageController;
  Timer? _timer;
  int _currentPage = 0;
  VideoPlayerController? _videoController;
  bool _isVideoInitialized = false;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
    if (widget.media.length > 1) {
      _startTimer();
    }
    _checkAndInitVideo(0);
  }

  void _checkAndInitVideo(int index) {
    if (widget.media.isEmpty) return;
    final url = widget.media[index];
    if (_isVideo(url) && !url.contains('assets/')) {
      _videoController?.dispose();
      _videoController = VideoPlayerController.networkUrl(Uri.parse(url))
        ..initialize().then((_) {
          if (mounted) {
            setState(() => _isVideoInitialized = true);
            if (widget.autoPlayVideo) {
              _videoController!.setVolume(widget.startMuted ? 0 : 1);
              _videoController!.play();
            }
          }
        });
    } else {
      _videoController?.dispose();
      _videoController = null;
      _isVideoInitialized = false;
    }
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_pageController.hasClients && (_videoController == null || !_videoController!.value.isPlaying)) {
        _currentPage = (_currentPage + 1) % widget.media.length;
        _pageController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    _videoController?.dispose();
    super.dispose();
  }

  bool _isVideo(String url) {
    final videoExtensions = ['.mp4', '.mov', '.avi', '.wmv', '.flv', '.mkv'];
    return videoExtensions.any((ext) => url.toLowerCase().contains(ext));
  }

  bool _isAsset(String url) => url.contains('assets/');

  @override
  Widget build(BuildContext context) {
    if (widget.media.isEmpty) {
      return Container(
        height: widget.height,
        width: widget.width,
        color: Colors.grey[200],
        child: const Icon(Icons.image_not_supported_outlined, color: Colors.grey),
      );
    }

    return SizedBox(
      height: widget.height,
      width: widget.width,
      child: PageView.builder(
        controller: _pageController,
        itemCount: widget.media.length,
        onPageChanged: (index) {
          setState(() => _currentPage = index);
          _checkAndInitVideo(index);
        },
        itemBuilder: (context, index) {
          final url = widget.media[index];
          final isVideo = _isVideo(url);
          final isAsset = _isAsset(url);

          if (isVideo && !isAsset && _videoController != null && _isVideoInitialized) {
            return Stack(
              fit: StackFit.expand,
              children: [
                FittedBox(
                  fit: widget.fit,
                  child: SizedBox(
                    width: _videoController!.value.size.width,
                    height: _videoController!.value.size.height,
                    child: VideoPlayer(_videoController!),
                  ),
                ),
                if (widget.showVideoControls)
                  Positioned.fill(
                    child: _VideoControls(controller: _videoController!),
                  ),
                if (!widget.showVideoControls && !_videoController!.value.isPlaying)
                  const Center(child: Icon(Icons.play_circle_outline, color: Colors.white, size: 50)),
              ],
            );
          }

          if (isAsset) {
            return Image.asset(url, fit: widget.fit);
          }

          return Stack(
            fit: StackFit.expand,
            children: [
              CommonNetworkImage(
                imageUrl: isVideo ? _getVideoThumbnail(url) : _getCloudinaryImageUrl(url),
                fit: widget.fit,
                placeholderAsset: widget.placeholderAsset,
              ),
              if (isVideo)
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.4),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.play_arrow, color: Colors.white, size: 30),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  String _getVideoThumbnail(String videoUrl) {
    if (videoUrl.contains('video/upload')) {
      return videoUrl.replaceAll('/video/upload/', '/video/upload/so_0/')
                     .replaceAll(RegExp(r'\.(mp4|mov|avi|wmv|flv|mkv)$'), '.jpg');
    }
    return videoUrl;
  }
  
  String _getCloudinaryImageUrl(String url) {
    return url;
  }
}

class _VideoControls extends StatefulWidget {
  final VideoPlayerController controller;
  const _VideoControls({required this.controller});

  @override
  State<_VideoControls> createState() => _VideoControlsState();
}

class _VideoControlsState extends State<_VideoControls> {
  bool _showControls = true;
  Timer? _hideTimer;

  @override
  void initState() {
    super.initState();
    _startHideTimer();
  }

  void _startHideTimer() {
    _hideTimer?.cancel();
    _hideTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) setState(() => _showControls = false);
    });
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          if (_showControls) {
            _showControls = false;
          } else {
            _showControls = true;
            _startHideTimer();
          }
        });
      },
      child: AnimatedOpacity(
        opacity: _showControls ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 300),
        child: Container(
          color: Colors.black26,
          child: Stack(
            children: [
              Center(
                child: IconButton(
                  icon: Icon(
                    widget.controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
                    color: Colors.white,
                    size: 50,
                  ),
                  onPressed: () {
                    setState(() {
                      widget.controller.value.isPlaying
                          ? widget.controller.pause()
                          : widget.controller.play();
                    });
                    _startHideTimer();
                  },
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Column(
                  children: [
                    VideoProgressIndicator(
                      widget.controller,
                      allowScrubbing: true,
                      colors: const VideoProgressColors(
                        playedColor: Colors.red,
                        bufferedColor: Colors.white24,
                        backgroundColor: Colors.white12,
                      ),
                    ),
                    Row(
                      children: [
                        const SizedBox(width: 12),
                        IconButton(
                          icon: Icon(
                            widget.controller.value.volume > 0 ? Icons.volume_up : Icons.volume_off,
                            color: Colors.white,
                            size: 20,
                          ),
                          onPressed: () {
                            setState(() {
                              widget.controller.setVolume(widget.controller.value.volume > 0 ? 0 : 1);
                            });
                          },
                        ),
                        const Spacer(),
                        const SizedBox(width: 12),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
