
import 'dart:math';

import '../utils/random_int.dart';

class ProblemMultiplication {
  final int num1;
  final int num2;
  final int correctAnswer;

  ProblemMultiplication(this.num1, this.num2, this.correctAnswer);

  static ProblemMultiplication generate(int difficulty, Random random) {
    int num1, num2, correctAnswer;
    switch (difficulty) {
      case 1:
        num1 = generateRandomInt(2, 5, random);
        num2 = generateRandomInt(2, 5, random);
        break;
      case 2:
        num1 = generateRandomInt(2, 7, random);
        num2 = generateRandomInt(3, 7, random);
        break;
      case 3:
        num1 = generateRandomInt(2, 9, random);
        num2 = generateRandomInt(3, 11, random);
        break;
      case 4:
        num1 = generateRandomInt(9, 25, random);
        num2 = generateRandomInt(11, 25, random);
        break;
      case 5:
        num1 = generateRandomInt(9, 33, random);
        num2 = generateRandomInt(11, 33, random);
        break;
      default:
        num1 = 1;
        num2 = 1;
    }
    correctAnswer = num1 * num2;
    return ProblemMultiplication(num1, num2, correctAnswer);
  }

  @override
  String toString() {
    return 'ProblemMultiplication(num1: $num1, num2: $num2, correctAnswer: $correctAnswer)';
  }
}
