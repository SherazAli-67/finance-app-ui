import 'package:finance_app_ui/presentation/screens/onboarding_screen.dart';
import 'package:go_router/go_router.dart';

GoRouter router = GoRouter(
    initialLocation: NamedRoutes.onboarding.routeName,
    routes: [
      GoRoute(path: NamedRoutes.onboarding.routeName, builder: (ctx, state) => OnboardingScreen())
    ],
);

enum NamedRoutes{
  onboarding('/onboarding');
  
  final String routeName;
  const NamedRoutes(this.routeName);
}