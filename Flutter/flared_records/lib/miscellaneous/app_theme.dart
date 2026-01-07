// lib/miscellaneous/app_theme.dart

import 'package:flutter/material.dart';

class ThemeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  void changeThemeMode(ThemeMode themeMode) {
    _themeMode = themeMode;
    notifyListeners();
  }
}

class AppColors {
  static const Color cfOrangePrimary = Color(0xFFF38020);
  static const Color cfOrangeLight = Color(0xFFF5A623);
  static const Color cfOrangeDark = Color(0xFFD8731C);
  static const Color cfOrangeAccentFill = Color(0xFFFEF5E7);

  static const Color textOnPrimaryOrange = Colors.white;
  static const Color textSecondaryOnPrimaryOrange = Color(0xFFFFF3E0);

  static const Color white = Colors.white;
  static const Color backgroundLight = Color(0xFFF5F5F5);
  static const Color surfaceLight = Colors.white;
  static const Color lightGray = Color(0xFFE0E0E0);
  static const Color mediumGray = Color(0xFFB0B0B0);
  static const Color borderLight = Color(0xFFDCDCDC);

  static const Color textPrimaryOnLight = Color(0xFF333333);
  static const Color textSecondaryOnLight = Color(0xFF555555);

  static const Color darkBackground = Color(0xFF1A1A1A);
  static const Color darkSurfaceSlightlyLighter = Color(0xFF2C2C2C);
  static const Color darkSurfaceMedium = Color(0xFF333333);
  static const Color darkSurfaceElevated = Color(0xFF3D3D3D);
  static const Color darkTextPrimary = Color(0xFFEDEDED);
  static const Color darkTextSecondary = Color(0xFFBDBDBD);
  static const Color darkBorder = Color(0xFF484848);

  static const Color success = Color(0xFF38A169);
  static const Color warning = Color(0xFFD69E2E);
  static const Color error = Color(0xFFE53E3E);
  static const Color textOnFunctional = Colors.white;

  static const Color primary = cfOrangePrimary;
  static const Color primaryLight = cfOrangeLight;
  static const Color primaryDark = cfOrangeDark;
  static const Color secondary = cfOrangeLight;
  static const Color accent = cfOrangeLight;

  static const Color background = backgroundLight;
  static const Color surface = surfaceLight;
  static const Color border = borderLight;
  static const Color cardBorder = borderLight;
  static const Color textPrimary = textPrimaryOnLight;
  static const Color textSecondary = textSecondaryOnLight;
  static const Color textOnPrimary = textOnPrimaryOrange;
  static const Color textOnSecondary = textOnPrimaryOrange;
}

class AppTextStyles {
  static TextStyle headline1(BuildContext context) =>
      Theme.of(context).textTheme.headlineLarge!;
  static TextStyle headline2(BuildContext context) =>
      Theme.of(context).textTheme.headlineMedium!;
  static TextStyle headline3(BuildContext context) =>
      Theme.of(context).textTheme.headlineSmall!;
  static TextStyle title(BuildContext context) =>
      Theme.of(context).textTheme.titleLarge!;
  static TextStyle subtitle(BuildContext context) =>
      Theme.of(context).textTheme.titleMedium!;
  static TextStyle body(BuildContext context) =>
      Theme.of(context).textTheme.bodyMedium!;
  static TextStyle caption(BuildContext context) =>
      Theme.of(context).textTheme.bodySmall!;
  static TextStyle button(BuildContext context) =>
      Theme.of(context).textTheme.labelLarge!;
}

class AppConstants {
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double borderRadiusSmall = 8.0;
  static const double borderRadiusMedium = 12.0;
}

