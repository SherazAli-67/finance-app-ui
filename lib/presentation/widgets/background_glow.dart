import 'package:finance_app_ui/core/asset_res.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class BackgroundGlow extends StatelessWidget {
  const BackgroundGlow({super.key});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        children: [
          Align(
            alignment: const Alignment(-1.4, -1.35),
            child: SvgPicture.asset(AssetRes.ellipseGlowTop),
          ),
          Align(
            alignment: const Alignment(1.2, 1.15),
            child: SvgPicture.asset(AssetRes.ellipseGlowBottom),
          ),
        ],
      ),
    );
  }
}
