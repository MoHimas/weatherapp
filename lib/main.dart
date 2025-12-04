import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'core/routes/app_routes.dart';
import 'core/network/api_client.dart';
import 'features/weather/data/datasource/weather_api_service.dart';
import 'features/weather/data/repository/weather_repository_impl.dart';
import 'features/weather/domain/usecases/get_current_weather.dart';
import 'features/weather/domain/usecases/get_forecast_weather.dart';
import 'features/weather/presentation/provider/weather_provider.dart';
import 'features/weather/presentation/screens/splash_screen.dart';
import 'features/weather/presentation/screens/home_screen.dart';
import 'features/weather/presentation/screens/details_screen.dart';
import 'features/weather/presentation/screens/forecast_screen.dart';
import 'features/weather/presentation/screens/favorites_screen.dart';
import 'features/weather/presentation/screens/region_filter_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final apiClient = ApiClient();
    final apiService = WeatherApiService(apiClient: apiClient);
    final repository = WeatherRepositoryImpl(apiService);

    final getCurrentWeather = GetCurrentWeather(repository);
    final getForecastWeather = GetForecastWeather(repository);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => WeatherProvider(
            getCurrentWeather: getCurrentWeather,
            getForecastWeather: getForecastWeather,
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Clean Weather App',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        initialRoute: AppRoutes.splash,
        routes: {
          AppRoutes.splash: (context) => const SplashScreen(),
          AppRoutes.home: (context) => HomeScreen(),
          AppRoutes.details: (context) => const DetailsScreen(),
          AppRoutes.favorites: (context) => const FavoritesScreen(),
          AppRoutes.forecast: (context) => const ForecastScreen(),
          AppRoutes.regionFilter: (context) => const RegionFilterScreen(),
        },
      ),
    );
  }
}
