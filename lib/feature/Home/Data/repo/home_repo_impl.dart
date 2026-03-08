import 'package:fpdart/src/either.dart';
import 'package:hive/hive.dart';
import 'package:world_weather/core/Keys/app_keys.dart';
import 'package:world_weather/core/network/network.dart';
import 'package:world_weather/feature/Home/Data/Hive_Models/current_weather_data_model.dart';
import 'package:world_weather/feature/Home/Data/Model/weather_current_model.dart';
import 'package:world_weather/feature/Home/Data/repo/home_repo.dart';

class HomeRepoImpl extends HomeRepository {
  @override
  Future<Either<Failure, OpenMeteoCurrentResponse>> fetchCurrentWeather(
    double? latitude,
    double? longitude,
  ) async {
    try {
      final result = await NetworkHelper.instance.get(
        endPoint: EndPoints.forecast,
        params: {
          'current': 'temperature_2m,is_day,weather_code',
          'timezone': 'auto',
          'forecast_days': 1,
          'forecast_hours': 1,
          'latitude': latitude,
          'longitude': longitude,
        },
      );

      final response = OpenMeteoCurrentResponse.fromJson(
        result.data as Map<String, dynamic>,
      );

      //! Store data in Hive
      final weatherDataBox = Hive.box<WeatherDataModel>(openCurrentWeatherBox);

      final weatherData = WeatherDataModel(
        time: response.time,
        temperature: response.temperature,
        isDay: response.isDay,
        weatherCode: response.weatherCode,
      );
      if (weatherData.time.isNotEmpty) {
        await weatherDataBox.put(fetchCurrentWeatherBox, weatherData);
      }

      return Right(response);
    } on Exception catch (e) {
      return Left(ErrorHandler.handle(e).failure!);
    }
  }
}
