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
          _buildHeader(context),
          Expanded(
            child: Padding(
              padding: .symmetric(horizontal: NumberConstant.horizontalPadding),
              child: Column(
                spacing: NumberConstant.sectionGap,
                crossAxisAlignment: .start,
                children: [
                  Text(StringConst.recentTransaction, style: AppTextStyles.sectionTitle),
                  Expanded(
                    child: ListView.separated(
                      padding: .only(bottom: 24),
                      itemCount: AppData.transactions.length,
                      separatorBuilder: (_, _) => const SizedBox(height: NumberConstant.transactionGap),
                      itemBuilder: (ctx, i) => _buildTransactionRow(AppData.transactions[i]),
                    ),
                  ),
                ],
              ),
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
          padding: .fromLTRB(NumberConstant.horizontalPadding, 8, NumberConstant.horizontalPadding, 16),
          child: Column(
            spacing: 28,
            children: [
              Row(
                spacing: 12,
                children: [
                  ClipOval(child: Image.asset(AssetRes.avatarDenial, width: 35, height: 35, fit: .cover)),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(StringConst.helloDenial, style: AppTextStyles.greeting),
                        Text(StringConst.welcomeBack, style: AppTextStyles.welcomeBack),
                      ],
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(color: const Color(0x1A000000), borderRadius: .circular(5)),
                    padding: .all(NumberConstant.bellPadding),
                    child: SvgPicture.asset(AssetRes.icBell),
                  ),
                ],
              ),
              Row(
                crossAxisAlignment: .start,
                spacing: 40,
                children: [
                  Column(
                    spacing: 18,
                    children: [
                      SvgPicture.asset(AssetRes.icPlus),
                      SvgPicture.asset(AssetRes.icScan),
                    ],
                  ),
                  Expanded(
                    child: Column(
                      spacing: 9,
                      children: [
                        Column(
                          spacing: 7,
                          children: [
                            Text(StringConst.totalBalance, style: AppTextStyles.totalBalanceLabel),
                            Text(StringConst.balanceValue, style: AppTextStyles.totalBalanceValue),
                          ],
                        ),
                        Container(
                          decoration: BoxDecoration(border: .all(color: AppColors.black), borderRadius: .circular(NumberConstant.chipRadius)),
                          padding: .symmetric(horizontal: NumberConstant.chooseCardHPadding, vertical: NumberConstant.chooseCardVPadding),
                          child: Text(StringConst.chooseCard, style: AppTextStyles.chooseCard),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: .spaceBetween,
                children: AppData.quickActions.map((action) => _buildQuickAction(context, action)).toList(),
              ),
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

  Widget _buildQuickAction(BuildContext context, QuickActionModel action) {
    return GestureDetector(
      onTap: action.label == StringConst.send ? () => context.push(NamedRoutes.sendMoney.routeName) : null,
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
        ClipOval(child: Image.asset(transaction.logo, width: 40, height: 40, fit: .cover)),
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
