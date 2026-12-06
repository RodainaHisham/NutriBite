import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/errors/app_exception.dart';
import '../models/nutrition_estimate.dart';
import '../providers/nutrition_provider.dart';

class NutritionCard extends ConsumerWidget {
  const NutritionCard({super.key, required this.recipeId});

  final String recipeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final estimate = ref.watch(nutritionProvider(recipeId));

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: estimate.when(
          skipLoadingOnRefresh: false,
          data: (data) => _NutritionContent(estimate: data),
          loading: () => const _NutritionLoading(),
          error: (error, stackTrace) => _NutritionError(
            error: error,
            onRetry: () => ref.invalidate(nutritionProvider(recipeId)),
          ),
        ),
      ),
    );
  }
}

class _NutritionLoading extends StatelessWidget {
  const _NutritionLoading();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            'Estimating nutrition...',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
}

class _NutritionError extends StatelessWidget {
  const _NutritionError({required this.error, required this.onRetry});

  final Object error;
  final VoidCallback onRetry;

  String get _message {
    final error = this.error;
    if (error is AppException) return error.message;
    return 'Could not estimate the nutrition. Please try again.';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(_message, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 8),
        TextButton.icon(
          onPressed: onRetry,
          icon: const Icon(Icons.refresh_rounded),
          label: const Text('Try again'),
        ),
      ],
    );
  }
}

class _NutritionContent extends StatelessWidget {
  const _NutritionContent({required this.estimate});

  final NutritionEstimate estimate;

  String get _footnote =>
      'Estimate based on ${estimate.countedIngredients} of '
          '${estimate.totalIngredients} ingredients, assuming '
          '${estimate.servings} servings. Data: USDA FoodData Central. '
          'Not medical or dietary advice.';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (!estimate.hasData) {
      return Text(
        'Not enough ingredient data to estimate the nutrition of this recipe.',
        style: theme.textTheme.bodySmall,
      );
    }

    final nutrition = estimate.perServing;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              '${nutrition.calories.round()}',
              style: theme.textTheme.headlineMedium?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(width: 6),
            Text('kcal per serving', style: theme.textTheme.bodySmall),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _MacroTile(label: 'Protein', grams: nutrition.protein),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _MacroTile(label: 'Carbs', grams: nutrition.carbs),
            ),
            const SizedBox(width: 8),
            Expanded(child: _MacroTile(label: 'Fat', grams: nutrition.fat)),
          ],
        ),
        const SizedBox(height: 16),
        Text(_footnote, style: theme.textTheme.bodySmall),
      ],
    );
  }
}

class _MacroTile extends StatelessWidget {
  const _MacroTile({required this.label, required this.grams});

  final String label;
  final double grams;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Column(
          children: [
            Text('${grams.round()} g', style: theme.textTheme.titleMedium),
            const SizedBox(height: 2),
            Text(label, style: theme.textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}