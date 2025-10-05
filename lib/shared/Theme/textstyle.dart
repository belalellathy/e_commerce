import 'package:flutter/material.dart';

class AppTextTheme {
  static TextTheme lightTextTheme = const TextTheme(
    displayLarge: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w600,
      color: Colors.white,
      fontFamily: 'popins',
    ),
    displayMedium: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w300,
      color: Colors.white,
      fontFamily: 'popins',
    ),
    bodyLarge: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w400,
      color: Colors.white,
      fontFamily: 'popins',
    ),
    bodyMedium: TextStyle(
      fontSize: 14,
      color: Colors.black54,
      fontFamily: 'popins',
    ),
  );
}
