import 'package:flutter/foundation.dart';
import 'package:locato/core/config/environment_config.dart';

// Conditionally import html for web
import 'seo_helper_stub.dart' if (dart.library.html) 'seo_helper_web.dart';

class SeoHelper {
  static void updateMetadata({
    required String title,
    required String description,
    String? imageUrl,
    String? canonicalPath,
    Map<String, dynamic>? jsonLd,
  }) {
    if (!kIsWeb) return;

    final domain = EnvironmentConfig.apiUrl.startsWith('http')
        ? EnvironmentConfig.apiUrl
        : (Uri.base.origin.isNotEmpty && !Uri.base.origin.startsWith('file://')
            ? Uri.base.origin
            : 'https://dhondoo.to');

    final canonicalUrl =
        canonicalPath != null ? '$domain$canonicalPath' : domain;

    updateWebSeo(
      title: title,
      description: description,
      imageUrl: imageUrl,
      canonicalUrl: canonicalUrl,
      jsonLd: jsonLd,
    );
  }

  static Map<String, dynamic> buildLocalBusinessJsonLd({
    required String name,
    required String description,
    required String address,
    String? logoUrl,
    String? phone,
    double? rating,
    int? reviewCount,
    double? lat,
    double? lon,
  }) {
    return {
      "@context": "https://schema.org",
      "@type": "LocalBusiness",
      "name": name,
      "description": description,
      "address": address,
      if (logoUrl != null && logoUrl.isNotEmpty) "image": logoUrl,
      if (phone != null && phone.isNotEmpty) "telephone": phone,
      if (rating != null && rating > 0)
        "aggregateRating": {
          "@type": "AggregateRating",
          "ratingValue": rating.toString(),
          "reviewCount": (reviewCount ?? 1).toString(),
        },
      if (lat != null && lon != null)
        "geo": {
          "@type": "GeoCoordinates",
          "latitude": lat,
          "longitude": lon,
        },
    };
  }

  static Map<String, dynamic> buildProductJsonLd({
    required String name,
    required String description,
    required double price,
    String? imageUrl,
    String? businessName,
  }) {
    return {
      "@context": "https://schema.org",
      "@type": "Product",
      "name": name,
      "description": description,
      if (imageUrl != null && imageUrl.isNotEmpty) "image": imageUrl,
      "offers": {
        "@type": "Offer",
        "price": price.toString(),
        "priceCurrency": "INR",
        "availability": "https://schema.org/InStock",
        if (businessName != null)
          "seller": {"@type": "Organization", "name": businessName},
      },
    };
  }

  static Map<String, dynamic> buildServiceJsonLd({
    required String name,
    required String description,
    required double price,
    String? imageUrl,
    String? businessName,
  }) {
    return {
      "@context": "https://schema.org",
      "@type": "Service",
      "name": name,
      "description": description,
      if (imageUrl != null && imageUrl.isNotEmpty) "image": imageUrl,
      if (businessName != null)
        "provider": {
          "@type": "LocalBusiness",
          "name": businessName,
        },
      "offers": {
        "@type": "Offer",
        "price": price.toString(),
        "priceCurrency": "INR",
      },
    };
  }
}
