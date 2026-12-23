import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// @AlarmEnemy — Stitch Design System
/// Warm Daylight Cream (#F2F2EF) for daytime screens,
/// Urgent Dark (#0A0A0B) for the 5:30 AM Alarm Ringing state.
class LuxuryTheme {
  LuxuryTheme._();

  // Stitch Light Tokens (Home, Set Alarm, Pairing, Pro, Feed)
  static const Color lightBg = Color(0xFFF2F2EF);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceLow = Color(0xFFEAEAE5);
  static const Color lightBorder = Color(0xFFC8C8C0);
  static const Color lightText = Color(0xFF0A0A0B);
  static const Color lightMuted = Color(0xFF5A5A63);
  static const Color emerald = Color(0xFF4D6600);
  static const Color emeraldContainer = Color(0xFFE3FF7A);

  // Stitch Dark Tokens (Alarm Ringing)
  static const Color bgVoid = Color(0xFF0A0A0B);
  static const Color bgSurface = Color(0xFF141416);
  static const Color bgElevated = Color(0xFF1E1E22);
  static const Color borderSubtle = Color(0xFF2C2C32);
  static const Color textPrimary = Color(0xFFF2F2EF);
  static const Color textMuted = Color(0xFF85858F);

  static const Color accentGold = Color(0xFFFF3B00);    // Siren Vermilion
  static const Color accentCyan = Color(0xFFC8FF00);    // Phosphor Lime
  static const Color accentCrimson = Color(0xFFFF3B00); // Siren Vermilion
  static const Color accentEmerald = Color(0xFF4D6600);

  static ThemeData get lightTheme {
    final base = ThemeData.light(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: lightBg,
      colorScheme: const ColorScheme.light(
        surface: lightSurface,
        primary: accentCrimson,
        secondary: emerald,
        error: accentCrimson,
        onSurface: lightText,
      ),
      textTheme: GoogleFonts.spaceGroteskTextTheme(base.textTheme).apply(
        bodyColor: lightText,
        displayColor: lightText,
      ),
    );
  }

  static ThemeData get darkTheme {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: bgVoid,
      colorScheme: const ColorScheme.dark(
        surface: bgSurface,
        primary: accentGold,
        secondary: accentCyan,
        error: accentCrimson,
        onSurface: textPrimary,
      ),
      textTheme: GoogleFonts.spaceGroteskTextTheme(base.textTheme).apply(
        bodyColor: textPrimary,
        displayColor: textPrimary,
      ),
    );
  }
}
