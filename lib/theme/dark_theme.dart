import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

ThemeData darkMode = ThemeData(
  brightness: Brightness.dark,

  textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),

  colorScheme: const ColorScheme(
    brightness: Brightness.dark,

    // ⚪ White primary
    primary: Colors.white,
    onPrimary: Color(0xFFD32F2F), // 🔴 red text/icons

    // 🔴 Red accent
    secondary: Color(0xFFD32F2F),
    onSecondary: Colors.white,

    error: Color(0xFFCF6679),
    onError: Colors.black,

    tertiary: Colors.grey,

    surface: Color(0xFF1E1E1E), // cards, sheets
    onSurface: Colors.white,
  ),

  scaffoldBackgroundColor: const Color(0xFF121212),

  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF121212),
    foregroundColor: Colors.white, // white icons/text
    elevation: 0,
    centerTitle: true,
  ),

  // ⚪ Buttons now white to pop on dark background
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Color(0xFFD32F2F),
      foregroundColor:  Colors.white, // white text/icons
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
      padding: EdgeInsets.symmetric(vertical: 16),
    ),
  ),

  // ⚪ Inputs filled with white for contrast
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,

    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Color(0xFFD32F2F)),
      borderRadius: BorderRadius.all(Radius.circular(12)),
    ),

    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.grey),
      borderRadius: BorderRadius.all(Radius.circular(12)),
    ),

    labelStyle: TextStyle(color: Color.fromARGB(255, 0, 0, 0)), // red labels
  ),
);