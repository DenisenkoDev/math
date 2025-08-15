import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import '../models/stats_period.dart';
import '../repositories/answer_repository.dart';
import '../user_manager.dart';
import '../widgets/operation_stats_card.dart';

class StatisticsScreen extends StatefulWidget {

  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {

  StatsPeriod selectedPeriod = StatsPeriod.today;
  late Map<String, Map<String, int>> statistics;

  @override
  void initState() {
    super.initState();
    _loadStatistics();
  }

  void _loadStatistics() {
    final repo = AnswerRepository();
    final periods = StatsPeriod.values;

    for (var period in periods) {
      final data = repo.getStatisticsByAction(period);
      if (data.isNotEmpty) {
        setState(() {
          selectedPeriod = period;
          statistics = data;
        });
        return;
      }
    }

    setState(() {
      selectedPeriod = StatsPeriod.all;
      statistics = {};
    });
  }

  String _operationName(String op, AppLocalizations loc) {
    switch (op) {
      case '+':
        return loc.topicAddition;
      case '-':
        return loc.topicSubtraction;
      case '*':
        return loc.topicMultiplication;
      case '/':
        return loc.topicDivision;
      case '':
        return 'none';
      default:
    return 'none';
    }
  }

  // Локализация периодов
  String _periodToString(StatsPeriod period, AppLocalizations loc) {
    switch (period) {
      case StatsPeriod.today:
        return loc.today;
      case StatsPeriod.week:
        return loc.thisWeek;
      case StatsPeriod.month:
        return loc.thisMonth;
      case StatsPeriod.year:
        return loc.thisYear;
      case StatsPeriod.all:
        return loc.allTime;
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    final userManager = context.watch<UserManager>();

    final repo = AnswerRepository();
    final statistics = repo.getStatisticsByAction(selectedPeriod);
    // print('selected period: $selectedPeriod');
    // print('statistics:      $statistics');

    var screenWidth = MediaQuery.of(context).size.width;
    var screenHeight = MediaQuery.of(context).size.height;

    if (screenWidth < screenHeight) {

      screenWidth = min(screenWidth, 600);
      screenHeight = min(screenHeight, 1000);

      final font28 = screenWidth*0.028;
      final font48 = screenWidth*0.048;

      return Scaffold(
        backgroundColor: Colors.blue[900],

        body: Center(
          child: Container(
            width: screenWidth*0.9,
            height: screenHeight*0.9,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.lightBlue[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.yellowAccent, width: 4),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  icon: Icon(Icons.arrow_back, color: Colors.blue[900], size: font48*1.5),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
                Padding(
                  padding: EdgeInsets.all(15),
                  child: Text(
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    '${loc.student}: ${userManager.userName ?? "no name"}',
                    style: TextStyle(color: Colors.blue[900], fontSize: font28*1.5, fontWeight: FontWeight.bold),
                )),
                Padding(
                    padding: EdgeInsets.all(15),
                  child: Center(
                    child: Text(
                      loc.statisticsTitle,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ),

                // Выбор периода
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      loc.selectPeriod,
                      style: TextStyle(fontSize: font28, fontWeight: FontWeight.bold),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.blue[100],
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(color: Colors.black, width: 1),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<StatsPeriod>(
                          value: selectedPeriod,
                          isDense: true,
                          isExpanded: false,
                          icon: Icon(Icons.arrow_drop_down, color: Colors.blue[900]),
                          style: TextStyle(
                            fontSize: font28,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                          onChanged: (StatsPeriod? newValue) {
                            if (newValue != null) {
                              setState(() {
                                selectedPeriod = newValue;
                              });
                            }
                          },
                          items: StatsPeriod.values.map((StatsPeriod period) {
                            return DropdownMenuItem<StatsPeriod>(
                              value: period,
                              child: Text(
                                _periodToString(period, loc),
                                style: TextStyle(
                                  fontSize: font28,
                                  fontWeight: FontWeight.bold,
                                  color: period == selectedPeriod ? Colors.blue[900] : Colors.black,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ),

                  ],
                ),
                const SizedBox(height: 16),

                if (statistics.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Text(
                      loc.noStatistics,
                      style: const TextStyle(fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                  ),

                if (statistics.isNotEmpty)
                  Expanded(
                    child: ListView(
                      children: statistics.entries.map((entry) {
                        return OperationStatsCard(
                          title: _operationName(entry.key, loc),
                          total: entry.value['total'] ?? 0,
                          correct: entry.value['correct'] ?? 0,
                          loc: loc,
                          screenWidth: screenWidth,
                        );
                      }).toList(),
                    ),
                  ),
              ],
            ),
          ),
        ),
      );

    } else {

      screenWidth = min(screenWidth, 1000);
      screenHeight = min(screenHeight, 600);

      final font28 = screenHeight * 0.028;
      final font48 = screenHeight * 0.048;

      return Scaffold(
        backgroundColor: Colors.blue[900],
        body: Center(
          child: Container(
            width: screenWidth * 0.95,
            height: screenHeight * 0.95,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.lightBlue[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.yellowAccent, width: 4),
            ),
            child: Row(
              children: [
                // Левая панель — заголовок и выбор периода
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      IconButton(
                        icon: Icon(Icons.arrow_back, color: Colors.blue[900], size: font48 * 1.5),
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                      ),
                      Padding(
                          padding: EdgeInsets.all(15),
                          child: Text(
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            userManager.userName ?? "no name",
                            style: TextStyle(color: Colors.blue[900], fontSize: font28*1.5, fontWeight: FontWeight.bold),
                          )),
                      Padding(
                        padding: EdgeInsets.all(15),
                        child: Center(
                          child: Text(
                            loc.statisticsTitle,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        loc.selectPeriod,
                        style: TextStyle(fontSize: font28, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.blue[100],
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(color: Colors.black, width: 1),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<StatsPeriod>(
                            value: selectedPeriod,
                            isDense: true,
                            isExpanded: true,
                            icon: Icon(Icons.arrow_drop_down, color: Colors.blue[900]),
                            style: TextStyle(
                              fontSize: font28 * 0.8,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                            onChanged: (StatsPeriod? newValue) {
                              if (newValue != null) {
                                setState(() {
                                  selectedPeriod = newValue;
                                });
                              }
                            },
                            items: StatsPeriod.values.map((StatsPeriod period) {
                              return DropdownMenuItem<StatsPeriod>(
                                value: period,
                                child: Text(
                                  _periodToString(period, loc),
                                  style: TextStyle(
                                    fontSize: font28 * 0.8,
                                    fontWeight: FontWeight.bold,
                                    color: period == selectedPeriod ? Colors.blue[900] : Colors.black,
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 24),

                // Правая панель — статистика
                Expanded(
                  flex: 5,
                  child: statistics.isEmpty
                      ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Text(
                        loc.noStatistics,
                        style: const TextStyle(fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                      : ListView(
                    children: statistics.entries.map((entry) {
                      return OperationStatsCard(
                        title: _operationName(entry.key, loc),
                        total: entry.value['total'] ?? 0,
                        correct: entry.value['correct'] ?? 0,
                        loc: loc,
                        screenWidth: screenWidth,
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
      );

    }
  }
}
