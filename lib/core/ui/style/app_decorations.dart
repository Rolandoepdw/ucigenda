import 'package:flutter/material.dart';
import 'package:ucigenda/core/ui/style/app_dimensions.dart';

/// A custom theme extension for holding specific decoration styles.
@immutable
class AppDecorations extends ThemeExtension<AppDecorations> {
  /// Creates a [AppDecorations] theme extension.
  const AppDecorations({
    required this.softBorders,
    required this.elevatedContainer,
  });

  /// Decoration for containers with soft borders.
  /// Typically used for input fields or cards.
  final BoxDecoration? softBorders;

  /// Decoration for containers that appear elevated from the background.
  /// Includes a subtle shadow and rounded corners.
  final BoxDecoration? elevatedContainer;

  @override
  AppDecorations copyWith({
    BoxDecoration? softBorders,
    BoxDecoration? elevatedContainer,
  }) {
    return AppDecorations(
      softBorders: softBorders ?? this.softBorders,
      elevatedContainer: elevatedContainer ?? this.elevatedContainer,
    );
  }

  @override
  AppDecorations lerp(ThemeExtension<AppDecorations>? other, double t) {
    if (other is! AppDecorations) {
      return this;
    }
    return AppDecorations(
      softBorders: BoxDecoration.lerp(softBorders, other.softBorders, t),
      elevatedContainer: BoxDecoration.lerp(
        elevatedContainer,
        other.elevatedContainer,
        t,
      ),
    );
  }

  /// Defines the decorations for the light theme.
  static AppDecorations light() => AppDecorations(
    softBorders: BoxDecoration(
      borderRadius: BorderRadius.circular(AppDimensions.radiusS),
      border: Border.all(color: Colors.grey.shade300, width: 1.5),
    ),
    elevatedContainer: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(AppDimensions.radiusM),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withValues(alpha: 0.1),
          blurRadius: 10,
          spreadRadius: 2,
          offset: const Offset(0, 4),
        ),
      ],
    ),
  );

  /// Defines the decorations for the dark theme.
  static AppDecorations dark() => AppDecorations(
    softBorders: BoxDecoration(
      borderRadius: BorderRadius.circular(AppDimensions.radiusS),
      border: Border.all(color: Colors.grey.shade800, width: 1.5),
    ),
    elevatedContainer: BoxDecoration(
      color: Colors.grey.shade900,
      borderRadius: BorderRadius.circular(AppDimensions.radiusM),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.2),
          blurRadius: 10,
          spreadRadius: 2,
          offset: const Offset(0, 4),
        ),
      ],
    ),
  );
}
