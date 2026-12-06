import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/recipe.dart';
import 'meal_db_provider.dart';

const int recipesPageSize = 10;

final categoriesProvider = FutureProvider<List<String>>(
      (ref) => ref.watch(mealDbServiceProvider).fetchCategories(),
);

class SelectedCategoryNotifier extends Notifier<String> {
  @override
  String build() => 'Beef';

  void select(String category) {
    ref.read(searchQueryProvider.notifier).update('');
    state = category;
  }
}

final selectedCategoryProvider =
NotifierProvider<SelectedCategoryNotifier, String>(
  SelectedCategoryNotifier.new,
);

class SearchQueryNotifier extends Notifier<String> {
  @override
  String build() => '';

  void update(String query) => state = query.trim();
}

final searchQueryProvider = NotifierProvider<SearchQueryNotifier, String>(
  SearchQueryNotifier.new,
);


final recipeListProvider = FutureProvider<List<Recipe>>((ref) {
  final service = ref.watch(mealDbServiceProvider);
  final query = ref.watch(searchQueryProvider);

  if (query.isNotEmpty) return service.searchRecipes(query);

  final category = ref.watch(selectedCategoryProvider);
  return service.fetchRecipesByCategory(category);
});


class VisibleCountNotifier extends Notifier<int> {
  @override
  int build() {
    ref.watch(searchQueryProvider);
    ref.watch(selectedCategoryProvider);
    return recipesPageSize;
  }

  void loadMore() => state += recipesPageSize;
}

final visibleCountProvider = NotifierProvider<VisibleCountNotifier, int>(
  VisibleCountNotifier.new,
);

final visibleRecipesProvider = Provider<AsyncValue<List<Recipe>>>((ref) {
  final count = ref.watch(visibleCountProvider);

  return ref
      .watch(recipeListProvider)
      .whenData((recipes) => recipes.take(count).toList());
});

final hasMoreRecipesProvider = Provider<bool>((ref) {
  final total = ref.watch(recipeListProvider).value?.length ?? 0;
  return ref.watch(visibleCountProvider) < total;
});