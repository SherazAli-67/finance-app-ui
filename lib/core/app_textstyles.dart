import 'package:finance_app_ui/core/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class AppTextStyles {
  static const _clash = 'ClashDisplay';
  static const _jakarta = 'PlusJakartaSans';

  static const onboardingTitle = TextStyle(fontFamily: _clash, fontWeight: .w700, fontSize: 26, height: 1.558, color: AppColors.white);
  static const onboardingSubtitle = TextStyle(fontFamily: _jakarta, fontWeight: .w400, fontSize: 14, height: 1.558, color: AppColors.white);
  static const greeting = TextStyle(fontFamily: _clash, fontWeight: .w600, fontSize: 17, height: 1.558, color: AppColors.black);
  static const welcomeBack = TextStyle(fontFamily: _jakarta, fontWeight: .w400, fontSize: 12, height: 1.558, color: AppColors.black);
  static const totalBalanceLabel = TextStyle(fontFamily: _jakarta, fontWeight: .w400, fontSize: 18, height: 1.343, color: AppColors.ink);
  static const totalBalanceValue = TextStyle(fontFamily: _clash, fontWeight: .w600, fontSize: 36.563, color: AppColors.black);
  static const chooseCard = TextStyle(fontFamily: _jakarta, fontWeight: .w400, fontSize: 12, height: 1.343, color: AppColors.ink);
  static const quickAction = TextStyle(fontFamily: _jakarta, fontWeight: .w400, fontSize: 11.067, letterSpacing: 0.9223, color: AppColors.black);
  static const sectionTitle = TextStyle(fontFamily: _clash, fontWeight: .w600, fontSize: 20, color: AppColors.white);
  static const transactionName = TextStyle(fontFamily: _jakarta, fontWeight: .w500, fontSize: 14, color: AppColors.white);
  static const transactionTime = TextStyle(fontFamily: _jakarta, fontWeight: .w400, fontSize: 10, color: AppColors.muted);
  static const transactionAmount = TextStyle(fontFamily: _jakarta, fontWeight: .w500, fontSize: 14, color: AppColors.amount);
  static const sendMoneyTitle = TextStyle(fontFamily: _clash, fontWeight: .w600, fontSize: 20, color: AppColors.white);
  static const contactName = TextStyle(fontFamily: _clash, fontWeight: .w600, fontSize: 20, color: AppColors.white);
  static const contactPhone = TextStyle(fontFamily: _jakarta, fontWeight: .w400, fontSize: 14, color: AppColors.white);
  static const sendAmount = TextStyle(fontFamily: _clash, fontWeight: .w600, fontSize: 28, color: AppColors.white);
  static const currencyChip = TextStyle(fontFamily: _jakarta, fontWeight: .w400, fontSize: 12, color: AppColors.white);
  static const currencyChipSelected = TextStyle(fontFamily: _jakarta, fontWeight: .w400, fontSize: 12, color: AppColors.black);
  static const cardLabel = TextStyle(fontFamily: _jakarta, fontWeight: .w600, fontSize: 14, color: AppColors.white);
  static const sendButton = TextStyle(fontFamily: _jakarta, fontWeight: .w600, fontSize: 16, color: AppColors.black);
  static const cardHolder = TextStyle(fontFamily: _jakarta, fontWeight: .w500, fontSize: 12.812, color: AppColors.black);
  static const cardExpLabel = TextStyle(fontFamily: _jakarta, fontWeight: .w400, fontSize: 10.677, color: AppColors.expMuted);
  static const cardExpValue = TextStyle(fontFamily: _jakarta, fontWeight: .w400, fontSize: 10.677, color: AppColors.black);
}
