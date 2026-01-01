import 'package:flutter/material.dart';

/// Nigerian-inspired color palette based on the national flag (Green-White-Green)
class AppColors {
  // Primary Greens
  static const Color primaryGreen = Color(0xFF009951);        // Vibrant Nigerian Green
  static const Color darkGreen = Color(0xFF006633);           // Deeper shade for accents
  static const Color lightGreen = Color(0xFF4CAF50);          // Lighter variant

  // Neutrals
  static const Color white = Colors.white;
  static const Color offWhite = Color(0xFFF8F9FA);
  static const Color lightGrey = Color(0xFFE9ECEF);
  static const Color grey = Color(0xFF6C757D);
  static const Color darkGrey = Color(0xFF343A40);

  // Backgrounds
  static const Color scaffoldBackground = offWhite;
  static const Color darkScaffoldBackground = Color(0xFF121212);

  // Status & Feedback
  static const Color success = Color(0xFF28A745);
  static const Color warning = Color(0xFFFFC107);
  static const Color error = Color(0xFFDC3545);
  static const Color info = Color(0xFF17A2B8);

  // Text
  static const Color primaryText = Color(0xFF212529);
  static const Color secondaryText = Color(0xFF495057);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryGreen, darkGreen],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}