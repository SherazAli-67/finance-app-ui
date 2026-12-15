import 'package:finance_app_ui/constants/number_constant.dart';
import 'package:finance_app_ui/constants/string_const.dart';
import 'package:finance_app_ui/core/app_colors.dart';
import 'package:finance_app_ui/core/app_data.dart';
import 'package:finance_app_ui/core/app_motion.dart';
import 'package:finance_app_ui/core/app_textstyles.dart';
import 'package:finance_app_ui/core/asset_res.dart';
import 'package:finance_app_ui/core/models/quick_action_model.dart';
import 'package:finance_app_ui/core/models/transaction_model.dart';
import 'package:finance_app_ui/routing/router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  static const Object _avatarKey = Object();
  static const Object _bellKey = Object();

  late final AnimationController _entrance;
  late final Animation<int> _balanceCount;
  late final Animation<double> _greetingFade;
  late final Animation<double> _balanceFade;
  late final Animation<double> _sectionFade;
  late final List<Animation<double>> _actionFades;
  late final List<Animation<Offset>> _actionSlides;
  late final List<Animation<double>> _txFades;
  late final List<Animation<Offset>> _txSlides;

  Object? _pressed;

  static final int _balanceTarget = int.parse(
    StringConst.balanceValue.replaceAll(RegExp(r'[^0-9]'), ''),
  );

  @override
  void initState() {
    super.initState();
    _entrance = AnimationController(vsync: this, duration: AppMotion.homeEntrance);

    _balanceCount = IntTween(begin: 0, end: _balanceTarget).animate(
      CurvedAnimation(
        parent: _entrance,
        curve: const Interval(0.0, 0.55, curve: AppMotion.entranceCurve),
      ),
    );
    _greetingFade = CurvedAnimation(
      parent: _entrance,
      curve: const Interval(0.0, 0.28, curve: AppMotion.entranceCurve),
    );
    _balanceFade = CurvedAnimation(
      parent: _entrance,
      curve: const Interval(0.08, 0.4, curve: AppMotion.entranceCurve),
    );
    _sectionFade = CurvedAnimation(
      parent: _entrance,
      curve: const Interval(0.38, 0.58, curve: AppMotion.entranceCurve),
    );

    _actionFades = [
      for (var i = 0; i < AppData.quickActions.length; i++)
        _staggerFade(i, start: 0.3, step: 0.08),
    ];
    _actionSlides = [
      for (var i = 0; i < AppData.quickActions.length; i++)
        _staggerSlide(i, start: 0.3, step: 0.08),
    ];
    _txFades = [
      for (var i = 0; i < AppData.transactions.length; i++)
        _staggerFade(i, start: 0.42, step: 0.08),
    ];
    _txSlides = [
      for (var i = 0; i < AppData.transactions.length; i++)
        _staggerSlide(i, start: 0.42, step: 0.08),
    ];

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (MediaQuery.disableAnimationsOf(context)) {
        _entrance.value = 1;
      } else {
        _entrance.forward();
      }
    });
  }

  @override
  void dispose() {
    _entrance.dispose();
    super.dispose();
  }

  String _formatBalance(int value) {
    final digits = value.toString();
    final buffer = StringBuffer(r'$');
    for (var i = 0; i < digits.length; i++) {
      final fromEnd = digits.length - i;
      if (i > 0 && fromEnd % 3 == 0) buffer.write(',');
      buffer.write(digits[i]);
    }
    return buffer.toString();
  }

  Animation<double> _staggerFade(int index, {required double start, required double step}) {
    final begin = (start + index * step).clamp(0.0, 1.0);
    final end = (begin + 0.28).clamp(0.0, 1.0);
    return CurvedAnimation(
      parent: _entrance,
      curve: Interval(begin, end, curve: AppMotion.entranceCurve),
    );
  }

  Animation<Offset> _staggerSlide(int index, {required double start, required double step}) {
    final begin = (start + index * step).clamp(0.0, 1.0);
    final end = (begin + 0.28).clamp(0.0, 1.0);
    return Tween<Offset>(begin: AppMotion.entranceSlide, end: Offset.zero).animate(
      CurvedAnimation(
        parent: _entrance,
        curve: Interval(begin, end, curve: AppMotion.entranceCurve),
      ),
    );
  }

  void _setPressed(Object? key) {
    if (_pressed == key) return;
    setState(() => _pressed = key);
  }

  Widget _pressable({
    required Object key,
    required Widget child,
    VoidCallback? onTap,
    double scale = AppMotion.softPressScale,
  }) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return GestureDetector(
      onTapDown: (_) => _setPressed(key),
      onTapUp: (_) {
        _setPressed(null);
        onTap?.call();
      },
      onTapCancel: () => _setPressed(null),
      child: AnimatedScale(
        scale: _pressed == key ? scale : 1,
        duration: reduceMotion ? Duration.zero : AppMotion.fast,
        curve: AppMotion.curve,
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.background,
      child: Column(
        children: [
          Expanded(flex: 11, child: _buildHeader(context)),
          Expanded(
            flex: 10,
            child: Stack(
              children: [
                Padding(
                  padding: .fromLTRB(
                    NumberConstant.horizontalPadding,
                    NumberConstant.sectionGap,
                    NumberConstant.horizontalPadding,
                    0,
                  ),
                  child: Column(
                    spacing: NumberConstant.sectionGap,
                    crossAxisAlignment: .start,
                    children: [
                      FadeTransition(
                        opacity: _sectionFade,
                        child: Text(StringConst.recentTransaction, style: AppTextStyles.sectionTitle),
                      ),
                      Expanded(
                        child: ListView.separated(
                          padding: .only(bottom: 96),
                          itemCount: AppData.transactions.length,
                          separatorBuilder: (_, _) => const SizedBox(height: NumberConstant.transactionGap),
                          itemBuilder: (ctx, i) {
                            return FadeTransition(
                              opacity: _txFades[i],
                              child: SlideTransition(
                                position: _txSlides[i],
                                child: _buildTransactionRow(AppData.transactions[i]),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                const Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: .topCenter,
                          end: .bottomCenter,
                          colors: [Color(0x00101010), Color(0x8F000000), AppColors.black],
                          stops: [0, 0.45, 1],
                        ),
                      ),
                      child: SizedBox(height: 120),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.lime,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(NumberConstant.headerRadius)),
      ),
      child: SafeArea(
        
        bottom: false,
        child: Padding(
          padding: .fromLTRB(NumberConstant.horizontalPadding, 8, NumberConstant.horizontalPadding, 12),
          child: Column(
            children: [
              FadeTransition(opacity: _greetingFade, child: _buildGreetingRow()),
              const Spacer(flex: 2),
              FadeTransition(opacity: _balanceFade, child: _buildBalanceSection()),
              const Spacer(flex: 2),
              _buildQuickActions(context),
              const Spacer(),
              Container(
                width: NumberConstant.dragHandleWidth,
                height: NumberConstant.dragHandleHeight,
                decoration: BoxDecoration(color: AppColors.black, borderRadius: .circular(5)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGreetingRow() {
    return Row(
      spacing: 12,
      children: [
        _pressable(
          key: _avatarKey,
          child: SizedBox(
            width: 35,
            height: 35,
            child: Stack(
              alignment: .center,
              children: [
                SvgPicture.asset(AssetRes.avatarRing, fit: .contain),
                ClipOval(child: Image.asset(AssetRes.avatarDenial, width: 33)),
              ],
            ),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(StringConst.helloSheraz, style: AppTextStyles.greeting),
              Text(StringConst.welcomeBack, style: AppTextStyles.welcomeBack),
            ],
          ),
        ),
        _pressable(
          key: _bellKey,
          child: Container(
            decoration: BoxDecoration(color: const Color(0x1A000000), borderRadius: .circular(5)),
            padding: .all(NumberConstant.bellPadding),
            child: SvgPicture.asset(AssetRes.icBell),
          ),
        ),
      ],
    );
  }

  Widget _buildBalanceSection() {
    return Stack(
      alignment: .center,
      children: [
        Align(
          alignment: .centerLeft,
          child: Column(
            spacing: 18,
            children: [
              SvgPicture.asset(AssetRes.icPlus),
              SvgPicture.asset(AssetRes.icScan),
            ],
          ),
        ),
        Column(
          spacing: 9,
          children: [
            Column(
              spacing: 7,
              children: [
                Text(StringConst.totalBalance, style: AppTextStyles.totalBalanceLabel),
                AnimatedBuilder(
                  animation: _balanceCount,
                  builder: (context, _) {
                    return Text(
                      _formatBalance(_balanceCount.value),
                      style: AppTextStyles.totalBalanceValue,
                    );
                  },
                ),
              ],
            ),
            Container(
              decoration: BoxDecoration(
                border: .all(color: AppColors.black),
                borderRadius: .circular(NumberConstant.chipRadius),
              ),
              padding: .symmetric(
                horizontal: NumberConstant.chooseCardHPadding,
                vertical: NumberConstant.chooseCardVPadding,
              ),
              child: Text(StringConst.chooseCard, style: AppTextStyles.chooseCard),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        for (var i = 0; i < AppData.quickActions.length; i++)
          FadeTransition(
            opacity: _actionFades[i],
            child: SlideTransition(
              position: _actionSlides[i],
              child: _buildQuickAction(context, AppData.quickActions[i], i),
            ),
          ),
      ],
    );
  }

  Widget _buildQuickAction(BuildContext context, QuickActionModel action, int index) {
    final isSend = action.label == StringConst.send;
    return _pressable(
      key: index,
      scale: isSend ? AppMotion.pressScale : AppMotion.softPressScale,
      onTap: isSend ? () => context.push(NamedRoutes.sendMoney.routeName) : null,
      child: Column(
        spacing: 6,
        children: [
          Container(
            decoration: const BoxDecoration(color: AppColors.actionCircle, shape: .circle),
            padding: .all(NumberConstant.actionIconPadding),
            child: SvgPicture.asset(action.icon),
          ),
          Text(action.label, style: AppTextStyles.quickAction),
        ],
      ),
    );
  }

  Widget _buildTransactionRow(TransactionModel transaction) {
    return Row(
      spacing: 10,
      children: [
        ClipOval(child: Image.asset(transaction.logo, width: 40)),
        Expanded(
          child: Column(
            spacing: 3,
            crossAxisAlignment: .start,
            children: [
              Row(
                spacing: 6,
                children: [
                  Text(transaction.name, style: AppTextStyles.transactionName),
                  SvgPicture.asset(AssetRes.icReceive),
                ],
              ),
              Text(transaction.time, style: AppTextStyles.transactionTime),
            ],
          ),
        ),
        Text(transaction.amount, style: AppTextStyles.transactionAmount),
      ],
    );
  }
}
