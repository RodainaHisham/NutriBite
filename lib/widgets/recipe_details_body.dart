import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/recipe.dart';
import 'ingredient_list.dart';
import 'recipe_image.dart';
import 'favorite_button.dart';
import 'add_to_plan_button.dart';
import 'nutrition_card.dart';

class RecipeDetailsBody extends StatelessWidget {
  const RecipeDetailsBody({super.key, required this.recipe});

  final Recipe recipe;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        _RecipeAppBar(recipe: recipe),
        SliverToBoxAdapter(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 700),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _RecipeHeader(recipe: recipe),
                    const SizedBox(height: 16),
                    AddToPlanButton(recipe: recipe),
                    const SizedBox(height: 24),
                    const _SectionTitle('Nutrition (estimated)'),
                    NutritionCard(recipeId: recipe.id),
                    const SizedBox(height: 24),
                    const _SectionTitle('Ingredients'),
                    IngredientList(ingredients: recipe.ingredients),
                    const SizedBox(height: 24),
                    const _SectionTitle('Instructions'),
                    _Instructions(text: recipe.instructions),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _RecipeAppBar extends StatelessWidget {
  const _RecipeAppBar({required this.recipe});

  final Recipe recipe;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SliverAppBar(
      pinned: true,
      expandedHeight: 280,
      leading: Padding(
        padding: const EdgeInsets.all(8),
        child: IconButton.filled(
          style: IconButton.styleFrom(
            backgroundColor: colors.surface,
            foregroundColor: colors.onSurface,
          ),
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: FavoriteButton(recipe: recipe),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: RecipeImage(url: recipe.imageUrl),
      ),
    );
  }
}

class _RecipeHeader extends StatelessWidget {
  const _RecipeHeader({required this.recipe});

  final Recipe recipe;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          recipe.name,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            if (recipe.category.isNotEmpty)
              Chip(
                avatar: const Icon(Icons.restaurant_menu_rounded, size: 18),
                label: Text(recipe.category),
              ),
            if (recipe.area.isNotEmpty)
              Chip(
                avatar: const Icon(Icons.public_rounded, size: 18),
                label: Text(recipe.area),
              ),
          ],
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(title, style: Theme.of(context).textTheme.titleLarge),
    );
  }
}

class _Instructions extends StatelessWidget {
  const _Instructions({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final paragraphs = text
        .split(RegExp(r'[\r\n]+'))
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();

    if (paragraphs.isEmpty) {
      return Text(
        'No instructions available.',
        style: theme.textTheme.bodySmall,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final paragraph in paragraphs)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              paragraph,
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
            ),
          ),
      ],
    );
  }
}
