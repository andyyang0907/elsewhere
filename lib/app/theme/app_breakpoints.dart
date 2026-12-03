/// 屏幕宽度断点与页面水平边距。
import 'package:flutter/widgets.dart';

class AppBreakpoints {
  AppBreakpoints._();

  static const double compactWidth = 375;
  static const double standardWidth = 414;
  static const double maxContentWidth = 600;

  /// 根据页面实际可用宽度（MediaQuery padding 之后）计算水平边距。
  static double horizontalPadding(double width) {
    if (width <= compactWidth) return 20;
    if (width <= standardWidth) return 24;
    if (width <= 600) return 28;
    return 28;
  }
}

/// 便捷扩展：拿到当前 MediaQuery 的水平 padding。
extension BreakpointHelpers on BuildContext {
  double get hPadding =>
      AppBreakpoints.horizontalPadding(MediaQuery.of(this).size.width);
}
