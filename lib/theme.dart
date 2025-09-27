import 'package:flutter/material.dart';

// Define the color palette
const Color primaryGradientStart = Color(0xFF0072FF);
const Color primaryGradientEnd = Color(0xFF00C6FF);
const Color secondaryGradientStart = Color(0xFF00B09B);
const Color secondaryGradientEnd = Color(0xFF96C93D);
const Color backgroundLight = Color(0xFFF7F9FC);
const Color backgroundDark = Color(0xFF0D1117);
const Color textPrimaryLight = Color(0xFF1E1E1E);
const Color textPrimaryDark = Color(0xFFFFFFFF);
const Color textSecondary = Color(0xFF6B7280);
const Color accentColor = Color(0xFFFF9800);

// Define the TextTheme
final TextTheme appTextTheme = const TextTheme(
  displayLarge: TextStyle(
    fontFamily: 'Oswald',
    fontSize: 57,
    fontWeight: FontWeight.bold,
  ),
  titleLarge: TextStyle(
    fontFamily: 'Roboto',
    fontSize: 22,
    fontWeight: FontWeight.w500,
  ),
  bodyMedium: TextStyle(fontFamily: 'OpenSans', fontSize: 14),
  labelLarge: TextStyle(
    fontFamily: 'Roboto',
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: Colors.white,
  ),
);

// Light Theme
final ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  primaryColor: primaryGradientStart,
  scaffoldBackgroundColor: backgroundLight,
  colorScheme: const ColorScheme.light(
    primary: primaryGradientStart,
    secondary: secondaryGradientStart,
    surface: Colors.white,
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onSurface: textPrimaryLight,
    error: Colors.red,
    onError: Colors.white,
    brightness: Brightness.light,
  ),
  textTheme: appTextTheme.apply(
    bodyColor: textPrimaryLight,
    displayColor: textPrimaryLight,
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: primaryGradientStart,
    foregroundColor: Colors.white,
    titleTextStyle: TextStyle(
      fontFamily: 'Oswald',
      fontSize: 24,
      fontWeight: FontWeight.bold,
    ),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      foregroundColor: Colors.white,
      backgroundColor: accentColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      textStyle: const TextStyle(
        fontFamily: 'Roboto',
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
    ),
  ),
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    selectedItemColor: accentColor,
    unselectedItemColor: textSecondary,
    backgroundColor: backgroundLight,
    selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
  ),
);

// Dark Theme
final ThemeData darkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  primaryColor: primaryGradientStart,
  scaffoldBackgroundColor: backgroundDark,
  colorScheme: const ColorScheme.dark(
    primary: primaryGradientStart,
    secondary: secondaryGradientStart,
    surface: Color(0xFF1E1E1E),
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onSurface: textPrimaryDark,
    error: Colors.red,
    onError: Colors.white,
    brightness: Brightness.dark,
  ),
  textTheme: appTextTheme.apply(
    bodyColor: textPrimaryDark,
    displayColor: textPrimaryDark,
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF1E1E1E),
    foregroundColor: Colors.white,
    titleTextStyle: TextStyle(
      fontFamily: 'Oswald',
      fontSize: 24,
      fontWeight: FontWeight.bold,
    ),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      foregroundColor: Colors.black,
      backgroundColor: accentColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      textStyle: const TextStyle(
        fontFamily: 'Roboto',
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
    ),
  ),
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    selectedItemColor: accentColor,
    unselectedItemColor: textSecondary,
    backgroundColor: backgroundDark,
    selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
  ),
);
