import 'package:flutter/material.dart';

class ProblemRow extends StatelessWidget {
  final int num1;
  final int num2;
  final String userAnswer;
  final String problema;
  final double fontSize;
  final double containerWidth;
  final double containerHeight;

  const ProblemRow({
    super.key,
    required this.num1,
    required this.num2,
    required this.userAnswer,
    required this.problema,
    required this.fontSize,
    required this.containerWidth,
    required this.containerHeight,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          '$num1 $problema $num2 = ',
          style: TextStyle(
            fontSize: fontSize * 1.8,
            fontWeight: FontWeight.bold,
            color: Colors.blue[900],
          ),
        ),
        Container(
          width: containerWidth,
          height: containerHeight,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.blue, width: 2),
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            userAnswer,
            textAlign: TextAlign.center,
            textHeightBehavior: const TextHeightBehavior(
              applyHeightToFirstAscent: false,
              applyHeightToLastDescent: false,
            ),
            style: TextStyle(
              fontSize: fontSize * 1.8,
              fontWeight: FontWeight.bold,
              color: Colors.blue[900],
              height: 1.0,
            ),
          ),
        ),
      ],
    );
  }
}
