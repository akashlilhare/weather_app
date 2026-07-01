

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/screens/home_screen/widgets/weather_icon.dart';

import '../../../app/app_colors.dart';
import '../../../models/daily_forecast_model.dart';

class WeeklyForecast extends StatelessWidget {
  const WeeklyForecast({
    super.key,
    required this.forecasts,
  });

  final List<DailyForecastModel> forecasts;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Next 5 Days',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 16),

        ...forecasts.map(
              (forecast) => _ForecastRow(
            forecast: forecast,
          ),
        ),
      ],
    );
  }
}

class _ForecastRow extends StatelessWidget {
  const _ForecastRow({
    required this.forecast,
  });

  final DailyForecastModel forecast;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 90,
            child: Text(
              DateFormat('EEEE').format(forecast.date),
              style: theme.textTheme.titleMedium,
            ),
          ),

          WeatherIcon(
            iconUrl: forecast.icon,
            size: 42,
          ),

          const Spacer(),

          Text(
            '${forecast.maxTemp.round()}°',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(width: 8),

          Text(
            '${forecast.minTemp.round()}°',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}