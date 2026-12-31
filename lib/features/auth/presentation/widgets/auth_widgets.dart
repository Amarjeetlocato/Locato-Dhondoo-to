import 'package:flutter/material.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/utils/auto_semantics.dart';

class AuthTextField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;
  final bool obscureText;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  const AuthTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.icon,
    this.obscureText = false,
    this.keyboardType,
    this.validator,
  });

  @override
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
  late bool _obscured;

  @override
  void initState() {
    super.initState();
    _obscured = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    return AutoSemantics(
      label: widget.label,
      isTextField: true,
      child: TextFormField(
        controller: widget.controller,
        obscureText: _obscured,
        keyboardType: widget.keyboardType,
        cursorColor: Colors.black,
        style: const TextStyle(
            color: Colors.black, fontSize: 14, fontWeight: FontWeight.bold),
        decoration: InputDecoration(
          labelText: widget.label,
          labelStyle: const TextStyle(
              color: Colors.black54,
              fontSize: 11,
              fontWeight: FontWeight.w900,
              letterSpacing: 1),
          prefixIcon: Icon(widget.icon, color: Colors.black, size: 20),
          suffixIcon: widget.obscureText
              ? IconButton(
                  icon: Icon(
                    _obscured ? Icons.visibility_off : Icons.visibility,
                    color: Colors.black54,
                    size: 20,
                  ),
                  onPressed: () => setState(() => _obscured = !_obscured),
                )
              : null,
          filled: true,
          fillColor: Colors.black.withValues(alpha: 0.03),
          enabledBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.zero,
              borderSide: BorderSide(color: Colors.black, width: 1.5)),
          focusedBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.zero,
              borderSide: BorderSide(color: Colors.black, width: 2.5)),
          errorStyle: const TextStyle(
              color: Color(0xFFD32F2F),
              fontWeight: FontWeight.bold,
              fontSize: 11),
          errorBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.zero,
              borderSide: BorderSide(color: Color(0xFFD32F2F), width: 1.5)),
          focusedErrorBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.zero,
              borderSide: BorderSide(color: Color(0xFFD32F2F), width: 2.5)),
        ),
        validator: widget.validator,
      ),
    );
  }
}

class AuthButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color color;
  final bool isLoading;

  const AuthButton(
      {super.key,
      required this.text,
      this.onPressed,
      required this.color,
      this.isLoading = false});

  @override
  Widget build(BuildContext context) {
    return AutoSemantics(
      label: text,
      isButton: true,
      child: SizedBox(
        height: 55,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
              backgroundColor: color,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.zero)),
          child: isLoading
              ? const SizedBox(
                  height: 24,
                  width: 24,
                  child: CircularProgressIndicator(
                      color: Colors.white, strokeWidth: 2))
              : Text(text,
                  style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2)),
        ),
      ),
    );
  }
}

class GoogleSignInButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isDark;

  const GoogleSignInButton({
    super.key,
    required this.onPressed,
    this.isLoading = false,
    this.isDark = false,
  });

  @override
  Widget build(BuildContext context) {
    final borderColor = isDark ? Colors.white : Colors.black;

    return AutoSemantics(
      label: 'continue_with_google',
      isButton: true,
      child: SizedBox(
        height: 52,
        child: OutlinedButton(
          onPressed: isLoading ? null : onPressed,
          style: OutlinedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black87,
            elevation: isDark ? 2 : 0,
            side: BorderSide(
              color: borderColor,
              width: isDark ? 1.5 : 2,
            ),
            shape:
                const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
            padding: const EdgeInsets.symmetric(horizontal: 16),
          ),
          child: isLoading
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.black87,
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomPaint(
                      size: const Size(20, 20),
                      painter: const GoogleLogoPainter(),
                    ),
                    const SizedBox(width: 14),
                    Text(
                      context.l10n.continueWithGoogle.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 2,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class GoogleLogoPainter extends CustomPainter {
  const GoogleLogoPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    // Blue: Right bar & arc
    final bluePath = Path()
      ..moveTo(w * 0.989, h * 0.511)
      ..cubicTo(
          w * 0.989, h * 0.482, w * 0.986, h * 0.453, w * 0.981, h * 0.425)
      ..lineTo(w * 0.5, h * 0.425)
      ..lineTo(w * 0.5, h * 0.613)
      ..lineTo(w * 0.775, h * 0.613)
      ..cubicTo(w * 0.763, h * 0.676, w * 0.728, h * 0.73, w * 0.675, h * 0.766)
      ..lineTo(w * 0.675, h * 0.893)
      ..lineTo(w * 0.837, h * 0.893)
      ..cubicTo(
          w * 0.932, h * 0.806, w * 0.989, h * 0.677, w * 0.989, h * 0.511)
      ..close();
    canvas.drawPath(bluePath, Paint()..color = const Color(0xFF4285F4));

    // Green: Bottom arc
    final greenPath = Path()
      ..moveTo(w * 0.5, h)
      ..cubicTo(w * 0.635, h, w * 0.748, h * 0.955, w * 0.83, h * 0.879)
      ..lineTo(w * 0.669, h * 0.752)
      ..cubicTo(w * 0.624, h * 0.782, w * 0.567, h * 0.801, w * 0.5, h * 0.801)
      ..cubicTo(w * 0.37, h * 0.801, w * 0.26, h * 0.713, w * 0.22, h * 0.595)
      ..lineTo(w * 0.053, h * 0.595)
      ..lineTo(w * 0.053, h * 0.725)
      ..cubicTo(w * 0.136, h * 0.89, w * 0.305, h, w * 0.5, h)
      ..close();
    canvas.drawPath(greenPath, Paint()..color = const Color(0xFF34A853));

    // Yellow: Left arc
    final yellowPath = Path()
      ..moveTo(w * 0.22, h * 0.595)
      ..cubicTo(w * 0.21, h * 0.565, w * 0.204, h * 0.533, w * 0.204, h * 0.5)
      ..cubicTo(w * 0.204, h * 0.467, w * 0.21, h * 0.435, w * 0.22, h * 0.405)
      ..lineTo(w * 0.22, h * 0.275)
      ..lineTo(w * 0.053, h * 0.275)
      ..cubicTo(w * 0.019, h * 0.342, 0, h * 0.418, 0, h * 0.5)
      ..cubicTo(0, h * 0.582, w * 0.019, h * 0.658, w * 0.053, h * 0.725)
      ..lineTo(w * 0.22, h * 0.595)
      ..close();
    canvas.drawPath(yellowPath, Paint()..color = const Color(0xFFFBBC05));

    // Red: Top arc
    final redPath = Path()
      ..moveTo(w * 0.5, h * 0.199)
      ..cubicTo(
          w * 0.573, h * 0.199, w * 0.639, h * 0.224, w * 0.691, h * 0.274)
      ..lineTo(w * 0.834, h * 0.131)
      ..cubicTo(w * 0.748, h * 0.05, w * 0.635, 0, w * 0.5, 0)
      ..cubicTo(w * 0.305, 0, w * 0.136, h * 0.11, w * 0.053, h * 0.275)
      ..lineTo(w * 0.22, h * 0.405)
      ..cubicTo(w * 0.26, h * 0.287, w * 0.37, h * 0.199, w * 0.5, h * 0.199)
      ..close();
    canvas.drawPath(redPath, Paint()..color = const Color(0xFFEA4335));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
