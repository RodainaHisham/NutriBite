import 'package:dio/dio.dart';

import '../core/errors/app_exception.dart';
import '../models/food_match.dart';

class UsdaService {
  const UsdaService(this._dio, this._apiKey);

  final Dio _dio;
  final String _apiKey;


  Future<List<FoodMatch>> searchFoods(String query) async {
    if (_apiKey.isEmpty) {
      throw const AppException(
        'Nutrition estimates are not set up. Add your USDA API key.',
      );
    }

    try {
      final response = await _dio.get<Map<String, dynamic>>(
        'foods/search',
        queryParameters: {
          'api_key': _apiKey,
          'query': query,
          'dataType': 'Foundation,SR Legacy',
          'pageSize': 10,
        },
      );

      final foods = response.data?['foods'] as List<dynamic>? ?? [];
      return foods
          .map((food) => FoodMatch.fromJson(food as Map<String, dynamic>))
          .toList();
    } on DioException catch (error) {
      throw AppException.fromDio(error);
    }
  }
}