import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Colors - Based on Packaging
  static const Color peachBackground = Color(0xFFF7D9C4); // Soft Peach
  static const Color darkBrown = Color(0xFF5D3A29); // Coffee/Raisin Brown
  static const Color creamyWhite = Color(0xFFFFFCF5); // Warm White
  static const Color brownAccent = Color(0xFF8B5A3C); // Lighter Brown Accent
  static const Color accentOrange = Color(
    0xFFD35400,
  ); // For subtle highlights if needed

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: peachBackground,
      colorScheme: ColorScheme.fromSeed(
        seedColor: darkBrown,
        background: peachBackground,
        surface: creamyWhite,
        primary: darkBrown,
        secondary: accentOrange,
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.leckerliOne(
          // Or Pacifico
          fontSize: 56,
          fontWeight: FontWeight.normal,
          color: darkBrown,
        ),
        displayMedium: GoogleFonts.leckerliOne(
          fontSize: 36,
          fontWeight: FontWeight.normal,
          color: darkBrown,
        ),
        headlineSmall: GoogleFonts.quicksand(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: darkBrown,
        ),
        bodyLarge: GoogleFonts.quicksand(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: darkBrown,
          height: 1.5,
        ),
        bodyMedium: GoogleFonts.quicksand(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: darkBrown.withOpacity(0.8),
          height: 1.5,
        ),
      ),
    );
  }
}
