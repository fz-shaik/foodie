import 'package:flutter/material.dart';

/// App-wide color constants - Green theme
class AppColors {
  AppColors._();

  // Primary Colors - Green Theme
  static const Color primaryGreen = Color(0xFF2E7D32);
  static const Color primaryLightGreen = Color(0xFF4CAF50);
  static const Color accentGreen = Color(0xFF81C784);
  
  // Legacy alias for compatibility
  static const Color primaryOrange = primaryGreen;
  static const Color primaryDeepOrange = primaryLightGreen;
  static const Color accentAmber = accentGreen;

  // Semantic Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFF44336);
  static const Color warning = Color(0xFFFF9800);
  static const Color info = Color(0xFF2196F3);

  // Text Colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFF9E9E9E);

  // Background Colors
  static const Color background = Color(0xFFFFFFFF);
  static const Color backgroundGray = Color(0xFFF5F5F5);
  static const Color backgroundLight = Color(0xFFFAFAFA);

  // Divider & Border
  static const Color divider = Color(0xFFE0E0E0);
  static const Color border = Color(0xFFBDBDBD);

  // Special Colors
  static const Color vegGreen = Color(0xFF0F8A3D);
  static const Color nonVegRed = Color(0xFFD32F2F);
  static const Color ratingAmber = Color(0xFFFFC107);
  static const Color offerGreen = Color(0xFF4CAF50);

  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryGreen, primaryLightGreen],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient imageOverlay = LinearGradient(
    colors: [Colors.transparent, Color(0xCC000000)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
