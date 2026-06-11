import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  static const Color bg      = Color(0xFF0A0A0F);
  static const Color bg2     = Color(0xFF111118);
  static const Color bg3     = Color(0xFF1A1A25);
  static const Color card    = Color(0xFF16161F);
  static const Color accent  = Color(0xFF7C3AED);
  static const Color accent2 = Color(0xFFA78BFA);
  static const Color accent3 = Color(0xFF06B6D4);
  static const Color textMain= Color(0xFFE2E8F0);
  static const Color muted   = Color(0xFF94A3B8);
  static const Color border  = Color(0xFF2D2D3D);

  static const gradientPrimary = LinearGradient(
    colors: [accent, accent3],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const gradientText = LinearGradient(
    colors: [accent2, accent3],
  );

  static final darkTheme = ThemeData(
    scaffoldBackgroundColor: bg,
    primaryColor: accent,
    fontFamily: 'Poppins',
    colorScheme: const ColorScheme.dark(
      primary: accent,
      secondary: accent3,
      surface: card,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: bg2,
      indicatorColor: accent.withOpacity(.2),
      labelTextStyle: MaterialStateProperty.all(
        const TextStyle(color: muted, fontSize: 12),
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: bg2,
      elevation: 0,
      titleTextStyle: TextStyle(
        color: textMain, fontSize: 18,
        fontWeight: FontWeight.w700, fontFamily: 'Poppins',
      ),
      iconTheme: IconThemeData(color: textMain),
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(color: textMain, fontWeight: FontWeight.w800),
      headlineMedium: TextStyle(color: textMain, fontWeight: FontWeight.w700),
      bodyMedium: TextStyle(color: muted, height: 1.7),
    ),
  );
}