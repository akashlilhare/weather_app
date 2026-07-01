import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConstants {
  AppConstants._();

  static const String baseUrl =
      'https://api.openweathermap.org/data/2.5';

  static const String weatherEndpoint = '/weather';
  static const String forecastEndpoint = '/forecast';

  static String get apiKey =>
      dotenv.env['OPEN_WEATHER_API_KEY'] ?? '';
}