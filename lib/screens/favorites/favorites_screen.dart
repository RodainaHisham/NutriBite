import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_layout.dart';
import '../../core/router/app_routes.dart';
import '../../models/recipe.dart';
import '../../providers/favorites_provider.dart';
import '../../widgets/empty_view.dart';
import '../../widgets/favorite_button.dart';
import '../../widgets/recipe_card.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoritesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: favorites.isEmpty
          ? const EmptyView(
        icon: Icons.favorite_border_rounded,
        message:
        "You haven't saved any recipes yet.\nTap the heart on a recipe to save it.",
      )
          : GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: AppLayout.recipeGrid,
        itemCount: favorites.length,
        itemBuilder: (context, index) =>
            _FavoriteTile(recipe: favorites[index]),
      ),
    );
  }
}

class _FavoriteTile extends StatelessWidget {
  const _FavoriteTile({required this.recipe});

  final Recipe recipe;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: RecipeCard(
            recipe: recipe,
            onTap: () => context.push(AppRoutes.recipeLocation(recipe.id)),
          ),
        ),
        Positioned(
          top: 4,
          right: 4,
          child: FavoriteButton(recipe: recipe),
        ),
      ],
    );
  }
}