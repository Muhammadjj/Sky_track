import 'package:fpdart/fpdart.dart';
import 'package:world_weather/core/network/network.dart';
import 'package:world_weather/feature/Hourly_forecast/data/model/hours_model.dart';
import 'package:world_weather/feature/Hourly_forecast/data/model/weather_news_model.dart';

abstract class HoursForecastRepo {
  Future<Either<Failure, OpenMeteoHourlyResponse>> getHourlyForecast({
    required double latitude,
    required double longitude,
  });

  Future<Either<Failure, WeatherNewsModel>> getNewsForecast();
}
