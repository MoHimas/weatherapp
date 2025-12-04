import '../entities/weather_entity.dart';
import '../repositories/weather_repository.dart';

class GetForecastWeather {
  final WeatherRepository repository;

  GetForecastWeather(this.repository);

  Future<List<WeatherEntity>> call(String cityName) {
    return repository.getForecast(cityName);
  }
}
