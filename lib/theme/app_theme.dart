import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color(0xFFFF8C00);

  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,

    brightness: Brightness.dark,

    scaffoldBackgroundColor: const Color(0xFF0F0F0F),

    colorScheme: const ColorScheme.dark(
      primary: primary,
      secondary: primary,

      surface: Color(0xFF0F0F0F),
      onSurface: Colors.white,

      surfaceContainerHighest: Color(0xFF1E1E1E),
      onSurfaceVariant: Colors.grey,
    ),


    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF141414),
      elevation: 0,
      centerTitle: true,
      foregroundColor: Colors.white,
    ),


    cardTheme: CardThemeData(
      color: Color(0xFF1A1A1A),
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    ),


    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
      ),
    ),


    chipTheme: ChipThemeData(
      backgroundColor: Color(0xFF242424),
      labelStyle: TextStyle(
        color: Colors.white,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    ),


    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: primary,
    ),
  );
}