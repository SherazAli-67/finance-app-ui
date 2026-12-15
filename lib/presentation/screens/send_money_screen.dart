import 'package:finance_app_ui/constants/number_constant.dart';
import 'package:finance_app_ui/constants/string_const.dart';
import 'package:finance_app_ui/core/app_colors.dart';
import 'package:finance_app_ui/core/app_data.dart';
import 'package:finance_app_ui/core/app_textstyles.dart';
import 'package:finance_app_ui/core/asset_res.dart';
import 'package:finance_app_ui/presentation/providers/send_money_provider.dart';
import 'package:finance_app_ui/presentation/widgets/background_glow.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class SendMoneyScreen extends StatefulWidget {
  const SendMoneyScreen({super.key});

  @override
  State<SendMoneyScreen> createState() => _SendMoneyScreenState();
}

class _SendMoneyScreenState extends State<SendMoneyScreen> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.3, initialPage: AppData.selectedContactIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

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
                children: [
                  _buildAppBar(context),
                  const SizedBox(height: 28),
                  _buildContacts(provider),
                  const SizedBox(height: 18),
                  Text(contact.name, style: AppTextStyles.contactName, textAlign: .center),
                  Text(contact.phone, style: AppTextStyles.contactPhone.copyWith(color: AppColors.white.withValues(alpha: 0.85)), textAlign: .center),
                  const Spacer(flex: 2),
                  Text(contact.amount, style: AppTextStyles.sendAmount, textAlign: .center),
                  const SizedBox(height: 18),
                  _buildCurrencyChips(provider),
                  const Spacer(flex: 3),
                  Align(
                    alignment: .centerLeft,
                    child: Text(StringConst.selectCard, style: AppTextStyles.sectionTitle),
                  ),
                  const SizedBox(height: 16),
                  _buildCardSelector(),
                  const Spacer(flex: 4),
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
        const SizedBox(width: 26),
      ],
    );
  }

  Widget _buildContacts(SendMoneyProvider provider) {
    return SizedBox(
      height: 110,
      child: PageView.builder(
        controller: _pageController,
        itemCount: AppData.contacts.length,
        onPageChanged: provider.selectContact,
        itemBuilder: (ctx, i) {
          final selected = i == provider.selectedContactIndex;
          final size = selected ? 94.0 : 70.0;
          final ring = selected
              ? AssetRes.ellipseSelected
              : (i < provider.selectedContactIndex ? AssetRes.ellipseContactA : AssetRes.ellipseContactB);
          return Center(
            child: GestureDetector(
              onTap: () {
                provider.selectContact(i);
                _pageController.animateToPage(i, duration: const Duration(milliseconds: 280), curve: Curves.easeOut);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                width: size,
                height: size,
                child: Stack(
                  alignment: .center,
                  children: [
                    SvgPicture.asset(ring, width: size, height: size, fit: .contain),
                    Padding(
                      padding: .all(selected ? 5 : 3),
                      child: ClipOval(child: Image.asset(AppData.contacts[i].avatar, fit: .cover, width: size, height: size)),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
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
        children: [
          SvgPicture.asset(card.logo, width: 35, height: 27),
          const SizedBox(width: 17),
          Expanded(child: Text(card.name, style: AppTextStyles.cardLabel)),
          Transform.rotate(angle: 1.614, child: SvgPicture.asset(AssetRes.icDropdown)),
        ],
      ),
    );
  }
}
