import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:locato/core/widgets/common_circle_avatar.dart';
import 'package:locato/core/widgets/common_network_image.dart';

/// Step 3 Component: Service Name, Description & Live Customer Booking Card Simulator
class ServiceStepReview extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController descController;
  final String price;
  final String duration;
  final String orderType;
  final String suggestion;
  final String badges;
  final String? thumbnailUrl;
  final String? localThumbnailPath;
  final String? videoUrl;
  final String? localVideoPath;
  final String shopName;
  final String? shopLogoUrl;
  final bool isSaving;
  final bool isEditMode;
  final VoidCallback onBackStep;
  final VoidCallback onSubmit;

  const ServiceStepReview({
    super.key,
    required this.nameController,
    required this.descController,
    required this.price,
    required this.duration,
    required this.orderType,
    required this.suggestion,
    required this.badges,
    required this.thumbnailUrl,
    required this.localThumbnailPath,
    required this.videoUrl,
    required this.localVideoPath,
    this.shopName = 'My Shop',
    this.shopLogoUrl,
    required this.isSaving,
    required this.isEditMode,
    required this.onBackStep,
    required this.onSubmit,
  });

  String? get _activeVideoSource =>
      (localVideoPath != null && localVideoPath!.isNotEmpty)
          ? localVideoPath
          : (videoUrl != null && videoUrl!.isNotEmpty ? videoUrl : null);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final serviceName = nameController.text.trim();
    final serviceDesc = descController.text.trim();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Service Title/Name Input
          TextFormField(
            controller: nameController,
            maxLength: 150,
            decoration: const InputDecoration(
              labelText: 'Service Title / Name *',
              hintText: 'e.g. AC Repair & Deep Cleaning...',
              prefixIcon: Icon(Icons.build_circle_outlined),
              border: OutlineInputBorder(),
            ),
            validator: (v) => (v == null || v.trim().length < 2)
                ? 'Service name must be at least 2 characters'
                : null,
          ),
          const SizedBox(height: 12),

          // Service Detailed Description Input
          TextFormField(
            controller: descController,
            maxLines: 4,
            decoration: const InputDecoration(
              labelText: 'Service Description *',
              hintText: 'Describe what is included in this service...',
              prefixIcon: Icon(Icons.notes_rounded),
              border: OutlineInputBorder(),
            ),
            validator: (v) => (v == null || v.trim().isEmpty)
                ? 'Service description is required'
                : null,
          ),
          const SizedBox(height: 20),

          // Live Customer Service Card Simulator Title
          Text(
            'Live Customer Service Card Simulator',
            style: theme.textTheme.titleSmall
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            'This is how your Service card will render on customer feeds in Dhondoo To.',
            style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 12),

          // Customer Feed Service Card Card Container
          Center(
            child: Container(
              width: 280,
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.teal.shade300, width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.teal.withValues(alpha: 0.1),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Media Player Viewfinder (Hover/Tap to Play Video)
                  SizedBox(
                    height: 160,
                    child: _SimServiceMediaView(
                      videoSource: _activeVideoSource,
                      thumbnailUrl: thumbnailUrl,
                      localThumbnailPath: localThumbnailPath,
                    ),
                  ),

                  // Card Content Details
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Shop Header Bar
                        Row(
                          children: [
                            CommonCircleAvatar(shopLogoUrl,
                                radius: 11,
                                placeholderAsset:
                                    'assets/images/default_logo.png'),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                shopName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 11),
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Icon(Icons.verified,
                                size: 12, color: Colors.teal),
                          ],
                        ),
                        const SizedBox(height: 8),

                        // Title & Badges
                        Text(
                          serviceName.isNotEmpty
                              ? serviceName
                              : 'Service Title Name',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          serviceDesc.isNotEmpty
                              ? serviceDesc
                              : 'Service detailed description will appear here...',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontSize: 11, color: Colors.grey.shade600),
                        ),
                        const SizedBox(height: 10),

                        // Pricing & Duration Chips
                        Row(
                          children: [
                            Text(
                              '₹${price.isNotEmpty ? price : '0'}',
                              style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.teal),
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: Colors.teal.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.timer_outlined,
                                      size: 12, color: Colors.teal),
                                  const SizedBox(width: 3),
                                  Text(duration,
                                      style: const TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.teal)),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),

                        // Simulated "Book Service" Button
                        SizedBox(
                          width: double.infinity,
                          height: 36,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.teal,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10)),
                            ),
                            onPressed: () {},
                            icon: const Icon(Icons.calendar_today_rounded,
                                size: 14),
                            label: const Text('Book Service Now',
                                style: TextStyle(
                                    fontSize: 12, fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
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
                    borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: isSaving ? null : onSubmit,
              icon: isSaving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white)),
                    )
                  : const Icon(Icons.send),
              label: Text(
                isSaving
                    ? 'Publishing Service...'
                    : (isEditMode ? 'Update Service' : 'Publish Service Now'),
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Simulated Media Viewfinder for Service Card with Hover/Tap to Play Video
class _SimServiceMediaView extends StatefulWidget {
  final String? videoSource;
  final String? thumbnailUrl;
  final String? localThumbnailPath;

  const _SimServiceMediaView({
    this.videoSource,
    this.thumbnailUrl,
    this.localThumbnailPath,
  });

  @override
  State<_SimServiceMediaView> createState() => _SimServiceMediaViewState();
}

class _SimServiceMediaViewState extends State<_SimServiceMediaView> {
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
  void didUpdateWidget(covariant _SimServiceMediaView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.videoSource != widget.videoSource) {
      if (widget.videoSource != null && widget.videoSource!.isNotEmpty) {
        _initVideo();
      }
    }
  }

  Future<void> _initVideo() async {
    final old = _controller;
    _controller = null;
    if (mounted) setState(() => _isInitialized = false);
    await old?.dispose();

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

        if (_isHovering) controller.play();
      }
    } catch (e) {
      debugPrint('⚠️ SimServiceMediaView initialization error: $e');
    }
  }

  void _onHoverStart() {
    if (_isDisposed) return;
    setState(() => _isHovering = true);
    if (_isInitialized &&
        _controller != null &&
        _controller!.value.isInitialized) {
      try {
        _controller!.play();
      } catch (_) {}
    }
  }

  void _onHoverEnd() {
    if (_isDisposed) return;
    setState(() => _isHovering = false);
    if (_isInitialized &&
        _controller != null &&
        _controller!.value.isInitialized) {
      try {
        _controller!.pause();
      } catch (_) {}
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    _controller?.dispose();
    _controller = null;
    super.dispose();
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
        child:
            Icon(Icons.build_circle_outlined, size: 40, color: Colors.white38),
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
            // 1. BASE LAYER: Always render Cover Thumbnail (NO BLACK SCREEN EVER!)
            _buildCoverWidget(),

            // 2. VIDEO LAYER: Mounted when initialized, smooth opacity transition on hover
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
                top: 8,
                left: 8,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.65),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.play_arrow_rounded,
                          color: Colors.tealAccent, size: 12),
                      SizedBox(width: 3),
                      Text('Hover to Preview Video',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 9,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),

            // 4. Progress Line Indicator (When video is playing)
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
                      playedColor: Colors.tealAccent,
                      bufferedColor: Colors.white30,
                      backgroundColor: Colors.white12,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
