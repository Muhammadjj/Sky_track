import 'package:hive/hive.dart';

part 'hourly_weather_data_model.g.dart';

@HiveType(typeId: 4)
class WeatherHourly extends HiveObject {
  WeatherHourly({
    required this.time,
    required this.temperature,
    required this.humidity,
    required this.isDay,
    required this.weatherCode,
    required this.image,
  });

  factory WeatherHourly.fromJson(Map<String, dynamic> json) {
    return WeatherHourly(
      time: List<String>.from(json['time'] as List<dynamic>),
      temperature: List<num>.from(json['temperature_2m'] as List<dynamic>),
      humidity: List<int>.from(json['relative_humidity_2m'] as List<dynamic>),
      isDay: List<int>.from(json['is_day'] as List<dynamic>),
      weatherCode: List<int>.from(json['weather_code'] as List<dynamic>),
      image: [],
    );
  }
  @HiveField(0)
  final List<String> time;

  @HiveField(1)
  final List<num> temperature;

  @HiveField(2)
  final List<int> humidity;

  @HiveField(3)
  final List<int> isDay;

  @HiveField(4)
  final List<int> weatherCode;

  @HiveField(5)
  final List<String> image;

  //! Convert WeatherHourly to JSON
  Map<String, dynamic> toJson() {
    return {
      'time': time,
      'temperature': temperature,
      'humidity': humidity,
      'is_day': isDay,
      'weather_code': weatherCode,
      'image': image,
    };
  }
}
