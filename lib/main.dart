import 'package:flutter/material.dart';

void main() {
  runApp(const MyCalculator());
}

class MyCalculator extends StatefulWidget {
  const MyCalculator({super.key});

  @override
  State<MyCalculator> createState() => _MyCalculatorState();
}

class _MyCalculatorState extends State<MyCalculator> {
  String _display = '0';
  String _previous = '';
  String _operation = '';
  bool _shouldReset = false;

  void _onButtonPressed(String value) {
    setState(() {
      if (value == 'C') {
        _display = '0';
        _previous = '';
        _operation = '';
        _shouldReset = false;
      } 
      else if (value == '⌫') {
        if (_display.length > 1) {
          _display = _display.substring(0, _display.length - 1);
        } else {
          _display = '0';
        }
      } 
      else if (['+', '-', '×', '÷'].contains(value)) {
        _previous = _display;
        _operation = value;
        _shouldReset = true;
      } 
      else if (value == '=') {
        if (_previous.isNotEmpty && _operation.isNotEmpty) {
          double num1 = double.parse(_previous);
          double num2 = double.parse(_display);
          double result = 0;

          switch (_operation) {
            case '+': result = num1 + num2; break;
            case '-': result = num1 - num2; break;
            case '×': result = num1 * num2; break;
            case '÷': 
              result = num2 != 0 ? num1 / num2 : 0; 
              break;
          }

          _display = result.toStringAsFixed(2).replaceAll(RegExp(r'\.00$'), '');
          _previous = '';
          _operation = '';
          _shouldReset = true;
        }
      } 
      else {
        if (_shouldReset || _display == '0') {
          _display = value;
          _shouldReset = false;
        } else {
          _display = _display + value;
        }
      }
    });
  }

  Widget _buildButton(String text, {Color? color, double flex = 1}) {
    return Expanded(
      flex: flex.toInt(),
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: ElevatedButton(
          onPressed: () => _onButtonPressed(text),
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? Colors.grey[850],
            foregroundColor: Colors.white,
            padding: const EdgeInsets.all(20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            text,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'آلة حاسبة',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('آلة حاسبة بسيطة'),
          backgroundColor: Colors.black,
          centerTitle: true,
        ),
        body: Column(
          children: [
            // شاشة العرض
            Container(
              padding: const EdgeInsets.all(24),
              alignment: Alignment.centerRight,
              height: 180,
              color: Colors.black,
              child: Text(
                _display,
                style: const TextStyle(
                  fontSize: 60,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            
            // الأزرار
            Expanded(
              child: Column(
                children: [
                  Row(children: [
                    _buildButton('C', color: Colors.red[700]),
                    _buildButton('⌫', color: Colors.orange),
                    _buildButton('÷', color: Colors.orange),
                  ]),
                  Row(children: [
                    _buildButton('7'),
                    _buildButton('8'),
                    _buildButton('9'),
                    _buildButton('×', color: Colors.orange),
                  ]),
                  Row(children: [
                    _buildButton('4'),
                    _buildButton('5'),
                    _buildButton('6'),
                    _buildButton('-', color: Colors.orange),
                  ]),
                  Row(children: [
                    _buildButton('1'),
                    _buildButton('2'),
                    _buildButton('3'),
                    _buildButton('+', color: Colors.orange),
                  ]),
                  Row(children: [
                    _buildButton('0', flex: 2),
                    _buildButton('.'),
                    _buildButton('=', color: Colors.green[700]),
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}