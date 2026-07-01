import 'package:flutter/material.dart';

import '../../../models/weather_model.dart';

class WeatherCard extends StatelessWidget {
  final WeatherModel weather;
  final bool isFromCache;

  const WeatherCard({
    super.key,
    required this.weather,
    required this.isFromCache,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            if (isFromCache)
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 20),
                padding: const EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.orange.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.wifi_off,
                      color: Colors.orange,
                      size: 18,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Offline • Showing last cached weather',
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            /// City
            Row(
              children: [
                const Icon(Icons.location_on),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    '${weather.cityName}, ${weather.country}',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            /// Icon
            Image.network(
              weather.iconUrl,
              width: 90,
              height: 90,
            ),

            const SizedBox(height: 8),

            /// Temperature
            Text(
              '${weather.temperature.round()}°C',
              style: theme.textTheme.displayMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              weather.description,
              style: theme.textTheme.titleMedium,
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'H: ${weather.tempMax.round()}°',
                ),
                const SizedBox(width: 20),
                Text(
                  'L: ${weather.tempMin.round()}°',
                ),
              ],
            ),

            const Divider(height: 36),

            Row(
              children: [
                Expanded(
                  child: _InfoTile(
                    icon: Icons.water_drop,
                    title: 'Humidity',
                    value: '${weather.humidity}%',
                  ),
                ),
                Expanded(
                  child: _InfoTile(
                    icon: Icons.air,
                    title: 'Wind',
                    value: '${weather.windSpeed} m/s',
                  ),
                ),
                Expanded(
                  child: _InfoTile(
                    icon: Icons.speed,
                    title: 'Pressure',
                    value: '${weather.pressure} hPa',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InfoTile({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon),

        const SizedBox(height: 8),

        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          title,
          style: const TextStyle(
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}