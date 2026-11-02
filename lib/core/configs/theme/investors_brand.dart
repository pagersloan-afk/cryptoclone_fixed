import 'package:flutter/material.dart';

/// Shared visual system for Investors Solution LLC.
///
/// Palette is sampled from the supplied Soft LOI:
/// burgundy #970F14, institutional navy #142638, deep burgundy #4E0C0F.
class InvestorsBrand {
  InvestorsBrand._();

  static const burgundy = Color(0xFF970F14);
  static const deepBurgundy = Color(0xFF4E0C0F);
  static const navy = Color(0xFF142638);
  static const navySoft = Color(0xFF20384B);
  static const ink = Color(0xFF18232D);
  static const body = Color(0xFF526170);
  static const muted = Color(0xFF788592);
  static const canvas = Color(0xFFF5F6F8);
  static const surface = Color(0xFFFFFFFF);
  static const border = Color(0xFFE2E6EA);
  static const paleRed = Color(0xFFF8EEEE);
  static const paleNavy = Color(0xFFEDF1F4);

  static const double contentMaxWidth = 1240;
  static const double pageGutter = 28;

  static ThemeData get theme {
    final scheme = ColorScheme.fromSeed(
      seedColor: burgundy,
      brightness: Brightness.light,
      primary: burgundy,
      secondary: navy,
      surface: surface,
      error: const Color(0xFFB42318),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: canvas,
      fontFamily: 'Inter',
      appBarTheme: const AppBarTheme(
        backgroundColor: surface,
        foregroundColor: navy,
        elevation: 0,
        centerTitle: false,
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          color: navy, fontSize: 42, height: 1.12,
          fontWeight: FontWeight.w700, letterSpacing: -1.1,
        ),
        headlineMedium: TextStyle(
          color: navy, fontSize: 32, height: 1.18,
          fontWeight: FontWeight.w700, letterSpacing: -0.6,
        ),
        titleLarge: TextStyle(
          color: navy, fontSize: 22, fontWeight: FontWeight.w700,
        ),
        bodyLarge: TextStyle(color: body, fontSize: 16, height: 1.65),
        bodyMedium: TextStyle(color: body, fontSize: 14, height: 1.6),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: burgundy,
          foregroundColor: Colors.white,
          disabledBackgroundColor: const Color(0xFFD8BFC0),
          disabledForegroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size(132, 48),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(7),
          ),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w700, letterSpacing: 0.15,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: navy,
          side: const BorderSide(color: border),
          minimumSize: const Size(120, 48),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(7),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        hintStyle: const TextStyle(color: muted),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(7),
          borderSide: const BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(7),
          borderSide: const BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(7),
          borderSide: const BorderSide(color: burgundy, width: 1.5),
        ),
      ),
      dividerColor: border,
    );
  }
}
