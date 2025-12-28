import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color mainBackground = Colors.black;
  static const Color secondaryBackground = Color(0xFF1E1E1E); // grey[900]
  static const Color primaryButtonColor = Colors.white;
  static const Color secondaryButtonColor = Color(0xFF21CDA8);
  static const Color mainTextColor = Colors.white;
  static const Color buttonTextColor = Colors.black;

  static ThemeData get theme {
    final base = ThemeData.dark();

    return base.copyWith(
      scaffoldBackgroundColor: mainBackground,
      canvasColor: mainBackground,
      cardColor: secondaryBackground,
      colorScheme: base.colorScheme.copyWith(
        primary: primaryButtonColor,
        secondary: secondaryButtonColor,
        surface: secondaryBackground,
        onPrimary: buttonTextColor,
        onSurface: mainTextColor,
        error: Colors.red,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: mainBackground,
        foregroundColor: mainTextColor,
        elevation: 0,
        centerTitle: true,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: secondaryBackground,
        selectedItemColor: mainTextColor,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
      ),
      textTheme: GoogleFonts.notoSansTextTheme(
        base.textTheme,
      ).apply(bodyColor: mainTextColor, displayColor: mainTextColor),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryButtonColor,
          foregroundColor: buttonTextColor,
          textStyle: GoogleFonts.notoSans(fontWeight: FontWeight.w600),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: mainBackground,
          textStyle: GoogleFonts.outfit(fontWeight: FontWeight.w600),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: secondaryButtonColor,
        foregroundColor: Colors.white,
      ),
    );
  }
}
