import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/screens/home_screen/widgets/forecast_card.dart';
import 'package:weather_app/screens/home_screen/widgets/loading_widget.dart';
import 'package:weather_app/screens/search_screen/search_screen.dart';

import '../../enums/weather_status.dart';
import '../../providers/weather_provider.dart';
import 'widgets/error_widget.dart';

import 'widgets/weather_card.dart';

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
      appBar: AppBar(title: const Text('Weather'), centerTitle: true),
      body: Consumer<WeatherProvider>(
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
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            provider.selectedCity,
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              SearchScreen.routeName,
                            );
                          },
                          icon: const Icon(Icons.search),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    WeatherCard(
                      weather: provider.weather!,
                      isFromCache: provider.isFromCache,
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      'Forecast',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    ForecastCard(forecast: provider.forecast),
                  ],
                ),
              );
          }
        },
      ),
    );
  }
}
