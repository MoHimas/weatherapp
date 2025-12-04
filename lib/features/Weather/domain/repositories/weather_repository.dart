import '../entities/weather_entity.dart';

abstract class WeatherRepository {
  Future<WeatherEntity> getCurrentWeather(String cityName);
  Future<List<WeatherEntity>> getForecast(String cityName);
}
