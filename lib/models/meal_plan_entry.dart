import 'recipe.dart';

enum MealType {
  breakfast('Breakfast'),
  lunch('Lunch'),
  dinner('Dinner');

  const MealType(this.label);

  final String label;
}

class MealPlanEntry {
  const MealPlanEntry({
    required this.day,
    required this.meal,
    required this.recipe,
  });

  factory MealPlanEntry.fromJson(Map<String, dynamic> json) {
    return MealPlanEntry(
      day: json['day'] as int,
      meal: MealType.values.byName(json['meal'] as String),
      recipe: Recipe.fromJson(json['recipe'] as Map<String, dynamic>),
    );
  }


  final int day;
  final MealType meal;
  final Recipe recipe;

  bool isSlot(int day, MealType meal) => this.day == day && this.meal == meal;

  Map<String, dynamic> toJson() => {
    'day': day,
    'meal': meal.name,
    'recipe': recipe.toJson(),
  };
}