import 'dart:math';

int generateRandomInt(int min, int max, Random random) {
  final num = min + random.nextInt(max - min +1);
  return num;
}