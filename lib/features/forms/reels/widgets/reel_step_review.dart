import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:locato/core/widgets/common_circle_avatar.dart';
import 'package:locato/core/widgets/common_network_image.dart';
import 'package:locato/features/forms/reels/reel_product_tagger_dialog.dart';

/// Step 3 Component: Product Tagging Card, Live 9:16 Real Feed Simulator with Video, Progress Timeline, Shop Logo, Caption & Demo Action Bar
class ReelStepReview extends StatelessWidget {
  final TaggedItem? taggedItem;
  final String? thumbnailUrl;
  final String? localThumbnailPath;
  final String? videoUrl;
  final String? localVideoPath;
  final String title;
  final String caption;
  final String shopName;
  final String? shopLogoUrl;
  final bool isSaving;
  final bool isEditMode;
  final VoidCallback onOpenTagger;
  final VoidCallback onSubmit;

  const ReelStepReview({
    super.key,
    required this.taggedItem,
    required this.thumbnailUrl,
    required this.localThumbnailPath,
    this.videoUrl,
    this.localVideoPath,
    required this.title,
    required this.caption,
    this.shopName = 'My Shop',
    this.shopLogoUrl,
    required this.isSaving,
    required this.isEditMode,
    required this.onOpenTagger,
    required this.onSubmit,
  });

