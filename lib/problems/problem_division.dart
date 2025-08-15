import 'dart:math';

import '../utils/random_int.dart';

class ProblemDivision {
  int num1;
  int num2;
  int correctAnswer;

  ProblemDivision(this.num1, this.num2, this.correctAnswer);

  static ProblemDivision generate(int difficulty, Random random) {
    int num1, num2;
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
    return ProblemDivision(num1 * num2, num1, num2);
  }

  @override
  String toString() {
    return 'ProblemDivision(num1: $num1, num2: $num2, correctAnswer: $correctAnswer)';
  }
}