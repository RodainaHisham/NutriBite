import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/recipe_details_provider.dart';
import '../../widgets/empty_view.dart';
import '../../widgets/error_view.dart';
import '../../widgets/loading_view.dart';
import '../../widgets/recipe_details_body.dart';

class RecipeDetailsScreen extends ConsumerWidget {
  const RecipeDetailsScreen({super.key, required this.recipeId});

  final String recipeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recipe = ref.watch(recipeDetailsProvider(recipeId));

    return recipe.when(
      skipLoadingOnRefresh: false,
      data: (data) => data == null
          ? const _StatusPage(child: EmptyView(message: 'Recipe not found.'))
          : Scaffold(body: RecipeDetailsBody(recipe: data)),
      loading: () => const _StatusPage(child: LoadingView()),
      error: (error, stackTrace) => _StatusPage(
        child: ErrorView(
          error: error,
          onRetry: () => ref.invalidate(recipeDetailsProvider(recipeId)),
        ),
      ),
    );
  }
}


class _StatusPage extends StatelessWidget {
  const _StatusPage({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(), body: child);
  }
}