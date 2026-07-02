import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/screens/search_screen/widget/city_suggestion_tile.dart';

import '../../providers/weather_provider.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  static const routeName = '/search';

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  final List<Map<String, String>> _popularCities = const [
    {'city': 'London', 'country': 'United Kingdom'},
    {'city': 'New York', 'country': 'United States'},
    {'city': 'Dubai', 'country': 'United Arab Emirates'},
    {'city': 'Paris', 'country': 'France'},
    {'city': 'Tokyo', 'country': 'Japan'},
    {'city': 'Mumbai', 'country': 'India'},
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _search(String city) async {
    if (city.trim().isEmpty) return;

    await context.read<WeatherProvider>().searchCity(city.trim());

    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search City')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Form(
              key: _formKey,
              child: TextFormField(
                controller: _controller,
                autofocus: true,
                textInputAction: TextInputAction.search,

                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                  hintText: 'Enter city name',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.arrow_forward),
                    onPressed: () => _search(_controller.text),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a city';
                  }

                  return null;
                },
                onFieldSubmitted: _search,
              ),
            ),

            const SizedBox(height: 22),

            Text(
              'Popular Cities',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w500,
                fontSize: 15,
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: _popularCities.length,
                itemBuilder: (context, index) {
                  final city = _popularCities[index];

                  return CitySuggestionTile(
                    city: city['city']!,
                    country: city['country']!,
                    onTap: () => _search(city['city']!),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
