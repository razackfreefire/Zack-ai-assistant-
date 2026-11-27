import 'package:flutter/material.dart';

class ZColors {
  static const midnight = Color(0xFF070B1F);
  static const navy = Color(0xFF0D1433);
  static const card = Color(0xFF141D47);
  static const blue = Color(0xFF3D7BFF);
  static const purple = Color(0xFF8B5CF6);
  static const gold = Color(0xFFFFC85A);
  static const cyan = Color(0xFF3DD9E8);
  static const teal = Color(0xFF2EC4B6);
  static const softWhite = Color(0xFFF3F5FF);
  static const muted = Color(0xFF9AA4CF);
}

/// Same colour with a different opacity (0.0 to 1.0).
Color alpha(Color c, double a) => c.withAlpha((a * 255).round());

ThemeData buildTheme() {
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: ZColors.midnight,
    colorScheme: const ColorScheme.dark(
      primary: ZColors.blue,
      secondary: ZColors.gold,
      surface: ZColors.navy,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: ZColors.navy,
      indicatorColor: alpha(ZColors.purple, 0.35),
      labelTextStyle: WidgetStateProperty.all(
        const TextStyle(fontSize: 11, color: ZColors.softWhite),
      ),
    ),
  );
}
