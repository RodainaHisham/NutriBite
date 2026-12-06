import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../providers/onboarding_provider.dart';
import '../../screens/add_recipe/add_recipe_screen.dart';
import '../../screens/discover/discover_screen.dart';
import '../../screens/favorites/favorites_screen.dart';
import '../../screens/meal_planner/meal_planner_screen.dart';
import '../../screens/onboarding/onboarding_screen.dart';
import '../../screens/profile/profile_screen.dart';
import '../../screens/recipe_details/recipe_details_screen.dart';
import '../../screens/shell/main_shell.dart';
import 'app_routes.dart';

final routerProvider = Provider<GoRouter>((ref) {

  final onboardingDone = ValueNotifier<bool>(ref.read(onboardingProvider));
  ref.listen<bool>(
    onboardingProvider,
        (previous, next) => onboardingDone.value = next,
  );
  ref.onDispose(onboardingDone.dispose);

  return GoRouter(
    initialLocation: AppRoutes.discover,
    refreshListenable: onboardingDone,
    redirect: (context, state) {
      final isDone = ref.read(onboardingProvider);
      final atOnboarding = state.matchedLocation == AppRoutes.onboarding;

      if (!isDone) return atOnboarding ? null : AppRoutes.onboarding;
      if (atOnboarding) return AppRoutes.discover;
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.root,
        redirect: (context, state) => AppRoutes.discover,
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.discover,
                builder: (context, state) => const DiscoverScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.favorites,
                builder: (context, state) => const FavoritesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.planner,
                builder: (context, state) => const MealPlannerScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),

      GoRoute(
        path: AppRoutes.recipeDetails,
        builder: (context, state) =>
            RecipeDetailsScreen(recipeId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: AppRoutes.addRecipe,
        builder: (context, state) => const AddRecipeScreen(),
      ),
    ],
  );
});