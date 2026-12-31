import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:locato/core/utils/seo_helper.dart';
import 'package:locato/features/shell/presentation/reel/header/reel_header.dart';
import 'package:locato/features/shell/presentation/reel/body/reel_body.dart';

class ReelsPage extends StatelessWidget {
  final String? initialReelId;
  const ReelsPage({super.key, this.initialReelId});

  @override
  Widget build(BuildContext context) {
    SeoHelper.updateMetadata(
      title: 'Video Reels & Local Promotions',
      description:
          'Watch short video reels and promotional clips from local businesses on Dhondoo To.',
      canonicalPath: initialReelId != null ? '/reel/$initialReelId' : '/reels',
    );

    final theme = Theme.of(context);
    final isDesktop = !kIsWeb &&
            (defaultTargetPlatform == TargetPlatform.windows ||
                defaultTargetPlatform == TargetPlatform.linux ||
                defaultTargetPlatform == TargetPlatform.macOS) ||
        MediaQuery.of(context).size.width > 900;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Center(
        child: Container(
          width: isDesktop ? 450 : MediaQuery.of(context).size.width,
          height: isDesktop ? 800 : MediaQuery.of(context).size.height,
          decoration: isDesktop
              ? BoxDecoration(
                  border: Border.all(color: theme.dividerColor, width: 0.5),
                  borderRadius: BorderRadius.circular(16),
                )
              : const BoxDecoration(),
          clipBehavior: isDesktop ? Clip.antiAlias : Clip.none,
          child: Stack(
            children: [
              ReelBody(initialReelId: initialReelId),
              const ReelHeader(),
            ],
          ),
        ),
      ),
    );
  }
}
