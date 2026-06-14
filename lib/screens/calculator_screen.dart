import 'package:flutter/material.dart';
import 'dart:math';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _expression = '';
  String _result = '';

  final List<String> _buttons = [
    'AC', '+/-', '%', '/',
    '7', '8', '9', 'x',
    '4', '5', '6', '-',
    '1', '2', '3', '+',
    '0', '.', 'DEL', '=',
  ];

  void _onButtonPressed(String btn) {
    setState(() {
      switch (btn) {
        case 'AC':
          _expression = '';
          _result = '';
          break;
        case 'DEL':
          if (_expression.isNotEmpty) {
            _expression = _expression.substring(0, _expression.length - 1);
          }
          break;
        case '=':
          try {
            _result = _evaluate(_expression).toString();
          } catch (e) {
            _result = 'Error';
          }
          break;
        default:
          _expression += btn;
      }
    });
  }

  double _evaluate(String expression) {
    expression = expression.replaceAll('x', '*');
    List<String> tokens = [];
    String current = '';

    for (int i = 0; i < expression.length; i++) {
      String c = expression[i];
      if ('+-*/'.contains(c) && current.isNotEmpty) {
        tokens.add(current);
        tokens.add(c);
        current = '';
      } else {
        current += c;
      }
    }
    if (current.isNotEmpty) tokens.add(current);

    // Handle * and /
    List<String> temp = [];
    int i = 0;
    while (i < tokens.length) {
      if ((tokens[i] == '*' || tokens[i] == '/') && i > 0) {
        double a = double.parse(temp.removeLast());
        double b = double.parse(tokens[i + 1]);
        temp.add(tokens[i] == '*' ? (a * b).toString() : (a / b).toString());
        i += 2;
      } else {
        temp.add(tokens[i]);
        i++;
      }
    }

    // Handle + and -
    double result = double.parse(temp[0]);
    for (int j = 1; j < temp.length; j += 2) {
      double b = double.parse(temp[j + 1]);
      if (temp[j] == '+') result += b;
      if (temp[j] == '-') result -= b;
    }
    return result;
  }

  Color _getButtonColor(String btn) {
    if (['AC', '+/-', '%'].contains(btn)) return const Color(0xFFD4D4D2);
    if (['/', 'x', '-', '+', '='].contains(btn)) return const Color(0xFFFF9500);
    return const Color(0xFF333333);
  }

  Color _getTextColor(String btn) {
    if (['AC', '+/-', '%'].contains(btn)) return Colors.black;
    return Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(16),
              alignment: Alignment.bottomRight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _expression,
                    style: const TextStyle(
                      fontSize: 28,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _result,
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
            ),
            padding: const EdgeInsets.all(8),
            itemCount: _buttons.length,
            itemBuilder: (context, index) {
              String btn = _buttons[index];
              return GestureDetector(
                onTap: () => _onButtonPressed(btn),
                child: Container(
                  decoration: BoxDecoration(
                    color: _getButtonColor(btn),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      btn,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: _getTextColor(btn),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}