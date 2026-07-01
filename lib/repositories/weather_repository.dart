import '../models/forecast_model.dart';
import '../models/weather_model.dart';
import '../models/weather_response.dart';
import '../services/api_exception.dart';
import '../services/api_services.dart';
import '../services/cache_service.dart';

class WeatherRepository {
  final ApiService apiService;
  final CacheService cacheService;

  WeatherRepository({required this.apiService, required this.cacheService});

  Future<WeatherResponse> getWeatherData(String city) async {
    try {
      final weather = await apiService.getCurrentWeather(city);
      final forecast = await apiService.getForecast(city);

      await cacheService.cacheWeather(weather);
      await cacheService.cacheForecast(forecast);

      return WeatherResponse(
        weather: weather,
        forecast: forecast,
        isFromCache: false,
      );
    } on ApiException {
      final cachedWeather = await cacheService.getCachedWeather();
      final cachedForecast = await cacheService.getCachedForecast();

      if (cachedWeather != null && cachedForecast.isNotEmpty) {
        return WeatherResponse(
          weather: cachedWeather,
          forecast: cachedForecast,
          isFromCache: true,
        );
      }

      rethrow;
    }
  }
}
