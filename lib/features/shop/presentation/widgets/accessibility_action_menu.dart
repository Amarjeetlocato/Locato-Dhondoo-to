import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'package:locato/core/widgets/modular_components.dart';
import 'calculator_widget.dart';

class CalculatorState {
  final String expression;
  final String result;
  CalculatorState({this.expression = '', this.result = '0'});
}

class CalculatorNotifier extends Notifier<CalculatorState> {
  @override
  CalculatorState build() => CalculatorState();
  void update(CalculatorState newState) => state = newState;
}

final calculatorStateProvider =
    NotifierProvider<CalculatorNotifier, CalculatorState>(CalculatorNotifier.new);

class ActiveToolNotifier extends Notifier<String?> {
  @override
  String? build() => null;
  void set(String? tool) => state = tool;
}

final activeToolProvider =
    NotifierProvider<ActiveToolNotifier, String?>(ActiveToolNotifier.new);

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
            ref.read(calculatorStateProvider.notifier).update(CalculatorState());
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
                child: _ModernGradientCircleButton(
                  size: 44,
                  colors: const [Color(0xFF0D9488), Color(0xFF0F766E)],
                  onTap: _openCalculator,
                  child: const _ModernCalculatorGlyph(size: 22),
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
              child: _ModernGradientCircleButton(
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
                      : const _ModernHubGlyph(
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
    final l10n = context.l10n;
    final dashboard = ref.watch(shopkeeperDashboardControllerProvider).value;
    final shopId = dashboard?['shopId']?.toString();
    final currentStatus =
        dashboard?['status']?.toString().toUpperCase() ?? 'OPEN';
    final isOpenShop = currentStatus == 'OPEN';

    final List<_RadialActionSpec> actions = [
      _RadialActionSpec(
        label: isOpenShop ? l10n.closed : l10n.open,
        colors: isOpenShop
            ? const [Color(0xFFEF4444), Color(0xFFB91C1C)]
            : const [Color(0xFF22C55E), Color(0xFF15803D)],
        iconBuilder: (_) => _BadgeIconWrapper(
          icon: Icons.storefront_rounded,
          badgeColor: isOpenShop ? const Color(0xFFFCA5A5) : const Color(0xFF86EFAC),
          badgeIcon: isOpenShop ? Icons.power_settings_new_rounded : Icons.check_rounded,
        ),
        onTap: () {
          if (!ModularLogic.checkAuthOrLogin(context, ref)) return;
          if (!ModularLogic.validateShopOwnership(context, ref)) return;
          if (shopId != null) {
            final newStatus = isOpenShop ? 'CLOSED' : 'OPEN';
            ref
                .read(shopManagementControllerProvider.notifier)
                .updateShopStatus(shopId, newStatus);
          }
          _toggle();
        },
      ),
      _RadialActionSpec(
        label: l10n.addProduct,
        colors: const [Color(0xFF3B82F6), Color(0xFF1D4ED8)],
        iconBuilder: (_) => const _BadgeIconWrapper(
          icon: Icons.shopping_bag_rounded,
          badgeColor: Color(0xFF93C5FD),
          badgeIcon: Icons.add_rounded,
        ),
        onTap: () {
          if (!ModularLogic.checkAuthOrLogin(context, ref)) return;
          if (!ModularLogic.validateShopOwnership(context, ref)) return;
          _toggle();
          context.push('${AppRoutes.account}/${AppRoutes.addProduct}');
        },
      ),
      _RadialActionSpec(
        label: l10n.createReceipt,
        colors: const [Color(0xFFA855F7), Color(0xFF7E22CE)],
        iconBuilder: (_) => const _BadgeIconWrapper(
          icon: Icons.receipt_long_rounded,
          badgeColor: Color(0xFFE9D5FF),
          badgeIcon: Icons.edit_rounded,
        ),
        onTap: () {
          if (!ModularLogic.checkAuthOrLogin(context, ref)) return;
          if (!ModularLogic.validateShopOwnership(context, ref)) return;
          _toggle();
          context.push('${AppRoutes.orders}/create-receipt');
        },
      ),
      _RadialActionSpec(
        label: l10n.orders,
        colors: const [Color(0xFFF97316), Color(0xFFC2410C)],
        iconBuilder: (_) => const _BadgeIconWrapper(
          icon: Icons.inventory_2_rounded,
          badgeColor: Color(0xFFFED7AA),
          badgeIcon: Icons.local_shipping_rounded,
        ),
        onTap: () {
          if (!ModularLogic.checkAuthOrLogin(context, ref)) return;
          _toggle();
          context.push(AppRoutes.orders);
        },
      ),
      _RadialActionSpec(
        label: (l10n as dynamic).calculator ?? 'Calculator',
        colors: const [Color(0xFF14B8A6), Color(0xFF0F766E)],
        iconBuilder: (_) => const _ModernCalculatorGlyph(size: 24),
        onTap: () {
          _toggle();
          _openCalculator();
        },
      ),
      _RadialActionSpec(
        label: l10n.refreshFeed,
        colors: const [Color(0xFF6366F1), Color(0xFF4338CA)],
        iconBuilder: (_) => const Icon(
          Icons.sync_rounded,
          color: Colors.white,
          size: 24,
        ),
        onTap: () {
          _toggle();
          Future.wait([
            ref.read(shopControllerProvider.notifier).refresh(),
            ref.read(nearbyProductsControllerProvider.notifier).refresh(),
            ref.read(nearbyServicesControllerProvider.notifier).refresh(),
            ref.read(nearbyReelsControllerProvider.notifier).refresh(),
          ]).catchError((_) => []);
        },
      ),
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
              final dy = pos.dy - (MediaQuery.of(context).size.height - centerY);
              _startRotationAngle = math.atan2(dy, dx) - _rotationOffset;
              _lastDragTime = DateTime.now();
              _lastDragAngle = _rotationOffset;
            },
            onPanUpdate: (details) {
              final pos = details.localPosition;
              final dx = pos.dx - (MediaQuery.of(context).size.width - centerX);
              final dy = pos.dy - (MediaQuery.of(context).size.height - centerY);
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

  Widget _buildActionItem(_RadialActionSpec action) {
    return SizedBox(
      width: 72,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _ModernGradientCircleButton(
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

class _RadialActionSpec {
  final String label;
  final List<Color> colors;
  final WidgetBuilder iconBuilder;
  final VoidCallback onTap;

  const _RadialActionSpec({
    required this.label,
    required this.colors,
    required this.iconBuilder,
    required this.onTap,
  });
}

class _ModernGradientCircleButton extends StatefulWidget {
  final double size;
  final List<Color> colors;
  final VoidCallback onTap;
  final Widget child;
  final double borderWidth;

  const _ModernGradientCircleButton({
    required this.size,
    required this.colors,
    required this.onTap,
    required this.child,
    this.borderWidth = 1.5,
  });

  @override
  State<_ModernGradientCircleButton> createState() =>
      _ModernGradientCircleButtonState();
}

class _ModernGradientCircleButtonState
    extends State<_ModernGradientCircleButton> {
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

class _BadgeIconWrapper extends StatelessWidget {
  final IconData icon;
  final IconData badgeIcon;
  final Color badgeColor;

  const _BadgeIconWrapper({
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

class _ModernCalculatorGlyph extends StatelessWidget {
  final double size;
  const _ModernCalculatorGlyph({required this.size});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _ModernCalculatorPainter(),
    );
  }
}

class _ModernCalculatorPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final bodyRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.14, h * 0.08, w * 0.72, h * 0.84),
      Radius.circular(w * 0.16),
    );

    final bodyPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawRRect(bodyRect, bodyPaint);

    // Glowing dark-teal screen at top
    final screenRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.23, h * 0.17, w * 0.54, h * 0.2),
      Radius.circular(w * 0.06),
    );
    final screenPaint = Paint()
      ..color = const Color(0xFF0F172A)
      ..style = PaintingStyle.fill;
    canvas.drawRRect(screenRect, screenPaint);

    // Mini LED digit accent bar in display
    final displayBarPaint = Paint()
      ..color = const Color(0xFF2DD4BF)
      ..strokeCap = StrokeCap.round
      ..strokeWidth = h * 0.055;
    canvas.drawLine(
      Offset(w * 0.48, h * 0.27),
      Offset(w * 0.69, h * 0.27),
      displayBarPaint,
    );

    // 2x2 crisp keypad dots + '=' tall pill
    final keyPaint = Paint()
      ..color = const Color(0xFF0F766E)
      ..style = PaintingStyle.fill;
    final accentPaint = Paint()
      ..color = const Color(0xFFF59E0B)
      ..style = PaintingStyle.fill;

    final r = w * 0.075;
    // Left & middle keys (top row)
    canvas.drawCircle(Offset(w * 0.31, h * 0.52), r, keyPaint);
    canvas.drawCircle(Offset(w * 0.50, h * 0.52), r, keyPaint);
    // Left & middle keys (bottom row)
    canvas.drawCircle(Offset(w * 0.31, h * 0.72), r, keyPaint);
    canvas.drawCircle(Offset(w * 0.50, h * 0.72), r, keyPaint);

    // Tall '=' / action key on bottom-right
    final eqRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.62, h * 0.45, w * 0.14, h * 0.34),
      Radius.circular(w * 0.06),
    );
    canvas.drawRRect(eqRect, accentPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ModernHubGlyph extends StatelessWidget {
  final double size;
  const _ModernHubGlyph({super.key, required this.size});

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

    // 4 modern rounded bento tiles (top-right tilted accent tile)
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

    // Top-right diamond/accent pill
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
