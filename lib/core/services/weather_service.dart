import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final weatherServiceProvider = Provider<WeatherService>((ref) {
  return WeatherService(Dio());
});

class WeatherSnapshot {
  const WeatherSnapshot({
    required this.weather,
    required this.temperature,
    required this.description,
  });

  final String weather;
  final double temperature;
  final String description;
}

class WeatherService {
  WeatherService(this._dio);

  final Dio _dio;

  Future<WeatherSnapshot> fetchCurrent({
    required double latitude,
    required double longitude,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      'https://api.open-meteo.com/v1/forecast',
      queryParameters: {
        'latitude': latitude,
        'longitude': longitude,
        'current': 'temperature_2m,weather_code',
        'timezone': 'auto',
      },
    );
    final current =
        response.data?['current'] as Map<String, dynamic>? ?? const {};
    final temperature = (current['temperature_2m'] as num?)?.toDouble() ?? 20;
    final code = (current['weather_code'] as num?)?.toInt() ?? 0;
    final weather = _mapWeather(code, temperature);
    return WeatherSnapshot(
      weather: weather,
      temperature: temperature,
      description: '$weather · ${temperature.toStringAsFixed(0)}°C',
    );
  }

  String _mapWeather(int code, double temp) {
    if ({51, 53, 55, 61, 63, 65, 80, 81, 82, 95, 96, 99}.contains(code)) {
      return '下雨';
    }
    if (temp <= 10) return '寒冷';
    if (temp >= 30) return '炎热';
    return '晴天';
  }
}
