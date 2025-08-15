import 'package:hive/hive.dart';

import '../models/answer.dart';
import '../models/stats_period.dart';


class AnswerRepository {
  final Box<Answer> box = Hive.box<Answer>('answers');

  Future<void> saveAnswer(Answer answer) async {
    await box.put(answer.id, answer);
  }


  // Получить все задания с correct == false и наибольшим difficulty
  List<Answer> getPendingAnswers() {
    final all = box.values.where((a) => a.correct == false);
    if (all.isEmpty) return [];
    final maxDifficulty = all.map((a) => a.difficulty).reduce((a, b) => a > b ? a : b);
    return all.where((a) => a.difficulty == maxDifficulty).toList();
  }

  // Статистика по action (сгруппировать и посчитать кол-во и кол-во correct)
  Map<String, Map<String, int>> getStatisticsByAction(StatsPeriod period) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final oneWeekAgo = now.subtract(const Duration(days: 7));
    final oneMonthAgo = DateTime(now.year, now.month - 1, now.day);
    final oneYearAgo = DateTime(now.year - 1, now.month, now.day);

    bool isInPeriod(DateTime date) {
      switch (period) {
        case StatsPeriod.today:
          return date.isAfter(today);
        case StatsPeriod.week:
          return date.isAfter(oneWeekAgo);
        case StatsPeriod.month:
          return date.isAfter(oneMonthAgo);
        case StatsPeriod.year:
          return date.isAfter(oneYearAgo);
        case StatsPeriod.all:
          return true;
      }
    }

    final Map<String, Map<String, int>> stats = {};

    for (final a in box.values) {
      final DateTime date = DateTime.parse(a.date);
      if (!isInPeriod(date)) continue;

      final action = a.action;
      final correct = a.correct;

      stats.putIfAbsent(action, () => {'total': 0, 'correct': 0});
      stats[action]!['total'] = stats[action]!['total']! + 1;
      if (correct) {
        stats[action]!['correct'] = stats[action]!['correct']! + 1;
      }
    }

    return stats;
  }

}
