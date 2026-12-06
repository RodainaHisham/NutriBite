import '../../models/ingredient.dart';


abstract final class RecipeValidators {
  static const int maxIngredients = 20;

  static String? name(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Please enter a recipe name';
    if (text.length < 3) return 'The name must be at least 3 characters';
    if (text.length > 60) return 'The name must be 60 characters or fewer';
    return null;
  }

  static String? category(String? value) {
    return value == null ? 'Please choose a category' : null;
  }

  static String? ingredients(String? value) {
    final ingredients = Ingredient.parseLines(value ?? '');

    if (ingredients.isEmpty) return 'Add at least one ingredient';
    if (ingredients.any((ingredient) => ingredient.name.isEmpty)) {
      return 'Each line needs an ingredient name, like "Flour, 200 g"';
    }
    if (ingredients.length > maxIngredients) {
      return 'You can add up to $maxIngredients ingredients';
    }
    return null;
  }

  static String? instructions(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Please write the cooking instructions';
    if (text.length < 20) {
      return 'Add a few more details (at least 20 characters)';
    }
    return null;
  }
}