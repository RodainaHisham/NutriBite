import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/recipe.dart';
import '../providers/favorites_provider.dart';

class FavoriteButton extends ConsumerWidget {
  const FavoriteButton({super.key, required this.recipe});

  final Recipe recipe;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final isFavorite = ref.watch(isFavoriteProvider(recipe.id));

    return IconButton.filled(
      tooltip: isFavorite ? 'Remove from favorites' : 'Save to favorites',
      style: IconButton.styleFrom(
        backgroundColor: colors.surface,
        foregroundColor: isFavorite ? colors.primary : colors.onSurface,
      ),
      icon: Icon(
        isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
      ),
      onPressed: () => ref.read(favoritesProvider.notifier).toggle(recipe),
    );
  }
}