import 'package:finance_app_ui/constants/number_constant.dart';
import 'package:finance_app_ui/constants/string_const.dart';
import 'package:finance_app_ui/core/app_colors.dart';
import 'package:finance_app_ui/core/app_textstyles.dart';
import 'package:finance_app_ui/core/asset_res.dart';
import 'package:finance_app_ui/presentation/widgets/background_glow.dart';
import 'package:finance_app_ui/routing/router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          const BackgroundGlow(),
          SafeArea(
            child: Padding(
              padding: .fromLTRB(NumberConstant.horizontalPadding, NumberConstant.screenTopGap, NumberConstant.horizontalPadding, NumberConstant.screenTopGap),
              child: Column(
                spacing: 24,
                children: [
                  Expanded(child: _buildHero()),
                  Text(StringConst.onboardingTitle, style: AppTextStyles.onboardingTitle, textAlign: .center),
                  Text(StringConst.onboardingSubtitle, style: AppTextStyles.onboardingSubtitle, textAlign: .center),
                  GestureDetector(
                    onTap: () => context.go(NamedRoutes.home.routeName),
                    child: SvgPicture.asset(AssetRes.icArrowNext),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHero() {
    return Stack(
      alignment: .center,
      children: [
        Align(
          alignment: const Alignment(0.2, -0.7),
          child: SvgPicture.asset(AssetRes.stars),
        ),
        Align(
          alignment: const Alignment(0.1, 0.05),
          child: Transform.rotate(
            angle: 0.12,
            child: _buildCard(),
          ),
        ),
        Align(
          alignment: const Alignment(0.15, 0.35),
          child: SvgPicture.asset(AssetRes.cardOrbit),
        ),
        Align(
          alignment: const Alignment(0.85, 0.95),
          child: Transform.rotate(
            angle: 0.15,
            child: Image.asset(AssetRes.onboardingHand, fit: .contain),
          ),
        ),
      ],
    );
  }

  Widget _buildCard() {
    return Container(
      width: 208,
      decoration: BoxDecoration(
        color: AppColors.lime,
        borderRadius: .circular(21),
      ),
      clipBehavior: .hardEdge,
      child: Column(
        mainAxisSize: .min,
        crossAxisAlignment: .stretch,
        children: [
          Padding(
            padding: .fromLTRB(14, 24, 14, 80),
            child: Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                SvgPicture.asset(AssetRes.mastercardLogo),
                Image.asset(AssetRes.chipCard, width: 32, height: 32),
              ],
            ),
          ),
          Container(
            padding: .fromLTRB(14, 18, 14, 18),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment(-0.8, 0),
                end: Alignment(1, 0),
                colors: [Color(0x70FFFFFF), Color(0xF2FFFFFF)],
              ),
            ),
            child: Column(
              spacing: 8,
              crossAxisAlignment: .start,
              children: [
                Text(StringConst.cardHolderName, style: AppTextStyles.cardHolder),
                Row(
                  spacing: 6,
                  children: [
                    Text(StringConst.cardExpLabel, style: AppTextStyles.cardExpLabel),
                    Text(StringConst.cardExpValue, style: AppTextStyles.cardExpValue),
                    const Spacer(),
                    SvgPicture.asset(AssetRes.visaLogo),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
