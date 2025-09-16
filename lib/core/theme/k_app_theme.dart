import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract class KAppTheme {
  static final kAppTheme = ThemeData(
    textTheme: TextTheme(
      bodyMedium: TextStyle(
        fontFamily: GoogleFonts.openSans().fontFamily,
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      bodyLarge: TextStyle(
        fontFamily: GoogleFonts.openSans().fontFamily,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      titleLarge: TextStyle(
        fontFamily: GoogleFonts.openSans().fontFamily,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
      titleMedium: TextStyle(
        fontFamily: GoogleFonts.openSans().fontFamily,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      titleSmall: TextStyle(
        fontFamily: GoogleFonts.openSans().fontFamily,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
    ),
    cardColor: Colors.white,
  );
}
