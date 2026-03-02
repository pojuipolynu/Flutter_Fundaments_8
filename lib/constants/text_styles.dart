import 'package:flutter/material.dart';

class GlobalTextStyles {
  static const double titleFontSize = 30.0;
  static const double appBarFontSize = 16.0;
  static const double iconsCountersFontSize = 15.0;
  static const double postFontSize = 16.0;

  static TextStyle boldStyle(Color color) => TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: postFontSize,
    color: color,
  );

  static TextStyle simpleStyle(Color color) => TextStyle(
    fontSize: postFontSize,
    color: color,
  );
}
