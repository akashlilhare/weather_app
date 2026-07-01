import 'package:avatar_glow/avatar_glow.dart';
import 'package:flutter/material.dart';
import 'package:weather_app/screens/home_screen/widgets/weather_icon.dart';

import '../../../app/app_colors.dart';
import '../../../models/weather_model.dart';

class CurrentWeather extends StatelessWidget {
  const CurrentWeather({super.key, required this.weather});

  final WeatherModel weather;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Stack(
      alignment: Alignment.center,

      children: [
        Container(
          width: 220,
          height: 220,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              radius: .8,
              tileMode: TileMode.mirror,
              colors: [

                Colors.white,
                Colors.amber.shade50,

              ],
              stops: [0.1, 0.8],
            ),
          ),
        ),
        Column(
          children: [
            // Weather Icon
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
              child: WeatherIcon(iconUrl: weather.iconUrl, size: 60),
            ),

            const SizedBox(height: 10),
            // Temperature
            Text(
              '${weather.temperature.round()}°',
              style: theme.textTheme.displayLarge?.copyWith(
                fontSize: 52,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
                height: 0.8,
                letterSpacing: -1.2,
              ),
            ),

            const SizedBox(height: 10),

            // Condition
            Text(
              _capitalize(weather.description),
              style: theme.textTheme.titleLarge?.copyWith(
                color: AppColors.textSecondary,

                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ],
    );
  }

  String _capitalize(String text) {
    return text
        .split(' ')
        .map((e) => e.isEmpty ? e : '${e[0].toUpperCase()}${e.substring(1)}')
        .join(' ');
  }
}
