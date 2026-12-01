import 'package:flutter/material.dart';
import 'package:locato/l10n/app_localizations.dart';
import 'package:video_player/video_player.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:locato/features/reels/domain/entities/reel.dart';

class VideoFeedWidget extends StatefulWidget {
  final Reel reel;
  final bool isVisible;

  const VideoFeedWidget({
    super.key,
    required this.reel,
    this.isVisible = false,
  });

  @override
  State<VideoFeedWidget> createState() => _VideoFeedWidgetState();
}

class _VideoFeedWidgetState extends State<VideoFeedWidget> with WidgetsBindingObserver {
  late VideoPlayerController _controller;
  bool _initialized = false;
  String? _error;
  bool _isScreenVisible = true;
  bool _isAppActive = true;
  bool _userPausedManually = false;

  bool _controllerInitialized = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_controllerInitialized) {
      _initializeController();
      _controllerInitialized = true;
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    final isAppActive = state == AppLifecycleState.resumed;
    if (_isAppActive != isAppActive) {
      setState(() {
        _isAppActive = isAppActive;
      });
      _handlePlayback();
    }
  }

  void _initializeController() {
    final l10n = AppLocalizations.of(context)!;
    if (widget.reel.videoUrl == null || widget.reel.videoUrl!.isEmpty) {
      setState(() => _error = l10n.somethingWentWrong);
      return;
    }

    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.reel.videoUrl!))
      ..initialize().then((_) {
        if (mounted) {
          setState(() {
            _initialized = true;
            _error = null;
          });
          _controller.setLooping(true);
          _handlePlayback();
        }
      }).catchError((error) {
        if (mounted) {
          setState(() {
            _error = l10n.errorConnection;
            _initialized = false;
          });
        }
      });
  }

  void _handlePlayback() {
    if (!_initialized) return;

    // Play ONLY if the tab is active, screen is visible, app is active, AND user didn't manually pause
    if (widget.isVisible && _isScreenVisible && _isAppActive && !_userPausedManually) {
      if (!_controller.value.isPlaying) {
        _controller.play();
      }
    } else {
      if (_controller.value.isPlaying) {
        _controller.pause();
      }
    }
  }

  @override
  void didUpdateWidget(VideoFeedWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Reset manual pause state if the visible reel changes
    if (oldWidget.reel.id != widget.reel.id) {
      _userPausedManually = false;
    }

    _handlePlayback();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    if (!_initialized) return;

    setState(() {
      if (_controller.value.isPlaying) {
        _userPausedManually = true;
        _controller.pause();
      } else {
        _userPausedManually = false;
        _controller.play();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key('reel-${widget.reel.id}'),
      onVisibilityChanged: (info) {
        if (!mounted) return;
        final isVisible = info.visibleFraction > 0.5;
        if (_isScreenVisible != isVisible) {
          setState(() {
            _isScreenVisible = isVisible;
          });
          _handlePlayback();
        }
      },
      child: Container(
        color: Colors.black,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _togglePlayPause,
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (_initialized)
                SizedBox.expand(
                  child: FittedBox(
                    fit: BoxFit.cover,
                    child: SizedBox(
                      width: _controller.value.size.width,
                      height: _controller.value.size.height,
                      child: VideoPlayer(_controller),
                    ),
                  ),
                ),
              if (_error != null)
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline, color: Colors.white54, size: 50),
                      const SizedBox(height: 10),
                      Text(
                        _error!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            _error = null;
                            _initialized = false;
                          });
                          _initializeController();
                        },
                        child: Text(AppLocalizations.of(context)!.retry),
                      )
                    ],
                  ),
                )
              else if (!_initialized)
                const Center(child: CircularProgressIndicator(color: Colors.white)),

              // Pause / Play Indicator Overlay on Tap
              if (_initialized && !_controller.value.isPlaying && _error == null)
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: 1.0,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.5),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.play_arrow_rounded,
                      size: 64,
                      color: Colors.white,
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
