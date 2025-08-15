import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class DifficultySlider extends StatefulWidget {
  final int initialDifficulty;
  final ValueChanged<int> onDifficultyChanged;
  final double difficultyFontSize;
  final double levelFontSize;

  const DifficultySlider({
    super.key,
    required this.initialDifficulty,
    required this.onDifficultyChanged,
    required this.difficultyFontSize,
    required this.levelFontSize,
  });

  @override
  _DifficultySliderState createState() => _DifficultySliderState();
}

class _DifficultySliderState extends State<DifficultySlider> {
  late int _difficulty;

  @override
  void initState() {
    super.initState();
    _difficulty = widget.initialDifficulty;
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              loc.difficultyLabel,
              style: TextStyle(color: Colors.white, fontSize: widget.difficultyFontSize),
            ),
          ],
        ),
        Slider(
          value: _difficulty.toDouble(),
          min: 1,
          max: 5,
          divisions: 4,
          label: '$_difficulty',
          activeColor: Colors.yellowAccent,
          inactiveColor: Colors.white24,
          onChanged: (value) {
            setState(() {
              _difficulty = value.toInt();
            });
            widget.onDifficultyChanged(_difficulty);
          },
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '${loc.levelLabel}: $_difficulty',
              style: TextStyle(color: Colors.white, fontSize: widget.levelFontSize),
            ),
          ],
        ),
      ],
    );
  }
}

