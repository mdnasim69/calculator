import 'package:flutter/material.dart';

void main() {
  runApp(Calculator());
}

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Home());
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String _output = '0';
  String _input = '0';
  String _ope = '';
  double num1 = 0;
  double num2 = 0;

  void CAll(String value) {
    setState(() {
      if (value == 'C') {
        _output = '0';
        _input = '0';
        _ope = '';
        num1 = 0;
        num2 = 0;
      } else if (value == '=') {
        num2 = double.parse(_input);
        if (_ope == '+') {
          _output = (num1 + num2).toString();
        } else if (_ope == '-') {
          _output = (num1 - num2).toString();
        } else if (_ope == '*') {
          _output = (num1 * num2).toString();
        } else if (_ope == '÷') {
          _output = num2 != 0 ? (num1 / num2).toString() : 'Error';
        } else if (_ope == '%') {
          _output = (double.parse(_input) / 100).toString();
          _input = _output;
        }
      } else if (['+', '-', '*', '÷'].contains(value)) {
        num1 = double.parse(_input);
        _ope = value;
        _input = '';
        return;
      } else {
        if (_input == '0') {
          _input = value;
        } else {
          _input += value;
        }
        _output = _input;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (_, __) {
        debugPrint('Exit from calculator');
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          title: Text("Calculator"),
          backgroundColor: Colors.orange[300],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                alignment: Alignment.bottomRight,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      padding: EdgeInsets.only(top: 16, bottom: 16),
                      child: Text(
                        "$num1 $_ope $_input",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Text(
                      _output,
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 48),
                  ],
                ),
              ),
              Row(
                children: [
                  Button(
                    onTap: () {
                      CAll("7");
                    },
                    text: '7',
                  ),
                  Button(
                    onTap: () {
                      CAll("8");
                    },
                    text: '8',
                  ),
                  Button(
                    onTap: () {
                      CAll("9");
                    },
                    text: '9',
                  ),
                  Button(
                    onTap: () {
                      CAll("+");
                    },
                    text: '+',
                    color: Colors.orange,
                  ),
                ],
              ),
              Row(
                children: [
                  Button(
                    onTap: () {
                      CAll("4");
                    },
                    text: '4',
                  ),
                  Button(
                    onTap: () {
                      CAll("5");
                    },
                    text: '5',
                  ),
                  Button(
                    onTap: () {
                      CAll("6");
                    },
                    text: '6',
                  ),
                  Button(
                    onTap: () {
                      CAll("-");
                    },
                    text: '-',
                    color: Colors.orange,
                  ),
                ],
              ),
              Row(
                children: [
                  Button(
                    onTap: () {
                      CAll("1");
                    },
                    text: '1',
                  ),
                  Button(
                    onTap: () {
                      CAll("2");
                    },
                    text: '2',
                  ),
                  Button(
                    onTap: () {
                      CAll("3");
                    },
                    text: '3',
                  ),
                  Button(
                    onTap: () {
                      CAll("÷");
                    },
                    text: '÷',
                    color: Colors.orange,
                  ),
                ],
              ),
              Row(
                children: [
                  Button(
                    onTap: () {
                      CAll("C");
                    },
                    text: 'C',
                  ),
                  Button(
                    onTap: () {
                      CAll("0");
                    },
                    text: '0',
                  ),
                  Button(
                    onTap: () {
                      CAll("=");
                    },
                    text: '=',
                    color: Colors.blue,
                  ),
                  Button(
                    onTap: () {
                      CAll("*");
                    },
                    text: '*',
                    color: Colors.orange,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Button extends StatelessWidget {
  Button({super.key, required this.onTap, required this.text, this.color});

  final VoidCallback onTap;
  String text;
  Color? color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          onPressed: onTap,
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.all(15),
            backgroundColor: color ?? Colors.grey[700],
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(
            text,
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
