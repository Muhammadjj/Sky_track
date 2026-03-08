import 'package:flutter/material.dart';
import 'package:world_weather/core/enum.dart';
import 'package:world_weather/core/utils/utils.dart';

//  Weather Theme Model
class WeatherTheme {
  WeatherTheme({
    required this.image,
    required this.textColor,
  });

  // ! Map Weather State to Theme (Named Constructor)
  factory WeatherTheme.mapWeatherStateToTheme({
    required WeatherState state,
    required bool isDay,
  }) {
    // ! Select this (day and night) image based on the day time
    String getImageBasedOnDayTime({
      required String dayImage,
      required String nightImage,
    }) {
      return isDay ? dayImage : nightImage;
    }

    //! Map Weather State to Theme
    switch (state) {
      case WeatherState.Storm:
        return WeatherTheme(
          image: getImageBasedOnDayTime(
            dayImage: AppImages.dayStorm,
            nightImage: AppImages.nightStorm,
          ),
          textColor: AppColors.thunderstorm,
        );
      case WeatherState.Rain:
        return WeatherTheme(
          image: getImageBasedOnDayTime(
            dayImage: AppImages.dayRain,
            nightImage: AppImages.nightRain,
          ),
          textColor: AppColors.rain,
        );
      case WeatherState.Snow:
        return WeatherTheme(
          image: getImageBasedOnDayTime(
            dayImage: AppImages.daySnow,
            nightImage: AppImages.nightSnow,
          ),
          textColor: AppColors.snow,
        );
      case WeatherState.Wind:
        return WeatherTheme(
          image: getImageBasedOnDayTime(
            dayImage: AppImages.dayWind,
            nightImage: AppImages.nightWind,
          ),
          textColor: AppColors.wind,
        );
      case WeatherState.Clear:
        return WeatherTheme(
          image: getImageBasedOnDayTime(
            dayImage: AppImages.daySun,
            nightImage: AppImages.nightMoon,
          ),
          textColor: AppColors.clear,
        );
      case WeatherState.Clouds:
        return WeatherTheme(
          image: getImageBasedOnDayTime(
            dayImage: AppImages.dayClouds,
            nightImage: AppImages.nightClouds,
          ),
          textColor: AppColors.cloud,
        );
      case WeatherState.Unknown:
        throw 0;
    }
  }
  // ! Data Members
  final String image;
  final Color textColor;
}
