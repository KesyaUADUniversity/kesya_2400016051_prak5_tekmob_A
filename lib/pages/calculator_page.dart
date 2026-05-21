import 'package:flutter/material.dart';
import '../models/user_profile.dart';

class CalculatorPage extends StatefulWidget {
  final UserProfile user;

  const CalculatorPage({super.key, required this.user});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String _display = '0';
  String _previousValue = '';
  String _operation = '';
  bool _shouldResetDisplay = false;

  final List<String> _buttons = [
    'AC', '+/-', '%', '÷',
    '7', '8', '9', '×',
    '4', '5', '6', '-',
    '1', '2', '3', '+',
    '0', '.', '=',
  ];

  void _onButtonPressed(String value) {
    setState(() {
      if (value == 'AC') {
        _display = '0';
        _previousValue = '';
        _operation = '';
      } else if (value == '+/-') {
        _display = (double.parse(_display) * -1).toString();
      } else if (value == '%') {
        _display = (double.parse(_display) / 100).toString();
      } else if (value == '÷' || value == '×' || value == '-' || value == '+') {
        _previousValue = _display;
        _operation = value;
        _shouldResetDisplay = true;
      } else if (value == '.') {
        if (!_display.contains('.')) {
          _display += '.';
        }
      } else if (value == '=') {
        if (_operation.isNotEmpty && _previousValue.isNotEmpty) {
          final num1 = double.parse(_previousValue);
          final num2 = double.parse(_display);
          double result;

          switch (_operation) {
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
                _previousValue = '';
                _operation = '';
                return;
              }
              result = num1 / num2;
              break;
            default:
              return;
          }

          _display = result.toString();
          if (_display.endsWith('.0')) {
            _display = _display.substring(0, _display.length - 2);
          }
          _previousValue = '';
          _operation = '';
        }
      } else {
        // Number button
        if (_shouldResetDisplay) {
          _display = value;
          _shouldResetDisplay = false;
        } else {
          _display = _display == '0' ? value : _display + value;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header dengan nama user
            Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: const Color(0xFF06B6D4),
                    backgroundImage: AssetImage(widget.user.photoPath),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Halo, ${widget.user.name.split(' ')[0]}!',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Silakan hitung',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[400],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const Spacer(),

            // Display
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(32),
              alignment: Alignment.centerRight,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (_operation.isNotEmpty)
                    Text(
                      '$_previousValue $_operation',
                      style: TextStyle(
                        fontSize: 24,
                        color: Colors.grey[400],
                      ),
                    ),
                  const SizedBox(height: 8),
                  Text(
                    _display,
                    style: const TextStyle(
                      fontSize: 64,
                      fontWeight: FontWeight.w300,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            const Spacer(),

            // Calculator Buttons
            Container(
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: _buttons.length,
                itemBuilder: (context, index) {
                  final button = _buttons[index];
                  final isZero = button == '0';
                  final isOperator = ['÷', '×', '-', '+', '='].contains(button);
                  final isFunction = ['AC', '+/-', '%'].contains(button);

                  return _buildButton(
                    button,
                    isZero: isZero,
                    isOperator: isOperator,
                    isFunction: isFunction,
                  );
                },
              ),
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildButton(
    String text, {
    required bool isZero,
    required bool isOperator,
    required bool isFunction,
  }) {
    Color buttonColor;
    Color textColor;

    if (isOperator) {
      buttonColor = const Color(0xFF06B6D4);
      textColor = Colors.white;
    } else if (isFunction) {
      buttonColor = const Color(0xFF334155);
      textColor = const Color(0xFF06B6D4);
    } else {
      buttonColor = const Color(0xFF1E293B);
      textColor = Colors.white;
    }

    return GestureDetector(
      onTap: () => _onButtonPressed(text),
      child: Container(
        decoration: BoxDecoration(
          color: buttonColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: isZero ? 28 : 24,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }
}