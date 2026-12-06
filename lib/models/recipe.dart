import 'ingredient.dart';

class Recipe {
  const Recipe({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.category = '',
    this.area = '',
    this.instructions = '',
    this.ingredients = const [],
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['idMeal'] as String,
      name: json['strMeal'] as String,
      imageUrl: json['strMealThumb'] as String? ?? '',
      category: json['strCategory'] as String? ?? '',
      area: json['strArea'] as String? ?? '',
      instructions: (json['strInstructions'] as String? ?? '').trim(),
      ingredients: _parseIngredients(json),
    );
  }

  final String id;
  final String name;
  final String imageUrl;
  final String category;
  final String area;
  final String instructions;
  final List<Ingredient> ingredients;

  String get thumbnailUrl => imageUrl.isEmpty ? '' : '$imageUrl/medium';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{
      'idMeal': id,
      'strMeal': name,
      'strMealThumb': imageUrl,
      'strCategory': category,
      'strArea': area,
      'strInstructions': instructions,
    };

    for (var i = 0; i < ingredients.length; i++) {
      json['strIngredient${i + 1}'] = ingredients[i].name;
      json['strMeasure${i + 1}'] = ingredients[i].measure;
    }

    return json;
  }
  static List<Ingredient> _parseIngredients(Map<String, dynamic> json) {
    final ingredients = <Ingredient>[];

    for (var i = 1; i <= 20; i++) {
      final name = (json['strIngredient$i'] as String? ?? '').trim();
      if (name.isEmpty) continue;

      final measure = (json['strMeasure$i'] as String? ?? '').trim();
      ingredients.add(Ingredient(name: name, measure: measure));
    }

    return ingredients;
  }
}
