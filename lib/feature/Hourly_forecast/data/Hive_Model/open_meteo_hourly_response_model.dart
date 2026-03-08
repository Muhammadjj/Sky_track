import 'package:hive/hive.dart';
import 'package:world_weather/feature/Hourly_forecast/data/Hive_Model/daily_weather_data_model.dart';
import 'package:world_weather/feature/Hourly_forecast/data/Hive_Model/hourly_weather_data_model.dart';

part 'open_meteo_hourly_response_model.g.dart';

@HiveType(typeId: 3)
class OpenMeteoHourlyResponseHive extends HiveObject {
  OpenMeteoHourlyResponseHive({
    required this.hourly,
    required this.daily,
  });

  //! Convert JSON to OpenMeteoHourlyResponse
  factory OpenMeteoHourlyResponseHive.fromJson(Map<String, dynamic> json) {
    return OpenMeteoHourlyResponseHive(
      hourly: WeatherHourly.fromJson(json['hourly'] as Map<String, dynamic>),
      daily: WeatherDaily.fromJson(json['daily'] as Map<String, dynamic>),
    );
  }

  @HiveField(0)
  final WeatherHourly hourly;

  @HiveField(1)
  final WeatherDaily daily;

  // Convert OpenMeteoHourlyResponse to JSON
  Map<String, dynamic> toJson() {
    return {
      'hourly': hourly.toJson(),
      'daily': daily.toJson(),
    };
  }
}
