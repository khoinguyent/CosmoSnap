import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Dark space HUD theme for CosmoSnap.
class AppTheme {
  AppTheme._();

  static const Color spaceBlack = Color(0xFF050814);
  static const Color nebulaPurple = Color(0xFF6B4EFF);
  static const Color starGold = Color(0xFFFFD166);
  static const Color hudCyan = Color(0xFF4DE1FF);

  static ThemeData dark() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: spaceBlack,
      colorScheme: const ColorScheme.dark(
        primary: nebulaPurple,
        secondary: hudCyan,
        surface: Color(0xFF0D1228),
      ),
    );

    return base.copyWith(
      textTheme: GoogleFonts.plusJakartaSansTextTheme(base.textTheme).apply(
        bodyColor: Colors.white,
        displayColor: Colors.white,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: spaceBlack.withValues(alpha: 0.9),
        foregroundColor: Colors.white,
        titleTextStyle: GoogleFonts.orbitron(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: starGold,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: nebulaPurple,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }
}
