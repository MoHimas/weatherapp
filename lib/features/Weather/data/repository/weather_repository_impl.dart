import '../../domain/entities/weather_entity.dart';
import '../../domain/repositories/weather_repository.dart';
import '../datasource/weather_api_service.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherApiService apiService;

  WeatherRepositoryImpl(this.apiService);

  @override
  Future<WeatherEntity> getCurrentWeather(String cityName) async {
    return await apiService.getCurrentWeather(cityName);
  }

  @override
  Future<List<WeatherEntity>> getForecast(String cityName) async {
    return await apiService.getForecast(cityName);
  }
}
