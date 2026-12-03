import 'package:flutter/material.dart';

/// ELSEWHERE 品牌与语义色。所有业务页面必须使用这些 Token，
/// 禁止在 Widget 中直接写十六进制值。
class AppColors {
  AppColors._();

  // ── 品牌 ───────────────────────────────────────────────────────────────
  static const Color deepOcean = Color(0xFF101B2D);
  static const Color slateBlue = Color(0xFF263C59);
  static const Color mistWhite = Color(0xFFF6F7F8);
  static const Color iceBlue = Color(0xFF8EAED1);

  // ── 文字 ───────────────────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFF172235);
  static const Color textSecondary = Color(0xFF7C8797);
  static const Color textOnDark = Color(0xFFFFFFFF);
  static const Color textMutedOnDark = Color(0xFFB8C5D6);

  // ── 其他 ───────────────────────────────────────────────────────────────
  static const Color divider = Color(0xFFE5E9EF);
  static const Color darkBackground = Color(0xFF0B1422);
  static const Color darkCard = Color(0xFF17263A);
  static const Color didYouKnow = Color(0xFFEEF1F5);
  static const Color success = Color(0xFF6FAE91);
  static const Color error = Color(0xFFC96E75);

  // ── 渐变遮罩（首页 / 卡片） ──────────────────────────────────────────
  static const LinearGradient bottomScrim = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Colors.transparent,
      Color(0x330B1422),
      Color(0xEE0B1422),
    ],
  );

  static const LinearGradient rewardScrim = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF0B1422),
      Color(0xFF101B2D),
      Color(0xFF0B1422),
    ],
  );
}
