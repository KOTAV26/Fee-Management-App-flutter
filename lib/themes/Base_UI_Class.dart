import 'package:flutter/material.dart';

class Appcolors {
  static const Color primaryColor = Color(0xFF3B82F6); // Blue
  static const Color secondaryColor = Color(0xFF3B82F6); // Darker Blue
  static const Color backgroundColor = Color(0xFFF3F4F6); // Light Gray
  static const Color textprimaryColor = Color(0xFF000000); // Dark Gray
  static const Color textsecondaryColor = Color(0xFF000000); 
  static const Color buttonColor = Color(0xFF3B82F6); // Medium Gray
}

class AppTextStyles {
  static const TextStyle primaryheading = TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Appcolors.textprimaryColor);
  static const TextStyle secondaryheading = TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Appcolors.textsecondaryColor);
  static const TextStyle bodyText = TextStyle(fontSize: 16, color: Appcolors.textprimaryColor);
  static const TextStyle buttonText = TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Appcolors.textprimaryColor);
}


class AppTheme {
  static ThemeData DarkTheme = ThemeData(
    primaryColor: Appcolors.primaryColor,
    scaffoldBackgroundColor: Appcolors.backgroundColor,
    fontFamily: 'Roboto',

    appBarTheme: const AppBarTheme(
      backgroundColor: Appcolors.primaryColor,
      elevation: 0,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Appcolors.buttonColor,
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    ),
  );
}