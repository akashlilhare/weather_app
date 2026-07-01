
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../models/forecast_model.dart';

class ForecastCard extends StatelessWidget {
  final List<ForecastModel> forecast;

  const ForecastCard({
    super.key,
    required this.forecast,
  });

  @override
  Widget build(BuildContext context) {
    if (forecast.isEmpty) {
      return const Center(
        child: Text('No forecast available'),
      );
    }

    return SizedBox(
      height: 165,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: forecast.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final item = forecast[index];

          return Container(
            width: 110,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  DateFormat('EEE').format(item.dateTime),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Image.network(
                  item.iconUrl,
                  width: 50,
                  height: 50,
                ),

                Text(
                  '${item.temperature.round()}°C',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                Text(
                  DateFormat('hh a').format(item.dateTime),
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}