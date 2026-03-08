import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:world_weather/core/Keys/app_keys.dart';

import 'package:world_weather/core/extension/map_weather_code_extensions.dart';
import 'package:world_weather/core/helper/date_helper.dart';
import 'package:world_weather/core/helper/function.dart';
import 'package:world_weather/core/helper/location_helper.dart';
import 'package:world_weather/feature/Home/Data/Model/weather_theme.dart';
import 'package:world_weather/feature/Hourly_forecast/data/Hive_Model/open_meteo_hourly_response_model.dart';
import 'package:world_weather/feature/Hourly_forecast/data/model/hours_model.dart';
import 'package:world_weather/feature/Hourly_forecast/data/model/weather_hourly_model.dart';
import 'package:world_weather/feature/Hourly_forecast/data/model/weather_news_model.dart';
import 'package:world_weather/feature/Hourly_forecast/data/repo/hours_forecast_repo.dart';

part 'hour_forecast_state.dart';

class HourlyForecastCubit extends Cubit<DetailedForecastState> {
  HourlyForecastCubit({required this.repository})
      : super(DetailedForecastInitial());

  //! Hours Abstract class
  final HoursForecastRepo repository;
  final List<String> _propertiesToCheck = [
    'hourly.time',
    'hourly.temperature2m',
    'daily.time',
    'daily.temperature2mMax',
    'daily.temperature2mMin',
  ];

  //! Get Weather Data
  Future<void> getWeatherData() async {
    // ! Get News Data
    var article = WeatherNewsModel();
    final newsData = await repository.getNewsForecast();
    newsData.fold(
      (failure) => emit(DetailedForecastError(errorMessage: failure.message)),
      (response) => article = response,
    );

    //! Get Hourly Forecast
    final result = await repository.getHourlyForecast(
      latitude: LocationModel.instance.position!.latitude,
      longitude: LocationModel.instance.position!.longitude,
    );

    result.fold((failure) {
      // ! Store Local Data Without Seen InterNet
      final hoursWeatherDataBox =
          Hive.box<OpenMeteoHourlyResponseHive>(openHourlyWeatherBox);

      final getHourlyData = hoursWeatherDataBox.get(fetchHourlyWeatherBox);

      if (kDebugMode) {
        log('Saved Data in Hive: temp=${getHourlyData?.toJson().entries},');
      }
//! To make sure there is no null values
      if (_propertiesToCheck.any(
        (property) => isNulls(object: getHourlyData, property: property),
      )) {
        emit(
          const DetailedForecastError(
            errorMessage: 'Invalid or incomplete response data',
          ),
        );
        // return;
      }
      if (getHourlyData!.toJson().isNotEmpty) {
        emit(
          DetailsForecastSuccess(
            dailyForecast: Daily(
              date: DateHelper.formattedDate(
                inputDate: getHourlyData.daily.time.first,
                format: 'EEEE, d MMMM',
              ),
              temperatureMax: getHourlyData.daily.temperature2mMax.first,
              temperatureMin: getHourlyData.daily.temperature2mMin.first,
              apparentTemperature:
                  (getHourlyData.daily.apparentTemperatureMax.first +
                          getHourlyData.daily.apparentTemperatureMin.first) ~/
                      2,
              sunrise: getHourlyData.daily.sunrise.first,
              sunset: DateHelper.formattedDate(
                inputDate: getHourlyData.daily.sunset.first,
                format: 'h:mm a',
              ),
              daylightDuration: getHourlyData.daily.daylightDuration.first,
              sunshineDuration: getHourlyData.daily.sunshineDuration.first,
              uvIndexMax: getHourlyData.daily.uvIndexMax.first,
              theme: WeatherTheme.mapWeatherStateToTheme(
                state:
                    getHourlyData.hourly.weatherCode.first.mapToWeatherState(),
                isDay: getHourlyData.hourly.isDay.first == 1,
              ),
              humidity: getHourlyData.hourly.humidity.first,
              windSpeed: getHourlyData.daily.windSpeed.first,
            ),
            hourlyForecast: WeatherHourly(
              time: getHourlyData.hourly.time
                  .map(
                    (data) => DateHelper.formattedDate(
                      inputDate: data,
                      format: 'h a',
                    ),
                  )
                  .toList(),
              temperature: getHourlyData.hourly.temperature,
              humidity: getHourlyData.hourly.humidity,
              isDay: getHourlyData.hourly.isDay,
              weatherCode: getHourlyData.hourly.weatherCode,
              image: List<String>.generate(
                getHourlyData.hourly.weatherCode.length,
                (index) => getHourlyData.hourly.weatherCode[index]
                    .mapToWeatherState()
                    .getImages(isDay: getHourlyData.hourly.isDay[index] == 1),
              ),
            ),
            article: article,
          ),
        );
      } else {
        emit(DetailedForecastError(errorMessage: failure.message));
      }
    }, (response) {
      //! To make sure there is no null values
      if (_propertiesToCheck
          .any((property) => isNulls(object: response, property: property))) {
        emit(
          const DetailedForecastError(
            errorMessage: 'Invalid or incomplete response data',
          ),
        );
        // return;
      }
      emit(
        //! To make sure there is no null values
        DetailsForecastSuccess(
          // ! Weather News Article
          article: article,
          // ! Daily Forecast
          dailyForecast: Daily(
            date: DateHelper.formattedDate(
              inputDate: response.daily.time[0],
              format: 'EEEE, d MMMM',
            ),
            temperatureMax: response.daily.temperature2mMax[0],
            temperatureMin: response.daily.temperature2mMin[0],
            apparentTemperature: (response.daily.apparentTemperatureMax[0] +
                    response.daily.apparentTemperatureMin[0]) ~/
                2,
            sunrise: response.daily.sunrise[0],
            sunset: DateHelper.formattedDate(
              inputDate: response.daily.sunset[0],
              format: 'h:mm a',
            ),
            daylightDuration: response.daily.daylightDuration[0],
            sunshineDuration: response.daily.sunshineDuration[0],
            uvIndexMax: response.daily.uvIndexMax[0],
            theme: WeatherTheme.mapWeatherStateToTheme(
              state: response.hourly.weatherCode[0].mapToWeatherState(),
              isDay: response.hourly.isDay[0] == 1,
            ),
            humidity: response.hourly.humidity[0],
            windSpeed: response.daily.windSpeed[0],
          ),
          // ! Weather Hourly Forecast
          hourlyForecast: WeatherHourly(
            time: response.hourly.time
                .map(
                  (data) => DateHelper.formattedDate(
                    inputDate: data,
                    format: 'h a',
                  ),
                )
                .toList(),
            temperature: response.hourly.temperature,
            humidity: response.hourly.humidity,
            isDay: response.hourly.isDay,
            weatherCode: response.hourly.weatherCode,
            image: List<String>.generate(
              response.hourly.weatherCode.length,
              (index) => response.hourly.weatherCode[index]
                  .mapToWeatherState()
                  .getImages(isDay: response.hourly.isDay[index] == 1),
            ),
          ),
        ),
      );
    });
  }
}
