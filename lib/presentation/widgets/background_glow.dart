import 'dart:ui';

import 'package:finance_app_ui/core/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class BackgroundGlow extends StatelessWidget {
  const BackgroundGlow({super.key});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        children: [
          Align(
            alignment: const Alignment(-1.15, -1.2),
            child: _GlowBlob(diameter: 220, opacity: 0.45),
          ),
          Align(
            alignment: const Alignment(1.25, 1.2),
            child: _GlowBlob(diameter: 180, opacity: 0.35),
          ),
        ],
      ),
    );
  }
}

class _GlowBlob extends StatelessWidget {
  final double diameter;
  final double opacity;

  const _GlowBlob({required this.diameter, required this.opacity});

  @override
  Widget build(BuildContext context) {
    return ImageFiltered(
      imageFilter: ImageFilter.blur(sigmaX: 70, sigmaY: 70),
      child: Container(
        width: diameter,
        height: diameter,
        decoration: BoxDecoration(color: AppColors.lime.withValues(alpha: opacity), shape: .circle),
      ),
    );
  }
}
