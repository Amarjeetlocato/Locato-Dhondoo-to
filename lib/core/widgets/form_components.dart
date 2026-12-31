import 'package:flutter/material.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/utils/auto_semantics.dart';

class FormErrorBanner extends StatelessWidget {
  final String? message;
  const FormErrorBanner({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    if (message == null) return const SizedBox.shrink();
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.red[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.red[200]!),
      ),
      child: Row(
        children: [
          const Icon(Icons.error_outline, color: Colors.red),
          const SizedBox(width: 10),
          Expanded(
            child: Text(message!,
                style: const TextStyle(color: Colors.red, fontSize: 13)),
          ),
        ],
      ),
    );
  }
}

class FormMediaPicker extends StatelessWidget {
  final String label;
  final String? url;
  final bool isUploading;
  final VoidCallback onTap;
  final bool isVideo;
  final bool isCircle;
  final IconData icon;

  const FormMediaPicker({
    super.key,
    required this.label,
    this.url,
    required this.isUploading,
    required this.onTap,
    this.isVideo = false,
    this.isCircle = false,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return AutoSemantics(
      label: label,
      isButton: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey)),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: isUploading ? null : onTap,
            child: Container(
              height: isCircle ? 120 : 150,
              width: isCircle ? 120 : double.infinity,
              decoration: BoxDecoration(
                color: isDark ? Colors.grey[900] : Colors.grey[50],
                shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
                borderRadius: isCircle ? null : BorderRadius.circular(15),
                border: Border.all(
                    color: isDark ? Colors.grey[800]! : Colors.grey[300]!,
                    width: 1),
                image: (url != null &&
                        !isVideo &&
                        url!.trim().isNotEmpty &&
                        (url!.startsWith('http') ||
                            url!.startsWith('blob:') ||
                            url!.startsWith('data:') ||
                            url!.startsWith('file:') ||
                            url!.contains('assets/')))
                    ? DecorationImage(
                        image: (url!.contains('assets/')
                            ? AssetImage(url!)
                            : NetworkImage(url!)) as ImageProvider,
                        fit: BoxFit.cover,
                        onError: (_, __) {},
                      )
                    : null,
              ),
              child: ClipRRect(
                borderRadius: isCircle
                    ? BorderRadius.circular(60)
                    : BorderRadius.circular(15),
                child: isUploading
                    ? const Center(
                        child: CircularProgressIndicator(strokeWidth: 2))
                    : (url == null || url!.isEmpty
                        ? Center(
                            child:
                                Icon(icon, color: Colors.grey[400], size: 30))
                        : (isVideo
                            ? const Center(
                                child: Icon(Icons.play_circle_outline,
                                    color: Colors.blue, size: 40))
                            : null)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FormInputField extends StatelessWidget {
  final String hint;
  final IconData icon;
  final TextInputType? keyboardType;
  final TextEditingController? controller;
  final String? errorText;
  final int maxLines;
  final bool obscureText;
  final Widget? suffixIcon;

  const FormInputField({
    super.key,
    required this.hint,
    required this.icon,
    this.keyboardType,
    this.controller,
    this.errorText,
    this.maxLines = 1,
    this.obscureText = false,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return AutoSemantics(
      hint: hint,
      isTextField: true,
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        obscureText: obscureText,
        style: TextStyle(color: theme.colorScheme.onSurface),
        decoration: InputDecoration(
          prefixIcon:
              Icon(icon, color: isDark ? Colors.grey[400] : Colors.black54),
          suffixIcon: suffixIcon,
          hintText: hint,
          hintStyle:
              TextStyle(color: isDark ? Colors.grey[600] : Colors.grey[400]),
          errorText: errorText,
          filled: true,
          fillColor: isDark ? Colors.grey[900] : Colors.grey[50],
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: isDark
                  ? BorderSide(color: Colors.grey[800]!)
                  : BorderSide.none),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(
                  color: isDark ? Colors.grey[800]! : Colors.grey[200]!)),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide:
                  BorderSide(color: theme.colorScheme.primary, width: 2)),
          errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(color: Colors.red)),
        ),
      ),
    );
  }
}

class PasswordInputField extends StatefulWidget {
  final String hint;
  final IconData icon;
  final TextEditingController? controller;
  final String? errorText;

  const PasswordInputField({
    super.key,
    required this.hint,
    required this.icon,
    this.controller,
    this.errorText,
  });

  @override
  State<PasswordInputField> createState() => _PasswordInputFieldState();
}

class _PasswordInputFieldState extends State<PasswordInputField> {
  bool _obscured = true;

  @override
  Widget build(BuildContext context) {
    return FormInputField(
      hint: widget.hint,
      icon: widget.icon,
      controller: widget.controller,
      errorText: widget.errorText,
      obscureText: _obscured,
      maxLines: 1,
      suffixIcon: IconButton(
        icon: Icon(
          _obscured ? Icons.visibility_off : Icons.visibility,
          color: Colors.grey,
        ),
        onPressed: () => setState(() => _obscured = !_obscured),
      ),
    );
  }
}

class FormToggle extends StatelessWidget {
  final String label;
  final List<String> options;
  final String selected;
  final ValueChanged<String> onChanged;

  const FormToggle({
    super.key,
    required this.label,
    required this.options,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: isDark ? Colors.grey[400] : Colors.grey[600])),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: options.map((opt) {
            final isSelected = opt.toUpperCase() == selected.toUpperCase();
            return Expanded(
              child: GestureDetector(
                onTap: () => onChanged(opt),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? theme.colorScheme.primary.withOpacity(0.1)
                        : (isDark ? Colors.grey[900] : Colors.grey[100]),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                        color: isSelected
                            ? theme.colorScheme.primary
                            : (isDark
                                ? Colors.grey[800]!
                                : Colors.transparent)),
                  ),
                  child: Text(
                    _getLocalizedOption(context, opt),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      color: isSelected
                          ? theme.colorScheme.primary
                          : theme.colorScheme.onSurface,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  String _getLocalizedOption(BuildContext context, String opt) {
    final l10n = context.l10n;
    switch (opt.toUpperCase()) {
      case 'AVAILABLE':
        return l10n.available;
      case 'LOW_STOCK':
        return l10n.low_stock;
      case 'OUT_OF_STOCK':
        return l10n.outOfStock;
      case 'PUBLIC':
        return l10n.public;
      case 'PRIVATE':
        return l10n.private;
      case 'HIDDEN':
        return l10n.hidden;
      case 'ONLINE':
        return l10n.online;
      case 'OFFLINE':
        return l10n.offline;
      case 'PRE-ORDER':
        return l10n.preOrder;
      case 'STANDARD':
        return l10n.standard;
      case 'PREMIUM':
        return l10n.premium;
      case 'LUXURY':
        return l10n.luxury;
      case 'RECOMMENDED':
        return l10n.recommended;
      case 'NEW':
        return l10n.new_badge;
      default:
        return opt;
    }
  }
}
