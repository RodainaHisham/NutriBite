import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/router/app_routes.dart';
import '../models/recipe.dart';
import '../providers/discover_provider.dart';
import 'recipe_card.dart';
import '../core/constants/app_layout.dart';

class RecipeGrid extends ConsumerStatefulWidget {
  const RecipeGrid({super.key, required this.recipes});

  final List<Recipe> recipes;

  @override
  ConsumerState<RecipeGrid> createState() => _RecipeGridState();
}

class _RecipeGridState extends ConsumerState<RecipeGrid> {
  final ScrollController _controller = ScrollController();

  @override
  void initState() {
    super.initState();
    _controller.addListener(_loadMoreIfNeeded);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _loadMoreIfNeeded() {
    if (!_controller.hasClients) return;

    final position = _controller.position;
    if (!position.hasContentDimensions) return;

    final isNearEnd = position.pixels >= position.maxScrollExtent - 300;
    if (isNearEnd && ref.read(hasMoreRecipesProvider)) {
      ref.read(visibleCountProvider.notifier).loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasMore = ref.watch(hasMoreRecipesProvider);


    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _loadMoreIfNeeded();
    });

    return CustomScrollView(
      controller: _controller,
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          sliver: SliverGrid.builder(
          gridDelegate: AppLayout.recipeGrid,
            itemCount: widget.recipes.length,
            itemBuilder: (context, index) {
              final recipe = widget.recipes[index];
              return RecipeCard(
                recipe: recipe,
                onTap: () =>
                    context.push(AppRoutes.recipeLocation(recipe.id)),
              );
            },
          ),
        ),
        if (hasMore)
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
            ),
          ),
      ],
    );
  }
}