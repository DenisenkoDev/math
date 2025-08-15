import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

class NumericKeyboard extends StatelessWidget {
  final void Function(String value, AudioPlayer player) onKeyPressed;
  final double keyWidth;
  final AudioPlayer player;


  const NumericKeyboard({
    super.key, required this.onKeyPressed,
    required this.keyWidth,
    required this.player,
  });

  @override
  Widget build(BuildContext context) {
    final firstRow = ['1', '2', '3', '4', '5', '6'];
    final secondRow = ['BACK', '7', '8', '9', '0', 'ENTER'];

    Widget buildKey(String label) {
      IconData? icon;
      if (label == 'BACK') icon = Icons.backspace;
      if (label == 'ENTER') icon = Icons.keyboard_return;

      Color getBackgroundColor(String label) {
        switch (label) {
          case 'ENTER':
            return Colors.green.shade400;
          case 'BACK':
            return Colors.red.shade400;
          default:
            return Colors.blue.shade200;
        }
      }

      Color getForegroundColor(String label) {
        switch (label) {
          case 'ENTER':
            return Colors.yellowAccent;
          case 'BACK':
            return Colors.white;
          default:
            return Colors.blue.shade900;
        }
      }

      return Padding(
        padding: EdgeInsets.all(keyWidth * 0.12),
        child: SizedBox(
          width: keyWidth,
          height: keyWidth,
          child: ElevatedButton(
            onPressed: () => onKeyPressed(label, player),
            style: ElevatedButton.styleFrom(
              backgroundColor: getBackgroundColor(label),
              foregroundColor: getForegroundColor(label),
              padding: EdgeInsets.symmetric(vertical: keyWidth * 0.2),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(keyWidth * 0.3),
                side: BorderSide(color: Colors.blueAccent, width: keyWidth * 0.005),
              ),
              textStyle: TextStyle(
                fontSize: keyWidth*0.5,
                fontWeight: FontWeight.bold,
              ),
            ),
            child: icon != null
                ? Icon(icon, size: keyWidth*0.5 + 4)
                : Text(label, style: TextStyle(fontSize: keyWidth*0.5, fontWeight: FontWeight.bold)),
          ),
        ),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: firstRow.map(buildKey).toList(),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: secondRow.map(buildKey).toList(),
        ),
      ],
    );
  }
}
