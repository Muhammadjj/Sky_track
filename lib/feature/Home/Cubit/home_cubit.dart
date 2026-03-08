import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:world_weather/core/Keys/app_keys.dart';
import 'package:world_weather/core/extension/map_weather_code_extensions.dart';
import 'package:world_weather/core/helper/date_helper.dart';
import 'package:world_weather/core/helper/location_helper.dart';
import 'package:world_weather/core/utils/utils.dart';
import 'package:world_weather/feature/Home/Data/Hive_Models/current_weather_data_model.dart';
import 'package:world_weather/feature/Home/Data/Model/weather_current_model.dart';
import 'package:world_weather/feature/Home/Data/Model/weather_theme.dart';
import 'package:world_weather/feature/Home/Data/repo/home_repo.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({required this.repository}) : super(HomeLoadingState());

  HomeRepository? repository;
  bool isDay = false;
  WeatherTheme? theme;

  Future<void> fetchWeatherLocation() async {
    // ! Fetch Current Weather Location
    final result = await repository?.fetchCurrentWeather(
      LocationModel.instance.position?.latitude,
      LocationModel.instance.position?.longitude,
    );

    //!  When find Current Location and move Next Steps
    await result?.fold(
      (failure) async {
        //! Retrieve data from Hive
        final currentWeatherDataBox =
            Hive.box<WeatherDataModel>(openCurrentWeatherBox);
        final currentWeatherData =
            currentWeatherDataBox.get(fetchCurrentWeatherBox);

        if (kDebugMode) {
          log('Get All Daily Data : ${currentWeatherData!.temperature}');
        }

        if (currentWeatherData!.toJson().isNotEmpty) {
          isDay = currentWeatherData.isDay == 1;
          theme = WeatherTheme.mapWeatherStateToTheme(
            isDay: isDay,
            state: currentWeatherData.weatherCode.mapToWeatherState(),
          );

          emit(
            HomeSuccessState(
              weather: WeatherData(
                date: DateHelper.formattedDate(
                  inputDate: currentWeatherData.time,
                  format: 'yMMMMd',
                ),
                isDay: isDay,
                temperature: currentWeatherData.temperature,
                theme: theme!,
                weatherState:
                    currentWeatherData.weatherCode.mapToWeatherState(),
              ),
            ),
          );
        } else {
          emit(HomeErrorState(error: failure.message));
        }
      },
      (OpenMeteoCurrentResponse response) async {
        isDay = response.isDay == 1;
        theme = WeatherTheme.mapWeatherStateToTheme(
          isDay: isDay,
          state: response.weatherCode.mapToWeatherState(),
        );

        //! ✅ Firebase Realtime Database update
        // final ref =
        //     FirebaseDatabase.instance.ref('weather_data/current_weather');

        // await ref.set({
        //   'temperature_2m': response.temperature,
        //   'timestamp': DateTime.now().toIso8601String(),
        // });

        //  !Emit Successful State
        emit(
          HomeSuccessState(
            weather: WeatherData(
              //! to modify the date to appear as 'month, day, year'
              date: DateHelper.formattedDate(
                inputDate: response.time,
                format: 'yMMMMd',
              ),
              isDay: isDay,
              temperature: response.temperature,
              // !contains the image and text color based on it's a day or night
              theme: theme!,
              weatherState: response.weatherCode.mapToWeatherState(),
            ),
          ),
        );
      },
    );
  }
}

// class DatabaseReference {}
