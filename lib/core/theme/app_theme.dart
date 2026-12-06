import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  static const ColorScheme _scheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.terracotta,
    onPrimary: AppColors.white,
    primaryContainer: AppColors.terracottaTint,
    onPrimaryContainer: AppColors.ink,
    secondary: AppColors.forest,
    onSecondary: AppColors.white,
    secondaryContainer: AppColors.forestTint,
    onSecondaryContainer: AppColors.forest,
    error: AppColors.error,
    onError: AppColors.white,
    surface: AppColors.cream,
    onSurface: AppColors.ink,
    onSurfaceVariant: AppColors.muted,
    surfaceContainerLow: AppColors.card,
    surfaceContainerHighest: AppColors.sand,
    outline: AppColors.border,
    outlineVariant: AppColors.border,
  );

  static ThemeData get light {
    final base = ThemeData(useMaterial3: true, colorScheme: _scheme);

    final textTheme = base.textTheme
        .apply(bodyColor: _scheme.onSurface, displayColor: _scheme.onSurface)
        .copyWith(
      headlineMedium: base.textTheme.headlineMedium?.copyWith(
        fontWeight: FontWeight.w800,
      ),
      titleLarge: base.textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w700,
      ),
      titleMedium: base.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w700,
      ),
      bodySmall: base.textTheme.bodySmall?.copyWith(
        color: _scheme.onSurfaceVariant,
      ),
    );

    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
    );
    const buttonSize = Size.fromHeight(52);

    return base.copyWith(
      scaffoldBackgroundColor: _scheme.surface,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: _scheme.surface,
        foregroundColor: _scheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: _scheme.primary,
          foregroundColor: _scheme.onPrimary,
          minimumSize: buttonSize,
          shape: buttonShape,
          textStyle: textTheme.titleMedium,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: _scheme.onSurface,
          minimumSize: buttonSize,
          shape: buttonShape,
          side: BorderSide(color: _scheme.outline),
          textStyle: textTheme.titleMedium,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _scheme.surfaceContainerHighest,
        hintStyle: textTheme.bodyMedium?.copyWith(
          color: _scheme.onSurfaceVariant,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: _scheme.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: _scheme.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: _scheme.error, width: 1.5),
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        clipBehavior: Clip.antiAlias,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: _scheme.outline),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: _scheme.surfaceContainerHighest,
        selectedColor: _scheme.secondary,
        side: BorderSide.none,
        showCheckmark: false,
        shape: const StadiumBorder(),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: _scheme.surfaceContainerLow,
        indicatorColor: Colors.transparent,
        elevation: 0,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? _scheme.primary : _scheme.onSurfaceVariant,
          );
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? _scheme.primary : _scheme.onSurfaceVariant,
          );
        }),
      ),
    );
  }
}