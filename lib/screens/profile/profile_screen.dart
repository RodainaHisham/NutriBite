import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_routes.dart';
import '../../models/recipe.dart';
import '../../providers/user_recipes_provider.dart';
import '../../widgets/user_recipe_tile.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  Future<void> _confirmDelete(
      BuildContext context,
      WidgetRef ref,
      Recipe recipe,
      ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete recipe?'),
        content: Text('"${recipe.name}" will be removed from your recipes.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      ref.read(userRecipesProvider.notifier).remove(recipe.id);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final recipes = ref.watch(userRecipesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              FilledButton.icon(
                onPressed: () => context.push(AppRoutes.addRecipe),
                icon: const Icon(Icons.add_rounded),
                label: const Text('Add a recipe'),
              ),
              const SizedBox(height: 24),
              Text('My recipes', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              if (recipes.isEmpty)
                Text(
                  'Recipes you add will appear here, saved on this phone.',
                  style: theme.textTheme.bodySmall,
                )
              else
                for (final recipe in recipes)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: UserRecipeTile(
                      recipe: recipe,
                      onTap: () =>
                          context.push(AppRoutes.recipeLocation(recipe.id)),
                      onDelete: () => _confirmDelete(context, ref, recipe),
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}