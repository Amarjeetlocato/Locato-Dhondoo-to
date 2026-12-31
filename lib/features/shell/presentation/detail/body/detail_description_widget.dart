import 'package:flutter/material.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

class DetailDescription extends StatelessWidget {
  final String? description;
  final bool isYouTubeStyle;
  const DetailDescription(
      {super.key, this.description, this.isYouTubeStyle = false});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final content = Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: isYouTubeStyle
          ? BoxDecoration(
              color: Colors.grey[100], borderRadius: BorderRadius.circular(12))
          : null,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(l10n.description,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        Text(description ?? l10n.noDescription,
            style: const TextStyle(
                fontSize: 14, height: 1.5, color: Colors.black87)),
      ]),
    );
    return isYouTubeStyle
        ? Padding(padding: const EdgeInsets.only(top: 12), child: content)
        : Padding(padding: const EdgeInsets.all(16.0), child: content);
  }
}
