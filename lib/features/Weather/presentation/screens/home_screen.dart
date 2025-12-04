import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../provider/weather_provider.dart';
import '../widgets/weather_card.dart';
import '../../../../core/routes/app_routes.dart';

class HomeScreen extends StatelessWidget {
  final TextEditingController _controller = TextEditingController();

  HomeScreen({super.key});

  // Dummy function to simulate getting device location and fetching weather
  void _fetchLocationWeather(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Simulating location fetch for Colombo...')),
    );
    context.read<WeatherProvider>().fetchWeather('Colombo');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AtmoTrack'),
        actions: [
          IconButton(
            icon: const Icon(Icons.tune),
            tooltip: 'Filter by Region',
            onPressed: () =>
                Navigator.pushNamed(context, AppRoutes.regionFilter),
          ),
          IconButton(
            icon: const Icon(Icons.favorite),
            tooltip: 'Favorite Cities',
            onPressed: () => Navigator.pushNamed(context, AppRoutes.favorites),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: 'Enter city name (e.g. London)',
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.search),
                        onPressed: () {
                          if (_controller.text.isNotEmpty) {
                            context.read<WeatherProvider>().fetchWeather(
                              _controller.text,
                            );
                          }
                        },
                      ),
                      border: const OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(
                    Icons.my_location,
                    size: 30,
                    color: Colors.deepPurple,
                  ),
                  tooltip: 'Current Location',
                  onPressed: () => _fetchLocationWeather(context),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Consumer<WeatherProvider>(
                builder: (context, provider, child) {
                  if (provider.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (provider.errorMessage != null) {
                    // Check for simulated weather alerts
                    if (provider.hasActiveAlerts) {
                      return _AlertBox(
                        message:
                            'Severe weather alert for ${provider.currentCity ?? 'the area'}!',
                      );
                    }
                    return Center(child: Text(provider.errorMessage!));
                  }

                  if (provider.currentWeather == null) {
                    return const Center(
                      child: Text('Search for a city or use location to start'),
                    );
                  }

                  return Column(
                    children: [
                      WeatherCard(
                        weather: provider.currentWeather!,
                        onTap: () {
                          Navigator.pushNamed(context, AppRoutes.details);
                        },
                      ).animate().slideX(duration: 500.ms),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        icon: const Icon(Icons.calendar_today),
                        label: const Text('View 5-Day Forecast'),
                        onPressed: () {
                          Navigator.pushNamed(context, AppRoutes.forecast);
                        },
                      ),
                    ],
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

class _AlertBox extends StatelessWidget {
  final String message;
  const _AlertBox({required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.red.withOpacity(0.1),
        border: Border.all(color: Colors.red),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
      ),
    );
  }
}
