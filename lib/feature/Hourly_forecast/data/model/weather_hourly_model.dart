class WeatherHourly {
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

  final List<String> time;
  final List<num> temperature;
  final List<int> humidity;
  final List<int> isDay;
  final List<int> weatherCode;
  List<String> image;
}
