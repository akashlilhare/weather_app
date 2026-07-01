import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class WeatherIcon extends StatelessWidget {
  const WeatherIcon({super.key, required this.iconUrl, this.size = 120});

  final String iconUrl;
  final double size;

  @override
  Widget build(BuildContext context) {


    return CachedNetworkImage(
      imageUrl: iconUrl,
      width: size,
      height: size,
      fit: BoxFit.contain,
      fadeInDuration: const Duration(milliseconds: 300),

      errorWidget: (context, url, error) => SizedBox(
        width: size,
        height: size,
        child: const Icon(Icons.cloud_off, size: 50),
      ),
    );
  }
}
