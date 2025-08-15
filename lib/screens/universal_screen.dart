import 'package:flutter/material.dart';
import 'dart:math';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:hive/hive.dart';
import 'package:math/widgets/statistic_line.dart';
import 'package:audioplayers/audioplayers.dart';
import '../buttons/key_button.dart';
import '../models/answer.dart';
import '../problems/problem_universal.dart';
import '../widgets/action_buttons_row.dart';
import '../widgets/difficulty_slider.dart';
import '../widgets/feedback_text.dart';
import '../widgets/problem_row.dart';
import '../widgets/screen_height_warning.dart';
import '../widgets/status_rou.dart';
import '../widgets/topic_title.dart';
import 'package:ulid/ulid.dart';


class UniversalScreen extends StatefulWidget {
  final String action;
  const UniversalScreen({super.key, required this.action});

  @override
  State<UniversalScreen> createState() => _UniversalScreenState();
}

class _UniversalScreenState extends State<UniversalScreen> {
  final TextEditingController textController = TextEditingController();
  int totalAnswers = 0;
  int wrongAnswers = 0;
  double grade = 10.0;
  bool newProblem = false;
  bool clue = false;
  bool showWarning = false;

  late final AudioPlayer player;

  final Random _random = Random();
  late int num1, num2, correctAnswer;
  int _difficulty = 3;
  String userAnswer = '';
  String feedback = '';

  final List<ProblemUniversal> _previousProblems = [];

  late ProblemUniversal rand;
  late bool isDuplicate;

  void _generateProblem() {
    newProblem = true;
    clue = false;
    setState(() {

      do {
        rand = ProblemUniversal.generate(_difficulty, widget.action, _random);
        isDuplicate = _previousProblems.any((p) =>
          p.num1 == rand.num1 &&
          p.num2 == rand.num2 &&
          p.correctAnswer == rand.correctAnswer
        );
      } while (isDuplicate);

      _previousProblems.add(rand);

      if (_previousProblems.length > _difficulty*3) {
        _previousProblems.removeAt(0);
      }

      num1 = rand.num1;
      num2 = rand.num2;
      correctAnswer = rand.correctAnswer;
      feedback = '';
      userAnswer = '';
    });
  }

  Future<void> _checkAnswer() async {

    if (userAnswer == "") {
      return;
    }

    final loc = AppLocalizations.of(context)!;
    Box<Answer> box = Hive.box<Answer>('answers');

    if (newProblem) {
      setState(() {
        if (!clue) {
          totalAnswers++;
        }
      });
    }

    if (int.tryParse(userAnswer) == correctAnswer) {
      player.play(AssetSource('sounds/click3.wav'));

      if (!clue) {
        final answer = Answer(
          id: Ulid().toString(),
          date: DateTime.now().toIso8601String(),
          num1: num1,
          num2: num2,
          answer: correctAnswer,
          difficulty: _difficulty,
          action: widget.action,
          correct: true,
        );

        await box.put(answer.id, answer);
      }

      setState(() {
        feedback = loc.correctFeedback;
        userAnswer = '';
        if (clue && newProblem) {
          clue = false;
          feedback = loc.solvedFeedback;
        }
      });

      await Future.delayed(Duration(seconds: 2));
      setState(() {
        _generateProblem();
        feedback = '';
      });

    } else {
      player.play(AssetSource('sounds/fail1.wav'));
      if (newProblem && !clue) {
        final answer = Answer(
          id: Ulid().toString(),
          date: DateTime.now().toIso8601String(),
          num1: num1,
          num2: num2,
          answer: correctAnswer,
          difficulty: _difficulty,
          action: widget.action,
          correct: false,
        );

        await box.put(answer.id, answer);

        wrongAnswers++;
        newProblem = false;
      }
      setState(() {
        feedback = loc.wrongFeedback;
        textController.clear();
        userAnswer = '';
      });
    }

    setState(() {
      grade = totalAnswers == 0
          ? 10.0
          : (10.0 * (1 - wrongAnswers / totalAnswers)).ceilToDouble().clamp(0.0, 10.0);
    });
  }

