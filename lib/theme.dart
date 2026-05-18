import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Colors
  static const Color primaryColor = Color(0xFF2E5A27); // Dark Green
  static const Color secondaryColor = Color(0xFFE6B422); // Yellow
  static const Color tertiaryColor = Color(0xFFD25E29); // Orange
  static const Color neutralColor = Color(0xFFF5F7F2); // Off-white
  static const Color neutralDark = Color(0xFF1C1C1E); // Dark text color

  static ThemeData get lightTheme {
    return ThemeData(
      colorScheme: ColorScheme.light(
        primary: primaryColor,
        secondary: secondaryColor,
        tertiary: tertiaryColor,
        surface: neutralColor,
        onPrimary: Colors.white,
        onSecondary: neutralDark,
        onSurface: neutralDark,
      ),
      scaffoldBackgroundColor: neutralColor,
      appBarTheme: AppBarTheme(
        backgroundColor: neutralColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: primaryColor),
        titleTextStyle: GoogleFonts.publicSans(
          color: primaryColor,
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
      ),
      textTheme: GoogleFonts.publicSansTextTheme().copyWith(
        displayLarge: GoogleFonts.publicSans(fontSize: 32, fontWeight: FontWeight.bold, color: neutralDark),
        displayMedium: GoogleFonts.publicSans(fontSize: 28, fontWeight: FontWeight.bold, color: neutralDark),
        displaySmall: GoogleFonts.publicSans(fontSize: 24, fontWeight: FontWeight.bold, color: neutralDark),
        headlineMedium: GoogleFonts.publicSans(fontSize: 20, fontWeight: FontWeight.w600, color: neutralDark),
        titleLarge: GoogleFonts.publicSans(fontSize: 18, fontWeight: FontWeight.w600, color: neutralDark),
        bodyLarge: GoogleFonts.publicSans(fontSize: 16, fontWeight: FontWeight.normal, color: neutralDark),
        bodyMedium: GoogleFonts.publicSans(fontSize: 14, fontWeight: FontWeight.normal, color: neutralDark),
        labelLarge: GoogleFonts.publicSans(fontSize: 14, fontWeight: FontWeight.w600, color: primaryColor),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: secondaryColor,
          foregroundColor: neutralDark,
          textStyle: GoogleFonts.publicSans(fontWeight: FontWeight.bold, fontSize: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 2,
        shadowColor: Colors.black.withOpacity(0.1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),),
    );
  }
}
