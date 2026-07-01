import 'daily_forecast_model.dart';
import 'weather_model.dart';

class WeatherResponse {
  final WeatherModel weather;
  final List<DailyForecastModel> forecast;
  final bool isFromCache;

  const WeatherResponse({
    required this.weather,
    required this.forecast,
    required this.isFromCache,
  });
}
