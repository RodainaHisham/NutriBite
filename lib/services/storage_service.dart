import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal_plan_entry.dart';
import '../models/recipe.dart';

/// Thin wrapper around SharedPreferences.
class StorageService {
  const StorageService(this._prefs);

  final SharedPreferences _prefs;

  static const String _favoritesKey = 'favorite_recipes';
  static const String _mealPlanKey = 'meal_plan';
  static const String _userRecipesKey = 'user_recipes';

  List<Recipe> readFavorites() => _readList(_favoritesKey, Recipe.fromJson);

  Future<void> saveFavorites(List<Recipe> recipes) => _writeList(
    _favoritesKey,
    recipes.map((recipe) => recipe.toJson()).toList(),
  );

  List<MealPlanEntry> readMealPlan() =>
      _readList(_mealPlanKey, MealPlanEntry.fromJson);

  Future<void> saveMealPlan(List<MealPlanEntry> entries) => _writeList(
    _mealPlanKey,
    entries.map((entry) => entry.toJson()).toList(),
  );

  List<Recipe> readUserRecipes() => _readList(_userRecipesKey, Recipe.fromJson);

  Future<void> saveUserRecipes(List<Recipe> recipes) => _writeList(
    _userRecipesKey,
    recipes.map((recipe) => recipe.toJson()).toList(),
  );

  List<T> _readList<T>(
      String key,
      T Function(Map<String, dynamic> json) fromJson,
      ) {
    final raw = _prefs.getString(key);
    if (raw == null) return [];

    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((item) => fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (_) {
      // Unreadable saved data should never crash the app.
      return [];
    }
  }

  Future<void> _writeList(String key, List<Map<String, dynamic>> items) =>
      _prefs.setString(key, jsonEncode(items));
}