import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class OperationStatsCard extends StatelessWidget {
  final String title;
  final int total;
  final int correct;
  final AppLocalizations loc;
  final double screenWidth;

  const OperationStatsCard({
    super.key,
    required this.title,
    required this.total,
    required this.correct,
    required this.loc,
    required this.screenWidth,
  });

  @override
  Widget build(BuildContext context) {
    int incorrect = total - correct;
    double accuracy = total > 0 ? (correct / total) * 100 : 0;
    int stars = (accuracy / 20).round().clamp(1, 5);
    //int stars =3;
    print(stars);
    


    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: const Color(0xFF91C6FA),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Row(
                    children: List.generate(5, (index) {
                      return Icon(
                        index < stars ? Icons.star : Icons.star_border,
                        color: index < stars ? Colors.yellowAccent : Colors.red,
                        size: 24,
                      );
                    }),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStat(loc.totalLabel, total.toString(),
                          Colors.yellowAccent ,Colors.blue[900] ?? Colors.black54),
                      if (screenWidth > 400)
                        _buildStat(loc.correctLabel, correct.toString(),
                            Colors.green, Colors.green[900] ?? Colors.green),
                      if (screenWidth > 400)
                        _buildStat(loc.wrongLabel, incorrect.toString(),
                          Colors.redAccent, Colors.redAccent[900] ?? Colors.red),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(width: 12),
            _buildCircleIndicator(total, correct, incorrect, accuracy),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(String label, String value, Color textColor, Color labelColor) {
    return Column(
      children: [
        Text(label, style: TextStyle(fontSize: 12, color: labelColor, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(fontSize: 20, color: textColor, fontWeight: FontWeight.bold)),
      ],
    );
  }



  Widget _buildCircleIndicator(int total, int correct, int incorrect, double accuracy) {
    double correctRatio = total > 0 ? correct / total : 0;

    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: 70,
          height: 70,
          child: CircularProgressIndicator(
            value: correctRatio,
            strokeWidth: 8,
            backgroundColor: Colors.red[400],
            valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
          ),
        ),
        Text(
          '${accuracy.toStringAsFixed(0)}%',
          style: const TextStyle(
              fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black),
        ),
      ],
    );
  }
}
