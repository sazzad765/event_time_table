import 'package:flutter/material.dart';
import 'package:event_time_table/presentation/utils/theme/app_color.dart';
import 'package:event_time_table/presentation/utils/theme/app_color_schemes.dart';

ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  colorScheme: AppColorsSchemes.lightColorScheme,
  scaffoldBackgroundColor: AppColorsSchemes.lightColorScheme.surface,
  visualDensity: VisualDensity.adaptivePlatformDensity,

  appBarTheme: AppBarTheme(
    backgroundColor: Colors.white,
    foregroundColor: AppColorsSchemes.lightColorScheme.onSurface,
    elevation: 5,
    surfaceTintColor: Colors.transparent,
    iconTheme: IconThemeData(
      color: AppColorsSchemes.lightColorScheme.onSurface,
    ),
  ),

  navigationBarTheme: NavigationBarThemeData(
    backgroundColor: Colors.white,
    indicatorColor: AppColors.primary.withValues(alpha: 0.1),
    labelTextStyle: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold);
      }
      return const TextStyle(
        color: Colors.black54,
        fontWeight: FontWeight.bold,
      );
    }),
    iconTheme: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return IconThemeData(color: AppColors.primary);
      }
      return const IconThemeData(color: Colors.black54);
    }),
  ),

  cardTheme: CardThemeData(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    color: Colors.white,
    margin: EdgeInsets.zero,
  ),
  dialogTheme: DialogThemeData(backgroundColor: Colors.white),

  datePickerTheme: DatePickerThemeData(
    headerBackgroundColor: AppColors.primary,
    headerForegroundColor: Colors.white,
    dividerColor: Colors.white,
  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ButtonStyle(
      elevation: const WidgetStatePropertyAll(1),
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      ),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
      ),
      backgroundColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.disabled)
            ? AppColorsSchemes.lightColorScheme.outline
            : AppColorsSchemes.lightColorScheme.primary,
      ),
      foregroundColor: WidgetStatePropertyAll(
        AppColorsSchemes.lightColorScheme.onPrimary,
      ),
      shadowColor: const WidgetStatePropertyAll(Colors.transparent),
      overlayColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.pressed)
            ? AppColorsSchemes.lightColorScheme.outline.withValues(alpha: 0.2)
            : null,
      ),
    ),
  ),

  inputDecorationTheme: InputDecorationTheme(
    isDense: true,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(7),
      borderSide: BorderSide(
        color: AppColorsSchemes.lightColorScheme.outline.withValues(alpha: 0.4),
      ),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(7),
      borderSide: BorderSide(
        color: AppColorsSchemes.lightColorScheme.outline.withValues(alpha: 0.4),
      ),
    ),
    disabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(7),
      borderSide: BorderSide(
        color: AppColorsSchemes.lightColorScheme.outline.withValues(alpha: 0.2),
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(7),
      borderSide: BorderSide(color: AppColorsSchemes.lightColorScheme.primary),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(7),
      borderSide: BorderSide(color: AppColorsSchemes.lightColorScheme.error),
    ),
    contentPadding: const EdgeInsets.symmetric(vertical: 13, horizontal: 16),
    prefixIconColor: WidgetStateColor.resolveWith(
      (states) => states.contains(WidgetState.focused)
          ? AppColorsSchemes.lightColorScheme.onSurface
          : AppColorsSchemes.lightColorScheme.outline,
    ),
    suffixIconColor: WidgetStateColor.resolveWith(
      (states) => states.contains(WidgetState.focused)
          ? AppColorsSchemes.lightColorScheme.onSurface
          : AppColorsSchemes.lightColorScheme.outline,
    ),
  ),
);

ThemeData darkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  colorScheme: AppColorsSchemes.darkColorScheme,
  scaffoldBackgroundColor: AppColorsSchemes.darkColorScheme.surface,
  visualDensity: VisualDensity.adaptivePlatformDensity,

  appBarTheme: AppBarTheme(
    backgroundColor: AppColorsSchemes.darkColorScheme.surfaceContainerHigh,
    foregroundColor: AppColorsSchemes.darkColorScheme.onSurface,
    elevation: 0,
    iconTheme: IconThemeData(color: AppColorsSchemes.darkColorScheme.onSurface),
  ),

  cardTheme: CardThemeData(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    color: AppColorsSchemes.darkColorScheme.surfaceContainerLow,
    margin: EdgeInsets.zero,
  ),

  datePickerTheme: DatePickerThemeData(
    headerBackgroundColor: AppColors.primary,
    headerForegroundColor: Colors.white,
    dividerColor: Colors.white,
  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ButtonStyle(
      elevation: const WidgetStatePropertyAll(1),
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      ),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
      ),
      backgroundColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.disabled)
            ? AppColorsSchemes.darkColorScheme.outline
            : AppColorsSchemes.darkColorScheme.primary,
      ),
      foregroundColor: WidgetStatePropertyAll(
        AppColorsSchemes.darkColorScheme.onPrimary,
      ),
      shadowColor: const WidgetStatePropertyAll(Colors.transparent),
      overlayColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.pressed)
            ? AppColorsSchemes.darkColorScheme.outline.withValues(alpha: 0.2)
            : null,
      ),
    ),
  ),

  inputDecorationTheme: InputDecorationTheme(
    isDense: true,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(7),
      borderSide: BorderSide(color: AppColorsSchemes.darkColorScheme.outline),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(7),
      borderSide: BorderSide(color: AppColorsSchemes.darkColorScheme.outline),
    ),
    disabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(7),
      borderSide: BorderSide(color: AppColorsSchemes.darkColorScheme.outline),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(7),
      borderSide: BorderSide(color: AppColorsSchemes.darkColorScheme.primary),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(7),
      borderSide: BorderSide(color: AppColorsSchemes.darkColorScheme.error),
    ),
    contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
    prefixIconColor: WidgetStateColor.resolveWith(
      (states) => states.contains(WidgetState.focused)
          ? AppColorsSchemes.darkColorScheme.onSurface
          : AppColorsSchemes.darkColorScheme.outline,
    ),
    suffixIconColor: WidgetStateColor.resolveWith(
      (states) => states.contains(WidgetState.focused)
          ? AppColorsSchemes.darkColorScheme.onSurface
          : AppColorsSchemes.darkColorScheme.outline,
    ),
  ),
);
