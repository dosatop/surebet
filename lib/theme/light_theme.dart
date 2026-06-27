import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

ThemeData lightMode = ThemeData(
  brightness: Brightness.light,

  textTheme: GoogleFonts.interTextTheme(),

  colorScheme: const ColorScheme(
    brightness: Brightness.light,

    // ⚪ MAIN COLOR
    primary: Color.fromARGB(255, 0, 0, 0),
    onPrimary: Color(0xFFD32F2F), // 🔴 red text/icons on white

    // 🔴 ACCENT COLOR
    secondary: Color(0xFFD32F2F),
    onSecondary: Colors.white,

    error: Color(0xFFB00020),
    onError: Colors.white,

    tertiary: Color.fromARGB(255, 225, 225, 225),
    onTertiary: Colors.grey,

    surface: Colors.white,
    onSurface: Color(0xFF212121),
  ),

  scaffoldBackgroundColor: Colors.white,

  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.white,
    foregroundColor: Color.fromARGB(255, 0, 0, 0), // 🔴 red icons/text
    elevation: 0,
    centerTitle: true,
  ),

  // 🔴 Buttons use accent color
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Color(0xFFD32F2F),
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
      padding: EdgeInsets.symmetric(vertical: 16),
    ),
  ),

  inputDecorationTheme: InputDecorationTheme(
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Color(0xFFD32F2F)),
      borderRadius: BorderRadius.all(Radius.circular(12)),
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.grey),
      borderRadius: BorderRadius.all(Radius.circular(12)),
    ),
    labelStyle: TextStyle(color: Color(0xFFD32F2F)),
  ),
);
