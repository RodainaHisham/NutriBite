import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/ingredient.dart';
import '../models/recipe.dart';
import 'storage_provider.dart';

class UserRecipesNotifier extends Notifier<List<Recipe>> {
  @override
  List<Recipe> build() => ref.read(storageServiceProvider).readUserRecipes();

  Future<void> add({
    required String name,
    required String category,
    required String ingredientsText,
    required String instructions,
  }) {
    final recipe = Recipe(
      id: 'user_${DateTime.now().microsecondsSinceEpoch}',
      name: name.trim(),
      imageUrl: '',
      category: category,
      area: 'Homemade',
      instructions: instructions.trim(),
      ingredients: Ingredient.parseLines(ingredientsText),
    );

    return _update([recipe, ...state]);
  }

  Future<void> remove(String id) {
    return _update(state.where((recipe) => recipe.id != id).toList());
  }

  Future<void> _update(List<Recipe> updated) {
    state = updated;
    return ref.read(storageServiceProvider).saveUserRecipes(updated);
  }
}

final userRecipesProvider = NotifierProvider<UserRecipesNotifier, List<Recipe>>(
  UserRecipesNotifier.new,
);