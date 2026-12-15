import 'package:finance_app_ui/core/app_colors.dart';
import 'package:finance_app_ui/core/app_textstyles.dart';
import 'package:material_ui/material_ui.dart';

class PlaceholderScreen extends StatelessWidget {
  final String title;

  const PlaceholderScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(child: Text(title, style: AppTextStyles.sectionTitle)),
      ),
    );
  }
}
