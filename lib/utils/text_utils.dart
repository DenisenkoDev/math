import 'package:flutter/material.dart';

double fitTextSize({
  required String text,
  required TextStyle style,
  required double maxWidth,
  required double maxHeight,
  int maxLines = 3,
  double minFontSize = 8,
  double maxFontSize = 36,
}) {
  double fontSize = maxFontSize;

  while (fontSize >= minFontSize) {
    final testStyle = style.copyWith(fontSize: fontSize);
    final textSpan = TextSpan(text: text, style: testStyle);
    final textPainter = TextPainter(
      text: textSpan,
      textDirection: TextDirection.ltr,
      maxLines: maxLines,
    );

    textPainter.layout(maxWidth: maxWidth);
    final size = textPainter.size;

    // print('fontSize: $fontSize, size: $size, maxWidth: $maxWidth, maxHeight: $maxHeight');

    if (size.width <= maxWidth && size.height <= maxHeight) {
      return fontSize;
    }

    fontSize -= 1;
  }
  return minFontSize;
}


