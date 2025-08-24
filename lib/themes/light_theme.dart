import 'package:flutter/material.dart';

class LightTheme {
  static ThemeData get theme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: ColorScheme.light(
            primary: const Color(0xFFD0BCFF),
            onPrimary: Colors.white,
            secondary: const Color(0xFF625B71),
            onSecondary: Colors.white,
            tertiary: const Color(0xFF7D5260),
            onTertiary: Colors.white,
            error: const Color(0xFFB3261E),
            onError: Colors.white,
            surface: const Color(0xFFFFFBFE),
            onSurface: const Color(0xFF1C1B1F),
            primaryContainer: Colors.grey.shade100,
            shadow: Colors.white70),
        // Custom colors for specific UI elements
        scaffoldBackgroundColor: const Color(0xFFFFFBFE),
        cardColor: Colors.white,
        dividerColor: Colors.grey[300],
        // Text themes
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            fontSize: 57,
            fontWeight: FontWeight.w400,
            color: Color(0xFF1C1B1F),
          ),
          displayMedium: TextStyle(
            fontSize: 45,
            fontWeight: FontWeight.w400,
            color: Color(0xFF1C1B1F),
          ),
          displaySmall: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.w400,
            color: Color(0xFF1C1B1F),
          ),
          headlineLarge: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w400,
            color: Color(0xFF1C1B1F),
          ),
          headlineMedium: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w400,
            color: Color(0xFF1C1B1F),
          ),
          headlineSmall: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w400,
            color: Color(0xFF1C1B1F),
          ),
          titleLarge: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1C1B1F),
          ),
          titleMedium: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1C1B1F),
          ),
          titleSmall: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1C1B1F),
          ),
          bodyLarge: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: Color(0xFF1C1B1F),
          ),
          bodyMedium: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: Color(0xFF1C1B1F),
          ),
          bodySmall: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: Color(0xFF1C1B1F),
          ),
        ),
      );
}
