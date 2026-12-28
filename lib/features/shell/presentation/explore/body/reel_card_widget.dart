import 'package:flutter/material.dart';
import 'package:locato/features/reels/presentation/widgets/discovery_reel_card.dart';

class ReelCardWidget extends StatelessWidget {
  final dynamic reel;
  const ReelCardWidget({super.key, required this.reel});

  @override
  Widget build(BuildContext context) {
    return DiscoveryReelCard(reel: reel);
  }
}
