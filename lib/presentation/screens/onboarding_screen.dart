import 'package:finance_app_ui/constants/number_constant.dart';
import 'package:finance_app_ui/constants/string_const.dart';
import 'package:finance_app_ui/core/app_colors.dart';
import 'package:finance_app_ui/core/app_motion.dart';
import 'package:finance_app_ui/core/app_textstyles.dart';
import 'package:finance_app_ui/core/asset_res.dart';
import 'package:finance_app_ui/presentation/widgets/background_glow.dart';
import 'package:finance_app_ui/routing/router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  static const double _handAngleRest = 0.147;
  static const double _handAngleFrom = 0.28;

  late final AnimationController _entrance;
  late final AnimationController _breath;
  late final Animation<double> _heroFade;
  late final Animation<double> _heroScale;
  late final Animation<double> _handAngle;
  late final Animation<double> _titleFade;
  late final Animation<Offset> _titleSlide;
  late final Animation<double> _subtitleFade;
  late final Animation<Offset> _subtitleSlide;
  late final Animation<double> _buttonFade;
  late final Animation<double> _buttonScale;
  late final Animation<double> _cardBreath;

  bool _pressed = false;

  @override
  void initState() {
    super.initState();
    _entrance = AnimationController(vsync: this, duration: AppMotion.entrance);
    _breath = AnimationController(vsync: this, duration: AppMotion.breath);
    _cardBreath = Tween<double>(begin: 1, end: AppMotion.breathScaleTo).animate(
      CurvedAnimation(parent: _breath, curve: Curves.easeInOut),
    );

    _heroFade = CurvedAnimation(
      parent: _entrance,
      curve: const Interval(0.0, 0.45, curve: AppMotion.entranceCurve),
    );
    _heroScale = Tween<double>(begin: AppMotion.entranceScaleFrom, end: 1).animate(
      CurvedAnimation(
        parent: _entrance,
        curve: const Interval(0.0, 0.5, curve: AppMotion.entranceCurve),
      ),
    );
    _handAngle = Tween<double>(begin: _handAngleFrom, end: _handAngleRest).animate(
      CurvedAnimation(
        parent: _entrance,
        curve: const Interval(0.05, 0.55, curve: AppMotion.entranceCurve),
      ),
    );

    _titleFade = CurvedAnimation(
      parent: _entrance,
      curve: const Interval(0.28, 0.58, curve: AppMotion.entranceCurve),
    );
    _titleSlide = Tween<Offset>(begin: const Offset(0, 0.18), end: Offset.zero).animate(
      CurvedAnimation(
        parent: _entrance,
        curve: const Interval(0.28, 0.58, curve: AppMotion.entranceCurve),
      ),
    );

    _subtitleFade = CurvedAnimation(
      parent: _entrance,
      curve: const Interval(0.38, 0.68, curve: AppMotion.entranceCurve),
    );
    _subtitleSlide = Tween<Offset>(begin: const Offset(0, 0.18), end: Offset.zero).animate(
      CurvedAnimation(
        parent: _entrance,
        curve: const Interval(0.38, 0.68, curve: AppMotion.entranceCurve),
      ),
    );

    _buttonFade = CurvedAnimation(
      parent: _entrance,
      curve: const Interval(0.52, 0.9, curve: AppMotion.entranceCurve),
    );
    _buttonScale = Tween<double>(begin: AppMotion.entranceScaleFrom, end: 1).animate(
      CurvedAnimation(
        parent: _entrance,
        curve: const Interval(0.52, 0.9, curve: AppMotion.entranceCurve),
      ),
    );

    _entrance.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        _startBreathing();
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (MediaQuery.disableAnimationsOf(context)) {
        _entrance.value = 1;
      } else {
        _entrance.forward();
      }
    });
  }

  void _startBreathing() {
    if (!mounted || MediaQuery.disableAnimationsOf(context)) return;
    if (!_breath.isAnimating) {
      _breath.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _entrance.dispose();
    _breath.dispose();
    super.dispose();
  }

  void _goHome() => context.go(NamedRoutes.home.routeName);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          const BackgroundGlow(),
          SafeArea(
            child: Padding(
              padding: .fromLTRB(
                NumberConstant.horizontalPadding,
                NumberConstant.screenTopGap,
                NumberConstant.horizontalPadding,
                NumberConstant.screenTopGap,
              ),
              child: AnimatedBuilder(
                animation: _entrance,
                builder: (context, _) {
                  return Column(
                    spacing: 16,
                    children: [
                      Expanded(
                        flex: 5,
                        child: FadeTransition(
                          opacity: _heroFade,
                          child: ScaleTransition(
                            scale: _heroScale,
                            child: _buildHero(context),
                          ),
                        ),
                      ),
                      FadeTransition(
                        opacity: _titleFade,
                        child: SlideTransition(
                          position: _titleSlide,
                          child: Text(
                            StringConst.onboardingTitle,
                            style: AppTextStyles.onboardingTitle,
                          ),
                        ),
                      ),
                      FadeTransition(
                        opacity: _subtitleFade,
                        child: SlideTransition(
                          position: _subtitleSlide,
                          child: Text(
                            StringConst.onboardingSubtitle,
                            style: AppTextStyles.onboardingSubtitle,
                            textAlign: .center,
                          ),
                        ),
                      ),
                      Center(
                        child: FadeTransition(
                          opacity: _buttonFade,
                          child: ScaleTransition(
                            scale: _buttonScale,
                            child: _buildNextButton(context),
                          ),
                        ),
                      ),
                    ],
                  );
                },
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
            ScaleTransition(
              scale: _cardBreath,
              child: Image.asset(AssetRes.onboardingCard, height: cardHeight),
            ),
            Positioned(
              left: -constraints.maxWidth * 0.1,
              bottom: -constraints.maxHeight * 0.06,
              width: constraints.maxWidth * 1.42,
              child: Transform.rotate(
                angle: _handAngle.value,
                child: Image.asset(AssetRes.onboardingHand, fit: .contain),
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
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        _goHome();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? AppMotion.pressScale : 1,
        duration: reduceMotion ? Duration.zero : AppMotion.fast,
        curve: AppMotion.curve,
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.chipLime,
            shape: .circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.lime.withValues(alpha: 0.35),
                blurRadius: 21,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          padding: .all(20),
          child: const Icon(Icons.arrow_forward, color: Color(0xFF191C1B), size: 22),
        ),
      ),
    );
  }
}
