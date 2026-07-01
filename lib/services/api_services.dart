
import 'package:dio/dio.dart';

import '../models/forcast_model.dart';
import '../models/weather_model.dart';
import '../utils/constants.dart';

class ApiService {
  ApiService()
      : _dio = Dio(
    BaseOptions(
      baseUrl: AppConstants.baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
    ),
  );

  final Dio _dio;

  Future<WeatherModel> getCurrentWeather(String city) async {
    try {
      final response = await _dio.get(
        AppConstants.weatherEndpoint,
        queryParameters: {
          'q': city,
          'appid': AppConstants.apiKey,
          'units': 'metric',
        },
      );

      return WeatherModel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e));
    }
  }

  Future<List<ForecastModel>> getForecast(String city) async {
    try {
      final response = await _dio.get(
        AppConstants.forecastEndpoint,
        queryParameters: {
          'q': city,
          'appid': AppConstants.apiKey,
          'units': 'metric',
        },
      );

      final list = response.data['list'] as List;

      return list
          .map((e) => ForecastModel.fromJson(e))
          .toList();
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e));
    }
  }

  String _getErrorMessage(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return 'Connection timeout';

      case DioExceptionType.receiveTimeout:
        return 'Server took too long to respond';

      case DioExceptionType.connectionError:
        return 'No internet connection';

      case DioExceptionType.badResponse:
        if (e.response?.statusCode == 404) {
          return 'City not found';
        }
        return 'Something went wrong';

      default:
        return 'Unexpected error occurred';
    }
  }
}