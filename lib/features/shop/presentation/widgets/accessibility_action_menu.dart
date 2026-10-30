import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:locato/core/router/route_names.dart';
import 'package:locato/features/shop/presentation/controllers/shop_provider.dart';
import 'package:locato/core/services/theme_provider.dart';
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

final calculatorStateProvider = NotifierProvider<CalculatorNotifier, CalculatorState>(CalculatorNotifier.new);

class ActiveToolNotifier extends Notifier<String?> {
  @override
  String? build() => null;
  void set(String? tool) => state = tool;
}

final activeToolProvider = NotifierProvider<ActiveToolNotifier, String?>(ActiveToolNotifier.new);

class AccessibilityActionMenu extends ConsumerStatefulWidget {
  const AccessibilityActionMenu({super.key});

  @override
  ConsumerState<AccessibilityActionMenu> createState() => _AccessibilityActionMenuState();
}

class _AccessibilityActionMenuState extends ConsumerState<AccessibilityActionMenu> with TickerProviderStateMixin {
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
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _expandAnimation = CurvedAnimation(
      curve: const Interval(0.0, 0.7, curve: Curves.easeOutBack),
      parent: _controller,
    );
    _shiftAnimation = Tween<double>(begin: 0.0, end: 120.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.fastOutSlowIn),
    );

    _inertiaController = AnimationController(vsync: this, lowerBound: double.negativeInfinity, upperBound: double.infinity);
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
      0.8, // Friction coefficient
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
                color: Colors.black.withValues(alpha: 0.4),
              ),
            ),
          ),
        
        if (_isOpen)
          _buildSpinnerContainer(),

        if (activeTool == 'calculator' && !_isOpen)
          Positioned(
            right: 8,
            bottom: 80,
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 300),
              builder: (context, val, child) => Transform.scale(
                scale: val,
                child: FloatingActionButton.small(
                  onPressed: _openCalculator,
                  backgroundColor: Colors.teal,
                  child: const Icon(Icons.calculate, color: Colors.white, size: 20),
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
              child: GestureDetector(
                onTap: _toggle,
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: _isOpen ? Colors.red : Colors.blueAccent,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.3), 
                        blurRadius: 10, 
                        offset: const Offset(0, 4)
                      )
                    ],
                  ),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: _isOpen 
                      ? const Icon(Icons.close, key: ValueKey('close'), color: Colors.white, size: 28)
                      : const Icon(Icons.apps, key: ValueKey('menu'), color: Colors.white, size: 28),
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
    final currentStatus = dashboard?['status']?.toString().toUpperCase() ?? 'OPEN';

    final List<Map<String, dynamic>> actions = [
      {
        'label': currentStatus == 'OPEN' ? l10n.closed : l10n.open, 
        'icon': currentStatus == 'OPEN' ? Icons.store_sharp : Icons.storefront, 
        'color': currentStatus == 'OPEN' ? Colors.red : Colors.green, 
        'onTap': () {
          if (!ModularLogic.checkAuthOrLogin(context, ref)) return;
          if (!ModularLogic.validateShopOwnership(context, ref)) return;
          if (shopId != null) {
            final newStatus = currentStatus == 'OPEN' ? 'CLOSED' : 'OPEN';
            ref.read(shopManagementControllerProvider.notifier).updateShopStatus(shopId, newStatus);
          }
          _toggle();
        }
      },
      {
        'label': l10n.addProduct, 
        'icon': Icons.add_shopping_cart, 
        'color': Colors.blue, 
        'onTap': () {
          if (!ModularLogic.checkAuthOrLogin(context, ref)) return;
          if (!ModularLogic.validateShopOwnership(context, ref)) return;
          context.push('${AppRoutes.account}/${AppRoutes.addProduct}');
          _toggle();
        }
      },
      {
        'label': l10n.toggleTheme, 
        'icon': Icons.brightness_6, 
        'color': Colors.purple, 
        'onTap': () { 
          ref.read(themeProvider.notifier).toggleTheme();
          _toggle(); 
        }
      },
      {
        'label': l10n.orders, 
        'icon': Icons.list_alt, 
        'color': Colors.orange, 
        'onTap': () {
          if (!ModularLogic.checkAuthOrLogin(context, ref)) return;
          context.push(AppRoutes.orders);
          _toggle();
        }
      },
      {'label': (l10n as dynamic).calculator ?? 'Calculator', 'icon': Icons.calculate, 'color': Colors.teal, 'onTap': () {
        _toggle();
        _openCalculator();
      }},
      {'label': l10n.refreshFeed, 'icon': Icons.refresh, 'color': Colors.indigo, 'onTap': () {
        _toggle();
        Future.wait([
          ref.read(shopControllerProvider.notifier).refresh(),
          ref.read(nearbyProductsControllerProvider.notifier).refresh(),
          ref.read(nearbyServicesControllerProvider.notifier).refresh(),
          ref.read(nearbyReelsControllerProvider.notifier).refresh(),
        ]).catchError((_) => []);
      }},
    ];

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final double centerX = _shiftAnimation.value + 28;
        final double centerY = _shiftAnimation.value + 28;
        final double radius = 130.0 * _expandAnimation.value;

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
                final dt = now.difference(_lastDragTime!).inMicroseconds / 1000000.0;
                if (dt > 0) {
                  _currentAngularVelocity = (currentAngle - _startRotationAngle - _lastDragAngle!) / dt;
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
                final double angle = (index * (2 * math.pi / actions.length)) + _rotationOffset;
                final double x = math.cos(angle) * radius;
                final double y = math.sin(angle) * radius;

                return Positioned(
                  right: centerX - x - 30,
                  bottom: centerY - y - 30,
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

  Widget _buildActionItem(Map<String, dynamic> action) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FloatingActionButton.small(
          heroTag: 'action_${action['label']}',
          onPressed: action['onTap'],
          backgroundColor: action['color'],
          child: Icon(action['icon'], color: Colors.white, size: 20),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            action['label'],
            style: const TextStyle(fontSize: 8, fontWeight: FontWeight.bold, color: Colors.black87),
          ),
        ),
      ],
    );
  }
}
