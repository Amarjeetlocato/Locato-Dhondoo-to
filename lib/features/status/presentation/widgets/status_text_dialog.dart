import 'package:flutter/material.dart';
import 'package:locato/core/l10n/l10n_extension.dart';

class StatusTextDialog {
  static void show(
    BuildContext context, {
    required String currentText,
    required TextStyle currentStyle,
    required Color currentBgColor,
    required String currentFontFamily,
    required Function({
      required String text,
      required TextStyle style,
      required Color bgColor,
      required String fontFamily,
    }) onApply,
  }) {
    final textCtrl = TextEditingController(text: currentText);
    Color dialogTextColor = currentStyle.color ?? Colors.black87;
    Color dialogBgColor = currentBgColor;
    String dialogFont = currentFontFamily;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.text_fields_rounded, color: Colors.orange),
                  const SizedBox(width: 8),
                  const Text(
                    'Add Status Text & Styling',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(ctx),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              TextField(
                controller: textCtrl,
                maxLines: 2,
                autofocus: true,
                decoration: const InputDecoration(
                  hintText: 'e.g. 20% OFF Fresh Produce Today!',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 14),

              // Font Style Chooser
              Text(context.l10n.fontStyle,
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              Row(
                children: [
                  _fontChip('Modern', dialogFont == 'Modern',
                      () => setModalState(() => dialogFont = 'Modern')),
                  const SizedBox(width: 8),
                  _fontChip('Bold', dialogFont == 'Bold',
                      () => setModalState(() => dialogFont = 'Bold')),
                  const SizedBox(width: 8),
                  _fontChip('Mono', dialogFont == 'Mono',
                      () => setModalState(() => dialogFont = 'Mono')),
                ],
              ),
              const SizedBox(height: 14),

              // Text Color Chooser
              Text(context.l10n.textColor,
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              Row(
                children: [
                  _colorCircle(Colors.black87, dialogTextColor,
                      (c) => setModalState(() => dialogTextColor = c)),
                  const SizedBox(width: 8),
                  _colorCircle(Colors.white, dialogTextColor,
                      (c) => setModalState(() => dialogTextColor = c)),
                  const SizedBox(width: 8),
                  _colorCircle(Colors.orange.shade800, dialogTextColor,
                      (c) => setModalState(() => dialogTextColor = c)),
                  const SizedBox(width: 8),
                  _colorCircle(Colors.purple, dialogTextColor,
                      (c) => setModalState(() => dialogTextColor = c)),
                  const SizedBox(width: 8),
                  _colorCircle(Colors.blue.shade700, dialogTextColor,
                      (c) => setModalState(() => dialogTextColor = c)),
                ],
              ),
              const SizedBox(height: 14),

              // Text Background Tag
              Text(context.l10n.textBackgroundTag,
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              Row(
                children: [
                  _bgTagChip(
                      'None',
                      dialogBgColor == Colors.transparent,
                      () => setModalState(
                          () => dialogBgColor = Colors.transparent)),
                  const SizedBox(width: 8),
                  _bgTagChip(
                      'Dark Tag',
                      dialogBgColor == Colors.black87.withValues(alpha: 0.75),
                      () => setModalState(() => dialogBgColor =
                          Colors.black87.withValues(alpha: 0.75))),
                  const SizedBox(width: 8),
                  _bgTagChip(
                      'White Tag',
                      dialogBgColor == Colors.white.withValues(alpha: 0.9),
                      () => setModalState(() =>
                          dialogBgColor = Colors.white.withValues(alpha: 0.9))),
                ],
              ),
              const SizedBox(height: 20),

              // Apply Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange.shade800,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: () {
                    FontWeight fw = FontWeight.bold;
                    if (dialogFont == 'Bold') fw = FontWeight.w900;

                    final style = TextStyle(
                      fontSize: dialogFont == 'Bold' ? 22 : 18,
                      fontWeight: fw,
                      color: dialogTextColor,
                    );

                    onApply(
                      text: textCtrl.text.trim(),
                      style: style,
                      bgColor: dialogBgColor,
                      fontFamily: dialogFont,
                    );
                    Navigator.pop(ctx);
                  },
                  child: Text(context.l10n.applyTextToCanvas),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _fontChip(String label, bool isSelected, VoidCallback onTap) {
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      selectedColor: Colors.orange.shade100,
      onSelected: (_) => onTap(),
    );
  }

  static Widget _colorCircle(
      Color color, Color selectedColor, Function(Color) onSelect) {
    final isSelected = selectedColor == color;
    return GestureDetector(
      onTap: () => onSelect(color),
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected ? Colors.orange : Colors.grey.shade400,
            width: isSelected ? 2.5 : 1.0,
          ),
        ),
      ),
    );
  }

  static Widget _bgTagChip(String label, bool isSelected, VoidCallback onTap) {
    return ChoiceChip(
      label: Text(label, style: const TextStyle(fontSize: 11)),
      selected: isSelected,
      selectedColor: Colors.orange.shade200,
      onSelected: (_) => onTap(),
    );
  }
}
