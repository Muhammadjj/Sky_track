// ignore_for_file: avoid_dynamic_calls

class OpenMeteoDailyResponse {
  OpenMeteoDailyResponse({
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

  factory OpenMeteoDailyResponse.fromJson(Map<String, dynamic> json) {
    return OpenMeteoDailyResponse(
      time: (json['daily']['time'] as List<dynamic>)
          .map((e) => e.toString())
          .toList(),
      weatherCode: (json['daily']['weather_code'] as List<dynamic>)
          .map((e) => e as int?)
          .toList(),
      temperature2mMax: (json['daily']['temperature_2m_max'] as List<dynamic>)
          .map((e) => e as num?)
          .toList(),
      temperature2mMin: (json['daily']['temperature_2m_min'] as List<dynamic>)
          .map((e) => e as num?)
          .toList(),
      apparentTemperatureMax:
          (json['daily']['apparent_temperature_max'] as List<dynamic>)
              .map((e) => e as num?)
              .toList(),
      apparentTemperatureMin:
          (json['daily']['apparent_temperature_min'] as List<dynamic>)
              .map((e) => e as num?)
              .toList(),
      uvIndexMax: (json['daily']['uv_index_max'] as List<dynamic>)
          .map((e) => e as num?)
          .toList(),
      rainSum: (json['daily']['rain_sum'] as List<dynamic>)
          .map((e) => e as num?)
          .toList(),
      snowfallSum: (json['daily']['snowfall_sum'] as List<dynamic>)
          .map((e) => e as num?)
          .toList(),
      windSpeed10mMax: (json['daily']['wind_speed_10m_max'] as List<dynamic>)
          .map((e) => e as num?)
          .toList(),
    );
  }
  List<String> time;
  List<int?> weatherCode;
  List<num?> temperature2mMax;
  List<num?> temperature2mMin;
  List<num?> apparentTemperatureMax;
  List<num?> apparentTemperatureMin;
  List<num?> uvIndexMax;
  List<num?> rainSum;
  List<num?> snowfallSum;
  List<num?> windSpeed10mMax;
}















// class OpenMeteoDailyResponse {
//   OpenMeteoDailyResponse({
//     this.time,
//     this.weatherCode,
//     this.temperature2mMax,
//     this.temperature2mMin,
//     this.apparentTemperatureMax,
//     this.apparentTemperatureMin,
//     this.uvIndexMax,
//     this.rainSum,
//     this.snowfallSum,
//     this.windSpeed10mMax,
//   });

//   OpenMeteoDailyResponse.fromJson(Map<String, dynamic> json) {
//     time = (json['time'] as List?)?.map((e) => e as String).toList() ?? [];
//     weatherCode =
//         (json['weather_code'] as List?)?.map((e) => e as int).toList() ?? [];
//     temperature2mMax = (json['temperature_2m_max'] as List?)
//             ?.map((e) => (e as num).toDouble())
//             .toList() ??
//         [];
//     temperature2mMin = (json['temperature_2m_min'] as List?)
//             ?.map((e) => (e as num).toDouble())
//             .toList() ??
//         [];
//     apparentTemperatureMax = (json['apparent_temperature_max'] as List?)
//             ?.map((e) => (e as num).toDouble())
//             .toList() ??
//         [];
//     apparentTemperatureMin = (json['apparent_temperature_min'] as List?)
//             ?.map((e) => (e as num).toDouble())
//             .toList() ??
//         [];
//     uvIndexMax = (json['uv_index_max'] as List?)
//             ?.map((e) => (e as num).toDouble())
//             .toList() ??
//         [];
//     rainSum = (json['rain_sum'] as List?)?.map((e) => e as int).toList() ?? [];
//     snowfallSum =
//         (json['snowfall_sum'] as List?)?.map((e) => e as int).toList() ?? [];
//     windSpeed10mMax = (json['wind_speed_10m_max'] as List?)
//             ?.map((e) => (e as num).toDouble())
//             .toList() ??
//         [];
//   }

//   List<String>? time;
//   List<int>? weatherCode;
//   List<double>? temperature2mMax;
//   List<double>? temperature2mMin;
//   List<double>? apparentTemperatureMax;
//   List<double>? apparentTemperatureMin;
//   List<double>? uvIndexMax;
//   List<int>? rainSum;
//   List<int>? snowfallSum;
//   List<double>? windSpeed10mMax;

  // Map<String, dynamic> toJson() {
  //   return {
  //     'time': time,
  //     'weather_code': weatherCode,
  //     'temperature_2m_max': temperature2mMax,
  //     'temperature_2m_min': temperature2mMin,
  //     'apparent_temperature_max': apparentTemperatureMax,
  //     'apparent_temperature_min': apparentTemperatureMin,
  //     'uv_index_max': uvIndexMax,
  //     'rain_sum': rainSum,
  //     'snowfall_sum': snowfallSum,
  //     'wind_speed_10m_max': windSpeed10mMax,
  //   };
  // }
// }
