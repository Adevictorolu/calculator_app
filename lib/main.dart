import 'package:flutter/material.dart';

void main() {
  runApp(CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculator',
      theme: ThemeData.dark(),
      home: CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  @override
  _CalculatorScreenState createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String userInput = '';
  String result = '0';

  final List<String> buttons = [
    'C', 'DEL', '%', '/',
    '7', '8', '9', '*',
    '4', '5', '6', '-',
    '1', '2', '3', '+',
    '00', '0', '.', '='
  ];

  void buttonPressed(String text) {
    setState(() {
      if (text == 'C') {
        userInput = '';
        result = '0';
      } else if (text == 'DEL') {
        if (userInput.isNotEmpty) {
          userInput = userInput.substring(0, userInput.length - 1);
        }
      } else if (text == '=') {
        calculateResult();
      } else {
        userInput += text;
      }
    });
  }

  void calculateResult() {
    try {
      String expression = userInput;

      // Replace x with * if needed
      expression = expression.replaceAll('×', '*').replaceAll('÷', '/');

      // Evaluate manually
      double eval = evaluateExpression(expression);
      result = eval.toString();
    } catch (e) {
      result = 'Error';
    }
  }

  double evaluateExpression(String expression) {
    // Simple evaluation using split operators - no external package
    List<String> tokens = expression.split(RegExp(r'(\+|\-|\*|\/)'));

    if (tokens.length == 1) return double.tryParse(tokens[0]) ?? 0.0;

    double total = double.parse(tokens[0]);
    int index = tokens[0].length;

    while (index < expression.length) {
      String op = expression[index];
      index++;
      String num = '';
      while (index < expression.length && RegExp(r'[0-9.]').hasMatch(expression[index])) {
        num += expression[index];
        index++;
      }

      double number = double.parse(num);
      if (op == '+') {
        total += number;
      } else if (op == '-') {
        total -= number;
      } else if (op == '*') {
        total *= number;
      } else if (op == '/') {
        total /= number;
      }
    }

    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.all(20),
              alignment: Alignment.bottomRight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    userInput,
                    style: TextStyle(color: Colors.white, fontSize: 30),
                  ),
                  SizedBox(height: 10),
                  Text(
                    result,
                    style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              padding: EdgeInsets.all(10),
              child: GridView.builder(
                itemCount: buttons.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4),
                itemBuilder: (context, index) {
                  return CalculatorButton(
                    text: buttons[index],
                    callback: () => buttonPressed(buttons[index]),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CalculatorButton extends StatelessWidget {
  final String text;
  final VoidCallback callback;

  CalculatorButton({required this.text, required this.callback});

  @override
  Widget build(BuildContext context) {
    Color bgColor = Colors.grey[850]!;
    Color textColor = Colors.white;

    if (text == 'C') {
      bgColor = Colors.red;
    } else if (text == 'DEL') {
      bgColor = Colors.orange;
    } else if (text == '=') {
      bgColor = Colors.blue;
    }

    return GestureDetector(
      onTap: callback,
      child: Container(
        margin: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(color: textColor, fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
