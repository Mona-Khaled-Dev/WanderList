
import 'package:flutter/material.dart';

// 1. App Colors
const Color backgroundColor = Color(0xFFFAF7F2); // Ivory
const Color primaryColor = Color(0xFF2D3536);    // Soot
const Color secondaryColor = Color(0xFF98AA9D);  // Eucalyptus
const Color surfaceColor = Color(0xFFB3C9D6);    // Mist
const Color textColor = Color(0xFF2D3536);       // Soot


// 2. App Theme
final ThemeData appTheme = ThemeData(

  // Main background
  scaffoldBackgroundColor: backgroundColor,

  // Main color
  primaryColor: primaryColor,

  // AppBar design
  appBarTheme: const AppBarTheme(
    backgroundColor: backgroundColor,
    foregroundColor: textColor,
    elevation: 0,
  ),

  // Text design
  textTheme: const TextTheme(
    bodyMedium: TextStyle(
      color: textColor,
    ),
    bodyLarge: TextStyle(
      color: textColor,
    ),
  ),

  // Button design
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: primaryColor,
      foregroundColor: Colors.white,
    ),
  ),

    // Navbar design
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Color(0xFFEFE9E1), // Slightly darker ivory for the bar
      selectedItemColor: primaryColor,
      unselectedItemColor: secondaryColor,
      selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
    ),
);