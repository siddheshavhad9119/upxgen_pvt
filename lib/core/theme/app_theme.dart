import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:upxgen/core/constants/colors.dart';

extension ThemeContext on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => theme.textTheme;
  ColorScheme get colorScheme => theme.colorScheme;
}

/// ---------------------------------------------------------------------------
/// THEME ROOT
/// ---------------------------------------------------------------------------
class AppTheme {
  /// -------------------------------
  /// PUBLIC LIGHT THEME
  /// -------------------------------
  static ThemeData lightTheme(BuildContext context) =>
      _buildTheme(context, _buildLightColorScheme(), Brightness.light);

  /// -------------------------------
  /// PUBLIC DARK THEME
  /// -------------------------------
  static ThemeData darkTheme(BuildContext context) =>
      _buildTheme(context, _buildDarkColorScheme(), Brightness.dark);

  /// -------------------------------------------------------------------------
  /// CORE THEME BUILDER
  /// -------------------------------------------------------------------------
  static ThemeData _buildTheme(
    BuildContext context,
    ColorScheme scheme,
    Brightness brightness,
  ) {
    final textTheme = _buildTextTheme(context, scheme);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.background,
      textTheme: textTheme,

      appBarTheme: AppBarTheme(
        backgroundColor: scheme.background,
        surfaceTintColor: scheme.background,
        foregroundColor: scheme.onSurface,
        elevation: 4,
        titleTextStyle: textTheme.titleLarge,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(style: _buttonStyle(scheme)),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: _outlinedButtonStyle(scheme),
      ),
      textButtonTheme: TextButtonThemeData(style: _textButtonStyle(scheme)),

      inputDecorationTheme: _inputDecoration(scheme),
      dropdownMenuTheme: _dropdownMenuTheme(scheme),

      cardTheme: CardThemeData(
        color: scheme.surface,
        elevation: 0,
        margin: const EdgeInsets.all(12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),

      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant,
        thickness: 1,
      ),

      iconTheme: IconThemeData(color: scheme.onBackground),

      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStatePropertyAll(scheme.primary),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStatePropertyAll(scheme.primary),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStatePropertyAll(scheme.primary),
        trackColor: WidgetStatePropertyAll(scheme.primary.withOpacity(0.5)),
      ),

      dialogTheme: DialogThemeData(
        backgroundColor: scheme.surface,
        titleTextStyle: textTheme.titleLarge,
        contentTextStyle: textTheme.bodyLarge,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),

      snackBarTheme: SnackBarThemeData(
        backgroundColor: scheme.inverseSurface,
        contentTextStyle: textTheme.labelLarge?.copyWith(color: scheme.surface),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),

      progressIndicatorTheme: ProgressIndicatorThemeData(color: scheme.primary),

