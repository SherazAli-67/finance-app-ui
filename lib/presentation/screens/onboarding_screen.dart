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
          // const BackgroundGlow(),
          SafeArea(
            child: Padding(
              padding: .fromLTRB(NumberConstant.horizontalPadding, NumberConstant.screenTopGap, NumberConstant.horizontalPadding, NumberConstant.screenTopGap),
              child: Column(
                spacing: 16,
                // crossAxisAlignment: .stretch,
                children: [
                  Expanded(flex: 5, child: _buildHero(context)),
                  //StringConst.onboardingTitle
                  Text('', style: AppTextStyles.onboardingTitle),
                  //StringConst.onboardingSubtitle
                  Text('', style: AppTextStyles.onboardingSubtitle, textAlign: .center),
                  // Center(child: _buildNextButton(context)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHero(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = constraints.maxWidth * 0.5;
        final cardHeight = cardWidth * 1.57;
        return Stack(
          clipBehavior: .none,
          alignment: .topCenter,
          children: [
            //onboardingCard, cardHeight
            Positioned(
              left: -constraints.maxWidth * 0.1,
              bottom: -constraints.maxHeight * 0.06,
              width: constraints.maxWidth * 1.42,
              child: Transform.rotate(
                  angle: 0.147,
                  //onboardingHand, fit.contain
                  child: const SizedBox()
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCard(double width, double height) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(color: AppColors.lime, borderRadius: .circular(21)),
      clipBehavior: .hardEdge,
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Expanded(
            flex: 3,
            child: Padding(
              padding: .fromLTRB(14, 28, 14, 0),
              child: Row(
                mainAxisAlignment: .spaceBetween,
                crossAxisAlignment: .start,
                children: [
                  SvgPicture.asset(AssetRes.mastercardLogo, width: width * 0.28),
                  Image.asset(AssetRes.chipCard, width: width * 0.16, height: width * 0.16),
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              padding: .fromLTRB(14, 14, 14, 14),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment(-0.9, 0),
                  end: Alignment(1, 0),
                  colors: [Color(0x70FFFFFF), Color(0xF2FFFFFF)],
                ),
              ),
              child: Column(
                spacing: 6,
                crossAxisAlignment: .start,
                mainAxisAlignment: .center,
                children: [
                  Text(StringConst.cardHolderName, style: AppTextStyles.cardHolder, maxLines: 1, overflow: .ellipsis),
                  Row(
                    spacing: 6,
                    children: [
                      Text(StringConst.cardExpLabel, style: AppTextStyles.cardExpLabel),
                      Text(StringConst.cardExpValue, style: AppTextStyles.cardExpValue),
                      const Spacer(),
                      Transform.flip(flipX: true, child: SvgPicture.asset(AssetRes.visaLogo, width: width * 0.22)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNextButton(BuildContext context) {
    return GestureDetector(
      onTap: () => context.go(NamedRoutes.home.routeName),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.chipLime,
          shape: .circle,
          boxShadow: [BoxShadow(color: AppColors.lime.withValues(alpha: 0.35), blurRadius: 21, offset: const Offset(0, 5))],
        ),
        padding: .all(20),
        child: const Icon(Icons.arrow_forward, color: Color(0xFF191C1B), size: 22),
      ),
    );
  }
}
