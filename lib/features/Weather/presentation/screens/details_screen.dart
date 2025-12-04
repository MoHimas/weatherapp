import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../provider/weather_provider.dart';
import '../../utils/constants.dart';
import '../../../../core/routes/app_routes.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();
    final weather = provider.currentWeather;

    if (weather == null) return const Scaffold();

    final isFav = provider.isFavorite(weather.cityName);

    return Scaffold(
      appBar: AppBar(
        title: Text('${weather.cityName} Details'),
        actions: [
          IconButton(
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: Colors.red,
            ),
            onPressed: () => provider.toggleFavorite(weather.cityName),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Header Info
            Center(
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Image.network(Constants.iconUrl(weather.iconCode)),
                  ),
                  Text(
                    '${weather.temperature}°C',
                    style: const TextStyle(fontSize: 60),
                  ),
                  Text(
                    weather.description,
                    style: const TextStyle(fontSize: 24, color: Colors.grey),
                  ),
                ],
              ),
            ).animate().fadeIn(),

            const SizedBox(height: 30),

            // Grid Stats
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              childAspectRatio: 2.5,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: [
                _buildStat(
                  'Humidity',
                  '${weather.humidity}%',
                  Icons.water_drop,
                ),
                _buildStat('Wind', '${weather.windSpeed} m/s', Icons.air),
                _buildStat(
                  'Min Temp',
                  '${weather.tempMin}°',
                  Icons.arrow_downward,
                ),
                _buildStat(
                  'Max Temp',
                  '${weather.tempMax}°',
                  Icons.arrow_upward,
                ),
              ],
            ).animate().slideY(begin: 0.2, duration: 600.ms),

            const SizedBox(height: 30),

            // Forecast Navigation
            ElevatedButton.icon(
              icon: const Icon(Icons.timeline),
              label: const Text('View Hourly/Daily Forecast'),
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.forecast);
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 45),
              ),
            ).animate().scale(delay: 100.ms),

            const SizedBox(height: 30),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Temperature Trend (Next 24h)",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 20),

            // Chart Section
            SizedBox(
              height: 260,
              child: provider.rawForecast.isEmpty
                  ? const Center(child: Text("No forecast data"))
                  : LineChart(
                      LineChartData(
                        gridData: const FlGridData(show: false),
                        titlesData: const FlTitlesData(
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 40,
                              interval: 3,
                            ),
                          ),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          rightTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          topTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                        ),
                        borderData: FlBorderData(show: false),
                        lineBarsData: [
                          LineChartBarData(
                            // Use rawForecast
                            spots: provider.rawForecast
                                .take(8)
                                .toList()
                                .asMap()
                                .entries
                                .map((e) {
                                  return FlSpot(
                                    e.key.toDouble(),
                                    e.value.temperature,
                                  );
                                })
                                .toList(),
                            isCurved: true,
                            color: Colors.deepPurple,
                            barWidth: 4,
                            belowBarData: BarAreaData(
                              show: true,
                              color: Colors.deepPurple.withOpacity(0.2),
                            ),
                            dotData: const FlDotData(show: false),
                          ),
                        ],
                      ),
                    ),
            ).animate().scale(delay: 300.ms),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.deepPurple),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
