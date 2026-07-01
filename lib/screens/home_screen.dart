import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../enums/weather_status.dart';
import '../providers/weather_provider.dart';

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
      appBar: AppBar(
        title: const Text('Weather'),
        centerTitle: true,
      ),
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
                    WeatherSearchBar(
                      onSearch: provider.searchCity,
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

                    // We'll replace this next
                    const Center(
                      child: Text(
                        'Forecast Coming Soon',
                      ),
                    ),
                  ],
                ),
              );
          }
        },
      ),
    );
  }
}