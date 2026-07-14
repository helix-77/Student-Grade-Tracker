import 'package:flutter/material.dart';

class CustomColors extends ThemeExtension<CustomColors> {
  final Color? success;
  final Color? info;

  const CustomColors({
    required this.success,
    required this.info,
  });

  @override
  CustomColors copyWith({Color? success, Color? info}) {
    return CustomColors(
      success: success ?? this.success,
      info: info ?? this.info,
    );
  }

  @override
  CustomColors lerp(ThemeExtension<CustomColors>? other, double t) {
    if (other is! CustomColors) return this;
    return CustomColors(
      success: Color.lerp(success, other.success, t),
      info: Color.lerp(info, other.info, t),
    );
  }
}

class AppTheme {
  // Common visual constants
  static const double glassBlur = 15.0;
  static const double glassOpacity = 0.08;
  static const double glassBorderOpacity = 0.12;

  // Dark Theme (Default)
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: const Color(0xFF07080E), // Ultra deep space black
      primaryColor: const Color(0xFF6366F1), // Electric Indigo
      cardColor: const Color(0x14FFFFFF), // Translucent white (8% opacity) for glass cards
      dividerColor: const Color(0x1FFFFFFF), // Translucent white (12% opacity) for glass borders
      hintColor: const Color(0xFF94A3B8), // Slate 400 (Muted secondary text)
      
      extensions: const [
        CustomColors(
          success: Color(0xFF10B981), // Emerald Green
          info: Color(0xFF3B82F6), // Blue
        ),
      ],

      colorScheme: const ColorScheme.dark(
        primary: Color(0xFF6366F1), // Electric Indigo
        primaryContainer: Color(0x266366F1), // Light glowing indigo container
        secondary: Color(0xFFD946EF), // Neon Fuchsia / Pink
        secondaryContainer: Color(0x26D946EF),
        surface: Color(0xFF0F111E), // Solid backing background
        onSurface: Color(0xFFF8FAFC), // Off-white for high contrast
        onSurfaceVariant: Color(0xFF94A3B8), // Slate 400
        error: Color(0xFFEF4444), // Crimson Red
        onError: Color(0xFFFFFFFF),
        outline: Color(0x1FFFFFFF), // White border overlay
      ),

      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontFamily: 'Inter',
          fontSize: 32,
          fontWeight: FontWeight.w800,
          color: Color(0xFFF8FAFC),
          letterSpacing: -1.0,
        ),
        headlineMedium: TextStyle(
          fontFamily: 'Inter',
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: Color(0xFFF8FAFC),
          letterSpacing: -0.5,
        ),
        titleLarge: TextStyle(
          fontFamily: 'Inter',
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Color(0xFFF8FAFC),
        ),
        bodyLarge: TextStyle(
          fontFamily: 'Inter',
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: Color(0xFFE2E8F0),
          height: 1.5,
        ),
        bodyMedium: TextStyle(
          fontFamily: 'Inter',
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: Color(0xFF94A3B8),
        ),
        labelLarge: TextStyle(
          fontFamily: 'Inter',
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Color(0xFFF8FAFC),
          letterSpacing: 0.5,
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0x0CFFFFFF), // Glassmorphic input background (5% opacity)
        hintStyle: const TextStyle(color: Color(0xFF64748B), fontSize: 14),
        labelStyle: const TextStyle(color: Color(0xFF94A3B8), fontSize: 14),
        errorStyle: const TextStyle(color: Color(0xFFEF4444), fontWeight: FontWeight.w500),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0x1FFFFFFF)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0x14FFFFFF)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFF6366F1), width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFEF4444)),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFEF4444), width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      ),

      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.transparent, // Let underlying gradient & blur show through
        selectedItemColor: Color(0xFF6366F1),
        unselectedItemColor: Color(0xFF64748B),
        showSelectedLabels: true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
    );
  }

  // Custom Light Theme (Maintains structure, but light mode style)
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: const Color(0xFFF1F5F9), // Slate 100
      primaryColor: const Color(0xFF4F46E5), // Indigo 600
      cardColor: const Color(0xE6FFFFFF), // Bright translucent white (90% opacity) for glass cards
      dividerColor: const Color(0x18000000), // Subtly dark translucent border (9% opacity)
      hintColor: const Color(0xFF64748B), // Slate 500
      
      extensions: const [
        CustomColors(
          success: Color(0xFF059669), // Rich Green
          info: Color(0xFF2563EB), // Blue
        ),
      ],

      colorScheme: const ColorScheme.light(
        primary: Color(0xFF4F46E5),
        primaryContainer: Color(0x1A4F46E5),
        secondary: Color(0xFFDB2777), // Pink 600
        secondaryContainer: Color(0x1ADB2777),
        surface: Color(0xFFFFFFFF),
        onSurface: Color(0xFF0F172A), // Slate 900
        onSurfaceVariant: Color(0xFF475569), // Slate 600 (Darker for readability)
        error: Color(0xFFDC2626),
        onError: Color(0xFFFFFFFF),
        outline: Color(0x26000000),
      ),

      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontFamily: 'Inter',
          fontSize: 32,
          fontWeight: FontWeight.w800,
          color: Color(0xFF0F172A),
          letterSpacing: -1.0,
        ),
        headlineMedium: TextStyle(
          fontFamily: 'Inter',
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: Color(0xFF0F172A),
          letterSpacing: -0.5,
        ),
        titleLarge: TextStyle(
          fontFamily: 'Inter',
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Color(0xFF0F172A),
        ),
        bodyLarge: TextStyle(
          fontFamily: 'Inter',
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: Color(0xFF1E293B), // Slate 800 (Very dark grey)
          height: 1.5,
        ),
        bodyMedium: TextStyle(
          fontFamily: 'Inter',
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: Color(0xFF475569), // Slate 600 (Darker for visibility)
        ),
        labelLarge: TextStyle(
          fontFamily: 'Inter',
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Color(0xFF0F172A),
          letterSpacing: 0.5,
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0x0C000000), // Slightly darker glass fill (5% black)
        hintStyle: const TextStyle(color: Color(0xFF64748B), fontSize: 14),
        labelStyle: const TextStyle(color: Color(0xFF475569), fontSize: 14),
        errorStyle: const TextStyle(color: Color(0xFFDC2626), fontWeight: FontWeight.w500),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0x1F000000)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0x10000000)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFF4F46E5), width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFDC2626)),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFDC2626), width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      ),

      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.transparent,
        selectedItemColor: Color(0xFF4F46E5),
        unselectedItemColor: Color(0xFF64748B),
        showSelectedLabels: true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
    );
  }
}
