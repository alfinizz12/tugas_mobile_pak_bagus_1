import 'package:calculator_app/widgets/calculator_button.dart';
import 'package:flutter/material.dart';

import 'package:math_expressions/math_expressions.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final List<String> _buttons = [
    'C',
    'DEL',
    '%',
    'x',
    '9',
    '8',
    '7',
    '/',
    '6',
    '5',
    '4',
    '-',
    '3',
    '2',
    '1',
    '+',
    '0',
    '.',
    '00',
    '=',
  ];
  void _calculateAns(String questions) {
    questions = questions.replaceAll('x', '*');
    try {
      ExpressionParser p = GrammarParser();
      var context = ContextModel();
      var e = RealEvaluator(context);
      Expression exp = p.parse(questions);
      _userAnswer =
          e.evaluate(exp).toString() == 'Infinity'
              ? 'Undefined'
              : e.evaluate(exp).toString();
    } catch (e) {
      _userAnswer = "Invalid Expression";
    }
  }

  bool _isOperator(String content) {
    if (content == 'x' ||
        content == '+' ||
        content == '-' ||
        content == '/' ||
        content == '%') {
      return true;
    }
    return false;
  }

  String _userInput = '';
  String _userAnswer = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 0, 9, 61),
        foregroundColor: Colors.white,
        title: Row(
          children: [
            Text(
              "Calculator",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold
              ),
            ),
            SizedBox(width: 5,),
            Icon(Icons.calculate)
          ],
        )
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  SingleChildScrollView(
                    reverse: true,
                    scrollDirection: Axis.horizontal,
                    child: Text(_userInput, style: TextStyle(fontSize: 25)),
                  ),
                  Text(_userAnswer, style: TextStyle(fontSize: 35)),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(right: 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      _userInput += '(';
                    });
                  },
                  icon: Text("(", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  style: IconButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Color.fromARGB(255, 0, 9, 61),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)
                    )
                  ),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      _userInput += ')';
                    });
                  },
                  icon: Text(")", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  style: IconButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Color.fromARGB(255, 0, 9, 61),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)
                    )
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: GridView.builder(
              padding: EdgeInsets.all(2),
              itemCount: _buttons.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
              ),
              itemBuilder: (context, index) {
                if (index == 0) {
                  return CalculatorButton(
                    buttonTapped: () {
                      setState(() {
                        _userAnswer = '';
                        _userInput = '';
                      });
                    },
                    color: Colors.green,
                    content: _buttons[index],
                    contentColor: Colors.white,
                  );
                } else if (index == 1) {
                  return CalculatorButton(
                    buttonTapped: () {
                      setState(() {
                        _userInput = _userInput.substring(
                          0,
                          _userInput.length - 1,
                        );
                      });
                    },
                    color: Colors.red,
                    content: _buttons[index],
                    contentColor: Colors.white,
                  );
                } else {
                  if (index != _buttons.length - 1) {
                    return CalculatorButton(
                      buttonTapped: () {
                        setState(() {
                          _userInput += _buttons[index];
                        });
                      },
                      color:
                          !_isOperator(_buttons[index])
                              ? Colors.white
                              : Colors.orange,
                      content: _buttons[index],
                      contentColor:
                          !_isOperator(_buttons[index])
                              ? Colors.black
                              : Colors.white,
                    );
                  } else {
                    return CalculatorButton(
                      buttonTapped: () {
                        setState(() {
                          _calculateAns(_userInput);
                        });
                      },
                      color: Color.fromARGB(255, 0, 9, 61),
                      content: _buttons[index],
                      contentColor: Colors.white,
                    );
                  }
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
