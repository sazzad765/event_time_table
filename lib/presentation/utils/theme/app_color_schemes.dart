import 'package:flutter/material.dart';
import 'package:event_time_table/presentation/utils/theme/app_color.dart';

class AppColorsSchemes {
  static ColorScheme lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.primary,
    onPrimary: Colors.white,
    secondary: AppColors.secondary,
    onSecondary: Colors.white,
    tertiary: AppColors.accent,
    onTertiary: Colors.white,
    error: AppColors.error,
    onError: Colors.white,
    surface: AppColors.background,
    onSurface: AppColors.textPrimary,

    surfaceDim: const Color(0xFFE0E0E0),
    surfaceBright: const Color(0xFFFFFFFF),
    surfaceContainerLowest: const Color(0xFFFFFFFF),
    surfaceContainerLow: const Color(0xFFF9F9F9),
    surfaceContainer: const Color(0xFFF3F3F3),
    surfaceContainerHigh: const Color(0xFFEDEDED),
    surfaceContainerHighest: const Color(0xFFE7E7E7),

    onSurfaceVariant: AppColors.textSecondary,
    outline: AppColors.outline,
    shadow: Colors.black.withValues(alpha: 0.1),
    inverseSurface: AppColors.darkBackground,
    onInverseSurface: AppColors.textLight,
  );

  static ColorScheme darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: AppColors.primary,
    onPrimary: Colors.white,
    secondary: AppColors.secondary,
    onSecondary: Colors.white,
    tertiary: AppColors.accent,
    onTertiary: Colors.white,
    error: AppColors.error,
    onError: Colors.white,
    surface: AppColors.darkBackground,
    onSurface: AppColors.textLight,

    surfaceDim: const Color(0xFF121212),
    surfaceBright: const Color(0xFF2C2C2C),
    surfaceContainerLowest: const Color(0xFF1C1C1C),
    surfaceContainerLow: const Color(0xFF222222),
    surfaceContainer: const Color(0xFF242424),
    surfaceContainerHigh: const Color(0xFF2A2A2A),
    surfaceContainerHighest: const Color(0xFF303030),

    onSurfaceVariant: AppColors.textSecondary,
    outline: Colors.grey.shade600,
    shadow: Colors.black.withValues(alpha: 0.3),
    inverseSurface: AppColors.background,
    onInverseSurface: AppColors.textPrimary,
  );
}
