import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppTheme {
  // 2050 Futuristic Color Palette
  static const Color neonCyan = Color(0xFF00FFF7);
  static const Color deepPurple = Color(0xFF1A0B3D);
  static const Color electricBlue = Color(0xFF0080FF);
  static const Color holographicPink = Color(0xFFFF00AA);
  static const Color quantumGreen = Color(0xFF00FF88);
  static const Color voidBlack = Color(0xFF000814);
  static const Color neuralGray = Color(0xFF1E1E2E);
  static const Color plasmaOrange = Color(0xFFFF6B00);
  
  // Gradient colors for futuristic effects
  static const LinearGradient cyberGradient = LinearGradient(
    colors: [neonCyan, electricBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient voidGradient = LinearGradient(
    colors: [voidBlack, deepPurple],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: neonCyan,
        secondary: holographicPink,
        tertiary: quantumGreen,
        surface: neuralGray,
        background: voidBlack,
        onPrimary: voidBlack,
        onSecondary: voidBlack,
        onSurface: neonCyan,
        onBackground: neonCyan,
        error: plasmaOrange,
      ),
      
      // App Bar Theme
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        iconTheme: IconThemeData(color: neonCyan),
        titleTextStyle: TextStyle(
          color: neonCyan,
          fontSize: 20,
          fontWeight: FontWeight.w300,
          letterSpacing: 1.5,
        ),
      ),
      
      // Card Theme
      cardTheme: CardTheme(
        color: neuralGray.withOpacity(0.7),
        elevation: 8,
        shadowColor: neonCyan.withOpacity(0.3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: neonCyan.withOpacity(0.3),
            width: 1,
          ),
        ),
      ),
      
      // Elevated Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: neonCyan,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
            side: const BorderSide(color: neonCyan, width: 2),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w300,
            letterSpacing: 1.2,
          ),
        ),
      ),
      
      // Text Theme
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          color: neonCyan,
          fontSize: 32,
          fontWeight: FontWeight.w100,
          letterSpacing: 2.0,
        ),
        displayMedium: TextStyle(
          color: neonCyan,
          fontSize: 28,
          fontWeight: FontWeight.w200,
          letterSpacing: 1.5,
        ),
        headlineLarge: TextStyle(
          color: neonCyan,
          fontSize: 24,
          fontWeight: FontWeight.w300,
          letterSpacing: 1.0,
        ),
        bodyLarge: TextStyle(
          color: neonCyan,
          fontSize: 16,
          fontWeight: FontWeight.w300,
          letterSpacing: 0.5,
        ),
        bodyMedium: TextStyle(
          color: neonCyan,
          fontSize: 14,
          fontWeight: FontWeight.w300,
          letterSpacing: 0.25,
        ),
        labelLarge: TextStyle(
          color: holographicPink,
          fontSize: 14,
          fontWeight: FontWeight.w400,
          letterSpacing: 1.0,
        ),
      ),
      
      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: neuralGray.withOpacity(0.5),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: neonCyan, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: neonCyan.withOpacity(0.5), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: neonCyan, width: 2),
        ),
        labelStyle: const TextStyle(
          color: neonCyan,
          fontSize: 14,
          fontWeight: FontWeight.w300,
        ),
        hintStyle: TextStyle(
          color: neonCyan.withOpacity(0.6),
          fontSize: 14,
          fontWeight: FontWeight.w300,
        ),
      ),
      
      // Bottom Navigation Bar Theme
      bottomNavigationBarTheme: const BottomNavigationBarTheme(
        backgroundColor: neuralGray,
        selectedItemColor: neonCyan,
        unselectedItemColor: Color(0xFF6B7280),
        type: BottomNavigationBarType.fixed,
        elevation: 20,
      ),
    );
  }
}
