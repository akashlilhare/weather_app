import 'dart:developer';

import 'package:dio/dio.dart';

import '../models/forecast_model.dart';
import '../models/weather_model.dart';
import '../utils/constants.dart';
import 'api_exception.dart';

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
      print(response.statusCode);
      return WeatherModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException(
        message: _getErrorMessage(e),
        statusCode: e.response?.statusCode,
      );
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

      return list.map((e) => ForecastModel.fromJson(e)).toList();
    } on DioException catch (e) {
      throw ApiException(
        message: _getErrorMessage(e),
        statusCode: e.response?.statusCode,
      );
    }
  }

  String _getErrorMessage(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return 'Connection timed out';

      case DioExceptionType.sendTimeout:
        return 'Request timed out';

      case DioExceptionType.receiveTimeout:
        return 'Server took too long to respond';

      case DioExceptionType.connectionError:
        return 'No internet connection';

      case DioExceptionType.badCertificate:
        return 'Certificate error';

      case DioExceptionType.badResponse:
        switch (e.response?.statusCode) {
          case 400:
            return 'Bad request';

          case 401:
            return 'Unauthorized';

          case 404:
            return 'City not found';

          case 500:
            return 'Internal server error';

          default:
            return 'Server error';
        }

      case DioExceptionType.cancel:
        return 'Request cancelled';

      case DioExceptionType.unknown:
        return 'Something went wrong';
      case DioExceptionType.transformTimeout:
        return 'Something went wrong';
    }
  }
}
