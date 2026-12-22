import 'package:material_ui/material_ui.dart';

/// Shared brand and feature colors used across the app.
class AppColors {
  AppColors._();

  static const Color bannerStart = Color(0xFF3D8EDB);
  static const Color bannerEnd = Color(0xFF174E92);
  static const Color bannerText = Color(0xFFFFFFFF);
  static const Color bannerSubtitle = Color(0xE6FFFFFF);
  static const Color bannerChipBackground = Color(0x2EFFFFFF);
  static const Color bannerPromoText = Color(0xFFD8FF9B);
  static const Color bannerButton = Color(0xFF155B38);
  static const headerSurface = Color(0xFFEAF1FF); // address card background
  static const searchField = Color(0xFFE6EDF9); // search bar background
  static const notificationDot = Color(0xFF1FA84F);
  static const profileAvatar = Color(0xFF3784D8);
  static const addressPinSurface = Color(0xFFFFFFFF);
  static const addressPin = Color(0xFF315F9A);
  static const deliveryTimeSurface = Color(0xFFDDF2E2);
  static const deliveryTimeText = Color(0xFF237443);
  static const micListening = Color(0xFF2E7D32);
  static const searchDivider = Color(0xFFB8C2D3);
  static const categorySelectedBorder = Color(0xFF3784D8);
}

/// Defines the shared Material 3 theme for the Earth Mart app.
class AppTheme {
  AppTheme._();

  static ThemeData get light {
    const seed = Color(0xFF2E7D32);
    final colorScheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        centerTitle: false,
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w800,
          height: 1.2,
        ),
        titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surfaceContainerHighest,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        hintStyle: TextStyle(color: colorScheme.onSurfaceVariant),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
    );
  }
}
