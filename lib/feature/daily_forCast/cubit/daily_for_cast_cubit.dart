import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import 'package:world_weather/core/Keys/app_keys.dart';
import 'package:world_weather/core/extension/map_weather_code_extensions.dart';
import 'package:world_weather/core/helper/function.dart';
import 'package:world_weather/core/helper/location_helper.dart';
import 'package:world_weather/feature/daily_forCast/data/Hive_Model/open_meteo_daily_response_hive.dart';
import 'package:world_weather/feature/daily_forCast/data/model/daily_weather_model.dart';
import 'package:world_weather/feature/daily_forCast/data/repo/daily_forCast_repo.dart';

part 'daily_for_cast_state.dart';

class DailyForCastCubit extends Cubit<DailyForCastState> {
  DailyForCastCubit({required this.repository}) : super(DailyForCastInitial());
  final DailyForeCastRepository repository;

  Future<void> fetchDailyData() async {
    final result = await repository.dailyForCastData(
      latitude: LocationModel.instance.position!.latitude,
      longitude: LocationModel.instance.position!.longitude,
    );
    emit(DailyForCastInitial());
    await result.fold(
      (failure) async {
        final createdDailyKey = Hive.box<WeatherDailyForecastHiveModel>(
          openDailyWeatherBox,
        );
        final getAllDailyData = createdDailyKey.get(fetchDailyWeatherBox);
        if (kDebugMode) log('Get All Daily Data : ${getAllDailyData!.rainSum}');
        if (getAllDailyData!.toJson().isNotEmpty) {
          emit(
            DailyForecastSuccess(
              dailyWeather: DailyWeatherModel(
                temperature: List.generate(
                  getAllDailyData.temperature2mMin.length,
                  (index) => calculateAverage(
                    value1: getAllDailyData.temperature2mMin[index],
                    value2: getAllDailyData.temperature2mMax[index],
                  ),
                ),
                apparentTemperature: List.generate(
                  getAllDailyData.apparentTemperatureMax.length,
                  (index) => calculateAverage(
                    value1: getAllDailyData.apparentTemperatureMax[index],
                    value2: getAllDailyData.apparentTemperatureMin[index],
                  ),
                ),
                image: List.generate(
                  getAllDailyData.weatherCode.length,
                  (index) => getAllDailyData.weatherCode[index]!
                      .mapToWeatherState()
                      .getImages(isDay: false),
                ),
                uvIndexMax: getAllDailyData.uvIndexMax
                    .map((uvIndex) => isNotNull(variable: uvIndex))
                    .toList(),
                windSpeed10mMax: getAllDailyData.windSpeed10mMax
                    .map((windSpeed) => isNotNull(variable: windSpeed))
                    .toList(),
                rainSum: getAllDailyData.rainSum
                    .map((rainSum) => isNotNull(variable: rainSum))
                    .toList(),
                snowfallSum: getAllDailyData.snowfallSum
                    .map((snowfallSum) => isNotNull(variable: snowfallSum))
                    .toList(),
                time: getAllDailyData.time
                    .map((data) => isNotNull(variable: data))
                    .toList(),
              ),
            ),
          );
        } else {
          emit(DailyForecastFailure(failure.message));
        }
      },
      (response) {
        if (kDebugMode) log('Response: ${response.apparentTemperatureMin}');
        emit(
          DailyForecastSuccess(
            dailyWeather: DailyWeatherModel(
              temperature: List.generate(
                response.temperature2mMin.length,
                (index) => calculateAverage(
                  value1: response.temperature2mMin[index],
                  value2: response.temperature2mMax[index],
                ),
              ),
              apparentTemperature: List.generate(
                response.apparentTemperatureMax.length,
                (index) => calculateAverage(
                  value1: response.apparentTemperatureMax[index],
                  value2: response.apparentTemperatureMin[index],
                ),
              ),
              image: List.generate(
                response.weatherCode.length,
                (index) => response.weatherCode[index]!
                    .mapToWeatherState()
                    .getImages(isDay: false),
              ),
              uvIndexMax: response.uvIndexMax
                  .map((uvIndex) => isNotNull(variable: uvIndex))
                  .toList(),
              windSpeed10mMax: response.windSpeed10mMax
                  .map((windSpeed) => isNotNull(variable: windSpeed))
                  .toList(),
              rainSum: response.rainSum
                  .map((rainSum) => isNotNull(variable: rainSum))
                  .toList(),
              snowfallSum: response.snowfallSum
                  .map((snowfallSum) => isNotNull(variable: snowfallSum))
                  .toList(),
              time: response.time
                  .map((data) => isNotNull(variable: data))
                  .toList(),
            ),
          ),
        );
      },
    );
  }
}
