import 'package:flutter/material.dart';
import 'package:locato/core/config/environment_config.dart';
import 'package:locato/core/widgets/modular_components.dart';

class GuideWidget extends StatelessWidget {
  const GuideWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return PageGuideIconButton(
      youtubeUrl: EnvironmentConfig.youtubeReelsFeedGuide,
      iconSize: 28,
    );
  }
}
