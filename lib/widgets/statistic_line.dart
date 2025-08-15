import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../screens/statistics_screen.dart';


class StatisticsLine extends StatelessWidget {
  final int totalAnswers;
  final int wrongAnswers;
  final double elementWidth;
  final double elementHeight;

  const StatisticsLine({
    super.key,
    required this.totalAnswers,
    required this.wrongAnswers,
    required this.elementWidth,
    required this.elementHeight,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final correctAnswers = totalAnswers - wrongAnswers;
    final showLabels = elementWidth >= 300;

    return FractionallySizedBox(
      widthFactor: 0.9,
      child: GestureDetector(
        onTap: () async {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => StatisticsScreen(),
            ),
          );
        },
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: elementWidth * 0.01,
            vertical: elementHeight * 0.1,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 4)],
          ),
          child: Row(
            children: [
              _buildStatItem(Icons.list, totalAnswers.toString(), Colors.blue, loc.totalLabel, showLabels),
              _buildStatItem(Icons.check_circle, correctAnswers.toString(), Colors.green, loc.correctLabel, showLabels),
              _buildStatItem(Icons.cancel, wrongAnswers.toString(), Colors.redAccent, loc.wrongLabel, showLabels),
            ].map((e) => Expanded(child: e)).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String value, Color color, String label, bool showLabel) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color),
        Text(
          value,
          style: TextStyle(
            fontSize: elementWidth * 0.04,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        if (showLabel)
          Text(
            label,
            style: TextStyle(fontSize: elementWidth * 0.025),
            textAlign: TextAlign.center,
          ),
      ],
    );
  }
}

