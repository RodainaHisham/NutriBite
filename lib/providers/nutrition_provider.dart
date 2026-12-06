import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/errors/app_exception.dart';
import '../models/nutrition_estimate.dart';
import '../services/nutrition_calculator.dart';
import 'recipe_details_provider.dart';
import 'usda_provider.dart';

final nutritionCalculatorProvider = Provider<NutritionCalculator>(
      (ref) => NutritionCalculator(ref.watch(usdaServiceProvider)),
);

final nutritionProvider = FutureProvider.family<NutritionEstimate, String>((
    ref,
    id,
    ) async {
  final recipe = await ref.watch(recipeDetailsProvider(id).future);
  if (recipe == null) throw const AppException('Recipe not found.');

  return ref.watch(nutritionCalculatorProvider).estimate(recipe);
});