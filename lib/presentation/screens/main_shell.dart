import 'package:finance_app_ui/core/app_colors.dart';
import 'package:finance_app_ui/presentation/widgets/app_bottom_bar.dart';
import 'package:finance_app_ui/routing/router.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class MainShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainShell({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: navigationShell,
      bottomNavigationBar: AppBottomBar(
        currentIndex: navigationShell.currentIndex,
        onTap: (index) => navigationShell.goBranch(index, initialLocation: index == navigationShell.currentIndex),
        onCenterTap: () => context.push(NamedRoutes.sendMoney.routeName),
      ),
    );
  }
}
