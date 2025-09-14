import 'package:flutter/material.dart';
import 'package:expressions/expressions.dart';
import 'dart:math';

void main() => runApp(const CalculatorApp());

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator by Luk',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _expression = '';
  String _result = '';
   // ✅ Add helper function here
  String preprocessSqrt(String input) {
    final regex = RegExp(r'√(\d+(\.\d+)?)');
    return input.replaceAllMapped(regex, (match) {
      return 'sqrt(${match.group(1)})';
    });
  }

  void _onPressed(String value) {
    setState(() {
      if (value == 'C') {
        _expression = '';
        _result = '';
      } else if (value == '=') {
        try {
          final exp = Expression.parse(preprocessSqrt(_expression)
          .replaceAll('×', '*')
          .replaceAll('÷', '/')); // ✅ NEW: Replace √ with sqrt());
          final context = {
            'sqrt': (num x) => sqrt(x),
          };
          final evaluator = const ExpressionEvaluator();
          final evalResult = evaluator.eval(exp, context); // ✅ Use context here
          
          _result = '= $evalResult';
        } catch (e) {
          _result = '= Error';
        }
      } else {
        _expression += value;
        _result = '';
      }
    });
  }

  Widget _buildButton(String label, {Color? color}) {
    return ElevatedButton(
      onPressed: () => _onPressed(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: color ?? Colors.grey[200],
        foregroundColor: Colors.black,
        padding: const EdgeInsets.symmetric(vertical: 24),
        textStyle: const TextStyle(fontSize: 24),
      ),
      child: Text(label),
    );
  }

  @override
  Widget build(BuildContext context) {
    final displayText = '$_expression $_result';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculator by Luk'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: SizedBox(
          width: 400, // Fixed width for desktop layout
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                alignment: Alignment.centerRight,
                child: Text(
                  displayText,
                  style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const Divider(),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 4,
                  padding: const EdgeInsets.all(8),
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  children: [
                    _buildButton('7'),
                    _buildButton('8'),
                    _buildButton('9'),
                    _buildButton('÷', color: Colors.orange),
                    _buildButton('4'),
                    _buildButton('5'),
                    _buildButton('6'),
                    _buildButton('×', color: Colors.orange),
                    _buildButton('1'),
                    _buildButton('2'),
                    _buildButton('3'),
                    _buildButton('-', color: Colors.orange),
                    _buildButton('0'),
                    _buildButton('C', color: Colors.redAccent),
                    _buildButton('=', color: Colors.green),
                    _buildButton('+', color: Colors.orange),
                    _buildButton('√', color: Colors.purple), // ✅ NEW: Square root button
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
