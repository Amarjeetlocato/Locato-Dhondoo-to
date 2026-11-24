import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import 'package:locato/core/config/environment_config.dart';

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
    final s = value.toString().trim();
    if (s.isEmpty || s == 'null' || s == 'undefined' || s == '[]') return null;
    if (s.startsWith('/')) {
      final base = EnvironmentConfig.apiUrl;
      return '$base$s';
    }
    return s;
  }

  bool _isAsset(String? url) =>
      url != null &&
      !url.startsWith('http://') &&
      !url.startsWith('https://') &&
      !url.startsWith('blob:') &&
      !url.startsWith('data:') &&
      url.contains('assets/');

  bool _isValidNetworkUrl(String url) {
    return url.startsWith('http://') ||
        url.startsWith('https://') ||
        url.startsWith('blob:') ||
        url.startsWith('data:') ||
        url.startsWith('file:');
  }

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

    if (!_isValidNetworkUrl(cleanedUrl)) {
      return _buildPlaceholder();
    }

    // On Flutter Web, CachedNetworkImage uses XHR/fetch which triggers CORS restrictions.
    // Using standard Image.network allows the browser to render the image directly without CORS fetch blocks.
    if (kIsWeb) {
      return Image.network(
        cleanedUrl,
        width: width,
        height: height,
        fit: fit,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return _buildShimmer(isDark);
        },
        errorBuilder: (context, error, stackTrace) => errorWidget ?? _buildPlaceholder(),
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
