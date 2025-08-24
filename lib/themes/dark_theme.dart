import 'package:flutter/material.dart';

class DarkTheme {
  static ThemeData get theme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.dark(
            primary: const Color(0xFFCCC2DC),
            onPrimary: const Color(0xFF381E72),
            secondary: const Color(0xFFD0BCFF),
            onSecondary: const Color(0xFF332D41),
            tertiary: const Color(0xFFEFB8C8),
            onTertiary: const Color(0xFF492532),
            error: const Color(0xFFF2B8B5),
            onError: const Color(0xFF601410),
            surface: const Color(0xFF1C1B1F),
            onSurface: const Color(0xFFE6E1E5),
            primaryContainer: Colors.grey.shade900,
            shadow: Colors.white70
            // const Color(0xFFD0BCFF),
            ),
        // Custom colors for specific UI elements
        scaffoldBackgroundColor: const Color(0xFF1C1B1F),
        cardColor: const Color(0xFF2D2C31),
        dividerColor: Colors.grey[800],
        // Text themes
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            fontSize: 57,
            fontWeight: FontWeight.w400,
            color: Color(0xFFE6E1E5),
          ),
          displayMedium: TextStyle(
            fontSize: 45,
            fontWeight: FontWeight.w400,
            color: Color(0xFFE6E1E5),
          ),
          displaySmall: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.w400,
            color: Color(0xFFE6E1E5),
          ),
          headlineLarge: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w400,
            color: Color(0xFFE6E1E5),
          ),
          headlineMedium: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w400,
            color: Color(0xFFE6E1E5),
          ),
          headlineSmall: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w400,
            color: Color(0xFFE6E1E5),
          ),
          titleLarge: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w500,
            color: Color(0xFFE6E1E5),
          ),
          titleMedium: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Color(0xFFE6E1E5),
          ),
          titleSmall: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color(0xFFE6E1E5),
          ),
          bodyLarge: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: Color(0xFFE6E1E5),
          ),
          bodyMedium: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: Color(0xFFE6E1E5),
          ),
          bodySmall: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: Color(0xFFE6E1E5),
          ),
        ),
      );
}
