// ignore_for_file: non_constant_identifier_names

// Current Weather Variable.
import 'package:world_weather/core/enum.dart';
import 'package:world_weather/feature/Home/Data/Model/weather_theme.dart';

class OpenMeteoCurrentResponse {
  // ! Constructor
  OpenMeteoCurrentResponse({
    required this.time,
    required this.temperature,
    required this.isDay,
    required this.weatherCode,
  });

  //  ! fromJson means
  factory OpenMeteoCurrentResponse.fromJson(Map<String, dynamic> json) {
    final current = json['current'] as Map<String, dynamic>;
    return OpenMeteoCurrentResponse(
      time: current['time'] as String? ?? '',
      temperature: current['temperature_2m'] as num? ?? 0,
      isDay: current['is_day'] as int? ?? 0,
      weatherCode: current['weather_code'] as int? ?? 0,
    );
  }

  //! Data Member
  String time;
  num temperature;
  int isDay;
  int weatherCode;
}

class WeatherData {
  WeatherData({
    required this.date,
    required this.temperature,
    required this.weatherState,
    required this.theme,
    required this.isDay,
  });
  final String date;
  final num temperature;
  final WeatherState weatherState;
  final WeatherTheme theme;
  final bool isDay;
}