class AppThemes {
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.backgroundLight,
    colorScheme: ColorScheme.light(
      primary: AppColors.primary,
      onPrimary: AppColors.textOnPrimary,
      secondary: AppColors.secondary,
      onSecondary: AppColors.textOnSecondary,
      surface: AppColors.surfaceLight,
      onSurface: AppColors.textPrimaryOnLight,
      error: AppColors.error,
      onError: AppColors.textOnFunctional,
      brightness: Brightness.light,
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(fontSize: 30.0, fontWeight: FontWeight.bold, color: AppColors.textPrimaryOnLight, letterSpacing: -0.5),
      headlineMedium: TextStyle(fontSize: 26.0, fontWeight: FontWeight.bold, color: AppColors.textPrimaryOnLight, letterSpacing: -0.5),
      headlineSmall: TextStyle(fontSize: 22.0, fontWeight: FontWeight.bold, color: AppColors.textPrimaryOnLight),
      titleLarge: TextStyle(fontSize: 18.0, fontWeight: FontWeight.w600, color: AppColors.textPrimaryOnLight),
      titleMedium: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w500, color: AppColors.textPrimaryOnLight),
      titleSmall: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w500, color: AppColors.textSecondaryOnLight),
      bodyLarge: TextStyle(fontSize: 16.0, color: AppColors.textPrimaryOnLight, height: 1.5),
      bodyMedium: TextStyle(fontSize: 14.0, color: AppColors.textPrimaryOnLight, height: 1.5),
      bodySmall: TextStyle(fontSize: 12.0, color: AppColors.textSecondaryOnLight, height: 1.4),
      labelLarge: TextStyle(fontSize: 15.0, fontWeight: FontWeight.w600, color: AppColors.textOnPrimary),
    ),
    cardTheme: CardThemeData(
      elevation: 1.0,
      color: AppColors.surfaceLight,
      margin: const EdgeInsets.symmetric(vertical: AppConstants.paddingSmall, horizontal: AppConstants.paddingSmall / 2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
        side: const BorderSide(color: AppColors.borderLight, width: 1.0),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textOnPrimary,
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.paddingLarge,
          vertical: AppConstants.paddingMedium - 2,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall),
        ),
        textStyle: const TextStyle(fontSize: 15.0, fontWeight: FontWeight.w600),
        elevation: 2.0,
        shadowColor: AppColors.primary.withValues(alpha: 0.3),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primary,
        textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14.0),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.primary,
            side: const BorderSide(color: AppColors.primary, width: 1.5),
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.paddingLarge,
              vertical: AppConstants.paddingMedium - 2,
            ),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall)),
            textStyle:
                const TextStyle(fontSize: 15.0, fontWeight: FontWeight.w600))),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.surfaceLight,
      elevation: 1.0,
      scrolledUnderElevation: 2.0,
      iconTheme: IconThemeData(color: AppColors.darkBackground),
      actionsIconTheme: IconThemeData(color: AppColors.primary),
      titleTextStyle: TextStyle(
          color: AppColors.textPrimaryOnLight,
          fontSize: 20,
          fontWeight: FontWeight.w600),
    ),
    iconTheme: const IconThemeData(
      color: AppColors.primary,
      size: 24.0,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.white,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppConstants.paddingMedium,
        vertical: AppConstants.paddingMedium,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall),
        borderSide: const BorderSide(color: AppColors.mediumGray),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall),
        borderSide: const BorderSide(color: AppColors.mediumGray),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall),
        borderSide: const BorderSide(color: AppColors.primary, width: 2.0),
      ),
      labelStyle: const TextStyle(color: AppColors.textSecondaryOnLight),
      hintStyle: const TextStyle(color: AppColors.mediumGray),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.cfOrangeAccentFill,
      disabledColor: AppColors.lightGray.withValues(alpha: 0.5),
      selectedColor: AppColors.primary,
      secondarySelectedColor: AppColors.primaryLight,
      labelStyle: const TextStyle(color: AppColors.cfOrangeDark, fontWeight: FontWeight.w500),
      secondaryLabelStyle: const TextStyle(color: AppColors.textOnPrimary),
      iconTheme: const IconThemeData(color: AppColors.cfOrangeDark, size: 16),
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.paddingSmall, vertical: AppConstants.paddingSmall / 2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall),
      ),
      side: BorderSide(color: AppColors.primary.withValues(alpha: 0.3)),
    ),
    dividerTheme: const DividerThemeData(
      color: AppColors.lightGray,
      thickness: 1.0,
      space: AppConstants.paddingMedium,
    ),
    useMaterial3: true,
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: AppColors.primaryLight,
    scaffoldBackgroundColor: AppColors.darkBackground,
    colorScheme: ColorScheme.dark(
      primary: AppColors.primaryLight,
      onPrimary: AppColors.textOnPrimaryOrange,
      secondary: AppColors.primary,
      onSecondary: AppColors.textOnPrimaryOrange,
      surface: AppColors.darkSurfaceSlightlyLighter,
      onSurface: AppColors.darkTextPrimary,
      surfaceContainerHighest: AppColors.darkSurfaceMedium,
      onSurfaceVariant: AppColors.darkTextSecondary,
      error: AppColors.error,
      onError: AppColors.textOnFunctional,
      brightness: Brightness.dark,
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(fontSize: 30.0, fontWeight: FontWeight.bold, color: AppColors.darkTextPrimary, letterSpacing: -0.5),
      headlineMedium: TextStyle(fontSize: 26.0, fontWeight: FontWeight.bold, color: AppColors.darkTextPrimary, letterSpacing: -0.5),
      headlineSmall: TextStyle(fontSize: 22.0, fontWeight: FontWeight.bold, color: AppColors.darkTextPrimary),
      titleLarge: TextStyle(fontSize: 18.0, fontWeight: FontWeight.w600, color: AppColors.darkTextPrimary),
      titleMedium: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w500, color: AppColors.darkTextPrimary),
      titleSmall: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w500, color: AppColors.darkTextSecondary),
      bodyLarge: TextStyle(fontSize: 16.0, color: AppColors.darkTextPrimary, height: 1.5),
      bodyMedium: TextStyle(fontSize: 14.0, color: AppColors.darkTextPrimary, height: 1.5),
      bodySmall: TextStyle(fontSize: 12.0, color: AppColors.darkTextSecondary, height: 1.4),
      labelLarge: TextStyle(fontSize: 15.0, fontWeight: FontWeight.w600, color: AppColors.textOnPrimaryOrange),
    ),
    cardTheme: CardThemeData(
      elevation: 1.0,
      color: AppColors.darkSurfaceSlightlyLighter,
      margin: const EdgeInsets.symmetric(vertical: AppConstants.paddingSmall, horizontal: AppConstants.paddingSmall / 2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
        side: const BorderSide(color: AppColors.darkBorder, width: 1.0),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryLight,
        foregroundColor: AppColors.textOnPrimaryOrange,
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.paddingLarge,
          vertical: AppConstants.paddingMedium - 2,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall),
        ),
        textStyle: const TextStyle(fontSize: 15.0, fontWeight: FontWeight.w600),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primaryLight,
        textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14.0),
      ),
    ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.primaryLight,
            side: const BorderSide(color: AppColors.primaryLight, width: 1.5),
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.paddingLarge,
              vertical: AppConstants.paddingMedium - 2,
            ),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall)),
            textStyle:
                const TextStyle(fontSize: 15.0, fontWeight: FontWeight.w600))),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.darkSurfaceMedium,
      elevation: 1.0,
      scrolledUnderElevation: 2.0,
      iconTheme: IconThemeData(color: AppColors.surfaceLight),
      actionsIconTheme: IconThemeData(color: AppColors.primaryLight),
      titleTextStyle: TextStyle(
          color: AppColors.darkTextPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w600),
    ),
    iconTheme: const IconThemeData(
      color: AppColors.primaryLight,
      size: 24.0,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.darkSurfaceElevated,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppConstants.paddingMedium,
        vertical: AppConstants.paddingMedium,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall),
        borderSide: const BorderSide(color: AppColors.darkBorder),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall),
        borderSide: const BorderSide(color: AppColors.darkBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall),
        borderSide: const BorderSide(color: AppColors.primaryLight, width: 2.0),
      ),
      labelStyle: const TextStyle(color: AppColors.darkTextSecondary),
      hintStyle: TextStyle(color: AppColors.darkTextSecondary.withValues(alpha: 0.7)),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.cfOrangeDark.withValues(alpha: 0.3),
      disabledColor: AppColors.darkBorder.withValues(alpha: 0.5),
      selectedColor: AppColors.primaryLight,
      secondarySelectedColor: AppColors.primary,
      labelStyle: const TextStyle(color: AppColors.darkTextPrimary, fontWeight: FontWeight.w500),
      secondaryLabelStyle: const TextStyle(color: AppColors.textOnPrimaryOrange),
      iconTheme: const IconThemeData(color: AppColors.darkTextPrimary, size: 16),
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.paddingSmall, vertical: AppConstants.paddingSmall / 2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusSmall),
      ),
      side: BorderSide.none,
    ),
    dividerTheme: const DividerThemeData(
      color: AppColors.darkBorder,
      thickness: 1.0,
      space: AppConstants.paddingMedium,
    ),
    useMaterial3: true,
  );
}