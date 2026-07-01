import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/daily_forecast_model.dart';
import '../models/weather_model.dart';

class CacheService {
  static const String _weatherKey = 'cached_weather';
  static const String _forecastKey = 'cached_forecast';

  /// Cache current weather
  Future<void> cacheWeather(WeatherModel weather) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      _weatherKey,
      jsonEncode(weather.toJson()),
    );
  }

  /// Get cached current weather
  Future<WeatherModel?> getCachedWeather() async {
    final prefs = await SharedPreferences.getInstance();

    final json = prefs.getString(_weatherKey);

    if (json == null) return null;

    return WeatherModel.fromCache(
      jsonDecode(json),
    );
  }

  /// Cache 5-day forecast
  Future<void> cacheForecast(
      List<DailyForecastModel> forecast,
      ) async {
    final prefs = await SharedPreferences.getInstance();

    final data = forecast
        .map((e) => e.toJson())
        .toList();

    await prefs.setString(
      _forecastKey,
      jsonEncode(data),
    );
  }

  /// Get cached 5-day forecast
  Future<List<DailyForecastModel>> getCachedForecast() async {
    final prefs = await SharedPreferences.getInstance();

    final json = prefs.getString(_forecastKey);

    if (json == null) return [];

    final List<dynamic> data = jsonDecode(json);

    return data
        .map(
          (e) => DailyForecastModel.fromJson(
        e as Map<String, dynamic>,
      ),
    )
        .toList();
  }

  /// Clear cached data
  Future<void> clearCache() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(_weatherKey);
    await prefs.remove(_forecastKey);
  }
}