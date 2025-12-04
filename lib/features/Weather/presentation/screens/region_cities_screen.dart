import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/weather_provider.dart';
import '../../../../core/routes/app_routes.dart';

class RegionCitiesScreen extends StatelessWidget {
  final String regionName;
  final List<String> cities;

  const RegionCitiesScreen({
    super.key,
    required this.regionName,
    required this.cities,
  });

  @override
  Widget build(BuildContext context) {
    final provider = context.read<WeatherProvider>();

    return Scaffold(
      appBar: AppBar(title: Text('$regionName Cities')),
      body: cities.isEmpty
          ? const Center(child: Text('No major cities listed for this region.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: cities.length,
              itemBuilder: (context, index) {
                final city = cities[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      leading: const Icon(
                        Icons.location_city,
                        color: Colors.deepPurple,
                        size: 30,
                      ),
                      title: Text(
                        city,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        'Tap to view current weather and 5-day forecast.',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      trailing: const Icon(Icons.arrow_forward),
                      onTap: () {
                        provider.fetchWeather(city).then((_) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Displaying weather for $city.'),
                            ),
                          );
                          Navigator.popUntil(
                            context,
                            ModalRoute.withName(AppRoutes.home),
                          );
                        });
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
