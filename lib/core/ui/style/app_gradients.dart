import 'package:flutter/material.dart';

/// A custom theme extension for holding specific gradient styles.
@immutable
class AppGradients extends ThemeExtension<AppGradients> {
  /// Creates an instance of AppGradients.
  const AppGradients({
    required this.primaryGradient,
    required this.secondaryGradient,
  });

  /// The primary gradient of the application.
  final LinearGradient? primaryGradient;

  /// The secondary gradient of the application.
  final LinearGradient? secondaryGradient;

  @override
  AppGradients copyWith({
    LinearGradient? primaryGradient,
    LinearGradient? secondaryGradient,
  }) {
    /// Creates a copy of this theme extension but with the given fields
    /// replaced with the new values.
    return AppGradients(
      primaryGradient: primaryGradient ?? this.primaryGradient,
      secondaryGradient: secondaryGradient ?? this.secondaryGradient,
    );
  }

  @override
  AppGradients lerp(ThemeExtension<AppGradients>? other, double t) {
    /// Linearly interpolates between two [AppGradients].
    if (other is! AppGradients) {
      return this;
    }
    return AppGradients(
      primaryGradient: LinearGradient.lerp(
        primaryGradient,
        other.primaryGradient,
        t,
      ),
      secondaryGradient: LinearGradient.lerp(
        secondaryGradient,
        other.secondaryGradient,
        t,
      ),
    );
  }

  /// Helper to define the gradients for the light theme.
  static AppGradients light() => AppGradients(
    primaryGradient: LinearGradient(
      colors: [Colors.blue.shade700, Colors.blue.shade900],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    secondaryGradient: LinearGradient(
      colors: [Colors.orange.shade600, Colors.deepOrange.shade800],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  );

  /// Helper to define the gradients for the dark theme.
  static AppGradients dark() => AppGradients(
    primaryGradient: LinearGradient(
      colors: [Colors.blue.shade400, Colors.blue.shade600],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    secondaryGradient: LinearGradient(
      colors: [Colors.orange.shade400, Colors.deepOrange.shade600],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  );
}
