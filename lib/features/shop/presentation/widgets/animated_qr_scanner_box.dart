import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:locato/core/theme/app_theme.dart';
import 'package:locato/core/widgets/common_network_image.dart';

/// YONO SBI–inspired animated QR scanner widget featuring:
/// - Pulsing rounded viewfinder corner brackets
/// - Smooth vertical laser scan beam with trailing glow
/// - Center pulsing brand emblem
class AnimatedQrScannerBox extends StatefulWidget {
  final String data;
  final double size;
  final bool compact;
  final bool showCenterLogo;
  final String centerLogoAsset;
  final String? logoUrl;
  final Color primaryColor;
  final Color accentColor;

  const AnimatedQrScannerBox({
    super.key,
    required this.data,
    this.size = 220,
    this.compact = false,
    this.showCenterLogo = true,
    this.centerLogoAsset = 'assets/images/app_logo.png',
    this.logoUrl,
    this.primaryColor = AppTheme.primaryColor,
    this.accentColor = const Color(0xFF00B0FF),
  });

  @override
  State<AnimatedQrScannerBox> createState() => _AnimatedQrScannerBoxState();
}

class _AnimatedQrScannerBoxState extends State<AnimatedQrScannerBox>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scanAnimation;
  late final Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);

    _scanAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    _pulseAnimation = Tween<double>(begin: 0.94, end: 1.04).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOutSine,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bracketPadding = widget.compact ? 4.0 : 12.0;
    final totalSize = widget.size + (bracketPadding * 2);
    final cornerLength = widget.compact ? 12.0 : 26.0;
    final cornerStroke = widget.compact ? 2.4 : 3.5;
    final cornerRadius = widget.compact ? 6.0 : 14.0;
    final badgeSize = widget.compact ? 16.0 : 48.0;
    final beamTrailHeight = widget.compact ? 14.0 : 34.0;

    return SizedBox(
      width: totalSize,
      height: totalSize,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final scanPos = _scanAnimation.value;
          final isMovingDown = _controller.status == AnimationStatus.forward;
          final qrTop = bracketPadding;
          final beamY = qrTop + (scanPos * (widget.size - 2));

          return Stack(
            alignment: Alignment.center,
            children: [
              // Base QR Code (static child to avoid rebuilding QR matrix every frame)
              if (child != null) child,

              // Soft scanning glow trail + crisp laser line
              Positioned(
                left: bracketPadding + 2,
                right: bracketPadding + 2,
                top: isMovingDown
                    ? (beamY - beamTrailHeight).clamp(qrTop, qrTop + widget.size - beamTrailHeight)
                    : beamY.clamp(qrTop, qrTop + widget.size - beamTrailHeight),
                height: beamTrailHeight,
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: isMovingDown ? Alignment.topCenter : Alignment.bottomCenter,
                        end: isMovingDown ? Alignment.bottomCenter : Alignment.topCenter,
                        colors: [
                          widget.accentColor.withValues(alpha: 0.0),
                          widget.accentColor.withValues(alpha: widget.compact ? 0.20 : 0.24),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: bracketPadding,
                right: bracketPadding,
                top: beamY,
                child: IgnorePointer(
                  child: Container(
                    height: widget.compact ? 2.0 : 2.8,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2),
                      gradient: LinearGradient(
                        colors: [
                          widget.accentColor.withValues(alpha: 0.05),
                          widget.accentColor,
                          Colors.white,
                          widget.accentColor,
                          widget.accentColor.withValues(alpha: 0.05),
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: widget.accentColor.withValues(alpha: 0.65),
                          blurRadius: widget.compact ? 4 : 8,
                          spreadRadius: widget.compact ? 0.5 : 1.0,
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Center pulsing brand emblem
              if (widget.showCenterLogo)
                Transform.scale(
                  scale: _pulseAnimation.value,
                  child: Container(
                    width: badgeSize,
                    height: badgeSize,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: widget.primaryColor.withValues(alpha: 0.25),
                        width: widget.compact ? 1.2 : 2.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: widget.accentColor.withValues(
                            alpha: 0.18 + (0.14 * scanPos),
                          ),
                          blurRadius: widget.compact ? 4 : 10,
                          spreadRadius: widget.compact ? 0.5 : 1.5,
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: (widget.logoUrl != null && widget.logoUrl!.trim().isNotEmpty && widget.logoUrl != 'null')
                          ? CommonNetworkImage(imageUrl: widget.logoUrl, fit: BoxFit.cover, placeholderAsset: widget.centerLogoAsset)
                          : Image.asset(widget.centerLogoAsset, fit: BoxFit.cover),
                    ),
                  ),
                ),

              // Viewfinder animated corner brackets
              Positioned.fill(
                child: IgnorePointer(
                  child: CustomPaint(
                    painter: _ScannerBracketPainter(
                      color: Color.lerp(
                            widget.primaryColor,
                            widget.accentColor,
                            0.35 + (0.35 * scanPos),
                          ) ??
                          widget.primaryColor,
                      cornerLength: cornerLength,
                      strokeWidth: cornerStroke,
                      radius: cornerRadius,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
        child: Padding(
          padding: EdgeInsets.all(bracketPadding),
          child: QrImageView(
            data: widget.data,
            version: QrVersions.auto,
            size: widget.size,
            padding: EdgeInsets.zero,
            gapless: false,
            embeddedImage: const AssetImage('assets/images/app_logo.png'),
            embeddedImageStyle: const QrEmbeddedImageStyle(
              size: Size(36, 36),
            ),
            errorCorrectionLevel: QrErrorCorrectLevel.H,
            eyeStyle: QrEyeStyle(
              eyeShape: QrEyeShape.square,
              color: widget.primaryColor,
            ),
            dataModuleStyle: QrDataModuleStyle(
              dataModuleShape: QrDataModuleShape.square,
              color: widget.compact ? widget.primaryColor : const Color(0xFF111827),
            ),
          ),
        ),
      ),
    );
  }
}

class _ScannerBracketPainter extends CustomPainter {
  final Color color;
  final double cornerLength;
  final double strokeWidth;
  final double radius;

  const _ScannerBracketPainter({
    required this.color,
    required this.cornerLength,
    required this.strokeWidth,
    required this.radius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final inset = strokeWidth / 2;
    final w = size.width - inset;
    final h = size.height - inset;
    final l = cornerLength;
    final r = radius;

    // Top-left
    final tl = Path()
      ..moveTo(inset, inset + l)
      ..lineTo(inset, inset + r)
      ..quadraticBezierTo(inset, inset, inset + r, inset)
      ..lineTo(inset + l, inset);
    canvas.drawPath(tl, paint);

    // Top-right
    final tr = Path()
      ..moveTo(w - l, inset)
      ..lineTo(w - r, inset)
      ..quadraticBezierTo(w, inset, w, inset + r)
      ..lineTo(w, inset + l);
    canvas.drawPath(tr, paint);

    // Bottom-left
    final bl = Path()
      ..moveTo(inset, h - l)
      ..lineTo(inset, h - r)
      ..quadraticBezierTo(inset, h, inset + r, h)
      ..lineTo(inset + l, h);
    canvas.drawPath(bl, paint);

    // Bottom-right
    final br = Path()
      ..moveTo(w - l, h)
      ..lineTo(w - r, h)
      ..quadraticBezierTo(w, h, w, h - r)
      ..lineTo(w, h - l);
    canvas.drawPath(br, paint);
  }

  @override
  bool shouldRepaint(covariant _ScannerBracketPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.cornerLength != cornerLength ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.radius != radius;
  }
}
