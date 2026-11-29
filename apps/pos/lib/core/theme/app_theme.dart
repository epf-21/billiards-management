import 'package:flutter/material.dart';
import 'package:pos/core/theme/app_colors.dart';
import 'package:pos/core/theme/app_radius.dart';
import 'package:pos/core/theme/app_typography.dart';

abstract final class AppTheme {
  static ThemeData get light {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.felt800,
          brightness: Brightness.light,
        ).copyWith(
          primary: AppColors.felt800,
          onPrimary: AppColors.parchment,
          secondary: AppColors.brass,
          onSecondary: AppColors.felt950,
          surface: AppColors.surface,
          onSurface: AppColors.ink,
          error: AppColors.red,
          onError: AppColors.surface,
        );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.paper,
      canvasColor: AppColors.paper,
      fontFamily: AppTypography.fontBody,
      textTheme: AppTypography.textTheme.apply(
        bodyColor: AppColors.ink,
        displayColor: AppColors.ink,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.line,
        thickness: 1,
        space: 1,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.felt800,
          foregroundColor: AppColors.parchment,
          minimumSize: const Size(44, 44),
          shape: const RoundedRectangleBorder(borderRadius: AppRadius.xsAll),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.ink,
          side: const BorderSide(color: AppColors.lineStrong),
          minimumSize: const Size(44, 44),
          shape: const RoundedRectangleBorder(borderRadius: AppRadius.xsAll),
        ),
      ),
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: AppColors.felt900,
        contentTextStyle: TextStyle(
          fontFamily: AppTypography.fontBody,
          color: AppColors.parchment,
        ),
      ),
    );
  }
}
