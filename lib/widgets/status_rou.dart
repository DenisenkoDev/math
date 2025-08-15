import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class StatusRowWidget extends StatelessWidget {

  final double grade;
  final double labelFontSize;
  final double valueFontSize;

  const StatusRowWidget({
    super.key,

    required this.grade,
    this.labelFontSize = 28,
    this.valueFontSize = 36,
  });

  @override
  Widget build(BuildContext context) {
    int stars = (grade / 2).round().clamp(1, 5);

    return Row(
      children: [
        IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white, size: labelFontSize * 2),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        Spacer(), // Раздвигает кнопку и звёзды
        Row(
          children: List.generate(5, (index) {
            return Icon(
              index < stars ? Icons.star : Icons.star_border,
              color: index < stars ? Colors.yellowAccent : Colors.red,
              size: 24,
            );
          }),
        ),
      ],
    );

  }
}
