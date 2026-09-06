import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:math_expressions/math_expressions.dart';
import 'accessibility_action_menu.dart';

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
      String finalExpression = _expression.replaceAll('×', '*').replaceAll('÷', '/');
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
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      _expression,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 18, color: Colors.grey, letterSpacing: 1.1),
                    ),
                    const SizedBox(height: 2),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        _result,
                        style: const TextStyle(fontSize: 44, fontWeight: FontWeight.bold, color: Colors.black),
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
        width: 54, // Reduced size slightly for one-handed safety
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
          ? const Icon(Icons.backspace_outlined, size: 16, color: Colors.black87)
          : Text(
              label,
              style: TextStyle(
                fontSize: 16,
                fontWeight: isOperator || isSpecial ? FontWeight.w500 : FontWeight.w400,
                color: textColor,
              ),
            ),
      ),
    );
  }
}
