import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../provider/weather_provider.dart';
import '../../utils/constants.dart';

class ForecastScreen extends StatelessWidget {
  const ForecastScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();
    final dailyForecast = provider.dailyForecast;

    return Scaffold(
      appBar: AppBar(
        title: Text('5-Day Forecast for ${provider.currentCity ?? '...'}'),
      ),
      body: dailyForecast.isEmpty
          ? const Center(child: Text('No detailed forecast data available'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: dailyForecast.keys.length,
              itemBuilder: (context, index) {
                final dateKey = dailyForecast.keys.elementAt(index);
                final dayForecasts = dailyForecast[dateKey]!;

                final dayName = DateFormat(
                  'EEEE, MMM d',
                ).format(dayForecasts.first.date);

                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 16),
                  child: ExpansionTile(
                    initiallyExpanded: index == 0,
                    title: Text(
                      dayName,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    children: dayForecasts.map((item) {
                      return ListTile(
                        leading: Container(
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.25),
                                blurRadius: 8,
                                offset: const Offset(2, 3),
                              ),
                            ],
                          ),
                          child: Image.network(
                            Constants.iconUrl(item.iconCode),
                            width: 50,
                            errorBuilder: (context, error, stackTrace) =>
                                const Icon(Icons.error),
                          ),
                        ),
                        title: Text(DateFormat('h:mm a').format(item.date)),
                        subtitle: Text(item.description),
                        trailing: Text(
                          '${item.temperature.toStringAsFixed(1)}°C',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.deepPurple,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                );
              },
            ),
    );
  }
}
