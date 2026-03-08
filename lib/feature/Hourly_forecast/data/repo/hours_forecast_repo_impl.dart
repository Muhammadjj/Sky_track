// ignore_for_file: lines_longer_than_80_chars

import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:fpdart/src/either.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:world_weather/core/Keys/app_keys.dart';
import 'package:world_weather/core/network/network.dart';
import 'package:world_weather/feature/Hourly_forecast/data/Hive_Model/daily_weather_data_model.dart'
    as hive_model;
import 'package:world_weather/feature/Hourly_forecast/data/Hive_Model/hourly_weather_data_model.dart';
import 'package:world_weather/feature/Hourly_forecast/data/Hive_Model/open_meteo_hourly_response_model.dart';
import 'package:world_weather/feature/Hourly_forecast/data/model/hours_model.dart';
import 'package:world_weather/feature/Hourly_forecast/data/model/weather_news_model.dart';
import 'package:world_weather/feature/Hourly_forecast/data/repo/hours_forecast_repo.dart';

class HoursForecastRepoImpl extends HoursForecastRepo {
  @override
  Future<Either<Failure, OpenMeteoHourlyResponse>> getHourlyForecast({
    required double latitude,
    required double longitude,
  }) async {
    try {
      final result = await NetworkHelper.instance.get(
        endPoint: EndPoints.forecast,
        params: {
          'hourly': 'temperature_2m,relative_humidity_2m,weather_code,is_day',
          'daily':
              'weather_code,temperature_2m_max,temperature_2m_min,apparent_temperature_max,apparent_temperature_min,sunrise,sunset,daylight_duration,sunshine_duration,uv_index_max,rain_sum,wind_speed_10m_max',
          'timezone': 'auto',
          'forecast_days': 1,
          'forecast_hours': 24,
          'latitude': latitude,
          'longitude': longitude,
        },
      );
      //! Fetch Apis Data.
      final response =
          OpenMeteoHourlyResponse.fromJson(result.data as Map<String, dynamic>);
      //! Create Box
      final hourlyWeatherDataBox = Hive.box<OpenMeteoHourlyResponseHive>(
        openHourlyWeatherBox,
      );
      //! Get all Hourly Store Data
      final hourlyGetDataBox = OpenMeteoHourlyResponseHive(
        hourly: WeatherHourly(
          time: response.hourly.time,
          weatherCode: response.hourly.weatherCode,
          isDay: response.hourly.isDay,
          temperature: response.hourly.temperature,
          humidity: response.hourly.humidity,
          image: response.hourly.image,
        ),
        daily: hive_model.WeatherDaily(
          time: response.daily.time,
          temperature2mMax: response.daily.temperature2mMax,
          temperature2mMin: response.daily.temperature2mMin,
          apparentTemperatureMax: response.daily.apparentTemperatureMax,
          apparentTemperatureMin: response.daily.apparentTemperatureMin,
          sunrise: response.daily.sunrise,
          sunset: response.daily.sunset,
          daylightDuration: response.daily.daylightDuration,
          sunshineDuration: response.daily.sunshineDuration,
          uvIndexMax: response.daily.uvIndexMax,
          rainSum: response.daily.rainSum,
          windSpeed: response.daily.windSpeed,
        ),
      );

      if (hourlyGetDataBox.daily.daylightDuration.isNotEmpty &&
          hourlyGetDataBox.hourly.isDay.isNotEmpty) {
        // log('Response Hive Data: ${result.data}');
        // await hourlyWeatherDataBox.put(fetchHourlyWeatherBox, hourlyGetDataBox);

        await hourlyWeatherDataBox.put(fetchHourlyWeatherBox, hourlyGetDataBox);
        final savedData = hourlyWeatherDataBox.get(fetchHourlyWeatherBox);

        if (kDebugMode) log('Saved Data in Hive: temp=${savedData?.toJson()},');

        if (kDebugMode) {
          log('Saved Data in Hive: $savedData'); // Debugging ke liye
        }
      }

      return right<Failure, OpenMeteoHourlyResponse>(response);
    } on Exception catch (error) {
      return left<Failure, OpenMeteoHourlyResponse>(
        ErrorHandler.handle(error).failure!,
      );
    }
  }

  @override
  Future<Either<Failure, WeatherNewsModel>> getNewsForecast() async {
    try {
      final dio = Dio(
        BaseOptions(
          baseUrl: NEWS_BASE_URL,
          receiveDataWhenStatusError: true,
          connectTimeout: const Duration(seconds: 5),
        ),
      );
      final result = await dio.get<dynamic>(
        EndPoints.weatherNews,
        queryParameters: {
          'q': 'weather',
          'apiKey': dotenv.env['NEWS_API_KEY'],
        },
      );

      final response =
          WeatherNewsModel.fromJson(result.data as Map<String, dynamic>);
      return right<Failure, WeatherNewsModel>(response);
    } on Exception catch (e) {
      return left<Failure, WeatherNewsModel>(ErrorHandler.handle(e).failure!);
    }
  }
}
