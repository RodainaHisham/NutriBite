import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/errors/app_exception.dart';
import '../models/recipe.dart';
import 'favorites_provider.dart';
import 'meal_db_provider.dart';
import 'meal_plan_provider.dart';
import 'user_recipes_provider.dart';

final recipeDetailsProvider = FutureProvider.family<Recipe?, String>((
    ref,
    id,
    ) async {
  final own = ref
      .read(userRecipesProvider)
      .where((recipe) => recipe.id == id)
      .firstOrNull;
  if (own != null) return own;

  try {
    return await ref.watch(mealDbServiceProvider).fetchRecipeById(id);
  } on AppException {
    final saved = [
      ...ref.read(favoritesProvider),
      ...ref.read(mealPlanProvider).map((entry) => entry.recipe),
    ].where((recipe) => recipe.id == id).firstOrNull;

    if (saved != null) return saved;
    rethrow;
  }
});