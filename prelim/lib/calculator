import 'package:flutter/material.dart';
import 'dart:math';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  
  String _display = '0';
  String _firstOperand = '';
  String _operator = '';
  bool _shouldResetDisplay = false;
  String _expression = '';

  
  @override
  void initState() {
    super.initState();
    _display = '0';
    _firstOperand = '';
    _operator = '';
    _shouldResetDisplay = false;
    _expression = '';
  }

  
  void _onNumberPressed(String number) {
    setState(() {
      if (_display == '0' || _shouldResetDisplay) {
        _display = number;
        _shouldResetDisplay = false;
      } else {
        _display += number;
      }
    });
  }

  
  void _onDecimalPressed() {
    setState(() {
      if (_shouldResetDisplay) {
        _display = '0.';
        _shouldResetDisplay = false;
      } else if (!_display.contains('.')) {
        _display += '.';
      }
    });
  }

  
  void _onOperatorPressed(String operator) {
    setState(() {
      _firstOperand = _display;
      _operator = operator;
      _expression = '$_display $operator';
      _shouldResetDisplay = true;
    });
  }

  
  void _calculateRadius() {
    setState(() {
      double radius = double.tryParse(_display) ?? 0;
      double area = pi * radius * radius;
      double circumference = 2 * pi * radius;

      _expression =
          'Radius: $radius\nArea: ${area.toStringAsFixed(2)}\nCircumference: ${circumference.toStringAsFixed(2)}';

      _display = area.toStringAsFixed(2);
      _shouldResetDisplay = true;
    });
  }

  
  void _calculate() {
    if (_firstOperand.isEmpty || _operator.isEmpty) return;

    double num1 = double.tryParse(_firstOperand) ?? 0;
    double num2 = double.tryParse(_display) ?? 0;
    double result = 0;

    setState(() {
      switch (_operator) {
        case '+':
          result = num1 + num2;
          break;
        case '-':
          result = num1 - num2;
          break;
        case '×':
          result = num1 * num2;
          break;
        case '÷':
          if (num2 == 0) {
            _display = 'Error';
            _expression = 'Cannot divide by zero';
            _firstOperand = '';
            _operator = '';
            _shouldResetDisplay = true;
            return;
          }
          result = num1 / num2;
          break;
      }

      _expression =
          '$_firstOperand $_operator $num2 = ${_formatResult(result)}';
      _display = _formatResult(result);
      _firstOperand = '';
      _operator = '';
      _shouldResetDisplay = true;
    });
  }

  void _clear() {
    setState(() {
      _display = '0';
      _firstOperand = '';
      _operator = '';
      _shouldResetDisplay = false;
      _expression = '';
    });
  }

  void _backspace() {
    setState(() {
      if (_display.length > 1) {
        _display = _display.substring(0, _display.length - 1);
      } else {
        _display = '0';
      }
    });
  }

  String _formatResult(double result) {
    if (result.isNaN || result.isInfinite) return 'Error';
    if (result == result.toInt()) return result.toInt().toString();

    return result
        .toStringAsFixed(4)
        .replaceAll(RegExp(r'0+$'), '')
        .replaceAll(RegExp(r'\.$'), '');
  }

  Widget _buildButton(
    String text, {
    Color? backgroundColor,
    Color? textColor,
    VoidCallback? onPressed,
    int flex = 1,
  }) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Material(
          color: backgroundColor ?? const Color(0xFF333333),
          borderRadius: BorderRadius.circular(16),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: onPressed,
            child: Container(
              height: 70,
              alignment: Alignment.center,
              child: Text(
                text,
                style: TextStyle(
                  fontSize: text.length > 3 ? 16 : 28,
                  fontWeight: FontWeight.w500,
                  color: textColor ?? Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Simple Calculator'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: Container(
                padding: const EdgeInsets.all(24),
                alignment: Alignment.bottomRight,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      _expression,
                      style: TextStyle(color: Colors.grey[600], fontSize: 18),
                      textAlign: TextAlign.right,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      _display,
                      style: const TextStyle(
                        fontSize: 64,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                children: [
                  Row(
                    children: [
                      _buildButton('C',
                          backgroundColor: Colors.red, onPressed: _clear),
                      _buildButton('⌫',
                          backgroundColor: Colors.grey,
                          onPressed: _backspace),
                      _buildButton('Radius',
                          backgroundColor: Colors.green,
                          onPressed: _calculateRadius),
                      _buildButton('÷',
                          backgroundColor: Colors.blue,
                          onPressed: () => _onOperatorPressed('÷')),
                    ],
                  ),
                  Row(
                    children: [
                      _buildButton('7',
                          onPressed: () => _onNumberPressed('7')),
                      _buildButton('8',
                          onPressed: () => _onNumberPressed('8')),
                      _buildButton('9',
                          onPressed: () => _onNumberPressed('9')),
                      _buildButton('×',
                          backgroundColor: Colors.blue,
                          onPressed: () => _onOperatorPressed('×')),
                    ],
                  ),
                  Row(
                    children: [
                      _buildButton('4',
                          onPressed: () => _onNumberPressed('4')),
                      _buildButton('5',
                          onPressed: () => _onNumberPressed('5')),
                      _buildButton('6',
                          onPressed: () => _onNumberPressed('6')),
                      _buildButton('-',
                          backgroundColor: Colors.blue,
                          onPressed: () => _onOperatorPressed('-')),
                    ],
                  ),
                  Row(
                    children: [
                      _buildButton('1',
                          onPressed: () => _onNumberPressed('1')),
                      _buildButton('2',
                          onPressed: () => _onNumberPressed('2')),
                      _buildButton('3',
                          onPressed: () => _onNumberPressed('3')),
                      _buildButton('+',
                          backgroundColor: Colors.blue,
                          onPressed: () => _onOperatorPressed('+')),
                    ],
                  ),
                  Row(
                    children: [
                      _buildButton('00', onPressed: () {
                        _onNumberPressed('0');
                        _onNumberPressed('0');
                      }),
                      _buildButton('0',
                          onPressed: () => _onNumberPressed('0')),
                      _buildButton('.', onPressed: _onDecimalPressed),
                      _buildButton('=',
                          backgroundColor: Colors.orange,
                          onPressed: _calculate),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
