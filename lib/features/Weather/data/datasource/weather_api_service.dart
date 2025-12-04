import '../../../../core/network/api_client.dart';
import '../../utils/constants.dart';
import '../models/weather_model.dart';

class WeatherApiService {
  final ApiClient apiClient;

  WeatherApiService({required this.apiClient});

  Future<WeatherModel> getCurrentWeather(String city) async {
    final url =
        '${Constants.baseUrl}/weather?q=$city&appid=${Constants.apiKey}&units=${Constants.units}';

    final data = await apiClient.get(url);
    return WeatherModel.fromJson(data);
  }

  Future<List<WeatherModel>> getForecast(String city) async {
    final url =
        '${Constants.baseUrl}/forecast?q=$city&appid=${Constants.apiKey}&units=${Constants.units}';

    final data = await apiClient.get(url);
    final List list = data['list'];
    return list.map((e) => WeatherModel.fromJson(e)).toList();
  }
}
