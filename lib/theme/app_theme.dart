import 'package:flutter/material.dart';

class ArmyTheme {
  // Army color palette
  static const Color armyGreen = Color(0xFF2D5016);
  static const Color armyDarkGreen = Color(0xFF1A3009);
  static const Color armyLightGreen = Color(0xFF4A7C59);
  static const Color armyTan = Color(0xFFD2B48C);
  static const Color armyBrown = Color(0xFF8B4513);
  static const Color armyGrey = Color(0xFF696969);
  static const Color armyDarkGrey = Color(0xFF2F2F2F);
  static const Color armyLightGrey = Color(0xFFA9A9A9);
  static const Color armyGold = Color(0xFFFFD700);
  static const Color armyRed = Color(0xFF8B0000);
  static const Color armyWhite = Color(0xFFF5F5F5);
  static const Color armyBlack = Color(0xFF1C1C1C);

  // Legacy compatibility - map to army colors
  static const Color primaryBlue = armyGreen;
  static const Color lightBlue = armyLightGreen;
  static const Color darkBlue = armyDarkGreen;
  static const Color backgroundColor = armyWhite;
  static const Color cardColor = armyWhite;
  static const Color textPrimary = armyBlack;
  static const Color textSecondary = armyGrey;
  static const Color successGreen = armyGreen;
  static const Color warningOrange = armyGold;
  static const Color errorRed = armyRed;

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: armyGreen,
        secondary: armyGold,
        surface: armyDarkGrey,
        error: armyRed,
        onPrimary: armyWhite,
        onSecondary: armyBlack,
        onSurface: armyWhite,
        onError: armyWhite,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: armyDarkGreen,
        foregroundColor: armyWhite,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: armyWhite,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: armyGreen,
          foregroundColor: armyWhite,
          elevation: 4,
          shadowColor: armyBlack,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: armyGreen,
          side: const BorderSide(color: armyGreen, width: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: armyGold,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: armyDarkGrey,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: armyGrey),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: armyGrey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: armyGreen, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: armyRed),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: armyRed, width: 2),
        ),
        labelStyle: const TextStyle(color: armyLightGrey),
        hintStyle: const TextStyle(color: armyLightGrey),
        prefixIconColor: armyGreen,
        suffixIconColor: armyGreen,
      ),
      cardTheme: CardThemeData(
        color: armyDarkGrey,
        elevation: 4,
        shadowColor: armyBlack,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      scaffoldBackgroundColor: armyBlack,
      fontFamily: 'Roboto',
    );
  }

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: const ColorScheme.light(
        primary: armyGreen,
        secondary: armyGold,
        surface: armyWhite,
        error: armyRed,
        onPrimary: armyWhite,
        onSecondary: armyBlack,
        onSurface: armyBlack,
        onError: armyWhite,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: armyGreen,
        foregroundColor: armyWhite,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: armyWhite,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: armyGreen,
          foregroundColor: armyWhite,
          elevation: 4,
          shadowColor: armyBlack,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: armyGreen,
          side: const BorderSide(color: armyGreen, width: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: armyGreen,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: armyWhite,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: armyGrey),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: armyGrey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: armyGreen, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: armyRed),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: armyRed, width: 2),
        ),
        labelStyle: const TextStyle(color: armyGrey),
        hintStyle: const TextStyle(color: armyLightGrey),
        prefixIconColor: armyGreen,
        suffixIconColor: armyGreen,
      ),
      cardTheme: CardThemeData(
        color: armyWhite,
        elevation: 4,
        shadowColor: armyBlack,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      scaffoldBackgroundColor: armyWhite,
      fontFamily: 'Roboto',
    );
  }
}

// Legacy AppTheme class for backward compatibility
class AppTheme extends ArmyTheme {
  // All properties are inherited from ArmyTheme
}
