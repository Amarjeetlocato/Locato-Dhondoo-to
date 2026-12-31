// ignore: avoid_web_libraries_in_flutter
import 'dart:convert';
// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;

void updateWebSeo({
  required String title,
  required String description,
  String? imageUrl,
  required String canonicalUrl,
  Map<String, dynamic>? jsonLd,
}) {
  try {
    // 1. Title
    html.document.title = '$title | Dhondoo To';

    // 2. Meta Description
    _setMetaTag('name', 'description', description);

    // 3. OpenGraph
    _setMetaTag('property', 'og:title', title);
    _setMetaTag('property', 'og:description', description);
    if (imageUrl != null && imageUrl.isNotEmpty) {
      _setMetaTag('property', 'og:image', imageUrl);
      _setMetaTag('name', 'twitter:image', imageUrl);
    }
    _setMetaTag('property', 'og:url', canonicalUrl);

    // 4. Twitter
    _setMetaTag('name', 'twitter:title', title);
    _setMetaTag('name', 'twitter:description', description);

    // 5. Canonical Link
    html.Element? canonical = html.document.getElementById('canonical-link');
    if (canonical != null) {
      canonical.setAttribute('href', canonicalUrl);
    } else {
      canonical = html.LinkElement()
        ..id = 'canonical-link'
        ..rel = 'canonical'
        ..href = canonicalUrl;
      html.document.head?.append(canonical);
    }

    // 6. Structured Data (JSON-LD)
    if (jsonLd != null) {
      html.Element? script = html.document.getElementById('json-ld-script');
      if (script == null) {
        script = html.ScriptElement()
          ..id = 'json-ld-script'
          ..type = 'application/ld+json';
        html.document.head?.append(script);
      }
      script.innerHtml = jsonEncode(jsonLd);
    }
  } catch (_) {}
}

void _setMetaTag(String attrName, String attrValue, String content) {
  try {
    html.Element? element =
        html.document.querySelector('meta[$attrName="$attrValue"]');
    if (element != null) {
      element.setAttribute('content', content);
    } else {
      element = html.MetaElement()
        ..setAttribute(attrName, attrValue)
        ..setAttribute('content', content);
      html.document.head?.append(element);
    }
  } catch (_) {}
}
