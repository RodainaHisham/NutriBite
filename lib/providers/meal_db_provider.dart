import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/meal_db_service.dart';

const String _mealDbBaseUrl = 'https://www.themealdb.com/api/json/v1/1/';

final mealDbServiceProvider = Provider<MealDbService>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: _mealDbBaseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  return MealDbService(dio);
});
