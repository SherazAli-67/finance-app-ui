import 'package:material_ui/material_ui.dart';

/// Shared motion tokens — aligned with Send Money (~220–280ms, easeOut).
abstract final class AppMotion {
  static const Duration fast = Duration(milliseconds: 180);
  static const Duration normal = Duration(milliseconds: 240);
  static const Duration slow = Duration(milliseconds: 320);
  static const Duration entrance = Duration(milliseconds: 900);
  static const Duration homeEntrance = Duration(milliseconds: 1100);

  static const Curve curve = Curves.easeOut;
  static const Curve entranceCurve = Curves.easeOutCubic;

  static const Duration stagger = Duration(milliseconds: 50);
  static const Duration breath = Duration(milliseconds: 2200);

  static const double pressScale = 0.92;
  static const double softPressScale = 0.96;
  static const double entranceScaleFrom = 0.96;
  static const double breathScaleTo = 1.035;
  static const Offset entranceSlide = Offset(0, 0.14);
}
