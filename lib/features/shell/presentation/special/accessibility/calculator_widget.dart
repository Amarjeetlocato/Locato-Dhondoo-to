import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:math_expressions/math_expressions.dart';
import 'package:locato/core/l10n/l10n_extension.dart';
import 'accessibility_menu.dart';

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

RadialActionSpec getCalculatorActionSpec({
  required BuildContext context,
  required VoidCallback onToggle,
  required VoidCallback onOpenCalculator,
}) {
  final l10n = context.l10n;

  return RadialActionSpec(
    label: (l10n as dynamic).calculator ?? 'Calculator',
    colors: const [Color(0xFF14B8A6), Color(0xFF0F766E)],
    iconBuilder: (_) => const ModernCalculatorGlyph(size: 24),
    onTap: () {
      onToggle();
      onOpenCalculator();
    },
  );
}

class CalculatorWidget extends ConsumerStatefulWidget {
  final VoidCallback? onMinimize;
  final VoidCallback? onCancel;

  const CalculatorWidget({super.key, this.onMinimize, this.onCancel});

  @override
  ConsumerState<CalculatorWidget> createState() => _CalculatorWidgetState();
}

class _CalculatorWidgetState extends ConsumerState<CalculatorWidget> {
  late String _expression;
  late String _result;

  @override
  void initState() {
    super.initState();
    final savedState = ref.read(calculatorStateProvider);
    _expression = savedState.expression;
    _result = savedState.result;
  }

  void _updateState() {
    ref.read(calculatorStateProvider.notifier).update(
          CalculatorState(expression: _expression, result: _result),
        );
  }

  void _onPressed(String text) {
    setState(() {
      if (text == 'AC') {
        _expression = '';
        _result = '0';
      } else if (text == '⌫') {
        if (_expression.isNotEmpty) {
          _expression = _expression.substring(0, _expression.length - 1);
        }
      } else if (text == '=') {
        _calculateResult();
      } else if (text == '%') {
        if (_expression.isNotEmpty) {
          _expression += '/100';
          _calculateResult();
        }
      } else {
        _expression += text;
      }
    });
    _updateState();
  }

  void _calculateResult() {
    if (_expression.isEmpty) return;
    try {
      String finalExpression =
          _expression.replaceAll('×', '*').replaceAll('÷', '/');
      ContextModel cm = ContextModel();
      Expression exp = ShuntingYardParser().parse(finalExpression);
      double eval = exp.evaluate(EvaluationType.REAL, cm);

      setState(() {
        _result = eval.toString();
        if (_result.endsWith('.0')) {
          _result = _result.substring(0, _result.length - 2);
        }
      });
    } catch (e) {
      setState(() {
        _result = 'Error';
      });
    }
    _updateState();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final toolWidth = screenWidth * 0.85;

    return Container(
      width: toolWidth,
      margin: const EdgeInsets.only(bottom: 20, right: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F1EB),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 20,
            offset: const Offset(0, 10),
          )
        ],
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.7,
        ),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: widget.onMinimize,
                      icon: const Icon(Icons.remove, color: Colors.grey, size: 20),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                    Container(
                      width: 32,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey[400],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    IconButton(
                      onPressed: widget.onCancel,
                      icon: const Icon(Icons.close, color: Colors.grey, size: 20),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
              ),
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      _expression,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 18,
                          color: Colors.grey,
                          letterSpacing: 1.1),
                    ),
                    const SizedBox(height: 2),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        _result,
                        style: const TextStyle(
                            fontSize: 44,
                            fontWeight: FontWeight.bold,
                            color: Colors.black),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                child: Column(
                  children: [
                    _buildButtonRow(['AC', '%', '⌫', '÷']),
                    _buildButtonRow(['7', '8', '9', '×']),
                    _buildButtonRow(['4', '5', '6', '-']),
                    _buildButtonRow(['1', '2', '3', '+']),
                    _buildButtonRow(['00', '0', '.', '=']),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildButtonRow(List<String> labels) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: labels.map((label) => _buildButton(label)).toList(),
      ),
    );
  }

  Widget _buildButton(String label) {
    bool isOperator = ['÷', '×', '-', '+'].contains(label);
    bool isSpecial = ['AC', '%', '⌫'].contains(label);
    bool isEquals = label == '=';

    Color bgColor;
    Color textColor = Colors.black87;

    if (isEquals) {
      bgColor = const Color(0xFFEB7A4D);
      textColor = Colors.white;
    } else if (isOperator || isSpecial) {
      bgColor = const Color(0xFFE3E1DA);
    } else {
      bgColor = const Color(0xFFF7F6F2);
    }

    return GestureDetector(
      onTap: () => _onPressed(label),
      child: Container(
        width: 54,
        height: 54,
        decoration: BoxDecoration(
          color: bgColor,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 2,
              offset: const Offset(0, 1),
            )
          ],
        ),
        alignment: Alignment.center,
        child: label == '⌫'
            ? const Icon(Icons.backspace_outlined,
                size: 16, color: Colors.black87)
            : Text(
                label,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: isOperator || isSpecial
                      ? FontWeight.w500
                      : FontWeight.w400,
                  color: textColor,
                ),
              ),
      ),
    );
  }
}

class ModernCalculatorGlyph extends StatelessWidget {
  final double size;
  const ModernCalculatorGlyph({super.key, required this.size});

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
