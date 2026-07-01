import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/screens/home_screen/widgets/current_weather.dart';
import 'package:weather_app/screens/home_screen/widgets/forecast_card.dart';
import 'package:weather_app/screens/home_screen/widgets/loading_widget.dart';
import 'package:weather_app/screens/home_screen/widgets/stat_card.dart';
import 'package:weather_app/screens/home_screen/widgets/weather_header.dart';
import 'package:weather_app/screens/home_screen/widgets/weather_stats.dart';
import 'package:weather_app/screens/home_screen/widgets/weekly_forecast.dart';
import 'package:weather_app/screens/search_screen/search_screen.dart';

import '../../enums/weather_status.dart';
import '../../providers/weather_provider.dart';
import 'widgets/error_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const routeName = '/';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<WeatherProvider>().loadWeather();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Consumer<WeatherProvider>(
          builder: (context, provider, child) {
            switch (provider.status) {
              case WeatherStatus.initial:
              case WeatherStatus.loading:
                return const LoadingWidget();

              case WeatherStatus.error:
                return AppErrorWidget(
                  message: provider.errorMessage,
                  onRetry: provider.retry,
                );

              case WeatherStatus.success:
                return RefreshIndicator(
                  onRefresh: provider.retry,
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      WeatherHeader(
                        city: provider.weather?.cityName ?? '',
                        country: provider.weather?.country ?? '',
                        onSearch: () {
                          Navigator.pushNamed(context, SearchScreen.routeName);
                        },
                      ),

                      const SizedBox(height: 20),

                      CurrentWeather(weather: provider.weather!),

                      WeatherStats(weather: provider.weather!),
                      const SizedBox(height: 20),

                      const Text(
                        'Forecast',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 12),
                      WeeklyForecast(forecasts: provider.forecast),
                    ],
                  ),
                );
            }
          },
        ),
      ),
    );
  }
}
