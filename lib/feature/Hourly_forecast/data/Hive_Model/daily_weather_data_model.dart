import 'package:hive/hive.dart';

part 'daily_weather_data_model.g.dart';

@HiveType(typeId: 2)
class WeatherDaily extends HiveObject {
  WeatherDaily({
    required this.time,
    required this.temperature2mMax,
    required this.temperature2mMin,
    required this.apparentTemperatureMax,
    required this.apparentTemperatureMin,
    required this.sunrise,
    required this.sunset,
    required this.daylightDuration,
    required this.sunshineDuration,
    required this.uvIndexMax,
    required this.rainSum,
    required this.windSpeed,
  });

// Convert JSON to WeatherDaily
  factory WeatherDaily.fromJson(Map<String, dynamic> json) {
    return WeatherDaily(
      time: List<String>.from(json['time'] as List<dynamic>? ?? []),
      temperature2mMax:
          List<num>.from(json['temperature_2m_max'] as List<dynamic>? ?? []),
      temperature2mMin:
          List<num>.from(json['temperature_2m_min'] as List<dynamic>? ?? []),
      apparentTemperatureMax: List<num>.from(
        json['apparent_temperature_max'] as List<dynamic>? ?? [],
      ),
      apparentTemperatureMin: List<num>.from(
        json['apparent_temperature_min'] as List<dynamic>? ?? [],
      ),
      sunrise: List<String>.from(json['sunrise'] as List<dynamic>? ?? []),
      sunset: List<String>.from(json['sunset'] as List<dynamic>? ?? []),
      daylightDuration:
          List<num>.from(json['daylight_duration'] as List<dynamic>? ?? []),
      sunshineDuration:
          List<num>.from(json['sunshine_duration'] as List<dynamic>? ?? []),
      uvIndexMax: List<num>.from(json['uv_index_max'] as List<dynamic>? ?? []),
      rainSum: List<num?>.from(json['rain_sum'] as List<dynamic>? ?? []),
      windSpeed: List<num?>.from(json['wind_speed'] as List<dynamic>? ?? []),
    );
  }

  @HiveField(0)
  final List<String> time;

  @HiveField(1)
  final List<num> temperature2mMax;

  @HiveField(2)
  final List<num> temperature2mMin;

  @HiveField(3)
  final List<num> apparentTemperatureMax;

  @HiveField(4)
  final List<num> apparentTemperatureMin;

  @HiveField(5)
  final List<String> sunrise;

  @HiveField(6)
  final List<String> sunset;

  @HiveField(7)
  final List<num> daylightDuration;

  @HiveField(8)
  final List<num> sunshineDuration;

  @HiveField(9)
  final List<num> uvIndexMax;

  @HiveField(10)
  final List<num?> rainSum;

  @HiveField(11)
  final List<num?> windSpeed;

  // Convert WeatherDaily to JSON
  Map<String, dynamic> toJson() {
    return {
      'time': time,
      'temperature_2m_max': temperature2mMax,
      'temperature_2m_min': temperature2mMin,
      'apparent_temperature_max': apparentTemperatureMax,
      'apparent_temperature_min': apparentTemperatureMin,
      'sunrise': sunrise,
      'sunset': sunset,
      'daylight_duration': daylightDuration,
      'sunshine_duration': sunshineDuration,
      'uv_index_max': uvIndexMax,
      'rain_sum': rainSum,
      'wind_speed': windSpeed,
    };
  }
}