  String? get _activeVideoSource =>
      (localVideoPath != null && localVideoPath!.isNotEmpty)
          ? localVideoPath
          : (videoUrl != null && videoUrl!.isNotEmpty ? videoUrl : null);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Tag Item Card
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.purple.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.purple.shade300),
            ),
            child: Row(
              children: [
                const Icon(Icons.sell_outlined, color: Colors.purple),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        taggedItem != null
                            ? 'Tagged: ${taggedItem!.name}'
                            : 'Tag Item to Reel (Optional)',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        taggedItem != null
                            ? '₹${taggedItem!.price} • Direct purchase chip active'
                            : 'Add a clickable product chip for nearby buyers.',
                        style:
                            const TextStyle(fontSize: 11, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: onOpenTagger,
                  child: Text(taggedItem != null ? 'Change' : 'Tag Item'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Title
          Text(
            'Live Feed Simulator (Exact Customer View)',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Displays Cover Thumbnail by default. Hover or tap to test video playback.',
            style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 12),

          // Real Reel Simulator 9:16 Player Box
          Center(
            child: Container(
              width: 250,
              height: 420,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.purple.shade400, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.purple.withValues(alpha: 0.2),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Video Player & Cover Thumbnail Hover View
                    _RealReelSimView(
                      videoSource: _activeVideoSource,
                      thumbnailUrl: thumbnailUrl,
                      localThumbnailPath: localThumbnailPath,
                    ),

                    // Gradient Overlay for Legibility
                    Positioned.fill(
                      child: IgnorePointer(
                        child: Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.transparent,
                                Colors.black26,
                                Colors.black87,
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              stops: [0.3, 0.6, 1.0],
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Right Side Demo Reel Action Bar (Likes, Comments, Shares)
                    const Positioned(
                      right: 10,
                      bottom: 80,
                      child: _DemoActionBar(),
                    ),

                    // Floating Tagged Product Purchase Chip
                    if (taggedItem != null)
                      Positioned(
                        left: 12,
                        bottom: 95,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 4,
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.shopping_bag,
                                  size: 14, color: Colors.orange),
                              const SizedBox(width: 4),
                              Text(
                                taggedItem!.name,
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                '₹${taggedItem!.price}',
                                style: const TextStyle(
                                  fontSize: 10,
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                    // Bottom Left: Shop Avatar + Shop Name + Title & Caption
                    Positioned(
                      left: 12,
                      bottom: 12,
                      right: 50,
                      child: IgnorePointer(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CommonCircleAvatar(
                                  shopLogoUrl,
                                  radius: 14,
                                  placeholderAsset:
                                      'assets/images/default_logo.png',
                                ),
                                const SizedBox(width: 8),
                                Flexible(
                                  child: Text(
                                    shopName,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                const Icon(Icons.verified,
                                    size: 13, color: Colors.orange),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              title.isNotEmpty ? title : 'Reel Title',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              caption.isNotEmpty ? caption : 'Caption text...',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Action Submit Button
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange.shade800,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: isSaving ? null : onSubmit,
              icon: isSaving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : const Icon(Icons.send),
              label: Text(
                isSaving
                    ? 'Publishing Reel...'
                    : (isEditMode ? 'Update Reel' : 'Publish Reel Now'),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Simulated Viewfinder for Real Reel Player in Step 3 with Hover/Tap to Play
class _RealReelSimView extends StatefulWidget {
  final String? videoSource;
  final String? thumbnailUrl;
  final String? localThumbnailPath;

  const _RealReelSimView({
    this.videoSource,
    this.thumbnailUrl,
    this.localThumbnailPath,
  });

  @override
  State<_RealReelSimView> createState() => _RealReelSimViewState();
}

class _RealReelSimViewState extends State<_RealReelSimView> {
  VideoPlayerController? _controller;
  bool _isInitialized = false;
  bool _isHovering = false;
  bool _isDisposed = false;

  @override
  void initState() {
    super.initState();
    if (widget.videoSource != null && widget.videoSource!.isNotEmpty) {
      _initVideo();
    }
  }

  @override
  void didUpdateWidget(covariant _RealReelSimView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.videoSource != widget.videoSource) {
      if (widget.videoSource != null && widget.videoSource!.isNotEmpty) {
        _initVideo();
      }
    }
  }

  Future<void> _initVideo() async {
    final oldController = _controller;
    _controller = null;
    if (mounted) {
      setState(() {
        _isInitialized = false;
      });
    }
    await oldController?.dispose();

    if (_isDisposed ||
        widget.videoSource == null ||
        widget.videoSource!.isEmpty) return;

    final src = widget.videoSource!;
    final isNetwork = kIsWeb || src.startsWith('http');
    final controller = isNetwork
        ? VideoPlayerController.networkUrl(Uri.parse(src))
        : VideoPlayerController.file(File(src));

    try {
      await controller.initialize();
      if (_isDisposed) {
        await controller.dispose();
        return;
      }
      await controller.setLooping(true);

      if (mounted) {
        setState(() {
          _controller = controller;
          _isInitialized = true;
        });

        if (_isHovering) {
          controller.play();
        }
      }
    } catch (e) {
      debugPrint('⚠️ RealReelSimView initialization error: $e');
    }
  }

  void _onHoverStart() {
    if (_isDisposed) return;
    setState(() {
      _isHovering = true;
    });
    if (_isInitialized &&
        _controller != null &&
        _controller!.value.isInitialized) {
      try {
        _controller!.play();
      } catch (e) {
        debugPrint('⚠️ Error playing video on hover start: $e');
      }
    }
  }

  void _onHoverEnd() {
    if (_isDisposed) return;
    setState(() {
      _isHovering = false;
    });
    if (_isInitialized &&
        _controller != null &&
        _controller!.value.isInitialized) {
      try {
        _controller!.pause();
      } catch (e) {
        debugPrint('⚠️ Error pausing video on hover end: $e');
      }
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    _controller?.dispose();
    _controller = null;
    super.dispose();
  }

  String _formatDuration(Duration duration) {
    final mins = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final secs = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  Widget _buildCoverWidget() {
    final hasCoverUrl =
        widget.thumbnailUrl != null && widget.thumbnailUrl!.isNotEmpty;
    final hasLocalCover = widget.localThumbnailPath != null &&
        widget.localThumbnailPath!.isNotEmpty;

    if (hasCoverUrl) {
      return CommonNetworkImage(
          imageUrl: widget.thumbnailUrl, fit: BoxFit.cover);
    }
    if (hasLocalCover) {
      return kIsWeb
          ? Image.network(widget.localThumbnailPath!, fit: BoxFit.cover)
          : Image.file(File(widget.localThumbnailPath!), fit: BoxFit.cover);
    }

    return Container(
      color: Colors.grey.shade900,
      child: const Center(
        child: Icon(Icons.movie_creation_outlined,
            size: 48, color: Colors.white38),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool showVideo = _isInitialized && _controller != null && _isHovering;

    return MouseRegion(
      onEnter: (_) => _onHoverStart(),
      onExit: (_) => _onHoverEnd(),
      child: GestureDetector(
        onTap: () {
          if (_isHovering) {
            _onHoverEnd();
          } else {
            _onHoverStart();
          }
        },
        child: Stack(
          fit: StackFit.expand,
          children: [
            // 1. BASE LAYER: Always render Cover Thumbnail (Guarantees NO BLACK SCREEN EVER!)
            _buildCoverWidget(),

            // 2. VIDEO LAYER: Mounted when initialized, smooth opacity transition when hovering
            if (_isInitialized && _controller != null)
              AnimatedOpacity(
                opacity: showVideo ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 250),
                child: FittedBox(
                  fit: BoxFit.cover,
                  clipBehavior: Clip.hardEdge,
                  child: SizedBox(
                    width: _controller!.value.size.width,
                    height: _controller!.value.size.height,
                    child: VideoPlayer(_controller!),
                  ),
                ),
              ),

            // 3. Hover or Tap Badge (When not playing)
            if (!showVideo)
              Positioned(
                top: 10,
                left: 10,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.65),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white30),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.play_arrow_rounded,
                          color: Colors.amber, size: 14),
                      SizedBox(width: 4),
                      Text(
                        'Hover or Tap to Preview Video',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            // 4. Live Progress Scrubber Line (When Video is Playing on Hover)
            if (showVideo && _controller != null)
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: SizedBox(
                  height: 3,
                  child: VideoProgressIndicator(
                    _controller!,
                    allowScrubbing: true,
                    colors: const VideoProgressColors(
                      playedColor: Colors.orangeAccent,
                      bufferedColor: Colors.white30,
                      backgroundColor: Colors.white12,
                    ),
                  ),
                ),
              ),

            // 5. Live Timestamp Tag at Top Left (When Video is Playing on Hover)
            if (showVideo && _controller != null)
              Positioned(
                left: 8,
                top: 8,
                child: ValueListenableBuilder(
                  valueListenable: _controller!,
                  builder: (context, VideoPlayerValue val, _) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.black45,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        '${_formatDuration(val.position)} / ${_formatDuration(val.duration)}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Right Side Demo Reel Action Bar (Like, Comment, Share)
class _DemoActionBar extends StatefulWidget {
  const _DemoActionBar();

  @override
  State<_DemoActionBar> createState() => _DemoActionBarState();
}

class _DemoActionBarState extends State<_DemoActionBar> {
  bool _isLiked = false;
  int _likeCount = 124;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Like Button
        GestureDetector(
          onTap: () {
            setState(() {
              _isLiked = !_isLiked;
              _likeCount += _isLiked ? 1 : -1;
            });
          },
          child: Column(
            children: [
              Icon(
                _isLiked ? Icons.favorite : Icons.favorite_border,
                color: _isLiked ? Colors.red : Colors.white,
                size: 24,
              ),
              const SizedBox(height: 2),
              Text(
                '$_likeCount',
                style: const TextStyle(color: Colors.white, fontSize: 10),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Comment Button
        Column(
          children: const [
            Icon(Icons.chat_bubble_outline_rounded,
                color: Colors.white, size: 22),
            SizedBox(height: 2),
            Text('18', style: TextStyle(color: Colors.white, fontSize: 10)),
          ],
        ),
        const SizedBox(height: 14),

        // Share Button
        Column(
          children: const [
            Icon(Icons.near_me_outlined, color: Colors.white, size: 22),
            SizedBox(height: 2),
            Text('Share', style: TextStyle(color: Colors.white, fontSize: 9)),
          ],
        ),
      ],
    );
  }
}
