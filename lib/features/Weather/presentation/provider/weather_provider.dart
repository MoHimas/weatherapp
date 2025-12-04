import 'package:flutter/material.dart';
import '../../domain/entities/weather_entity.dart';
import '../../domain/usecases/get_current_weather.dart';
import '../../domain/usecases/get_forecast_weather.dart';
import '../../../../core/error/failure.dart';

typedef DailyForecast = Map<String, List<WeatherEntity>>;

class WeatherProvider extends ChangeNotifier {
  final GetCurrentWeather _getCurrentWeather;
  final GetForecastWeather _getForecastWeather;

  WeatherProvider({
    required GetCurrentWeather getCurrentWeather,
    required GetForecastWeather getForecastWeather,
  }) : _getCurrentWeather = getCurrentWeather,
       _getForecastWeather = getForecastWeather;

  WeatherEntity? currentWeather;
  List<WeatherEntity> rawForecast = [];
  DailyForecast dailyForecast = {};
  bool isLoading = false;
  String? errorMessage;

  List<String> favoriteCities = ['London', 'New York', 'Tokyo'];
  String? currentCity;

  // Simulated state for filter/alerts
  String selectedRegionFilter = 'All';
  bool hasActiveAlerts = false;

  Future<void> fetchWeather(String identifier, {bool isCityName = true}) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      late WeatherEntity current;
      late List<WeatherEntity> raw;

      if (!isCityName && identifier.contains(',')) {
        // Here we simulate fetching by coordinates, but for simplicity
        // We'll proceed by assuming a default city for now if location is used.
        current = await _getCurrentWeather.call('Colombo');
        raw = await _getForecastWeather.call('Colombo');
      } else {
        current = await _getCurrentWeather.call(identifier);
        raw = await _getForecastWeather.call(identifier);
      }

      currentWeather = current;
      currentCity = current.cityName;
      rawForecast = raw;
      _groupForecastByDay(raw);
    } catch (e) {
      errorMessage = e is Failure ? e.message : e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void _groupForecastByDay(List<WeatherEntity> forecast) {
    dailyForecast = {};
    for (var item in forecast) {
      final dateKey = item.date.toIso8601String().substring(0, 10);
      if (!dailyForecast.containsKey(dateKey)) {
        dailyForecast[dateKey] = [];
      }
      dailyForecast[dateKey]!.add(item);
    }
  }

  void toggleFavorite(String city) {
    if (favoriteCities.contains(city)) {
      favoriteCities.remove(city);
    } else {
      favoriteCities.add(city);
    }
    notifyListeners();
  }

  bool isFavorite(String city) {
    return favoriteCities.contains(city);
  }

  void setRegionFilter(String region) {
    selectedRegionFilter = region;
    // filtered by the selected region.
    notifyListeners();
  }
}
