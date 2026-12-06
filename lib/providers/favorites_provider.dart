import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/recipe.dart';
import 'storage_provider.dart';

class FavoritesNotifier extends Notifier<List<Recipe>> {
  @override
  List<Recipe> build() => ref.read(storageServiceProvider).readFavorites();

  Future<void> toggle(Recipe recipe) async {
    final exists = state.any((saved) => saved.id == recipe.id);

    final updated = exists
        ? state.where((saved) => saved.id != recipe.id).toList()
        : [recipe, ...state];

    state = updated;
    await ref.read(storageServiceProvider).saveFavorites(updated);
  }
}

final favoritesProvider = NotifierProvider<FavoritesNotifier, List<Recipe>>(
  FavoritesNotifier.new,
);

final isFavoriteProvider = Provider.family<bool, String>(
      (ref, id) => ref.watch(favoritesProvider).any((recipe) => recipe.id == id),
);