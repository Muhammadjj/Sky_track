import 'package:hive/hive.dart';

part 'open_meteo_daily_response_hive.g.dart';

@HiveType(typeId: 5)
class WeatherDailyForecastHiveModel extends HiveObject {
  WeatherDailyForecastHiveModel({
    required this.time,
    required this.weatherCode,
    required this.temperature2mMax,
    required this.temperature2mMin,
    required this.apparentTemperatureMax,
    required this.apparentTemperatureMin,
    required this.uvIndexMax,
    required this.rainSum,
    required this.snowfallSum,
    required this.windSpeed10mMax,
  });

  /// ✅ Convert JSON to Model
  factory WeatherDailyForecastHiveModel.fromJson(Map<String, dynamic> json) {
    return WeatherDailyForecastHiveModel(
      time:
          (json['time'] as List<dynamic>?)?.map((e) => e.toString()).toList() ??
              [],
      weatherCode: (json['weatherCode'] as List<dynamic>?)
              ?.map((e) => e as int?)
              .toList() ??
          [],
      temperature2mMax: (json['temperature2mMax'] as List<dynamic>?)
              ?.map((e) => e as num?)
              .toList() ??
          [],
      temperature2mMin: (json['temperature2mMin'] as List<dynamic>?)
              ?.map((e) => e as num?)
              .toList() ??
          [],
      apparentTemperatureMax: (json['apparentTemperatureMax'] as List<dynamic>?)
              ?.map((e) => e as num?)
              .toList() ??
          [],
      apparentTemperatureMin: (json['apparentTemperatureMin'] as List<dynamic>?)
              ?.map((e) => e as num?)
              .toList() ??
          [],
      uvIndexMax: (json['uvIndexMax'] as List<dynamic>?)
              ?.map((e) => e as num?)
              .toList() ??
          [],
      rainSum:
          (json['rainSum'] as List<dynamic>?)?.map((e) => e as num?).toList() ??
              [],
      snowfallSum: (json['snowfallSum'] as List<dynamic>?)
              ?.map((e) => e as num?)
              .toList() ??
          [],
      windSpeed10mMax: (json['windSpeed10mMax'] as List<dynamic>?)
              ?.map((e) => e as num?)
              .toList() ??
          [],
    );
  }

  @HiveField(0)
  List<String> time;

  @HiveField(1)
  List<int?> weatherCode;

  @HiveField(2)
  List<num?> temperature2mMax;

  @HiveField(3)
  List<num?> temperature2mMin;

  @HiveField(4)
  List<num?> apparentTemperatureMax;

  @HiveField(5)
  List<num?> apparentTemperatureMin;

  @HiveField(6)
  List<num?> uvIndexMax;

  @HiveField(7)
  List<num?> rainSum;

  @HiveField(8)
  List<num?> snowfallSum;

  @HiveField(9)
  List<num?> windSpeed10mMax;

  /// ✅ Convert Model to JSON
  Map<String, dynamic> toJson() {
    return {
      'time': time,
      'weatherCode': weatherCode,
      'temperature2mMax': temperature2mMax,
      'temperature2mMin': temperature2mMin,
      'apparentTemperatureMax': apparentTemperatureMax,
      'apparentTemperatureMin': apparentTemperatureMin,
      'uvIndexMax': uvIndexMax,
      'rainSum': rainSum,
      'snowfallSum': snowfallSum,
      'windSpeed10mMax': windSpeed10mMax,
    };
  }
}
