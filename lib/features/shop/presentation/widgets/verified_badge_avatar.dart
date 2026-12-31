import 'dart:io';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:locato/core/widgets/common_circle_avatar.dart';
import 'package:locato/features/business_verification/presentation/controllers/verification_controller.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:video_player/video_player.dart';

class VerifiedBadgeAvatar extends ConsumerWidget {
  final String? logoUrl;
  final double radius;
  final bool? isVerified;
  final String? verificationVideoUrl;
  final String? shopName;
  final VoidCallback? onLogoTap;
  final String? shopId;
  final bool showBadge;
  final bool hasActiveStatus;
  final String? dailyStatus;

  const VerifiedBadgeAvatar({
    super.key,
    this.logoUrl,
    this.radius = 40.0,
    this.isVerified,
    this.verificationVideoUrl,
    this.shopName,
    this.onLogoTap,
    this.shopId,
    this.showBadge = true,
    this.hasActiveStatus = false,
    this.dailyStatus,
  });

  Future<void> _showVerificationVideoDialog(
    BuildContext context,
    WidgetRef ref,
    String? videoUrl,
    String name,
    bool verified,
  ) async {
    String? resolvedVideoUrl = videoUrl;

    if ((resolvedVideoUrl == null || resolvedVideoUrl.trim().isEmpty) &&
        shopId != null &&
        shopId!.isNotEmpty) {
      try {
        final verif = await ref
            .read(verificationRepositoryProvider)
            .getVerification(shopId!);
        if (verif != null &&
            verif.verificationVideoUrl != null &&
            verif.verificationVideoUrl!.isNotEmpty) {
          resolvedVideoUrl = verif.verificationVideoUrl;
        }
      } catch (_) {}
    }

    if (resolvedVideoUrl == null || resolvedVideoUrl.trim().isEmpty) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              verified
                  ? 'Official Verified Merchant ✓'
                  : 'Business Verification Pending',
            ),
          ),
        );
      }
      return;
    }

    if (context.mounted) {
      showDialog(
        context: context,
        builder: (dialogContext) => VerificationVideoModal(
          videoUrl: resolvedVideoUrl!,
          shopName: name,
        ),
      );
    }
  }

  // ignore: unused_element
  void _showDailyStatusBottomSheet(
      BuildContext context, String name, String statusText, String? logo) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Row(
                children: [
                  CommonCircleAvatar(logo, radius: 24),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(name,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16)),
                        const Row(
                          children: [
                            Icon(Icons.bolt, color: Colors.orange, size: 14),
                            SizedBox(width: 4),
                            Text('Active Daily Status / Location Update',
                                style: TextStyle(
                                    fontSize: 12, color: Colors.grey)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Theme.of(context)
                      .colorScheme
                      .primary
                      .withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                      color: Theme.of(context)
                          .colorScheme
                          .primary
                          .withValues(alpha: 0.2)),
                ),
                child: Text(
                  statusText,
                  style: const TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () => Navigator.pop(ctx),
                icon: const Icon(Icons.check),
                label: const Text('Got it'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    bool verified = isVerified ?? false;
    String? resolvedVideo = verificationVideoUrl;
    String? resolvedLogo = logoUrl;
    String resolvedName = shopName ?? 'Verified Business';

    if (shopId != null && shopId!.isNotEmpty) {
      final shopAsync = ref.watch(shopDetailControllerProvider(shopId!));
      if (shopAsync.hasValue && shopAsync.value != null) {
        final data = shopAsync.value!;
        if (!verified &&
            (data['isVerified'] == true ||
                data['verified'] == true ||
                data['verificationStatus']?.toString().toUpperCase() ==
                    'VERIFICATION_APPROVED' ||
                data['verificationStatus']?.toString().toUpperCase() ==
                    'APPROVED')) {
          verified = true;
        }
        resolvedVideo ??= data['verificationVideoUrl']?.toString();
        if (resolvedLogo == null ||
            resolvedLogo.isEmpty ||
            resolvedLogo == 'null') {
          resolvedLogo = data['businessLogoUrl']?.toString() ??
              data['logoUrl']?.toString() ??
              data['imageUrl']?.toString() ??
              data['logo']?.toString() ??
              data['avatarUrl']?.toString() ??
              data['customerLogo']?.toString() ??
              data['shopLogo']?.toString();
        }
        if (shopName == null || shopName!.isEmpty) {
          resolvedName =
              (data['shopName'] ?? data['name'] ?? 'Verified Business')
                  .toString();
        }
      }

      if (resolvedLogo == null ||
          resolvedLogo.isEmpty ||
          resolvedLogo == 'null') {
        final profileAsync = ref.watch(resolvedShopProfileProvider(shopId!));
        if (profileAsync.hasValue && profileAsync.value != null) {
          final profData = profileAsync.value!;
          resolvedLogo = profData['logoUrl']?.toString() ??
              profData['image']?.toString() ??
              profData['logo']?.toString() ??
              profData['avatarUrl']?.toString() ??
              profData['imageUrl']?.toString();
        }
      }
    }

    final badgeSize = (radius * 0.55).clamp(11.0, 26.0);
    final badgeOffset = radius < 20 ? -1.0 : -2.0;

    Widget avatarWidget = CommonCircleAvatar(resolvedLogo, radius: radius);

    avatarWidget = GestureDetector(
      onTap: onLogoTap,
      child: avatarWidget,
    );

    return Stack(
      clipBehavior: Clip.none,
      children: [
        avatarWidget,
        if (showBadge && verified)
          Positioned(
            right: badgeOffset,
            bottom: badgeOffset,
            child: GestureDetector(
              onTap: () => _showVerificationVideoDialog(
                  context, ref, resolvedVideo, resolvedName, verified),
              child: Container(
                padding: EdgeInsets.all((radius * 0.05).clamp(1.5, 3.0)),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.verified,
                  color: Colors.blue.shade700,
                  size: badgeSize,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class AnimatedStatusRing extends StatefulWidget {
  final Widget child;
  final double radius;
  final bool hasActiveStatus;
  final VoidCallback? onTap;

  const AnimatedStatusRing({
    super.key,
    required this.child,
    required this.radius,
    this.hasActiveStatus = false,
    this.onTap,
  });

  @override
  State<AnimatedStatusRing> createState() => _AnimatedStatusRingState();
}

class _AnimatedStatusRingState extends State<AnimatedStatusRing>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );
    if (widget.hasActiveStatus) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant AnimatedStatusRing oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.hasActiveStatus && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!widget.hasActiveStatus && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.hasActiveStatus) {
      return GestureDetector(onTap: widget.onTap, child: widget.child);
    }

    final theme = Theme.of(context);
    final primaryColor = Colors.orange.shade700;
    final secondaryColor = theme.colorScheme.primary;

    return GestureDetector(
      onTap: widget.onTap,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return CustomPaint(
            painter: AnimatedStatusRingPainter(
              animationValue: _controller.value,
              primaryColor: primaryColor,
              secondaryColor: secondaryColor,
            ),
            child: Padding(
              padding: const EdgeInsets.all(3.0),
              child: widget.child,
            ),
          );
        },
      ),
    );
  }
}

class AnimatedStatusRingPainter extends CustomPainter {
  final double animationValue;
  final Color primaryColor;
  final Color secondaryColor;

  AnimatedStatusRingPainter({
    required this.animationValue,
    required this.primaryColor,
    required this.secondaryColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width / 2) - 1.5;

    final sweepAngle = (math.pi * 0.7) +
        (math.pi * 0.6 * math.sin(animationValue * math.pi * 2));
    final startAngle = (animationValue * math.pi * 2);

    final rect = Rect.fromCircle(center: center, radius: radius);
    final paint = Paint()
      ..shader = SweepGradient(
        colors: [primaryColor, secondaryColor, primaryColor],
        stops: const [0.0, 0.5, 1.0],
        transform: GradientRotation(startAngle),
      ).createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(rect, startAngle, sweepAngle, false, paint);
  }

  @override
  bool shouldRepaint(covariant AnimatedStatusRingPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue;
  }
}

class VerificationVideoModal extends StatefulWidget {
  final String videoUrl;
  final String shopName;

  const VerificationVideoModal({
    super.key,
    required this.videoUrl,
    required this.shopName,
  });

  @override
  State<VerificationVideoModal> createState() => _VerificationVideoModalState();
}

class _VerificationVideoModalState extends State<VerificationVideoModal> {
  VideoPlayerController? _controller;
  bool _isInitialized = false;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _initPlayer();
  }

  void _initPlayer() {
    try {
      final controller = widget.videoUrl.startsWith('http')
          ? VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))
          : VideoPlayerController.file(File(widget.videoUrl));
      _controller = controller;

      controller.initialize().then((_) {
        if (mounted && _controller == controller) {
          setState(() => _isInitialized = true);
          controller.play();
          controller.setLooping(true);
        }
      }).catchError((err) {
        if (mounted) setState(() => _hasError = true);
      });
    } catch (_) {
      if (mounted) setState(() => _hasError = true);
    }
  }

  @override
  void dispose() {
    try {
      _controller?.pause();
      _controller?.dispose();
    } catch (_) {}
    super.dispose();
  }

  Future<void> _closeModal() async {
    if (mounted) {
      setState(() => _isInitialized = false);
    }
    try {
      await _controller?.pause();
    } catch (_) {}
    if (mounted) {
      Navigator.of(context, rootNavigator: true).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        try {
          _controller?.pause();
        } catch (_) {}
      },
      child: Dialog(
        backgroundColor: Colors.grey[900],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
                child: Row(
                  children: [
                    Icon(Icons.verified, color: Colors.blue.shade400, size: 24),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.shopName,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const Text(
                            'Official Premises Verification Video',
                            style:
                                TextStyle(color: Colors.white70, fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white70),
                      onPressed: _closeModal,
                    ),
                  ],
                ),
              ),
              const Divider(color: Colors.white12, height: 1),

              // Video Container
              Container(
                height: 320,
                color: Colors.black,
                child: _hasError
                    ? const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.error_outline,
                                color: Colors.red, size: 40),
                            SizedBox(height: 8),
                            Text('Failed to play verification video',
                                style: TextStyle(color: Colors.white70)),
                          ],
                        ),
                      )
                    : (_isInitialized && _controller != null
                        ? Stack(
                            alignment: Alignment.center,
                            children: [
                              AspectRatio(
                                aspectRatio: _controller!.value.aspectRatio > 0
                                    ? _controller!.value.aspectRatio
                                    : 9 / 16,
                                child: VideoPlayer(_controller!),
                              ),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _controller!.value.isPlaying
                                        ? _controller!.pause()
                                        : _controller!.play();
                                  });
                                },
                                child: CircleAvatar(
                                  radius: 26,
                                  backgroundColor: Colors.black45,
                                  child: Icon(
                                    _controller!.value.isPlaying
                                        ? Icons.pause
                                        : Icons.play_arrow,
                                    color: Colors.white,
                                    size: 30,
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 8,
                                left: 12,
                                right: 12,
                                child: VideoProgressIndicator(
                                  _controller!,
                                  allowScrubbing: true,
                                  colors: const VideoProgressColors(
                                    playedColor: Colors.blue,
                                    bufferedColor: Colors.white30,
                                    backgroundColor: Colors.white12,
                                  ),
                                ),
                              ),
                            ],
                          )
                        : const Center(
                            child:
                                CircularProgressIndicator(color: Colors.blue))),
              ),

              // Footer
              Container(
                padding: const EdgeInsets.all(12),
                color: Colors.grey[850],
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.check_circle, color: Colors.green, size: 16),
                    SizedBox(width: 6),
                    Text(
                      'Verified Physical Premises & Merchant Identity',
                      style: TextStyle(
                          color: Colors.white70,
                          fontSize: 11,
                          fontWeight: FontWeight.bold),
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
