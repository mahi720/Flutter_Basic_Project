import 'package:flutter/material.dart';

void main() {
  runApp(Calculator());
}

class Calculator extends StatelessWidget {
  const Calculator({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp( debugShowCheckedModeBanner: false, home: CalculatorScreen());
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String output = '0';
  String _output = '0';
  double number1 = 0;
  double number2 = 0;
  String operand = '';
  // String expression = '';

  buttonPressed(String buttonText) {
    if (buttonText == 'C') {
      _output = '0';
      number1 = 0;
      number2 = 0;
      operand = '';
    } else if (buttonText == '+' ||
        buttonText == '-' ||
        buttonText == '*' ||
        buttonText == '/') {
      number1 = double.parse(output);
      operand = buttonText;
      _output = '0';
    } else if (buttonText == '=') {
      number2 = double.parse(output);

      switch (operand) {
        case '+':
          _output = (number1 + number2).toString();
          break;

        case '-':
          _output = (number1 - number2).toString();
          break;

        case '*':
          _output = (number1 * number2).toString();
          break;

        case '/':
          _output = (number1 / number2).toString();
          break;
      }

      number1 = 0;
      number2 = 0;
      operand = '';
    } else {
      _output += buttonText;
    }

    setState(() {
      output = double.parse(_output).toStringAsFixed(2).replaceAll(RegExp(r'\.00$'),'');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        title: const Text(
          'Calculator App',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.grey[850],
      ),
      body: Column(
        children: [
          const Spacer(),
          Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 12),
            child: Text(
              output,
              style: const TextStyle(fontSize: 48, color: Colors.white),
            ),
          ),

          const Divider(color: Colors.grey, height: 1,),
               Column(
                children: [
                  Row(
                    children: [
                      buildButton('7', Colors.grey[800]!),
                      buildButton('8', Colors.grey[800]!),
                      buildButton('9', Colors.grey[800]!),
                      buildButton('/', Colors.orange),
                    ],
                  ),
                  Row(
                    children: [
                      buildButton('4', Colors.grey[800]!),
                      buildButton('5', Colors.grey[800]!),
                      buildButton('6', Colors.grey[800]!),
                      buildButton('*', Colors.orange),
                    ],
                  ),
                  Row(
                    children: [
                      buildButton('1', Colors.grey[800]!),
                      buildButton('2', Colors.grey[800]!),
                      buildButton('3', Colors.grey[800]!),
                      buildButton('-', Colors.orange),
                    ],
                  ),
                  Row(
                    children: [
                      buildButton('.', Colors.grey[800]!),
                      buildButton('0', Colors.grey[800]!),
                      buildButton('C', Colors.redAccent),
                      buildButton('+', Colors.orange),
                    ],
                  ),
                  Row(children: [buildButton("=", Colors.green)]),
                ],
              ),
        ],
      ),
    );
  }

  Widget buildButton(String buttonText, Color buttonColor) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(8),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.all(24),
            backgroundColor: buttonColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          onPressed: () {
            buttonPressed(buttonText);
          },
          child: Text(
            buttonText,
            style: const TextStyle(fontSize: 24, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
