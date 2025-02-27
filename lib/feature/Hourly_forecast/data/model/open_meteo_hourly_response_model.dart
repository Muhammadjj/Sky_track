part of 'hours_model.dart';

class OpenMeteoHourlyResponse {
  OpenMeteoHourlyResponse({
    required this.hourly,
    required this.daily,
  });

  factory OpenMeteoHourlyResponse.fromJson(Map<String, dynamic> json) =>
      OpenMeteoHourlyResponse(
        hourly: WeatherHourly.fromJson(json['hourly'] as Map<String, dynamic>),
        daily: WeatherDaily.fromJson(json['daily'] as Map<String, dynamic>),
      );

  WeatherHourly hourly;
  WeatherDaily daily;
}
