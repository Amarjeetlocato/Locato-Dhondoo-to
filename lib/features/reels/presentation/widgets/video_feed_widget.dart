import 'package:flutter/material.dart';
import 'package:locato/features/reels/domain/entities/reel.dart';
import 'package:locato/l10n/app_localizations.dart';
import 'package:video_player/video_player.dart';
import 'package:visibility_detector/visibility_detector.dart';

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

class _VideoFeedWidgetState extends State<VideoFeedWidget>
    with WidgetsBindingObserver {
  VideoPlayerController? _controller;
  bool _initialized = false;
  String? _error;
  bool _isScreenVisible = true;
  bool _isAppActive = true;
  bool _userPausedManually = false;
  bool _isMuted = false;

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

    try {
      final controller =
          VideoPlayerController.networkUrl(Uri.parse(widget.reel.videoUrl!));
      _controller = controller;
      controller.initialize().then((_) {
        if (mounted && _controller == controller) {
          setState(() {
            _initialized = true;
            _error = null;
          });
          controller.setLooping(true);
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
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = l10n.errorConnection;
          _initialized = false;
        });
      }
    }
  }

  void _handlePlayback() {
    final ctrl = _controller;
    if (!_initialized || ctrl == null) return;

    // Play ONLY if the tab is active, screen is visible, app is active, AND user didn't manually pause
    if (widget.isVisible &&
        _isScreenVisible &&
        _isAppActive &&
        !_userPausedManually) {
      if (!ctrl.value.isPlaying) {
        ctrl.play();
      }
    } else {
      if (ctrl.value.isPlaying) {
        ctrl.pause();
      }
    }
  }

  @override
  void didUpdateWidget(VideoFeedWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.reel.id != widget.reel.id) {
      _userPausedManually = false;
    }

    _handlePlayback();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    final ctrl = _controller;
    if (!_initialized || ctrl == null) return;

    setState(() {
      if (ctrl.value.isPlaying) {
        _userPausedManually = true;
        ctrl.pause();
      } else {
        _userPausedManually = false;
        ctrl.play();
      }
    });
  }

  void _toggleMute() {
    final ctrl = _controller;
    if (!_initialized || ctrl == null) return;

    setState(() {
      _isMuted = !_isMuted;
      ctrl.setVolume(_isMuted ? 0.0 : 1.0);
    });
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = _controller;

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
              if (_initialized && ctrl != null)
                SizedBox.expand(
                  child: FittedBox(
                    fit: BoxFit.cover,
                    child: SizedBox(
                      width: ctrl.value.size.width,
                      height: ctrl.value.size.height,
                      child: VideoPlayer(ctrl),
                    ),
                  ),
                ),
              if (_error != null)
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline,
                          color: Colors.white54, size: 50),
                      const SizedBox(height: 10),
                      Text(
                        _error!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 14),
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
                const Center(
                    child: CircularProgressIndicator(color: Colors.white)),

              // Pause / Play Indicator Overlay on Tap
              if (_initialized &&
                  ctrl != null &&
                  !ctrl.value.isPlaying &&
                  _error == null)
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

              // Mute / Unmute Button
              if (_initialized && ctrl != null && _error == null)
                Positioned(
                  top: MediaQuery.of(context).padding.top + 56,
                  right: 16,
                  child: GestureDetector(
                    onTap: _toggleMute,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.5),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white24, width: 1),
                      ),
                      child: Icon(
                        _isMuted
                            ? Icons.volume_off_rounded
                            : Icons.volume_up_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ),

              // Video Controller & Scrubber Bar
              if (_initialized && ctrl != null && _error == null)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: ValueListenableBuilder<VideoPlayerValue>(
                    valueListenable: ctrl,
                    builder: (context, value, child) {
                      return Container(
                        padding: const EdgeInsets.only(top: 8),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withValues(alpha: 0.7),
                            ],
                          ),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 2),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      GestureDetector(
                                        onTap: _togglePlayPause,
                                        child: Icon(
                                          value.isPlaying
                                              ? Icons.pause_rounded
                                              : Icons.play_arrow_rounded,
                                          color: Colors.white,
                                          size: 22,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        '${_formatDuration(value.position)} / ${_formatDuration(value.duration)}',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                          shadows: [
                                            Shadow(
                                                color: Colors.black,
                                                blurRadius: 4)
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                            SizedBox(
                              height: 8,
                              child: VideoProgressIndicator(
                                ctrl,
                                allowScrubbing: true,
                                padding: EdgeInsets.zero,
                                colors: VideoProgressColors(
                                  playedColor:
                                      Theme.of(context).colorScheme.primary,
                                  bufferedColor: Colors.white30,
                                  backgroundColor: Colors.white12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
