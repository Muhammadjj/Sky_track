import 'package:hive/hive.dart';

part 'current_weather_data_model.g.dart';

@HiveType(typeId: 1)
class WeatherDataModel extends HiveObject {
  WeatherDataModel({
    required this.time,
    required this.temperature,
    required this.isDay,
    required this.weatherCode,
  });

//! Convert JSON to WeatherDataModel
  factory WeatherDataModel.fromJson(Map<String, dynamic> json) {
    return WeatherDataModel(
      time: json['time'] as String? ?? '',
      temperature: (json['temperature'] as num?) ?? 0, //* Ensuring num type
      isDay: (json['is_day'] as int?) ?? 0, //* Explicit int casting
      weatherCode: (json['weather_code'] as int?) ?? 0, //* Explicit int casting
    );
  }

  //! Convert WeatherDataModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'time': time,
      'temperature': temperature,
      'is_day': isDay,
      'weather_code': weatherCode,
    };
  }

  @HiveField(0)
  final String time;

  @HiveField(1)
  final num temperature;

  @HiveField(2)
  final int isDay;

  @HiveField(3)
  final int weatherCode;
}
