class Constants {
  static const String apiKey = '2a036af6f09ff6ef1c0f63fc0ffb0177';
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5';
  static const String units = 'metric';

  static String iconUrl(String iconCode) =>
      'http://openweathermap.org/img/wn/$iconCode@2x.png';
}
