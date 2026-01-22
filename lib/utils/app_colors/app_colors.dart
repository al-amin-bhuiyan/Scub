import 'package:flutter/material.dart';

/// AppColors class provides centralized color palette for the application
/// Following OOP principles with constant color definitions
class AppColors {
  // Private constructor to prevent instantiation
  AppColors._();

  // Primary Colors
  static const Color primaryBlue = Color(0xFF0099FF);
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  
  // Splash Screen Colors
  static const Color splashBackground = primaryBlue;
  static const Color splashTextColor = white;
  
  // Form Colors
  static const Color inputBackground = Color(0xFFF5F5F5);
  static const Color inputBorder = Color(0xFFE0E0E0);
  static const Color inputFocusedBorder = primaryBlue;
  
  // Text Colors
  static const Color textPrimary = black;
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFF9E9E9E);
  
  // Button Colors
  static const Color buttonPrimary = primaryBlue;
  static const Color buttonDisabled = Color(0xFFBDBDBD);
  
  // Dashboard Colors
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color cardShadow = Color(0x0D000000);
  static const Color cyan = Color(0xFF00BCD4);
  static const Color purple = Color(0xFF9C27B0);
  static const Color orange = Color(0xFFFF9800);
  static const Color pink = Color(0xFFE91E63);
  static const Color green = Color(0xFF4CAF50);
  static const Color yellow = Color(0xFFFFC107);
  static const Color blue = Color(0xFF2196F3);
  static const Color deepPurple = Color(0xFF673AB7);
  static const Color lightBlue = Color(0xFFE3F2FD);
}
