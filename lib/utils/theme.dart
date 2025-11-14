import 'package:flutter/material.dart';

final ThemeData appTheme = ThemeData(
  useMaterial3: true,

  // 🎨 Brand palette
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFFD32300),
    primary: const Color(0xFFD32300),
    secondary: const Color(0xFFFCE8E6), // light red tint for highlights
    surface: Colors.white,
    onPrimary: Colors.white,
    onSurface: Colors.black87,
    brightness: Brightness.light,
  ),

  primaryColor: const Color(0xFFD32300),
  scaffoldBackgroundColor: const Color(0xFFFAFAFA),

  // 🍗 AppBar styling
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFFD32300),
    centerTitle: true,
    titleTextStyle: TextStyle(
      color: Colors.white,
      fontSize: 22,
      fontWeight: FontWeight.bold,
      letterSpacing: 0.8,
    ),
    iconTheme: IconThemeData(color: Colors.white),
  ),

  // 🍟 Card styling
  cardTheme: CardThemeData(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
    ),
    elevation: 4,
    clipBehavior: Clip.hardEdge,
    color: Colors.white,
    shadowColor: Colors.red.shade100,
  ),

  // 🍔 Text styling
  textTheme: const TextTheme(
    headlineSmall: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 20,
      color: Colors.black,
    ),
    titleMedium: TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 18,
      color: Colors.black87,
    ),
    bodyMedium: TextStyle(
      color: Colors.black87,
      fontSize: 16,
    ),
    labelLarge: TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
      fontSize: 16,
    ),
  ),

  // 🍿 Icon styling
  iconTheme: const IconThemeData(
    color: Color(0xFFD32300),
  ),

  // 🍞 Button styling
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFFD32300),
      foregroundColor: Colors.white,
      textStyle: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 16,
      ),
      padding: const EdgeInsets.symmetric(vertical: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      elevation: 3,
    ),
  ),

  // 🍟 SnackBar styling
  snackBarTheme: const SnackBarThemeData(
    backgroundColor: Color(0xFFD32300),
    contentTextStyle: TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.w500,
    ),
    behavior: SnackBarBehavior.floating,
  ),
);
