import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/screens/search_screen/search_screen.dart';
import 'package:weather_app/services/api_services.dart';

import '../providers/weather_provider.dart';
import '../repositories/weather_repository.dart';
import '../screens/home_screen/home_screen.dart';
import '../services/cache_service.dart';

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => WeatherProvider(
        WeatherRepository(
          apiService: ApiService(),
          cacheService: CacheService(),
        ),
      ),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Weather App',
        theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
        routes: {
          HomeScreen.routeName: (_) => const HomeScreen(),
          SearchScreen.routeName: (_) => const SearchScreen(),
        },
      ),
    );
  }
}
