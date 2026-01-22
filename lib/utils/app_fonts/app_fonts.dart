import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// AppFonts class provides centralized font styling for the application
/// Following OOP principles with static factory methods for different font styles
/// Uses Google Fonts package for Inter font family
class AppFonts {
  // Private constructor to prevent instantiation
  AppFonts._();

  /// Base text style with Inter font family using Google Fonts
  static TextStyle _baseInterStyle({
    required double fontSize,
    required FontWeight fontWeight,
    required Color color,
    double? height,
    double? letterSpacing,
  }) {
    return GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  /// Inter Regular style (FontWeight.w400)
  static TextStyle interRegular({
    required double fontSize,
    required Color color,
    double? height,
    double? letterSpacing,
    TextDecoration? decoration,
  }) {
    return _baseInterStyle(
      fontSize: fontSize,
      fontWeight: FontWeight.w400,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    ).copyWith(decoration: decoration);
  }

  /// Inter Medium style (FontWeight.w500)
  static TextStyle interMedium({
    required double fontSize,
    required Color color,
    double? height,
    double? letterSpacing,
  }) {
    return _baseInterStyle(
      fontSize: fontSize,
      fontWeight: FontWeight.w500,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  /// Inter SemiBold style (FontWeight.w600)
  static TextStyle interSemiBold({
    required double fontSize,
    required Color color,
    double? height,
    double? letterSpacing,
  }) {
    return _baseInterStyle(
      fontSize: fontSize,
      fontWeight: FontWeight.w600,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  /// Inter Bold style (FontWeight.w700)
  static TextStyle interBold({
    required double fontSize,
    required Color color,
    double? height,
    double? letterSpacing,
  }) {
    return _baseInterStyle(
      fontSize: fontSize,
      fontWeight: FontWeight.w700,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }
}
