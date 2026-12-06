import 'nutrition.dart';

class NutritionEstimate {
  const NutritionEstimate({
    required this.perServing,
    required this.servings,
    required this.countedIngredients,
    required this.totalIngredients,
  });

  final Nutrition perServing;
  final int servings;


  final int countedIngredients;
  final int totalIngredients;

  bool get hasData => countedIngredients > 0;
}