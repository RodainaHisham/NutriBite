import 'nutrition.dart';

import 'dart:math';

class FoodMatch {
  const FoodMatch({required this.description, required this.per100g});

  factory FoodMatch.fromJson(Map<String, dynamic> json) {
    final values = <String, double>{};

    for (final item in json['foodNutrients'] as List<dynamic>? ?? []) {
      final nutrient = item as Map<String, dynamic>;
      final number = nutrient['nutrientNumber']?.toString();
      final value = (nutrient['value'] as num?)?.toDouble();
      if (number != null && value != null) values[number] = value;
    }

    final protein = values['203'] ?? 0;
    final fat = values['204'] ?? 0;
    final carbs = max(0.0, values['205'] ?? 0.0);


    final calories =
        values['208'] ??
        values['957'] ??
        values['958'] ??
        (protein * 4 + carbs * 4 + fat * 9);

    return FoodMatch(
      description: json['description'] as String? ?? '',
      per100g: Nutrition(
        calories: calories,
        protein: protein,
        carbs: carbs,
        fat: fat,
      ),
    );
  }

  final String description;
  final Nutrition per100g;
}
