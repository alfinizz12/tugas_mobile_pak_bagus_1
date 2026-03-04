import 'package:flutter/material.dart';

class CalculatorButton extends StatelessWidget {
  final String? content;
  final Color? contentColor;
  final Color? color;
  final buttonTapped;
  const CalculatorButton({
    super.key,
    this.content,
    this.contentColor,
    this.color,
    this.buttonTapped,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: buttonTapped,
      child: Card(
        color: color,
        child: Center(
          child: Text(
            content!, 
            style: TextStyle(
              color: contentColor,
              fontSize: 20,
              fontWeight: FontWeight.bold
            )
          ),
        ),
      ),
    );
  }
}
