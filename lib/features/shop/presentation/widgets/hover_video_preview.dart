import 'dart:async';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:locato/core/widgets/common_network_image.dart';

/// Displays a thumbnail image by default and automatically plays a muted
/// looping video preview when hovered with a mouse/stylus or touch-held on mobile.
class HoverVideoPreview extends StatefulWidget {
  final String? thumbnailUrl;
  final String? videoUrl;
  final String placeholderAsset;
  final BoxFit fit;
  final bool showPlayIcon;
  final bool autoPlay;
  final bool initialMuted;

  const HoverVideoPreview({
    super.key,
    this.thumbnailUrl,
    this.videoUrl,
    required this.placeholderAsset,
    this.fit = BoxFit.cover,
    this.showPlayIcon = true,
    this.autoPlay = true,
    this.initialMuted = true,
  });

  @override
  State<HoverVideoPreview> createState() => _HoverVideoPreviewState();
}

class _HoverVideoPreviewState extends State<HoverVideoPreview> {
  late final Key _visibilityKey = UniqueKey();
  VideoPlayerController? _controller;
  Timer? _hoverDebounce;
  bool _isHovering = false;
  bool _isTouchHolding = false;
  bool _isInitializing = false;
  bool _isVideoReady = false;
  bool _isAutoPlaying = false;
  late bool _isMuted = widget.initialMuted;

  bool get _isPreviewActive => _isHovering || _isTouchHolding || _isAutoPlaying;

  String? get _cleanVideoUrl {
    final cleaned = CommonNetworkImage.cleanUrl(widget.videoUrl);
    if (cleaned == null) return null;
    final uri = Uri.tryParse(cleaned);
    if (uri == null || (!uri.isScheme('http') && !uri.isScheme('https'))) {
      return null;
    }
    return cleaned;
  }

  String? get _effectiveThumbnailUrl {
    final cleanedThumb = CommonNetworkImage.cleanUrl(widget.thumbnailUrl);
    if (cleanedThumb != null && !_looksLikeVideo(cleanedThumb)) {
      return cleanedThumb;
    }
    final video = _cleanVideoUrl;
    if (video != null && video.contains('/video/upload/')) {
      return video
          .replaceAll('/video/upload/', '/video/upload/so_0/')
          .replaceAll(
              RegExp(r'\.(mp4|mov|avi|wmv|flv|mkv|webm)(\?.*)?$',
                  caseSensitive: false),
              '.jpg');
    }
    return null;
  }

  static bool _looksLikeVideo(String url) {
    final lower = url.toLowerCase().split('?').first;
    return lower.endsWith('.mp4') ||
        lower.endsWith('.mov') ||
        lower.endsWith('.avi') ||
        lower.endsWith('.wmv') ||
        lower.endsWith('.flv') ||
        lower.endsWith('.mkv') ||
        lower.endsWith('.webm');
  }

