import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/forecast_model.dart';
import '../models/weather_model.dart';

class CacheService {
  static const String _weatherKey = 'cached_weather';
  static const String _forecastKey = 'cached_forecast';

  Future<void> cacheWeather(WeatherModel weather) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(_weatherKey, jsonEncode(weather.toJson()));
  }

  Future<WeatherModel?> getCachedWeather() async {
    final prefs = await SharedPreferences.getInstance();

    final json = prefs.getString(_weatherKey);

    if (json == null) return null;

    return WeatherModel.fromCache(jsonDecode(json));
  }

  Future<void> cacheForecast(List<ForecastModel> forecast) async {
    final prefs = await SharedPreferences.getInstance();

    final list = forecast.map((e) => e.toJson()).toList();

    await prefs.setString(_forecastKey, jsonEncode(list));
  }

  Future<List<ForecastModel>> getCachedForecast() async {
    final prefs = await SharedPreferences.getInstance();

    final json = prefs.getString(_forecastKey);

    if (json == null) return [];

    final List data = jsonDecode(json);

    return data.map((e) => ForecastModel.fromCache(e)).toList();
  }

  Future<void> clearCache() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(_weatherKey);
    await prefs.remove(_forecastKey);
  }
}
