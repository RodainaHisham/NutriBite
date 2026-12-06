abstract final class AppRoutes {
  static const String root = '/';
  static const String onboarding = '/onboarding';
  static const String discover = '/discover';
  static const String favorites = '/favorites';
  static const String planner = '/planner';
  static const String profile = '/profile';
  static const String recipeDetails = '/recipe/:id';
  static const String addRecipe = '/add-recipe';

  static String recipeLocation(String id) => '/recipe/$id';
}