  @override
  void didUpdateWidget(covariant HoverVideoPreview oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.videoUrl != widget.videoUrl) {
      _isHovering = false;
      _isTouchHolding = false;
      _isAutoPlaying = false;
      _deactivatePreview();
    }
  }

  @override
  void dispose() {
    _hoverDebounce?.cancel();
    _controller?.dispose();
    _controller = null;
    super.dispose();
  }

  Future<void> _activatePreview({bool auto = false}) async {
    final videoUrl = _cleanVideoUrl;
    if (videoUrl == null) return;

    if (auto) {
      _isAutoPlaying = true;
    }

    if (_controller != null && _isVideoReady) {
      if (!_controller!.value.isPlaying) {
        await _controller!.play();
      }
      return;
    }

    if (_isInitializing) return;

    setState(() {
      _isInitializing = true;
    });

    final controller = VideoPlayerController.networkUrl(Uri.parse(videoUrl));
    _controller = controller;

    try {
      await controller.initialize();
      if (!mounted || _controller != controller || !_isPreviewActive) {
        await controller.dispose();
        if (_controller == controller) _controller = null;
        return;
      }
      await controller.setLooping(true);
      await controller.setVolume(_isMuted ? 0.0 : 1.0);
      await controller.play();
      if (mounted && _controller == controller && _isPreviewActive) {
        setState(() {
          _isVideoReady = true;
          _isInitializing = false;
        });
      }
    } catch (_) {
      await controller.dispose();
      if (_controller == controller) _controller = null;
      if (mounted) {
        setState(() {
          _isInitializing = false;
          _isVideoReady = false;
          _isAutoPlaying = false;
        });
      }
    }
  }

  void _deactivatePreview() {
    _hoverDebounce?.cancel();
    final old = _controller;
    _controller = null;
    _isAutoPlaying = false;
    if (mounted && (_isVideoReady || _isInitializing)) {
      setState(() {
        _isVideoReady = false;
        _isInitializing = false;
      });
    }
    old?.dispose();
  }

  void _onMouseEnter() {
    if (_cleanVideoUrl == null) return;
    _hoverDebounce?.cancel();
    _hoverDebounce = Timer(const Duration(milliseconds: 90), () {
      if (!mounted) return;
      if (!_isHovering) {
        setState(() => _isHovering = true);
      }
      _activatePreview();
    });
  }

  void _onMouseExit() {
    _hoverDebounce?.cancel();
    if (_isHovering && mounted) {
      setState(() => _isHovering = false);
    } else {
      _isHovering = false;
    }
    if (!_isPreviewActive) {
      _deactivatePreview();
    }
  }

  void _onTouchHoldStart() {
    if (_cleanVideoUrl == null) return;
    if (!_isTouchHolding && mounted) {
      setState(() => _isTouchHolding = true);
    }
    _activatePreview();
  }

  void _onTouchHoldEnd() {
    if (_isTouchHolding && mounted) {
      setState(() => _isTouchHolding = false);
    } else {
      _isTouchHolding = false;
    }
    if (!_isPreviewActive) {
      _deactivatePreview();
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasVideo = _cleanVideoUrl != null;
    final showVideo = hasVideo &&
        _isVideoReady &&
        _controller != null &&
        _controller!.value.isInitialized;

    return VisibilityDetector(
      key: _visibilityKey,
      onVisibilityChanged: (info) {
        if (info.visibleFraction < 0.25 &&
            (_isPreviewActive || _controller != null)) {
          _isHovering = false;
          _isTouchHolding = false;
          _deactivatePreview();
        } else if (widget.autoPlay &&
            info.visibleFraction >= 0.45 &&
            hasVideo &&
            _controller == null &&
            !_isInitializing) {
          _activatePreview(auto: true);
        }
      },
      child: MouseRegion(
        onEnter: (_) => _onMouseEnter(),
        onExit: (_) => _onMouseExit(),
        child: RawGestureDetector(
          behavior: HitTestBehavior.translucent,
          gestures: <Type, GestureRecognizerFactory>{
            LongPressGestureRecognizer: GestureRecognizerFactoryWithHandlers<
                LongPressGestureRecognizer>(
              () => LongPressGestureRecognizer(
                  duration: const Duration(milliseconds: 220)),
              (LongPressGestureRecognizer instance) {
                instance.onLongPressStart = (_) => _onTouchHoldStart();
                instance.onLongPressEnd = (_) => _onTouchHoldEnd();
                instance.onLongPressCancel = _onTouchHoldEnd;
              },
            ),
          },
          child: Stack(
            fit: StackFit.expand,
            children: [
              CommonNetworkImage(
                imageUrl: _effectiveThumbnailUrl,
                fit: widget.fit,
                width: double.infinity,
                height: double.infinity,
                placeholderAsset: widget.placeholderAsset,
              ),
              if (showVideo)
                Positioned.fill(
                  child: FittedBox(
                    fit: widget.fit,
                    clipBehavior: Clip.hardEdge,
                    child: SizedBox(
                      width: _controller!.value.size.width > 0
                          ? _controller!.value.size.width
                          : 300,
                      height: _controller!.value.size.height > 0
                          ? _controller!.value.size.height
                          : 300,
                      child: VideoPlayer(_controller!),
                    ),
                  ),
                ),
              if (hasVideo && _isInitializing && _isPreviewActive && !showVideo)
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: Colors.black54,
                      shape: BoxShape.circle,
                    ),
                    child: const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    ),
                  ),
                )
              else if (hasVideo && widget.showPlayIcon && !showVideo)
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      color: Colors.black45,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.play_arrow_rounded,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                ),
              if (showVideo)
                Positioned(
                  top: 6,
                  left: 6,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _isMuted = !_isMuted;
                      });
                      _controller?.setVolume(_isMuted ? 0.0 : 1.0);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.75),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _isMuted
                                ? Icons.volume_off_rounded
                                : Icons.volume_up_rounded,
                            color: Colors.white,
                            size: 12,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            _isMuted ? 'Muted' : 'Sound On',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 9.5,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
