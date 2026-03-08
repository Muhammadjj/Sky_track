import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:fpdart/fpdart.dart';
import 'package:hive/hive.dart';
import 'package:world_weather/core/Keys/app_keys.dart';
import 'package:world_weather/core/network/network.dart';
import 'package:world_weather/feature/daily_forCast/data/Hive_Model/open_meteo_daily_response_hive.dart';
import 'package:world_weather/feature/daily_forCast/data/model/open_meteo_daily_response.dart';
import 'package:world_weather/feature/daily_forCast/data/repo/daily_forCast_repo.dart';

class DailyForeCastRepoImpl extends DailyForeCastRepository {
  @override
  Future<Either<Failure, OpenMeteoDailyResponse>> dailyForCastData({
    required double latitude,
    required double longitude,
  }) async {
    try {
      final result = await NetworkHelper.instance.get(
        endPoint: EndPoints.forecast,
        params: {
          'daily':
              'weather_code,temperature_2m_max,temperature_2m_min,apparent_temperature_max,apparent_temperature_min,uv_index_max,rain_sum,snowfall_sum,wind_speed_10m_max',
          'timezone': 'auto',
          'forecast_days': 16,
          'forecast_hours': 24,
          'latitude': latitude,
          'longitude': longitude,
        },
      );
      if (kDebugMode) log('Daily ForeCast Weather: ${result.data}');
      final response =
          OpenMeteoDailyResponse.fromJson(result.data as Map<String, dynamic>);

      final dailyHiveBox = Hive.box<WeatherDailyForecastHiveModel>(
        openDailyWeatherBox,
      );

      final fetchStoreLocalData = WeatherDailyForecastHiveModel(
        time: response.time,
        weatherCode: response.weatherCode,
        temperature2mMax: response.temperature2mMax,
        temperature2mMin: response.temperature2mMin,
        apparentTemperatureMax: response.apparentTemperatureMax,
        apparentTemperatureMin: response.apparentTemperatureMin,
        uvIndexMax: response.uvIndexMax,
        rainSum: response.rainSum,
        snowfallSum: response.snowfallSum,
        windSpeed10mMax: response.windSpeed10mMax,
      );

      if (fetchStoreLocalData.apparentTemperatureMin.isNotEmpty) {
        await dailyHiveBox.put(
          fetchDailyWeatherBox,
          fetchStoreLocalData,
        );

        final getAllDailyData = dailyHiveBox.get(fetchDailyWeatherBox);

        if (kDebugMode) {
          log('Get All Daily Data : ${getAllDailyData!.toJson()}');
        }

        await dailyHiveBox.put(
          fetchDailyWeatherBox,
          fetchStoreLocalData,
        );
        final savedData = dailyHiveBox.get(fetchDailyWeatherBox);
        if (kDebugMode) log('Saved Data in Hive: temp=${savedData?.toJson()},');
      }
      return Right<Failure, OpenMeteoDailyResponse>(response);
    } on Exception catch (error) {
      return left(ErrorHandler.handle(error).failure!);
    }
  }
}
