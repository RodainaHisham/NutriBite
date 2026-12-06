import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/discover_provider.dart';
import '../../widgets/category_chips.dart';
import '../../widgets/empty_view.dart';
import '../../widgets/error_view.dart';
import '../../widgets/loading_view.dart';
import '../../widgets/recipe_grid.dart';
import '../../widgets/recipe_search_bar.dart';

class DiscoverScreen extends ConsumerWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final recipes = ref.watch(visibleRecipesProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('NutriBite', style: theme.textTheme.headlineMedium),
                  Text(
                    'Good food. Happier days.',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: RecipeSearchBar(),
            ),
            const SizedBox(height: 12),
            const CategoryChips(),
            Expanded(
              child: recipes.when(
                skipLoadingOnRefresh: false,
                data: (list) => list.isEmpty
                    ? const EmptyView(
                  message:
                  'No recipes found.\nTry another search or category.',
                )
                    : RecipeGrid(recipes: list),
                loading: () => const LoadingView(),
                error: (error, stackTrace) => ErrorView(
                  error: error,
                  onRetry: () => ref.invalidate(recipeListProvider),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}