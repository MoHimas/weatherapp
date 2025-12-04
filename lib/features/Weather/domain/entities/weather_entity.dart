class WeatherEntity {
  final int id;
  final String cityName;
  final String main;
  final String description;
  final double temperature;
  final double tempMin;
  final double tempMax;
  final double humidity;
  final double windSpeed;
  final String iconCode;
  final DateTime date;

  WeatherEntity({
    required this.id,
    required this.cityName,
    required this.main,
    required this.description,
    required this.temperature,
    required this.tempMin,
    required this.tempMax,
    required this.humidity,
    required this.windSpeed,
    required this.iconCode,
    required this.date,
  });
}
