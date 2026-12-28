import 'package:flutter/material.dart';
import 'package:locato/features/social/domain/entities/review.dart';
import 'package:locato/features/social/presentation/widgets/review_components.dart';

class DetailReviewsSection extends StatelessWidget {
  final String targetId;
  final ReviewTargetType targetType;
  final bool isYouTubeStyle;

  const DetailReviewsSection({
    super.key,
    required this.targetId,
    required this.targetType,
    this.isYouTubeStyle = false,
  });

  @override
  Widget build(BuildContext context) {
    return ReviewListSection(
      targetType: targetType,
      targetId: targetId,
      isYouTubeStyle: isYouTubeStyle,
    );
  }
}
