import 'package:dio/dio.dart';

import '../core/errors/app_exception.dart';
import '../models/recipe.dart';

class MealDbService {
  const MealDbService(this._dio);

  final Dio _dio;

  Future<List<String>> fetchCategories() async {
    final data = await _get('list.php', {'c': 'list'});
    final meals = data?['meals'] as List<dynamic>? ?? [];

    return meals
        .map((item) => (item as Map<String, dynamic>)['strCategory'] as String)
        .toList();
  }

  Future<List<Recipe>> fetchRecipesByCategory(String category) async {
    final data = await _get('filter.php', {'c': category});
    return _parseRecipes(data);
  }

  Future<List<Recipe>> searchRecipes(String query) async {
    final data = await _get('search.php', {'s': query});
    return _parseRecipes(data);
  }

  Future<Recipe?> fetchRecipeById(String id) async {
    final data = await _get('lookup.php', {'i': id});
    return _parseRecipes(data).firstOrNull;
  }

  Future<Map<String, dynamic>?> _get(
      String path,
      Map<String, dynamic> queryParameters,
      ) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        path,
        queryParameters: queryParameters,
      );
      return response.data;
    } on DioException catch (error) {
      throw AppException.fromDio(error);
    }
  }

  List<Recipe> _parseRecipes(Map<String, dynamic>? data) {
    final meals = data?['meals'] as List<dynamic>?;
    if (meals == null) return [];

    return meals
        .map((meal) => Recipe.fromJson(meal as Map<String, dynamic>))
        .toList();
  }
}