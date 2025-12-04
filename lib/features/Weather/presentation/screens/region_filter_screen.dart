import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/weather_provider.dart';
import 'region_cities_screen.dart';

class RegionFilterScreen extends StatelessWidget {
  const RegionFilterScreen({super.key});

  final List<String> regions = const [
    'All',
    'Europe',
    'Asia',
    'North America',
    'South America',
    'Africa',
    'Australia',
  ];

  // Map defining major cities for each region
  final Map<String, List<String>> regionCities = const {
    'Europe': ['London', 'Paris', 'Berlin', 'Rome', 'Madrid'],
    'Asia': ['Tokyo', 'Shanghai', 'New Delhi', 'Dubai', 'Seoul'],
    'North America': [
      'New York',
      'Los Angeles',
      'Toronto',
      'Mexico City',
      'Chicago',
    ],
    'South America': ['Rio de Janeiro', 'Buenos Aires', 'Lima', 'Santiago'],
    'Africa': ['Cairo', 'Lagos', 'Johannesburg', 'Nairobi'],
    'Australia': ['Sydney', 'Auckland', 'Melbourne'],
    'All': ['London', 'Tokyo', 'New York', 'Rio de Janeiro', 'Cairo', 'Sydney'],
  };

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Filter by Region')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Region Selection List ---
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'Select Region:',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            ...regions.map((region) {
              return ListTile(
                title: Text(region),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  provider.setRegionFilter(region);
                  final cities = regionCities[region] ?? [];
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => RegionCitiesScreen(
                        regionName: region,
                        cities: cities,
                      ),
                    ),
                  );
                },
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}
