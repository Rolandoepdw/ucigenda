import 'package:flutter/material.dart';

/// Defines the application's color palette.
///
/// This class contains all the static color values used throughout the user interface.
/// It is organized by categories: brand colors, neutral colors, semantic colors,
/// and feature-specific colors like the Eisenhower Matrix.
///
/// This class should not be instantiated; instead, colors are accessed directly
/// through its static members, for example: `AppColors.uciBlue`.
class AppColors {
  /// Private constructor to prevent instantiation of the class.
  AppColors._();

  // ------------------------------------------------------ PRIMARY BRAND COLORS
  /// Main brand color (UCI blue).
  ///
  /// - HEX: `#062460`
  /// - RGB: 6, 36, 96
  static const Color uciBlue = Color(0xFF062460);

  // ---------------------------------------------------- NEUTRAL & LAYER COLORS
  /// Pure white color.
  static const Color white = Colors.white;

  /// Pure black color.
  static const Color black = Colors.black;

  /// Completely transparent color.
  static const Color transparent = Colors.transparent;

  /// Very light grey shade.
  static const Color neutral100 = Color(0xFFF5F5F5); // Very light grey
  /// Light grey shade.
  static const Color neutral200 = Color(0xFFEEEEEE);

  /// Light grey shade.
  static const Color neutral300 = Color(0xFFE0E0E0);

  /// Medium grey shade.
  static const Color neutral400 = Color(0xFFBDBDBD);

  /// Medium grey shade.
  static const Color neutral500 = Color(0xFF9E9E9E);

  /// Dark grey shade.
  static const Color neutral600 = Color(0xFF757575);

  /// Dark grey shade.
  static const Color neutral700 = Color(0xFF616161);

  /// Very dark grey shade.
  static const Color neutral800 = Color(0xFF424242);

  /// Almost black shade.
  static const Color neutral900 = Color(0xFF212121); // Almost black

  // ----------------------------------------------------------- SEMANTIC COLORS
  /// Color to indicate success, completion, or positive states.
  ///
  /// - Color: Green
  static const Color success = Color(0xFF4CAF50); // Green
  /// Color to indicate warnings or states that require attention.
  ///
  /// - Color: Amber
  static const Color warning = Color(0xFFFFC107); // Amber
  /// Color to indicate errors, failures, or critical states.
  ///
  /// - Color: Red
  static const Color error = Color(0xFFF44336); // Red
  /// Color to display information, tips, or neutral states.
  ///
  /// - Color: Blue
  static const Color info = Color(0xFF2196F3); // Blue

  // -------------------------------------------------- EISENHOWER MATRIX COLORS
  /// Color for the "Do" quadrant (Urgent and Important) of the Eisenhower Matrix.
  static const Color eisenhowerDo = Color(0xFF49C855);

  /// Color for the "Decide" quadrant (Not Urgent and Important) of the Eisenhower Matrix.
  static const Color eisenhowerDecide = Color(0xFF47D9E6);

  /// Color for the "Delegate" quadrant (Urgent and Not Important) of the Eisenhower Matrix.
  static const Color eisenhowerDelegate = Color(0xFFFF6900);

  /// Color for the "Delete" quadrant (Not Urgent and Not Important) of the Eisenhower Matrix.
  static const Color eisenhowerDelete = Color(0xFFFE332C);
}
