import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ucigenda/core/ui/style/app_colors.dart';
import 'package:ucigenda/core/ui/style/app_decorations.dart';
import 'package:ucigenda/core/ui/style/app_dimensions.dart';
import 'package:ucigenda/core/ui/style/app_gradients.dart';

/// Central hub for the application's theme configuration.
class AppTheme {
  AppTheme._();

  static final ThemeData lightTheme = _buildTheme(brightness: Brightness.light);
  static final ThemeData darkTheme = _buildTheme(brightness: Brightness.dark);

  static ThemeData _buildTheme({required Brightness brightness}) {
    final isDark = brightness == Brightness.dark;

    // 1. Define the ColorScheme using Material 3's seed approach.
    // This generates a complete, harmonious color palette.
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.uciBlue,
      brightness: brightness,
    );

    // 2. Define the TextTheme
    final textTheme = GoogleFonts.latoTextTheme(
      const TextTheme(
        // Define some base styles
        displayLarge: TextStyle(
          fontWeight: FontWeight.bold,
          letterSpacing: -0.5,
        ),
        headlineMedium: TextStyle(fontWeight: FontWeight.w600),
        bodyLarge: TextStyle(fontSize: 16.0),
        bodyMedium: TextStyle(fontSize: 14.0),
        labelLarge: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.0),
      ).apply(
        bodyColor: colorScheme.onSurface,
        displayColor: colorScheme.onSurface,
      ),
    );

    // 3. Build the ThemeData
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      textTheme: textTheme,
      scaffoldBackgroundColor: colorScheme.surface,
      // Use surface as the base
      extensions: [
        isDark ? AppDecorations.dark() : AppDecorations.light(),
        isDark ? AppGradients.dark() : AppGradients.light(),
      ],
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surfaceContainer,
        foregroundColor: colorScheme.onSurfaceVariant,
        elevation: 0,
        titleTextStyle: textTheme.headlineSmall?.copyWith(
          fontWeight: FontWeight.bold,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: colorScheme.surfaceContainerLowest,
        // A slightly different background
        margin: const EdgeInsets.all(AppDimensions.paddingS),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radiusL),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.paddingL,
            vertical: AppDimensions.paddingM,
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surfaceContainer,
        contentPadding: const EdgeInsets.all(AppDimensions.paddingM),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusS),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusS),
          borderSide: BorderSide(color: colorScheme.outline, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusS),
          borderSide: BorderSide(color: colorScheme.primary, width: 2.0),
        ),
        labelStyle: textTheme.bodyLarge?.copyWith(
          color: colorScheme.onSurface.withValues(alpha: 0.7),
        ),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: colorScheme.primary,
        selectionColor: colorScheme.primary.withValues(alpha: 0.3),
        selectionHandleColor: colorScheme.primary,
      ),
      dividerTheme: DividerThemeData(
        color: colorScheme.outlineVariant,
        thickness: 1,
        space: AppDimensions.paddingM * 2,
      ),
    );
  }
}
