import 'package:hive/hive.dart';

part 'answer.g.dart';

// dart run build_runner clean
// dart run build_runner build

@HiveType(typeId: 0)
class Answer extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String date;

  @HiveField(2)
  int num1;

  @HiveField(3)
  int num2;

  @HiveField(4)
  int answer;

  @HiveField(5)
  int difficulty;

  @HiveField(6)
  String action;

  @HiveField(7)
  bool correct;

  Answer({
    required this.id,
    required this.date,
    required this.num1,
    required this.num2,
    required this.answer,
    required this.difficulty,
    required this.action,
    required this.correct,
  });
}
