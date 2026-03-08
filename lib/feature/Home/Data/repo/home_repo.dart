import 'package:fpdart/fpdart.dart';
import 'package:world_weather/core/network/network.dart';
import 'package:world_weather/feature/Home/Data/Model/weather_current_model.dart';

abstract class HomeRepository {
  Future<Either<Failure, OpenMeteoCurrentResponse>> fetchCurrentWeather(
    double? latitude,
    double? longitude,
  );
}
