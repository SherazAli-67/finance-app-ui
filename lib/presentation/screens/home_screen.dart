import 'package:finance_app_ui/constants/number_constant.dart';
import 'package:finance_app_ui/constants/string_const.dart';
import 'package:finance_app_ui/core/app_colors.dart';
import 'package:finance_app_ui/core/app_data.dart';
import 'package:finance_app_ui/core/app_textstyles.dart';
import 'package:finance_app_ui/core/asset_res.dart';
import 'package:finance_app_ui/core/models/quick_action_model.dart';
import 'package:finance_app_ui/core/models/transaction_model.dart';
import 'package:finance_app_ui/routing/router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
                  padding: .fromLTRB(NumberConstant.horizontalPadding, NumberConstant.sectionGap, NumberConstant.horizontalPadding, 0),
                  child: Column(
                    spacing: NumberConstant.sectionGap,
                    crossAxisAlignment: .start,
                    children: [
                      //StringConst.recentTransaction
                      Text(StringConst.recentTransaction, style: AppTextStyles.sectionTitle),
                      Expanded(
                        child: ListView.separated(
                          padding: .only(bottom: 96),
                          itemCount: AppData.transactions.length,
                          separatorBuilder: (_, _) => const SizedBox(height: NumberConstant.transactionGap),
                          itemBuilder: (ctx, i) => _buildTransactionRow(AppData.transactions[i]),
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
              _buildGreetingRow(),
              const Spacer(flex: 2),
              _buildBalanceSection(),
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
        SizedBox(
          width: 35,
          height: 35,
          child: Stack(
            alignment: .center,
            children: [
              //avatarRing, fit.contain
              SvgPicture.asset(AssetRes.avatarRing, fit: .contain,),
              //avatarDenial, width:33, fit.cover
              ClipOval(child: Image.asset(AssetRes.avatarDenial, width: 33,)),
            ],
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              //StringConst.helloSheraz
              Text(StringConst.helloSheraz, style: AppTextStyles.greeting),
              //StringConst.welcomeBack
              Text(StringConst.welcomeBack, style: AppTextStyles.welcomeBack),
            ],
          ),
        ),
        Container(
          decoration: BoxDecoration(color: const Color(0x1A000000), borderRadius: .circular(5)),
          padding: .all(NumberConstant.bellPadding),
          //icBell
          child: SvgPicture.asset(AssetRes.icBell)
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
              //icPlus,
              SvgPicture.asset(AssetRes.icPlus),
              SvgPicture.asset(AssetRes.icScan)
              //icScan
            ],
          ),
        ),
        Column(
          spacing: 9,
          children: [
            Column(
              spacing: 7,
              children: [
                //StringConst.totalBalance
                Text(StringConst.totalBalance, style: AppTextStyles.totalBalanceLabel),
                //balanceValue
                Text(StringConst.balanceValue, style: AppTextStyles.totalBalanceValue),
              ],
            ),
            Container(
              decoration: BoxDecoration(border: .all(color: AppColors.black), borderRadius: .circular(NumberConstant.chipRadius)),
              padding: .symmetric(horizontal: NumberConstant.chooseCardHPadding, vertical: NumberConstant.chooseCardVPadding),
              //StringConst.chooseCard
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
      children: AppData.quickActions.map((action) => _buildQuickAction(context, action)).toList(),
    );
  }

  Widget _buildQuickAction(BuildContext context, QuickActionModel action) {
    return GestureDetector(
      onTap: action.label == StringConst.send ? () => context.push(NamedRoutes.sendMoney.routeName) : null,
      child: Column(
        spacing: 6,
        children: [
          Container(
            decoration: const BoxDecoration(color: AppColors.actionCircle, shape: .circle),
            padding: .all(NumberConstant.actionIconPadding),
            //action.icon
            child: SvgPicture.asset(action.icon)
          ),
          //action.label
          Text(action.label, style: AppTextStyles.quickAction),
        ],
      ),
    );
  }

  Widget _buildTransactionRow(TransactionModel transaction) {
    return Row(
      spacing: 10,
      children: [
        //transaction.logo, widthHeight: 40, fit.cover
        ClipOval(child: Image.asset(transaction.logo, width: 40,)),
        Expanded(
          child: Column(
            spacing: 3,
            crossAxisAlignment: .start,
            children: [
              Row(
                spacing: 6,
                children: [
                  //transaction.name
                  Text(transaction.name, style: AppTextStyles.transactionName),
                  SvgPicture.asset(AssetRes.icReceive)
                  //icReceive

                ],
              ),
              //transaction.time
              Text(transaction.time, style: AppTextStyles.transactionTime),
            ],
          ),
        ),
        //transaction.amount
        Text(transaction.amount, style: AppTextStyles.transactionAmount),
      ],
    );
  }
}
