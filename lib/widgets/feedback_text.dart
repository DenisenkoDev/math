import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../utils/text_utils.dart';

class FeedbackText extends StatelessWidget {
  final String feedback;
  final double elementWidth;

  const FeedbackText({
    super.key,
    required this.feedback,
    required this.elementWidth,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    bool correct = feedback == loc.correctFeedback;
    bool solved = feedback == loc.solvedFeedback;

    Color getTextColor() {
      if (correct) return Colors.green[900]!;
      if (solved) return Colors.orange[800]!;
      return Colors.red;
    }

    final fittedFontSize = fitTextSize(
      text: feedback,
      style: TextStyle(fontSize: 24),
      maxWidth: elementWidth * 0.8,
      maxHeight: elementWidth * 0.1,
    );

    return Text(
      feedback,
      style: TextStyle(
        fontSize: fittedFontSize,
        fontWeight: FontWeight.bold,
        color: getTextColor(),
      ),
    );
  }
}
