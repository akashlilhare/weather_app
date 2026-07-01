import 'package:flutter/material.dart';
import 'package:weather_app/screens/home_screen/widgets/weather_icon.dart';

import '../../../app/app_colors.dart';
import '../../../models/weather_model.dart';

class CurrentWeather extends StatelessWidget {
  const CurrentWeather({
    super.key,
    required this.weather,
  });

  final WeatherModel weather;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        // Weather Icon
        WeatherIcon(
          iconUrl: weather.iconUrl,
          size: 110,
        ),

        const SizedBox(height: 8),

        // Temperature
        Text(
          '${weather.temperature.round()}°',
          style: theme.textTheme.displayLarge?.copyWith(
            fontSize: 72,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
            height: 1,
          ),
        ),

        const SizedBox(height: 8),

        // Condition
        Text(
          _capitalize(weather.description),
          style: theme.textTheme.titleLarge?.copyWith(
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  String _capitalize(String text) {
    return text
        .split(' ')
        .map(
          (e) => e.isEmpty
          ? e
          : '${e[0].toUpperCase()}${e.substring(1)}',
    )
        .join(' ');
  }
}