import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'calculator_widget.dart';
import 'create_product_widget.dart';
import 'create_receipt_widget.dart';
import 'custom_amount_qr_widget.dart';
import 'order_widget.dart';
import 'shop_close_widget.dart';
import 'status_action_widget.dart';

class RadialActionSpec {
  final String label;
  final List<Color> colors;
  final WidgetBuilder iconBuilder;
  final VoidCallback onTap;

  const RadialActionSpec({
    required this.label,
    required this.colors,
    required this.iconBuilder,
    required this.onTap,
  });
}

class BadgeIconWrapper extends StatelessWidget {
  final IconData icon;
  final IconData badgeIcon;
  final Color badgeColor;

  const BadgeIconWrapper({
    super.key,
    required this.icon,
    required this.badgeIcon,
    required this.badgeColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 28,
      height: 28,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(icon, color: Colors.white, size: 22),
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: 13,
              height: 13,
              decoration: BoxDecoration(
                color: badgeColor,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.black26, width: 0.8),
              ),
              alignment: Alignment.center,
              child: Icon(
                badgeIcon,
                size: 9,
                color: const Color(0xFF111827),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ModernGradientCircleButton extends StatefulWidget {
  final double size;
  final List<Color> colors;
  final VoidCallback onTap;
  final Widget child;
  final double borderWidth;

  const ModernGradientCircleButton({
    super.key,
    required this.size,
    required this.colors,
    required this.onTap,
    required this.child,
    this.borderWidth = 1.5,
  });

  @override
  State<ModernGradientCircleButton> createState() =>
      _ModernGradientCircleButtonState();
}

class _ModernGradientCircleButtonState
    extends State<ModernGradientCircleButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapCancel: () => setState(() => _pressed = false),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      child: AnimatedScale(
        scale: _pressed ? 0.9 : 1.0,
        duration: const Duration(milliseconds: 110),
        child: Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: widget.colors,
            ),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.42),
              width: widget.borderWidth,
            ),
            boxShadow: [
              BoxShadow(
                color: widget.colors.first.withValues(alpha: 0.42),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: widget.child,
        ),
      ),
    );
  }
}

class ModernHubGlyph extends StatelessWidget {
  final double size;
  const ModernHubGlyph({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _ModernHubPainter(),
    );
  }
}

class _ModernHubPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final whitePaint = Paint()..color = Colors.white;
    final softPaint = Paint()..color = Colors.white.withValues(alpha: 0.78);

    final tileSize = w * 0.32;
    final radius = Radius.circular(w * 0.1);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.12, h * 0.12, tileSize, tileSize),
        radius,
      ),
      whitePaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.12, h * 0.56, tileSize, tileSize),
        radius,
      ),
      softPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.56, h * 0.56, tileSize, tileSize),
        radius,
      ),
      whitePaint,
    );

    canvas.save();
    canvas.translate(w * 0.72, h * 0.28);
    canvas.rotate(math.pi / 4);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset.zero,
          width: tileSize * 0.92,
          height: tileSize * 0.92,
        ),
        Radius.circular(w * 0.08),
      ),
      Paint()..color = const Color(0xFF93C5FD),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class AccessibilityActionMenu extends ConsumerStatefulWidget {
  const AccessibilityActionMenu({super.key});

  @override
  ConsumerState<AccessibilityActionMenu> createState() =>
      _AccessibilityActionMenuState();
}

