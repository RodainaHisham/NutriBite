class Nutrition {
  const Nutrition({
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
  });

  static const Nutrition zero = Nutrition(
    calories: 0,
    protein: 0,
    carbs: 0,
    fat: 0,
  );

  final double calories;
  final double protein;
  final double carbs;
  final double fat;

  Nutrition operator +(Nutrition other) => Nutrition(
    calories: calories + other.calories,
    protein: protein + other.protein,
    carbs: carbs + other.carbs,
    fat: fat + other.fat,
  );

  Nutrition scaled(double factor) => Nutrition(
    calories: calories * factor,
    protein: protein * factor,
    carbs: carbs * factor,
    fat: fat * factor,
  );
}