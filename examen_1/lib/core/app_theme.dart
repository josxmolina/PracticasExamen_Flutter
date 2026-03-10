import 'package:flutter/material.dart';

class AppThemes {
  static final light = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFF8FAFC),
    colorScheme: const ColorScheme.light(
      primary: Color(0xFF0EA5E9),
      surface: Color(0xFFFFFFFF),
      secondary: Color(0xFF10B981),
      onSurface: Color(0xFF0F172A),
    ),
  );

  static final dark = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF0F172A),
    colorScheme: const ColorScheme.dark(
      primary: Color.fromARGB(255, 30, 5, 104),
      surface: Color(0xFF1E293B),
      secondary: Color(0xFF34D399),
      onSurface: Color(0xFFF8FAFC),
    ),
  );
}