class _AccessibilityActionMenuState
    extends ConsumerState<AccessibilityActionMenu>
    with TickerProviderStateMixin {
  bool _isOpen = false;
  late AnimationController _controller;
  late Animation<double> _expandAnimation;
  late Animation<double> _shiftAnimation;

  double _rotationOffset = 0.0;
  double _startRotationAngle = 0.0;
  late AnimationController _inertiaController;

  double _currentAngularVelocity = 0.0;
  DateTime? _lastDragTime;
  double? _lastDragAngle;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 550),
      vsync: this,
    );
    _expandAnimation = CurvedAnimation(
      curve: const Interval(0.0, 0.75, curve: Curves.easeOutBack),
      parent: _controller,
    );
    _shiftAnimation = Tween<double>(begin: 0.0, end: 124.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.fastOutSlowIn),
    );

    _inertiaController = AnimationController(
      vsync: this,
      lowerBound: double.negativeInfinity,
      upperBound: double.infinity,
    );
    _inertiaController.addListener(() {
      setState(() {
        _rotationOffset = _inertiaController.value;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _inertiaController.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() {
      _isOpen = !_isOpen;
      if (_isOpen) {
        _controller.forward();
      } else {
        _controller.reverse();
        _inertiaController.stop();
      }
    });
  }

  void _openCalculator() {
    ref.read(activeToolProvider.notifier).set('calculator');
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.transparent,
      enableDrag: true,
      builder: (context) => Align(
        alignment: Alignment.bottomRight,
        child: CalculatorWidget(
          onCancel: () {
            ref.read(activeToolProvider.notifier).set(null);
            ref
                .read(calculatorStateProvider.notifier)
                .update(CalculatorState());
            Navigator.pop(context);
          },
          onMinimize: () {
            Navigator.pop(context);
          },
        ),
      ),
    );
  }

  void _startInertia(double velocity) {
    _inertiaController.stop();
    final simulation = FrictionSimulation(
      0.8,
      _rotationOffset,
      velocity,
    );
    _inertiaController.animateWith(simulation);
  }

  @override
  Widget build(BuildContext context) {
    final activeTool = ref.watch(activeToolProvider);

    return Stack(
      alignment: Alignment.bottomRight,
      clipBehavior: Clip.none,
      children: [
        if (_isOpen)
          Positioned(
            right: -500,
            bottom: -500,
            child: GestureDetector(
              onTap: _toggle,
              child: Container(
                width: 1000,
                height: 1000,
                color: Colors.black.withValues(alpha: 0.45),
              ),
            ),
          ),
        if (_isOpen) _buildSpinnerContainer(),
        if (activeTool == 'calculator' && !_isOpen)
          Positioned(
            right: 8,
            bottom: 82,
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 280),
              builder: (context, val, child) => Transform.scale(
                scale: val,
                child: ModernGradientCircleButton(
                  size: 44,
                  colors: const [Color(0xFF0D9488), Color(0xFF0F766E)],
                  onTap: _openCalculator,
                  child: const ModernCalculatorGlyph(size: 22),
                ),
              ),
            ),
          ),
        AnimatedBuilder(
          animation: _shiftAnimation,
          builder: (context, child) {
            return Positioned(
              right: _shiftAnimation.value,
              bottom: _shiftAnimation.value,
              child: ModernGradientCircleButton(
                size: 58,
                colors: _isOpen
                    ? const [Color(0xFFEF4444), Color(0xFFDC2626)]
                    : const [Color(0xFF2563EB), Color(0xFF4F46E5)],
                onTap: _toggle,
                borderWidth: 2.0,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 280),
                  transitionBuilder: (child, anim) => RotationTransition(
                    turns: Tween<double>(begin: 0.75, end: 1.0).animate(anim),
                    child: FadeTransition(opacity: anim, child: child),
                  ),
                  child: _isOpen
                      ? const Icon(
                          Icons.close_rounded,
                          key: ValueKey('close'),
                          color: Colors.white,
                          size: 28,
                        )
                      : const ModernHubGlyph(
                          key: ValueKey('menu'),
                          size: 26,
                        ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildSpinnerContainer() {
    final List<RadialActionSpec> actions = [
      getShopCloseActionSpec(context: context, ref: ref, onToggle: _toggle),
      getStatusActionSpec(context: context, ref: ref, onToggle: _toggle),
      getCreateProductActionSpec(context: context, ref: ref, onToggle: _toggle),
      getCreateReceiptActionSpec(context: context, ref: ref, onToggle: _toggle),
      getOrderActionSpec(context: context, ref: ref, onToggle: _toggle),
      getCalculatorActionSpec(
        context: context,
        onToggle: _toggle,
        onOpenCalculator: _openCalculator,
      ),
      getCustomAmountQrActionSpec(
          context: context, ref: ref, onToggle: _toggle),
    ];

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final double centerX = _shiftAnimation.value + 29;
        final double centerY = _shiftAnimation.value + 29;
        final double radius = 136.0 * _expandAnimation.value;

        return Positioned.fill(
          child: GestureDetector(
            onPanDown: (details) => _inertiaController.stop(),
            onPanStart: (details) {
              final pos = details.localPosition;
              final dx = pos.dx - (MediaQuery.of(context).size.width - centerX);
              final dy =
                  pos.dy - (MediaQuery.of(context).size.height - centerY);
              _startRotationAngle = math.atan2(dy, dx) - _rotationOffset;
              _lastDragTime = DateTime.now();
              _lastDragAngle = _rotationOffset;
            },
            onPanUpdate: (details) {
              final pos = details.localPosition;
              final dx = pos.dx - (MediaQuery.of(context).size.width - centerX);
              final dy =
                  pos.dy - (MediaQuery.of(context).size.height - centerY);
              final double currentAngle = math.atan2(dy, dx);

              final now = DateTime.now();
              if (_lastDragTime != null && _lastDragAngle != null) {
                final dt =
                    now.difference(_lastDragTime!).inMicroseconds / 1000000.0;
                if (dt > 0) {
                  _currentAngularVelocity =
                      (currentAngle - _startRotationAngle - _lastDragAngle!) /
                          dt;
                }
              }

              setState(() {
                _rotationOffset = currentAngle - _startRotationAngle;
              });

              _lastDragTime = now;
              _lastDragAngle = _rotationOffset;
            },
            onPanEnd: (details) {
              _startInertia(_currentAngularVelocity);
            },
            child: Stack(
              children: List.generate(actions.length, (index) {
                final double angle =
                    (index * (2 * math.pi / actions.length)) + _rotationOffset;
                final double x = math.cos(angle) * radius;
                final double y = math.sin(angle) * radius;

                return Positioned(
                  right: centerX - x - 36,
                  bottom: centerY - y - 36,
                  child: Transform.scale(
                    scale: _expandAnimation.value,
                    child: Opacity(
                      opacity: _expandAnimation.value.clamp(0.0, 1.0),
                      child: _buildActionItem(actions[index]),
                    ),
                  ),
                );
              }),
            ),
          ),
        );
      },
    );
  }

  Widget _buildActionItem(RadialActionSpec action) {
    return SizedBox(
      width: 72,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ModernGradientCircleButton(
            size: 48,
            colors: action.colors,
            onTap: action.onTap,
            child: action.iconBuilder(context),
          ),
          const SizedBox(height: 5),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
            decoration: BoxDecoration(
              color: const Color(0xFF111827).withValues(alpha: 0.88),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.18),
                width: 0.8,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.25),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Text(
              action.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 9.5,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: 0.1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
