import 'package:finance_app_ui/constants/string_const.dart';
import 'package:finance_app_ui/presentation/providers/send_money_provider.dart';
import 'package:finance_app_ui/presentation/screens/home_screen.dart';
import 'package:finance_app_ui/presentation/screens/main_shell.dart';
import 'package:finance_app_ui/presentation/screens/onboarding_screen.dart';
import 'package:finance_app_ui/presentation/screens/placeholder_screen.dart';
import 'package:finance_app_ui/presentation/screens/send_money_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

GoRouter router = GoRouter(
  initialLocation: NamedRoutes.onboarding.routeName,
  routes: [
    GoRoute(path: NamedRoutes.onboarding.routeName, builder: (ctx, state) => const OnboardingScreen()),
    StatefulShellRoute.indexedStack(
      builder: (ctx, state, navigationShell) => MainShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(routes: [GoRoute(path: NamedRoutes.home.routeName, builder: (ctx, state) => const HomeScreen())]),
        StatefulShellBranch(routes: [GoRoute(path: NamedRoutes.cards.routeName, builder: (ctx, state) => const PlaceholderScreen(title: StringConst.cardsTab))]),
        StatefulShellBranch(routes: [GoRoute(path: NamedRoutes.chat.routeName, builder: (ctx, state) => const PlaceholderScreen(title: StringConst.chatTab))]),
        StatefulShellBranch(routes: [GoRoute(path: NamedRoutes.settings.routeName, builder: (ctx, state) => const PlaceholderScreen(title: StringConst.settingsTab))]),
      ],
    ),
    GoRoute(
      path: NamedRoutes.sendMoney.routeName,
      builder: (ctx, state) => ChangeNotifierProvider(create: (_) => SendMoneyProvider(), child: const SendMoneyScreen()),
    ),
  ],
);

enum NamedRoutes {
  onboarding('/onboarding'),
  home('/home'),
  cards('/cards'),
  chat('/chat'),
  settings('/settings'),
  sendMoney('/send-money');

  final String routeName;
  const NamedRoutes(this.routeName);
}
