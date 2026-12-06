
import '../core/utils/food_matcher.dart';
import '../core/utils/measure_parser.dart';
import '../models/food_match.dart';
import '../models/ingredient.dart';
import '../models/nutrition.dart';
import '../models/nutrition_estimate.dart';
import '../models/recipe.dart';
import 'usda_service.dart';

class NutritionCalculator {
  NutritionCalculator(this._usda);


  static const int assumedServings = 4;

  static const Set<String> _noNutrition = {'water'};


  static const Set<String> _cookedGrains = {
    'rice',
    'pasta',
    'spaghetti',
    'noodles',
    'quinoa',
    'couscous',
  };

  final UsdaService _usda;


  final Map<String, Future<FoodMatch?>> _cache = {};

  Future<NutritionEstimate> estimate(Recipe recipe) async {
    final results = await Future.wait(recipe.ingredients.map(_nutritionFor));

    final counted = results.whereType<Nutrition>().toList();
    final total = counted.fold(Nutrition.zero, (sum, item) => sum + item);

    return NutritionEstimate(
      perServing: total.scaled(1 / assumedServings),
      servings: assumedServings,
      countedIngredients: counted.length,
      totalIngredients: recipe.ingredients.length,
    );
  }


  Future<Nutrition?> _nutritionFor(Ingredient ingredient) async {
    if (_noNutrition.contains(ingredient.name.toLowerCase().trim())) {
      return Nutrition.zero;
    }

    final grams = MeasureParser.toGrams(
      ingredient.measure,
      ingredientName: ingredient.name,
    );
    if (grams == null) return null;

    final food = await _lookup(_searchText(ingredient));
    return food?.per100g.scaled(grams / 100);
  }


  String _searchText(Ingredient ingredient) {
    final name = ingredient.name.toLowerCase().trim();
    final words = name.split(RegExp(r'[^a-z]+'));

    final isCookedGrain =
        ingredient.measure.toLowerCase().contains('cup') &&
            words.any(_cookedGrains.contains);

    return isCookedGrain ? '$name cooked' : name;
  }

  Future<FoodMatch?> _lookup(String searchText) {
    return _cache.putIfAbsent(searchText, () async {
      try {
        final candidates = await _usda.searchFoods(searchText);
        return FoodMatcher.pickBest(searchText, candidates);
      } catch (_) {

        _cache.remove(searchText);
        rethrow;
      }
    });
  }
}