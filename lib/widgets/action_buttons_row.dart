import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ActionButtonsRow extends StatelessWidget {
  final double spacing;
  final AudioPlayer player;
  final VoidCallback onReset;
  final VoidCallback onShowAnswer;
  final double elementWidth;
  final double elementHeight;


  const ActionButtonsRow({
    super.key,
    required this.spacing,
    required this.player,
    required this.onReset,
    required this.onShowAnswer,
    required this.elementWidth,
    required this.elementHeight,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final prom = elementWidth*0.07;
    return Column(
      children: [
        SizedBox(height: spacing),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SizedBox(width: prom),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  player.play(AssetSource('sounds/click2.wav'));
                  onReset();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                ),
                child: Text(
                  loc.reset,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: elementHeight*0.25,
                  ),
                ),
              ),
            ),
            SizedBox(width: prom),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  player.play(AssetSource('sounds/click2.wav'));
                  onShowAnswer();
                },
                label: Text(
                  loc.showAnswer,
                  style: TextStyle(fontSize: elementHeight*0.25),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
            SizedBox(width: prom),
          ],
        ),
      ],
    );
  }
}
