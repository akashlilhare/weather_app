import 'package:flutter/material.dart';

import '../../../models/weather_model.dart';
import 'stat_card.dart';

class WeatherStats extends StatelessWidget {
  const WeatherStats({super.key, required this.weather});

  final WeatherModel weather;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 2.2,
      children: [
        StatCard(
          title: "Wind",
          value: "${weather.windSpeed} m/s",
          icon: Icons.air,
        ),
        StatCard(
          title: "Pressure",
          value: "${weather.pressure} hPa",
          icon: Icons.speed,
        ),
        StatCard(
          title: "Feels Like",
          value: "${weather.feelsLike.round()}°",
          icon: Icons.thermostat_outlined,
        ),
        StatCard(
          title: "Humidity",
          value: "${weather.humidity}%",
          icon: Icons.water_drop_outlined,
        ),
      ],
    );
  }
}
