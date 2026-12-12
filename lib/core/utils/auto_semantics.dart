import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Smart AutoSemantics utility for Playwright Codegen & E2E Testing.
/// Maps labels/hints/keys to clean `flt-semantics-identifier` values.
class AutoSemantics extends StatelessWidget {
  final Widget child;
  final String? identifier;
  final String? label;
  final String? hint;
  final bool isButton;
  final bool isTextField;
  final bool isHeader;
  final bool? enabled;

  /// Returns true if E2E semantics generation should be active.
  /// Enabled on Web in debug/profile mode or when `--dart-define=ENABLE_E2E=true` is passed.
  static bool get isEnabled {
    if (!kIsWeb) return false;
    const isE2EEnv = bool.fromEnvironment('ENABLE_E2E', defaultValue: false);
    return isE2EEnv || kDebugMode || kProfileMode;
  }

  const AutoSemantics({
    super.key,
    required this.child,
    this.identifier,
    this.label,
    this.hint,
    this.isButton = false,
    this.isTextField = false,
    this.isHeader = false,
    this.enabled,
  });

  @override
  Widget build(BuildContext context) {
    if (!isEnabled) return child;

    final derivedId = identifier ?? _sanitize(label ?? hint ?? 'element');

    return Semantics(
      identifier: derivedId,
      label: label ?? hint ?? derivedId,
      hint: hint,
      button: isButton,
      textField: isTextField,
      header: isHeader,
      enabled: enabled,
      container: true,
      explicitChildNodes: true,
      child: child,
    );
  }

  /// Utility to convert raw UI text into clean snake_case IDs.
  /// e.g. "Enter your email!" -> "enter_your_email"
  static String _sanitize(String text) {
    final clean = text
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9_]'), '_')
        .replaceAll(RegExp(r'_+'), '_')
        .trim();
    if (clean.isEmpty) return 'element';
    // Remove leading/trailing underscores
    return clean.replaceAll(RegExp(r'^_+|_+$'), '');
  }
}
