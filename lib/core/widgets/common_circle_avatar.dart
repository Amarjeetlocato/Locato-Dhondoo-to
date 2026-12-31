import 'package:flutter/material.dart';
import 'common_network_image.dart';

class CommonCircleAvatar extends StatelessWidget {
  final String? imageUrl;
  final double radius;
  final Color? iconColor;
  final String placeholderAsset;

  const CommonCircleAvatar(
    this.imageUrl, {
    super.key,
    this.radius = 18,
    this.iconColor,
    this.placeholderAsset = 'assets/images/default_logo.png',
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      width: radius * 2,
      height: radius * 2,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isDark ? Colors.grey[900] : Colors.grey[100],
        border: Border.all(
            color: isDark ? Colors.grey[800]! : Colors.grey[300]!, width: 0.5),
      ),
      child: ClipOval(
        child: CommonNetworkImage(
          imageUrl: imageUrl,
          width: radius * 2,
          height: radius * 2,
          fit: BoxFit.cover,
          placeholderAsset: placeholderAsset,
          errorWidget: Image.asset(
            placeholderAsset,
            width: radius * 2,
            height: radius * 2,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              color: isDark ? Colors.grey[900] : Colors.grey[100],
              child: Icon(Icons.person,
                  color: isDark ? Colors.white24 : Colors.grey[300],
                  size: radius),
            ),
          ),
        ),
      ),
    );
  }
}