  void handleKey(String key, AudioPlayer player) {
    setState(() {
      if (key == 'BACK') {
        player.play(AssetSource('sounds/click1.wav'));
        userAnswer = userAnswer.substring(0, userAnswer.length - 1);
      } else if (key == 'ENTER') {
        _checkAnswer();
      } else {
        player.play(AssetSource('sounds/click2.wav'));
        userAnswer += key;
      }
    });
  }

  @override
  void initState() {
    super.initState();
    player = AudioPlayer();
    _generateProblem();
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    var screenWidth = MediaQuery.of(context).size.width;
    var screenHeight = MediaQuery.of(context).size.height;

    final titles = {
      '*': loc.topicMultiplication,
      '+': loc.topicAddition,
      '-': loc.topicSubtraction,
      '/': loc.topicDivision,
    };

    final String title0 = titles[widget.action] ?? 'unknown';

    ScreenHeightWarningHandler(
      screenHeight: screenHeight,
      showWarning: showWarning,
      onShowWarningChanged: (value) {
        setState(() {
          showWarning = value;
        });
      },
    );

    if (screenWidth < screenHeight) {

      screenWidth = min(screenWidth, 600);
      screenHeight = min(screenHeight, 1000);

      screenWidth = screenHeight / 2;

      final font20 = screenWidth*0.02;
      final font28 = screenWidth*0.028;
      final font36 = screenWidth*0.036;
      final font48 = screenWidth*0.048;

      var boxHeight36 = screenHeight*0.02;

      if (screenHeight <= 640) {
        boxHeight36 = screenHeight*0.015;
      }


      if (showWarning) {
        return Container();
      }

      // print('width: $screenWidth, height: $screenHeight');

      return Scaffold(
        backgroundColor: Colors.blue[900],
        body: Center(
          child: Container(
            width: screenWidth*0.95,
            height: screenHeight*0.9,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue[900],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // строка статуса
                StatusRowWidget(
                  grade: grade,
                  labelFontSize: font28*1.5,
                  valueFontSize: font36*1.5,
                ),
                SizedBox(height: boxHeight36),
                // титул
                TopicTitle(
                  title: title0,
                  fontSize: font48,
                ),
                SizedBox(height: boxHeight36),
                // ползунок сложности
                DifficultySlider(
                  initialDifficulty: _difficulty,
                  difficultyFontSize: font28,
                  levelFontSize: font20,
                  onDifficultyChanged: (newDifficulty) {
                    setState(() {
                      _difficulty = newDifficulty;
                      _generateProblem();
                    });
                  },
                ),
                SizedBox(height: boxHeight36),
                // контейнер с заданием
                Container(
                  width: screenWidth * 0.95,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.lightBlue.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.yellowAccent, width: 4),
                  ),
                  // скролинг содержимого
                  child: SingleChildScrollView(
                    child: Column(

                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(height: boxHeight36),
                        // проблема
                        ProblemRow(
                          num1: num1,
                          num2: num2,
                          userAnswer: userAnswer,
                          problema: widget.action,
                          fontSize: font48,
                          containerWidth: screenWidth * 0.3,
                          containerHeight: screenWidth * 0.12,
                        ),
                        SizedBox(height: boxHeight36),
                        // клавиатура
                        SizedBox(
                          width: screenWidth * 0.9,
                          child: Center(
                            child: NumericKeyboard(
                              onKeyPressed: handleKey,
                              keyWidth: screenWidth * 0.09,
                              player: player,
                            ),
                          ),
                        ),
                        SizedBox(height: boxHeight36 * 0.7),
                        // фидбек
                        if (feedback != "")
                          SizedBox(height: boxHeight36 * 0.5),
                        FeedbackText(
                          feedback: feedback,
                          elementWidth: screenWidth*0.8,
                        ),
                        SizedBox(height: boxHeight36),
                        // статистика
                        if (screenHeight > 530)
                          StatisticsLine(
                            totalAnswers: totalAnswers,
                            wrongAnswers: wrongAnswers,
                            elementWidth: screenWidth*0.8,
                            elementHeight: screenHeight*0.25,
                          ),
                        SizedBox(height: boxHeight36),
                        // кнопки управления
                        if (screenHeight > 400)
                          ActionButtonsRow(
                            elementWidth: screenWidth*0.8,
                            elementHeight: screenWidth*0.1,
                            spacing: boxHeight36,
                            player: player,
                            onReset: () {
                              setState(() {
                                totalAnswers = 0;
                                wrongAnswers = 0;
                                grade = 10.0;
                                feedback = '';
                                userAnswer = '';
                                textController.clear();
                                _generateProblem();
                              });
                            },
                            onShowAnswer: () {
                              setState(() {
                                userAnswer = correctAnswer.toString();
                                clue = true;
                              });
                            },
                          ),
                        SizedBox(height: boxHeight36),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    } else {

      // Горизонтальный режим
      screenWidth = min(screenWidth, 1000);
      screenHeight = min(screenHeight, 600);

      final font20 = screenHeight * 0.02;
      final font28 = screenHeight * 0.028;
      final font36 = screenHeight * 0.036;
      final font48 = screenHeight * 0.048;

      final boxHeight36 = screenHeight * 0.015;

      if (showWarning) {
        return Container();
      }
      return Scaffold(
          backgroundColor: Colors.blue[900],
          body: Center(
              child: Container(
                padding: EdgeInsets.all(30),
                color: Colors.blue[900],
                height: screenHeight*0.9,
                width: screenWidth*0.9,
                child: Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.blue[900],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            StatusRowWidget(
                              grade: grade,
                              labelFontSize: font28*1.5,
                              valueFontSize: font36*1.5,
                            ),
                            SizedBox(height: boxHeight36),
                            TopicTitle(
                              title: title0,
                              fontSize: font48,
                            ),
                            SizedBox(height: boxHeight36),
                            DifficultySlider(
                              initialDifficulty: _difficulty,
                              difficultyFontSize: font28,
                              levelFontSize: font20,
                              onDifficultyChanged: (newDifficulty) {
                                setState(() {
                                  _difficulty = newDifficulty;
                                  _generateProblem();
                                });
                              },
                            ),
                            SizedBox(height: boxHeight36),
                            if (screenHeight > 340)
                              StatisticsLine(
                                totalAnswers: totalAnswers,
                                wrongAnswers: wrongAnswers,
                                elementWidth: screenWidth/2*0.8,
                                elementHeight: screenWidth/2*0.25,
                              ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.lightBlue.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.yellowAccent, width: 4),
                        ),
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ProblemRow(
                                num1: num1,
                                num2: num2,
                                userAnswer: userAnswer,
                                problema: widget.action,
                                fontSize: font48,
                                containerWidth: screenWidth * 0.15,
                                containerHeight: screenHeight * 0.12,
                              ),
                              SizedBox(height: boxHeight36),
                              SizedBox(
                                width: screenWidth * 0.5,
                                child: Center(
                                  child: NumericKeyboard(
                                    onKeyPressed: handleKey,
                                    keyWidth: screenWidth * 0.05,
                                    player: player,
                                  ),
                                ),
                              ),
                              SizedBox(height: boxHeight36 * 0.5),
                              if (feedback != "")
                                FeedbackText(
                                  feedback: feedback,
                                  elementWidth: screenWidth/2*0.8,
                                ),
                              if (feedback != "")
                                SizedBox(height: boxHeight36),
                              if (screenHeight > 300)
                                ActionButtonsRow(
                                  elementWidth: screenWidth/2*0.8,
                                  elementHeight: screenWidth/2*0.1,
                                  spacing: boxHeight36,
                                  player: player,
                                  onReset: () {
                                    setState(() {
                                      totalAnswers = 0;
                                      wrongAnswers = 0;
                                      grade = 10.0;
                                      feedback = '';
                                      userAnswer = '';
                                      textController.clear();
                                      _generateProblem();
                                    });
                                  },
                                  onShowAnswer: () {
                                    setState(() {
                                      userAnswer = correctAnswer.toString();
                                      clue = true;
                                    });
                                  },
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              )
          )
      );
    }
  }
}

