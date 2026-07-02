import '../models/daily_forecast_model.dart';
import '../models/forecast_model.dart';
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
      final rawForecast = await apiService.getForecast(city);

      final forecast = _groupForecast(rawForecast);

      await cacheService.cacheWeather(weather);
      await cacheService.cacheForecast(forecast);

      return WeatherResponse(
        weather: weather,
        forecast: forecast,
        isFromCache: false,
      );
    } on ApiException catch (e) {
      final cachedWeather = await cacheService.getCachedWeather();
      final cachedForecast = await cacheService.getCachedForecast();

      if (e.statusCode == null) {
        final cachedWeather = await cacheService.getCachedWeather();
        final cachedForecast = await cacheService.getCachedForecast();

        if (cachedWeather != null && cachedForecast.isNotEmpty) {
          return WeatherResponse(
            weather: cachedWeather,
            forecast: cachedForecast,
            isFromCache: true,
          );
        }
      }

      rethrow;
    }
  }

  List<DailyForecastModel> _groupForecast(List<ForecastModel> forecasts) {
    final Map<String, List<ForecastModel>> grouped = {};

    for (final forecast in forecasts) {
      final key =
          '${forecast.dateTime.year}-${forecast.dateTime.month}-${forecast.dateTime.day}';

      grouped.putIfAbsent(key, () => []);

      grouped[key]!.add(forecast);
    }

    final List<DailyForecastModel> dailyForecast = [];

    for (final entries in grouped.values) {
      double minTemp = entries.first.temperature;
      double maxTemp = entries.first.temperature;

      ForecastModel representative = entries.first;

      for (final item in entries) {
        if (item.temperature < minTemp) {
          minTemp = item.temperature;
        }

        if (item.temperature > maxTemp) {
          maxTemp = item.temperature;
        }

        /// Prefer the 12 PM forecast if available
        if (item.dateTime.hour == 12) {
          representative = item;
        }
      }

      dailyForecast.add(
        DailyForecastModel(
          date: representative.dateTime,
          minTemp: minTemp,
          maxTemp: maxTemp,
          icon: representative.icon,
          condition: representative.condition,
        ),
      );
    }

    return dailyForecast.take(5).toList();
  }
}
