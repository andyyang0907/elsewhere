import 'package:flutter/material.dart';

import 'app_colors.dart';

/// ELSEWHERE 两套主题：深色沉浸式（首页/Reward）与浅色 Editorial（Knowledge）。
class AppTheme {
  AppTheme._();

  static ThemeData dark() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.deepOcean,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.iceBlue,
        surface: AppColors.deepOcean,
        error: AppColors.error,
      ),
      visualDensity: VisualDensity.adaptivePlatformDensity,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
    );
    return base.copyWith(
      textTheme: base.textTheme.apply(
        bodyColor: Colors.white,
        displayColor: Colors.white,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.white,
        centerTitle: false,
      ),
    );
  }

  static ThemeData light() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.mistWhite,
      colorScheme: const ColorScheme.light(
        primary: AppColors.deepOcean,
        surface: Colors.white,
        error: AppColors.error,
      ),
      visualDensity: VisualDensity.adaptivePlatformDensity,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
    );
    return base.copyWith(
      textTheme: base.textTheme.apply(
        bodyColor: AppColors.textPrimary,
        displayColor: AppColors.textPrimary,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
        centerTitle: false,
      ),
    );
  }
}

// 给 TextStyle 加一个便捷 color 变体扩展，方便直接用 AppTypography.labelMedium(color: ...)
extension TextStyleX on TextStyle {
  TextStyle withColor(Color c) => copyWith(color: c);
}
