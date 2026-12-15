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
    return SafeArea(
      top: false,
      child: SizedBox(
        height: 72,
        child: Stack(
          clipBehavior: .none,
          alignment: .bottomCenter,
          children: [
            Positioned.fill(
              child: CustomPaint(painter: _BottomBarPainter()),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 8,
              child: Row(
                mainAxisAlignment: .spaceAround,
                children: [
                  _buildNavIcon(AssetRes.icNavHome, 0),
                  _buildNavIcon(AssetRes.icNavCard, 1),
                  const SizedBox(width: 48),
                  _buildNavIcon(AssetRes.icNavChat, 2),
                  _buildNavIcon(AssetRes.icNavSettings, 3),
                ],
              ),
            ),
            Positioned(
              top: -18,
              child: GestureDetector(
                onTap: onCenterTap,
                child: Container(
                  decoration: BoxDecoration(color: AppColors.black, shape: .circle, border: .all(color: AppColors.black, width: 4)),
                  padding: .all(NumberConstant.fabPadding),
                  child: SvgPicture.asset(AssetRes.icNavPlane, colorFilter: .mode(AppColors.lime, .srcIn)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavIcon(String icon, int index) {
    final selected = currentIndex == index;
    return GestureDetector(
      onTap: () => onTap(index),
      child: Padding(
        padding: .all(NumberConstant.navIconPadding),
        child: SvgPicture.asset(icon, colorFilter: .mode(selected ? AppColors.lime : AppColors.white, .srcIn)),
      ),
    );
  }
}

class _BottomBarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = AppColors.black;
    final path = Path();
    final notchRadius = 28.0;
    final centerX = size.width / 2;
    path.moveTo(0, 16);
    path.quadraticBezierTo(0, 0, 16, 0);
    path.lineTo(centerX - notchRadius - 8, 0);
    path.cubicTo(centerX - notchRadius + 4, 0, centerX - notchRadius + 8, notchRadius, centerX, notchRadius);
    path.cubicTo(centerX + notchRadius - 8, notchRadius, centerX + notchRadius - 4, 0, centerX + notchRadius + 8, 0);
    path.lineTo(size.width - 16, 0);
    path.quadraticBezierTo(size.width, 0, size.width, 16);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
