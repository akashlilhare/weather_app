import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../app/app_colors.dart';

class WeatherHeader extends StatelessWidget {
  final String city;
  final String country;
  final VoidCallback onSearch;

  const WeatherHeader({
    super.key,
    required this.city,
    required this.country,
    required this.onSearch,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 38),
        Spacer(),

        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              '$city, $country',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w500,
                fontSize: 18,
                color: AppColors.textPrimary,
              ),
            ),

            Text(
              formatDate(),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
                fontSize: 14,
              ),
            ),
          ],
        ),
        Spacer(),

        IconButton(onPressed: onSearch, icon: const Icon(Icons.search_rounded)),
      ],
    );
  }

  String formatDate() {
    return DateFormat('MMMM d, yyyy').format(DateTime.now());
  }
}
