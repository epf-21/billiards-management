import 'package:flutter/material.dart';

abstract final class AppTypography {
  static const fontDisplay = 'Barlow Condensed';
  static const fontBody = 'Source Sans 3';
  static const fontMono = 'JetBrains Mono';

  static const textTheme = TextTheme(
    displayLarge: TextStyle(
      fontFamily: fontDisplay,
      fontSize: 56,
      height: 0.92,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.6,
    ),
    displayMedium: TextStyle(
      fontFamily: fontDisplay,
      fontSize: 42,
      height: 0.96,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.4,
    ),
    headlineLarge: TextStyle(
      fontFamily: fontDisplay,
      fontSize: 32,
      height: 1,
      fontWeight: FontWeight.w600,
    ),
    headlineMedium: TextStyle(
      fontFamily: fontDisplay,
      fontSize: 26,
      height: 1,
      fontWeight: FontWeight.w600,
    ),
    titleLarge: TextStyle(
      fontFamily: fontBody,
      fontSize: 18,
      fontWeight: FontWeight.w600,
    ),
    titleMedium: TextStyle(
      fontFamily: fontBody,
      fontSize: 15,
      fontWeight: FontWeight.w600,
    ),
    bodyLarge: TextStyle(fontFamily: fontBody, fontSize: 15, height: 1.45),
    bodyMedium: TextStyle(fontFamily: fontBody, fontSize: 13, height: 1.45),
    bodySmall: TextStyle(fontFamily: fontBody, fontSize: 11, height: 1.4),
    labelLarge: TextStyle(
      fontFamily: fontBody,
      fontSize: 13,
      fontWeight: FontWeight.w600,
    ),
    labelMedium: TextStyle(
      fontFamily: fontMono,
      fontSize: 10,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.4,
    ),
    labelSmall: TextStyle(
      fontFamily: fontMono,
      fontSize: 9,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.5,
    ),
  );
}
