import 'package:finance_app_ui/constants/number_constant.dart';
import 'package:finance_app_ui/core/app_colors.dart';
import 'package:finance_app_ui/core/asset_res.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class AppBottomBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final VoidCallback onCenterTap;

  const AppBottomBar({super.key, required this.currentIndex, required this.onTap, required this.onCenterTap});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.background,
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 72,
          child: Stack(
            clipBehavior: .none,
            alignment: .bottomCenter,
            children: [
              const Positioned.fill(child: CustomPaint(painter: _NotchedBarPainter())),
              Positioned(
                left: 4,
                right: 4,
                bottom: 16,
                child: Row(
                  children: [
                    Expanded(child: _buildNavIcon(AssetRes.icNavHome, 0)),
                    Expanded(child: _buildNavIcon(AssetRes.icNavCard, 1)),
                    const Expanded(child: SizedBox.shrink()),
                    Expanded(child: _buildNavIcon(AssetRes.icNavChat, 2)),
                    Expanded(child: _buildNavIcon(AssetRes.icNavSettings, 3)),
                  ],
                ),
              ),
              Positioned(
                top: -14,
                child: GestureDetector(
                  onTap: onCenterTap,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.black,
                      shape: .circle,
                      border: .all(color: AppColors.background, width: 3),
                    ),
                    padding: .all(NumberConstant.fabPadding + 2),
                    child: SvgPicture.asset(AssetRes.icNavPlane),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavIcon(String icon, int index) {
    final selected = currentIndex == index;
    return GestureDetector(
      onTap: () => onTap(index),
      behavior: .opaque,
      child: Center(
        child: Padding(
          padding: .all(8),
          child: SvgPicture.asset(icon, colorFilter: .mode(selected ? AppColors.lime : AppColors.white, .srcIn)),
        ),
      ),
    );
  }
}

class _NotchedBarPainter extends CustomPainter {
  const _NotchedBarPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = AppColors.black;
    final centerX = size.width / 2;
    final notchDepth = 22.0;
    final notchHalfWidth = 42.0;
    final path = Path()
      ..moveTo(0, 18)
      ..quadraticBezierTo(0, 8, 14, 8)
      ..lineTo(centerX - notchHalfWidth - 10, 8)
      ..cubicTo(centerX - notchHalfWidth + 6, 8, centerX - 22, 8 + notchDepth, centerX, 8 + notchDepth)
      ..cubicTo(centerX + 22, 8 + notchDepth, centerX + notchHalfWidth - 6, 8, centerX + notchHalfWidth + 10, 8)
      ..lineTo(size.width - 14, 8)
      ..quadraticBezierTo(size.width, 8, size.width, 18)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
