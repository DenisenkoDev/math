import 'dart:math';

import 'package:math/utils/random_int.dart';

class ProblemAddition {
  final int num1;
  final int num2;
  final int correctAnswer;

  ProblemAddition(this.num1, this.num2, this.correctAnswer);

  static ProblemAddition generate(int difficulty, Random random) {
    int num1, num2, correctAnswer;
    switch (difficulty) {
      case 1:
        num1 = generateRandomInt(1, 5, random);
        num2 = generateRandomInt(1, 5, random);
        break;
      case 2:
        num1 = generateRandomInt(1, 9, random);
        num2 = generateRandomInt(1, 9, random);
        break;
      case 3:
        num1 = generateRandomInt(2, 49, random);
        num2 = generateRandomInt(11, 51, random);
        break;
      case 4:
        num1 = generateRandomInt(11, 75, random);
        num2 = generateRandomInt(22, 75, random);
        break;
      case 5:
        num1 = generateRandomInt(99, 500, random);
        num2 = generateRandomInt(101, 499, random);
        break;
      default:
        num1 = 1;
        num2 = 1;
    }
    correctAnswer = num1 + num2;
    return ProblemAddition(num1, num2, correctAnswer);
  }

  @override
  String toString() {
    return 'ProblemAddition(num1: $num1, num2: $num2, correctAnswer: $correctAnswer)';
  }
}