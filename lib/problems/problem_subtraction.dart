import 'dart:math';

import '../utils/random_int.dart';

class ProblemSubtraction {
  final int num1;
  final int num2;
  final int correctAnswer;

  ProblemSubtraction(this.num1, this.num2, this.correctAnswer);

  static ProblemSubtraction generate(int difficulty, Random random) {
    int num1, num2, num3;
    switch (difficulty) {
      case 1:
        num1 = generateRandomInt(1, 5, random);
        num2 = generateRandomInt(1, 5, random);
        num3 = generateRandomInt(1, 3, random);
        break;
      case 2:
        num1 = generateRandomInt(1, 9, random);
        num2 = generateRandomInt(1, 9, random);
        num3 = generateRandomInt(1, 7, random);
        break;
      case 3:
        num1 = generateRandomInt(2, 49, random);
        num2 = generateRandomInt(11, 51, random);
        num3 = generateRandomInt(11, 33, random);
        break;
      case 4:
        num1 = generateRandomInt(11, 75, random);
        num2 = generateRandomInt(22, 75, random);
        num3 = generateRandomInt(11, 33, random);
        break;
      case 5:
        num1 = generateRandomInt(99, 500, random);
        num2 = generateRandomInt(101, 499, random);
        num3 = generateRandomInt(11, 111, random);
        break;
      default:
        num1 = 1;
        num2 = 1;
        num3 = 1;
    }

    if (num1 > num2) {
      return ProblemSubtraction(num1, num2, num1 - num2);
    } else if (num2 > num1) {
      return ProblemSubtraction(num2, num1, num2 - num1);
    } else {
      return ProblemSubtraction(num1+num3, num2, num1+num3 - num2);
    }
  }

  @override
  String toString() {
    return 'ProblemSubtraction(num1: $num1, num2: $num2, correctAnswer: $correctAnswer)';
  }
}