import 'package:flutter/material.dart';

import 'app_colors.dart';

/// ELSEWHERE 字号、字重、行高 Token。
/// 所有层级均暴露 `TextStyle`，在 Widget 中通过本类直接引用。
/// 系统字号缩放由 Flutter 的 TextScaler 自动生效。
class AppTypography {
  AppTypography._();

  static const double displayLargeSize = 34;
  static const double headlineLargeSize = 30;
  static const double headlineMediumSize = 24;
  static const double titleLargeSize = 20;
  static const double bodyLargeSize = 16;
  static const double bodyMediumSize = 14;
  static const double labelMediumSize = 12;
  static const double captionSize = 11;

  // 深色页面主文字
  static TextStyle displayLargeOnDark({Color color = Colors.white}) =>
      TextStyle(
        fontSize: displayLargeSize,
        fontWeight: FontWeight.w700,
        height: 1.15,
        color: color,
      );

  static TextStyle headlineLargeOnDark({Color color = Colors.white}) =>
      TextStyle(
        fontSize: headlineLargeSize,
        fontWeight: FontWeight.w700,
        height: 1.2,
        color: color,
      );

  static TextStyle headlineMediumOnDark({Color color = Colors.white}) =>
      TextStyle(
        fontSize: headlineMediumSize,
        fontWeight: FontWeight.w700,
        height: 1.25,
        color: color,
      );

  // 浅色页面主文字
  static TextStyle displayLarge({Color color = AppColors.textPrimary}) =>
      TextStyle(
        fontSize: displayLargeSize,
        fontWeight: FontWeight.w700,
        height: 1.15,
        color: color,
      );

  static TextStyle headlineLarge({Color color = AppColors.textPrimary}) =>
      TextStyle(
        fontSize: headlineLargeSize,
        fontWeight: FontWeight.w700,
        height: 1.2,
        color: color,
      );

  static TextStyle headlineMedium({Color color = AppColors.textPrimary}) =>
      TextStyle(
        fontSize: headlineMediumSize,
        fontWeight: FontWeight.w700,
        height: 1.25,
        color: color,
      );

  static TextStyle titleLarge({Color color = AppColors.textPrimary}) =>
      TextStyle(
        fontSize: titleLargeSize,
        fontWeight: FontWeight.w600,
        height: 1.3,
        color: color,
      );

  static TextStyle bodyLarge({Color color = AppColors.textPrimary}) => TextStyle(
        fontSize: bodyLargeSize,
        fontWeight: FontWeight.w400,
        height: 1.65,
        color: color,
      );

  static TextStyle bodyMedium({Color color = AppColors.textPrimary}) =>
      TextStyle(
        fontSize: bodyMediumSize,
        fontWeight: FontWeight.w400,
        height: 1.55,
        color: color,
      );

  static TextStyle labelMedium({Color color = AppColors.textPrimary}) =>
      TextStyle(
        fontSize: labelMediumSize,
        fontWeight: FontWeight.w600,
        height: 1.3,
        color: color,
      );

  static TextStyle caption({Color color = AppColors.textSecondary}) => TextStyle(
        fontSize: captionSize,
        fontWeight: FontWeight.w500,
        height: 1.3,
        color: color,
      );
}
