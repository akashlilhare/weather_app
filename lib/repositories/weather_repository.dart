import '../models/forcast_model.dart';
import '../models/weather_model.dart';
import '../services/api_exception.dart';
import '../services/api_services.dart';
import '../services/cache_service.dart';

class WeatherRepository {
  final ApiService apiService;
  final CacheService cacheService;

  WeatherRepository({
    required this.apiService,
    required this.cacheService,
  });

  /// Current Weather
  Future<WeatherModel> getCurrentWeather(String city) async {
    try {
      final weather = await apiService.getCurrentWeather(city);

      await cacheService.cacheWeather(weather);

      return weather;
    } on ApiException {
      final cachedWeather = await cacheService.getCachedWeather();

      if (cachedWeather != null) {
        return cachedWeather;
      }

      rethrow;
    }
  }

  /// Forecast
  Future<List<ForecastModel>> getForecast(String city) async {
    try {
      final forecast = await apiService.getForecast(city);

      await cacheService.cacheForecast(forecast);

      return forecast;
    } on ApiException {
      final cachedForecast = await cacheService.getCachedForecast();

      if (cachedForecast.isNotEmpty) {
        return cachedForecast;
      }

      rethrow;
    }
  }

  /// Refresh weather + forecast together
  Future<(WeatherModel, List<ForecastModel>)> getWeatherData(
      String city,
      ) async {
    final weather = await getCurrentWeather(city);
    final forecast = await getForecast(city);

    return (weather, forecast);
  }
}