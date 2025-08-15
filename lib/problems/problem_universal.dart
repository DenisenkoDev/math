import 'dart:math';
import 'package:math/problems/problem_addition.dart';
import 'package:math/problems/problem_division.dart';
import 'package:math/problems/problem_multiplication.dart';
import 'package:math/problems/problem_subtraction.dart';



class ProblemUniversal {
  final int num1;
  final int num2;
  final int correctAnswer;

  ProblemUniversal(this.num1, this.num2, this.correctAnswer);

  static ProblemUniversal generate(int difficulty, String action, Random random) {
    switch (action) {
      case '*':
        var rand = ProblemMultiplication.generate(difficulty, random);
        return ProblemUniversal(rand.num1, rand.num2, rand.correctAnswer);

      case '+':
        var rand = ProblemAddition.generate(difficulty, random);
        return ProblemUniversal(rand.num1, rand.num2, rand.correctAnswer);

      case '/':
        var rand = ProblemDivision.generate(difficulty, random);
        return ProblemUniversal(rand.num1, rand.num2, rand.correctAnswer);

      case '-':
        var rand = ProblemSubtraction.generate(difficulty, random);
        return ProblemUniversal(rand.num1, rand.num2, rand.correctAnswer);

      default:
      throw UnsupportedError('Unsupported action: $action');
    }
  }

  @override
  String toString() {
    return 'ProblemUniversal(num1: $num1, num2: $num2, correctAnswer: $correctAnswer)';
  }
}