import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/services/api_services.dart';

import 'app/app.dart';
import 'providers/weather_provider.dart';
import 'repositories/weather_repository.dart';
import 'services/cache_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: ".env");

  final repository = WeatherRepository(
    apiService: ApiService(),
    cacheService: CacheService(),
  );

  runApp(
    ChangeNotifierProvider(
      create: (_) => WeatherProvider(repository),
      child: const WeatherApp(),
    ),
  );
}
