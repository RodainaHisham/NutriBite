import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/usda_service.dart';

const String _usdaBaseUrl = 'https://api.nal.usda.gov/fdc/v1/';


const String _usdaApiKey = String.fromEnvironment('USDA_API_KEY');

final usdaServiceProvider = Provider<UsdaService>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: _usdaBaseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  return UsdaService(dio, _usdaApiKey);
});