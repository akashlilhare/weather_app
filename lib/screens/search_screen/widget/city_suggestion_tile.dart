import 'package:flutter/material.dart';

import '../../../app/app_colors.dart';

class CitySuggestionTile extends StatelessWidget {
  const CitySuggestionTile({
    super.key,
    required this.city,
    required this.country,
    required this.onTap,
  });

  final String city;
  final String country;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: Colors.transparent,
          child: Icon(
            Icons.location_on_outlined,
            color: AppColors.textSecondary,
          ),
        ),
        title: Text(
          city,
          style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 15),
        ),
        subtitle: Text(country),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}
