import 'package:finance_app_ui/constants/number_constant.dart';
import 'package:finance_app_ui/constants/string_const.dart';
import 'package:finance_app_ui/core/app_colors.dart';
import 'package:finance_app_ui/core/app_data.dart';
import 'package:finance_app_ui/core/app_textstyles.dart';
import 'package:finance_app_ui/core/asset_res.dart';
import 'package:finance_app_ui/core/models/contact_model.dart';
import 'package:finance_app_ui/presentation/providers/send_money_provider.dart';
import 'package:finance_app_ui/presentation/widgets/background_glow.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class SendMoneyScreen extends StatelessWidget {
  const SendMoneyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SendMoneyProvider>();
    final contact = provider.selectedContact;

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
                  _buildAppBar(context),
                  _buildContacts(provider),
                  Column(
                    spacing: 4,
                    children: [
                      Text(contact.name, style: AppTextStyles.contactName),
                      Text(contact.phone, style: AppTextStyles.contactPhone),
                    ],
                  ),
                  Column(
                    spacing: 20,
                    children: [
                      Text(contact.amount, style: AppTextStyles.sendAmount),
                      _buildCurrencyChips(provider),
                    ],
                  ),
                  Column(
                    spacing: 16,
                    crossAxisAlignment: .start,
                    children: [
                      Text(StringConst.selectCard, style: AppTextStyles.sectionTitle),
                      _buildCardSelector(),
                    ],
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      width: double.infinity,
                      alignment: .center,
                      decoration: BoxDecoration(color: AppColors.lime, borderRadius: .circular(NumberConstant.buttonRadius)),
                      padding: .symmetric(vertical: NumberConstant.sendButtonVPadding),
                      child: Text(StringConst.sendAmountButton, style: AppTextStyles.sendButton),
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

  Widget _buildAppBar(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => context.pop(),
          child: Padding(
            padding: .all(4),
            child: SvgPicture.asset(AssetRes.icArrowLeft),
          ),
        ),
        Expanded(child: Text(StringConst.sendMoney, style: AppTextStyles.sendMoneyTitle, textAlign: .center)),
        Opacity(opacity: 0, child: Padding(padding: .all(4), child: SvgPicture.asset(AssetRes.icArrowLeft))),
      ],
    );
  }

  Widget _buildContacts(SendMoneyProvider provider) {
    return SizedBox(
      height: 100,
      child: ListView.separated(
        scrollDirection: .horizontal,
        itemCount: AppData.contacts.length,
        separatorBuilder: (_, _) => const SizedBox(width: 16),
        itemBuilder: (ctx, i) => _buildContactAvatar(AppData.contacts[i], i == provider.selectedContactIndex, () => provider.selectContact(i)),
      ),
    );
  }

  Widget _buildContactAvatar(ContactModel contact, bool selected, VoidCallback onTap) {
    final size = selected ? 94.0 : 70.0;
    return GestureDetector(
      onTap: onTap,
      child: Align(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: .circle,
            border: selected ? .all(color: AppColors.lime, width: 3) : null,
          ),
          padding: .all(selected ? NumberConstant.contactSelectedPadding : 0),
          child: ClipOval(child: Image.asset(contact.avatar, fit: .cover)),
        ),
      ),
    );
  }

  Widget _buildCurrencyChips(SendMoneyProvider provider) {
    return Row(
      mainAxisAlignment: .center,
      spacing: 16,
      children: List.generate(AppData.currencies.length, (i) {
        final selected = provider.selectedCurrencyIndex == i;
        return GestureDetector(
          onTap: () => provider.selectCurrency(i),
          child: Container(
            decoration: BoxDecoration(
              color: selected ? AppColors.chipLime : AppColors.whiteGlass,
              borderRadius: .circular(NumberConstant.chipRadius),
            ),
            padding: .symmetric(horizontal: NumberConstant.currencyChipHPadding, vertical: NumberConstant.currencyChipVPadding),
            child: Text(AppData.currencies[i], style: selected ? AppTextStyles.currencyChipSelected : AppTextStyles.currencyChip),
          ),
        );
      }),
    );
  }

  Widget _buildCardSelector() {
    final card = AppData.paymentCards.first;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(color: AppColors.whiteGlass, borderRadius: .circular(NumberConstant.cardRadius)),
      padding: .symmetric(horizontal: NumberConstant.cardSelectorHPadding, vertical: NumberConstant.cardSelectorVPadding),
      child: Row(
        spacing: 17,
        children: [
          SvgPicture.asset(card.logo),
          Expanded(child: Text(card.name, style: AppTextStyles.cardLabel)),
          Transform.rotate(angle: 1.57, child: SvgPicture.asset(AssetRes.icDropdown)),
        ],
      ),
    );
  }
}