      visualDensity: VisualDensity.adaptivePlatformDensity,
    );
  }

  /// -------------------------------------------------------------------------
  /// COLOR SCHEMES
  /// -------------------------------------------------------------------------
  static ColorScheme _buildLightColorScheme() => ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.lightPrimary,
    onPrimary: AppColors.lightOnPrimary,
    primaryContainer: AppColors.lightContainer,
    onPrimaryContainer: AppColors.lightOnContainer,
    secondary: AppColors.lightSecondary,
    onSecondary: AppColors.lightOnSecondary,
    background: AppColors.lightBackground,
    onBackground: AppColors.lightOnBackground,
    surface: AppColors.lightSurface,
    onSurface: AppColors.lightOnSurface,
    surfaceVariant: AppColors.lightBorder,
    outline: AppColors.lightBorder,
    outlineVariant: AppColors.lightBorder,
    error: AppColors.lightError,
    onError: AppColors.lightOnError,
    inverseSurface: const Color(0xFF323232),
    onInverseSurface: Colors.white,
  );

  static ColorScheme _buildDarkColorScheme() => ColorScheme(
    brightness: Brightness.dark,
    primary: AppColors.darkPrimary,
    onPrimary: AppColors.darkOnPrimary,
    primaryContainer: AppColors.darkContainer,
    onPrimaryContainer: AppColors.darkOnContainer,
    secondary: AppColors.darkSecondary,
    onSecondary: AppColors.darkOnSecondary,
    background: AppColors.darkBackground,
    onBackground: AppColors.darkOnBackground,
    surface: AppColors.darkSurface,
    onSurface: AppColors.darkOnSurface,
    surfaceVariant: AppColors.darkBorder,
    outline: AppColors.darkBorder,
    outlineVariant: AppColors.darkBorder,
    error: AppColors.darkError,
    onError: AppColors.darkOnError,
    inverseSurface: AppColors.lightSurface,
    onInverseSurface: AppColors.lightOnSurface,
  );

  /// -------------------------------------------------------------------------
  /// TEXT THEME (FLUTTER-NATIVE)
  /// -------------------------------------------------------------------------
  static TextTheme _buildTextTheme(BuildContext context, ColorScheme scheme) {
    final base = Theme.of(context).textTheme;

    TextStyle? inter(TextStyle? style, {FontWeight? fontWeight, Color? color}) {
      if (style == null) return null;
      return GoogleFonts.poppins(
        textStyle: style,
        fontWeight: fontWeight ?? style.fontWeight,
        color: color ?? style.color,
      );
    }

    TextStyle? playfair(
      TextStyle? style, {
      FontWeight? fontWeight,
      Color? color,
    }) {
      if (style == null) return null;
      return GoogleFonts.poppins(
        textStyle: style,
        fontWeight: fontWeight ?? style.fontWeight,
        color: color ?? style.color,
      );
    }

    return base.copyWith(
      // Display
      displayLarge: playfair(
        base.displayLarge,
        fontWeight: FontWeight.w700,
        color: scheme.primary,
      ),
      displayMedium: playfair(
        base.displayMedium,
        fontWeight: FontWeight.w600,
        color: scheme.primary,
      ),
      displaySmall: playfair(
        base.displaySmall,
        fontWeight: FontWeight.w600,
        color: scheme.primary,
      ),

      // Headlines
      headlineLarge: inter(
        base.headlineLarge,
        fontWeight: FontWeight.w700,
        color: scheme.onBackground,
      ),
      headlineMedium: inter(
        base.headlineMedium,
        fontWeight: FontWeight.w700,
        color: scheme.onBackground,
      ),
      headlineSmall: inter(
        base.headlineSmall,
        fontWeight: FontWeight.w700,
        color: scheme.onBackground,
      ),

      // Titles
      titleLarge: inter(
        base.titleLarge,
        fontWeight: FontWeight.w600,
        color: scheme.onBackground,
      ),
      titleMedium: inter(
        base.titleMedium,
        fontWeight: FontWeight.w600,
        color: scheme.onBackground,
      ),
      titleSmall: inter(
        base.titleSmall,
        fontWeight: FontWeight.w600,
        color: scheme.onSurfaceVariant,
      ),

      // Body
      bodyLarge: inter(base.bodyLarge, color: scheme.onBackground),
      bodyMedium: inter(base.bodyMedium, color: scheme.onBackground),
      bodySmall: inter(base.bodySmall, color: scheme.onSurfaceVariant),

      // Labels
      labelLarge: inter(
        base.labelLarge,
        fontWeight: FontWeight.w500,
        color: scheme.onBackground,
      ),
      labelMedium: inter(
        base.labelMedium,
        fontWeight: FontWeight.w500,
        color: scheme.onBackground,
      ),
      labelSmall: inter(
        base.labelSmall,
        fontWeight: FontWeight.w500,
        color: scheme.onSurfaceVariant,
      ),
    );
  }

  /// -------------------------------------------------------------------------
  /// COMPONENT STYLES
  /// -------------------------------------------------------------------------
  static ButtonStyle _buttonStyle(ColorScheme c) => ElevatedButton.styleFrom(
    backgroundColor: c.primary,
    foregroundColor: c.onPrimary,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
  );

  static ButtonStyle _outlinedButtonStyle(ColorScheme c) =>
      OutlinedButton.styleFrom(
        foregroundColor: c.onBackground,
        side: BorderSide(color: c.outline),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      );

  static ButtonStyle _textButtonStyle(ColorScheme c) =>
      TextButton.styleFrom(foregroundColor: c.onBackground);

  static InputDecorationTheme _inputDecoration(ColorScheme c) =>
      InputDecorationTheme(
        filled: true,
        fillColor: c.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: c.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: c.primary, width: 1.5),
        ),
      );

  static DropdownMenuThemeData _dropdownMenuTheme(ColorScheme c) =>
      DropdownMenuThemeData(
        menuStyle: MenuStyle(
          backgroundColor: WidgetStatePropertyAll(c.surface),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(color: c.outline),
            ),
          ),
        ),
      );
}
