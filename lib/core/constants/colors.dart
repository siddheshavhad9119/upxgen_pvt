import 'package:flutter/material.dart';

bool isDarkMode(BuildContext context) =>
    Theme.of(context).brightness == Brightness.dark;

class AppColors {
  // ----------------------
  // Light Theme (Brand)
  // ----------------------

  /// Primary Brand Blue
  static const lightPrimary = Color(0xFF085DAD);
  static const lightOnPrimary = Colors.white;

  /// Secondary Accent Blue
  static const lightSecondary = Color(0xFF0071DB);
  static const lightOnSecondary = Colors.white;

  /// Secondary Accent Blue
  static const lightContainer = Color.fromARGB(75, 0, 113, 219);
  static const lightOnContainer = Colors.white;

  /// Backgrounds
  static const lightBackground = Color(0xFFF6F6F6); // main background
  static const lightOnBackground = Color(0xFF0F172A);

  static const lightSurface = Color(0xFFFFFFFF); // cards
  static const lightOnSurface = Color(0xFF1E293B);

  /// Borders / dividers
  static const lightBorder = Color(0xFFE2E8F0);

  /// Buttons
  static const lightInactiveButton = Color(0xFFC4D4E2);
  static const lightPressedButton = Color(0xFF043B73);

  /// Disabled
  static const lightDisabledText = Color(0xFF9CA3AF);

  /// Error
  static const lightError = Color(0xFFDC2626);
  static const lightOnError = Colors.white;

  // ----------------------
  // Dark Theme (Derived)
  // ----------------------

  /// Primary Brand Blue (lifted luminance)
  static const darkPrimary = Color(0xFF4A8ED6);
  static const darkOnPrimary = Color(0xFFE5E7EB);

  /// Secondary Accent Blue
  static const darkSecondary = Color(0xFF6BB3FF);
  static const darkOnSecondary = Color(0xFF020617);

  /// Secondary Accent Blue
  static const darkContainer = Color.fromARGB(137, 107, 179, 255);
  static const darkOnContainer = Color(0xFFE5E7EB);

  /// Backgrounds
  static const darkBackground = Color(0xFF0E1116);
  static const darkOnBackground = Color(0xFFE5E7EB);

  static const darkSurface = Color(0xFF161B22);
  static const darkOnSurface = Color(0xFFE5E7EB);

  /// Borders / dividers
  static const darkBorder = Color(0xFF2A2F3A);

  /// Buttons
  static const darkInactiveButton = Color(0xFF2A3A4A);
  static const darkPressedButton = Color(0xFF1C4F8A);

  /// Disabled
  static const darkDisabledText = Color(0xFF6B7280);

  /// Error
  static const darkError = Color(0xFFEF4444);
  static const darkOnError = Color(0xFF020617);

  // ----------------------
  // Utility getters
  // ----------------------

  static Color primary(BuildContext c) =>
      isDarkMode(c) ? darkPrimary : lightPrimary;

  static Color background(BuildContext c) =>
      isDarkMode(c) ? darkBackground : lightBackground;

  static Color surface(BuildContext c) =>
      isDarkMode(c) ? darkSurface : lightSurface;

  static Color border(BuildContext c) =>
      isDarkMode(c) ? darkBorder : lightBorder;

  static Color disabledText(BuildContext c) =>
      isDarkMode(c) ? darkDisabledText : lightDisabledText;

  static Color inactiveButton(BuildContext c) =>
      isDarkMode(c) ? darkInactiveButton : lightInactiveButton;

  static Color pressedButton(BuildContext c) =>
      isDarkMode(c) ? darkPressedButton : lightPressedButton;
}
