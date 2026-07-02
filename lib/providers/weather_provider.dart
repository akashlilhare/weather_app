import 'package:flutter/material.dart';

import '../enums/weather_status.dart';
import '../models/daily_forecast_model.dart';
import '../models/forecast_model.dart';
import '../models/weather_model.dart';
import '../repositories/weather_repository.dart';
import '../services/api_exception.dart';

class WeatherProvider extends ChangeNotifier {
  WeatherProvider(this._repository);

  final WeatherRepository _repository;

  WeatherStatus _status = WeatherStatus.initial;
  WeatherModel? _weather;
  List<DailyForecastModel> _forecast = [];
  String _errorMessage = '';
  bool _isFromCache = false;
  String _selectedCity = 'London';
  String? _message;

  // Getters

  WeatherStatus get status => _status;

  String? get message => _message;

  WeatherModel? get weather => _weather;

  List<DailyForecastModel> get forecast => _forecast;

  String get errorMessage => _errorMessage;

  bool get isFromCache => _isFromCache;

  String get selectedCity => _selectedCity;

  Future<void> loadWeather([String? city]) async {
    _status = WeatherStatus.loading;
    _errorMessage = '';
    _message = null;

    notifyListeners();

    try {
      final response = await _repository.getWeatherData(city ?? _selectedCity);

      _weather = response.weather;
      _forecast = response.forecast;
      _isFromCache = response.isFromCache;

      _selectedCity = city ?? _selectedCity;

      if (response.isFromCache) {
        _message = 'No Internet found';
      }

      _status = WeatherStatus.success;
    } on ApiException catch (e) {
      // Invalid city
      if (e.statusCode == 404) {
        _message = 'City not found';

        // Keep showing previous weather instead of an error page
        if (_weather != null) {
          _status = WeatherStatus.success;
        } else {
          _status = WeatherStatus.error;
          _errorMessage = e.message;
        }
      } else if (e.statusCode == null) {
        // No internet and no cache
        _status = WeatherStatus.error;
        _errorMessage = e.message;
      } else {
        // Other API errors
        _status = WeatherStatus.error;
        _errorMessage = e.message;
      }
    } catch (_) {
      _status = WeatherStatus.error;
      _errorMessage = 'Something went wrong';
    }

    notifyListeners();
  }

  Future<void> searchCity(String city) async {
    if (city.trim().isEmpty) return;

    await loadWeather(city.trim());
  }

  Future<void> retry() async {
    await loadWeather(_selectedCity);
  }

  void clearMessage() {
    _message = null;
  }
}
