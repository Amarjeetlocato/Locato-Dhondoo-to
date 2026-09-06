import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';

class CommonNetworkImage extends StatelessWidget {
  final String? imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final String placeholderAsset;
  final Widget? errorWidget;

  const CommonNetworkImage({
    super.key,
    this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.placeholderAsset = 'assets/images/default_logo.png',
    this.errorWidget,
  });

  static String? cleanUrl(dynamic value) {
    if (value == null) return null;
    final s = value.toString();
    if (s.isEmpty || s == 'null') return null;
    return s;
  }

  bool _isAsset(String? url) => url != null && url.contains('assets/');

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final cleanedUrl = cleanUrl(imageUrl);

    if (cleanedUrl == null) {
      return _buildPlaceholder();
    }

    if (_isAsset(cleanedUrl)) {
      return Image.asset(
        cleanedUrl,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) => _buildPlaceholder(),
      );
    }

    return CachedNetworkImage(
      imageUrl: cleanedUrl,
      width: width,
      height: height,
      fit: fit,
      placeholder: (context, url) => _buildShimmer(isDark),
      errorWidget: (context, url, error) => errorWidget ?? _buildPlaceholder(),
    );
  }

  Widget _buildPlaceholder() {
    return Image.asset(
      placeholderAsset,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) => Container(
        width: width,
        height: height,
        color: Colors.grey[200],
        child: const Icon(Icons.image_not_supported, color: Colors.grey),
      ),
    );
  }

  Widget _buildShimmer(bool isDark) {
    return Shimmer.fromColors(
      baseColor: isDark ? Colors.grey[900]! : Colors.grey[300]!,
      highlightColor: isDark ? Colors.grey[800]! : Colors.grey[100]!,
      child: Container(
        width: width,
        height: height,
        color: Colors.white,
      ),
    );
  }
}
