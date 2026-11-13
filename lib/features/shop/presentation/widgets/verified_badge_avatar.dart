import 'dart:io';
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
  });

  Future<void> _showVerificationVideoDialog(
    BuildContext context,
    WidgetRef ref,
    String? videoUrl,
    String name,
    bool verified,
  ) async {
    String? resolvedVideoUrl = videoUrl;

    if ((resolvedVideoUrl == null || resolvedVideoUrl.trim().isEmpty) && shopId != null && shopId!.isNotEmpty) {
      try {
        final verif = await ref.read(verificationRepositoryProvider).getVerification(shopId!);
        if (verif != null && verif.verificationVideoUrl != null && verif.verificationVideoUrl!.isNotEmpty) {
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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    bool verified = isVerified ?? false;
    String? resolvedVideo = verificationVideoUrl;
    String? resolvedLogo = logoUrl;
    String resolvedName = shopName ?? 'Verified Business';

    if (shopId != null && shopId!.isNotEmpty) {
      if (isVerified == null || !verified) {
        final shopAsync = ref.watch(shopDetailControllerProvider(shopId!));
        if (shopAsync.hasValue && shopAsync.value != null) {
          final data = shopAsync.value!;
          if (data['isVerified'] == true ||
              data['verified'] == true ||
              data['verificationStatus']?.toString().toUpperCase() == 'VERIFICATION_APPROVED' ||
              data['verificationStatus']?.toString().toUpperCase() == 'APPROVED') {
            verified = true;
          }
          resolvedVideo ??= data['verificationVideoUrl']?.toString();
          if (resolvedLogo == null || resolvedLogo.isEmpty) {
            resolvedLogo = data['logoUrl']?.toString() ?? data['imageUrl']?.toString();
          }
          if (shopName == null || shopName!.isEmpty) {
            resolvedName = (data['shopName'] ?? data['name'] ?? 'Verified Business').toString();
          }
        }
      }

      if (resolvedLogo == null || resolvedLogo.isEmpty) {
        final profileAsync = ref.watch(resolvedShopProfileProvider(shopId!));
        if (profileAsync.hasValue && profileAsync.value != null) {
          resolvedLogo = profileAsync.value?['logoUrl']?.toString();
        }
      }
    }

    final badgeSize = (radius * 0.55).clamp(11.0, 26.0);
    final badgeOffset = radius < 20 ? -1.0 : -2.0;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        GestureDetector(
          onTap: onLogoTap,
          child: CommonCircleAvatar(resolvedLogo, radius: radius),
        ),
        if (showBadge && verified)
          Positioned(
            right: badgeOffset,
            bottom: badgeOffset,
            child: GestureDetector(
              onTap: () => _showVerificationVideoDialog(context, ref, resolvedVideo, resolvedName, verified),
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
  late VideoPlayerController _controller;
  bool _isInitialized = false;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _initPlayer();
  }

  void _initPlayer() {
    try {
      _controller = widget.videoUrl.startsWith('http')
          ? VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))
          : VideoPlayerController.file(File(widget.videoUrl));

      _controller.initialize().then((_) {
        if (mounted) {
          setState(() => _isInitialized = true);
          _controller.play();
          _controller.setLooping(true);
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
      _controller.pause();
      _controller.dispose();
    } catch (_) {}
    super.dispose();
  }

  Future<void> _closeModal() async {
    if (mounted) {
      setState(() => _isInitialized = false);
    }
    try {
      await _controller.pause();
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
          _controller.pause();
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
                            style: TextStyle(color: Colors.white70, fontSize: 11),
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
                          Icon(Icons.error_outline, color: Colors.red, size: 40),
                          SizedBox(height: 8),
                          Text('Failed to play verification video', style: TextStyle(color: Colors.white70)),
                        ],
                      ),
                    )
                  : (_isInitialized
                      ? Stack(
                          alignment: Alignment.center,
                          children: [
                            AspectRatio(
                              aspectRatio: _controller.value.aspectRatio > 0
                                  ? _controller.value.aspectRatio
                                  : 9 / 16,
                              child: VideoPlayer(_controller),
                            ),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  _controller.value.isPlaying ? _controller.pause() : _controller.play();
                                });
                              },
                              child: CircleAvatar(
                                radius: 26,
                                backgroundColor: Colors.black45,
                                child: Icon(
                                  _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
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
                                _controller,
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
                      : const Center(child: CircularProgressIndicator(color: Colors.blue))),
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
                    style: TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.bold),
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
