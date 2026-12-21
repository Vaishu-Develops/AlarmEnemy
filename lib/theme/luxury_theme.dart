import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Signal Monolith design tokens (Tactile Futuristic Instrument).
class LuxuryTheme {
  LuxuryTheme._();

  static const Color bgVoid = Color(0xFF0A0A0B);       // Matte Carbon
  static const Color bgSurface = Color(0xFF141416);    // Concrete Block
  static const Color bgElevated = Color(0xFF1E1E22);   // Graphite
  static const Color borderSubtle = Color(0xFF2C2C32); // 1px Hairline

  static const Color textPrimary = Color(0xFFF2F2EF);  // Bone
  static const Color textMuted = Color(0xFF7A7A85);    // Ash

  static const Color accentGold = Color(0xFFFF3B00);   // Signal Vermilion (Primary Action)
  static const Color accentCyan = Color(0xFFC8FF00);   // Phosphor Lime (Armed / Live)
  static const Color accentCrimson = Color(0xFFFF3B00);// Signal Vermilion
  static const Color accentEmerald = Color(0xFFC8FF00);// Phosphor Lime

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
      cardTheme: const CardThemeData(
        color: bgSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(6)),
          side: BorderSide(color: borderSubtle, width: 1),
        ),
      ),
    );
  }
}
