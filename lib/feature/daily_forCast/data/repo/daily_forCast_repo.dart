import 'package:fpdart/fpdart.dart';
import 'package:world_weather/core/network/network.dart';
import 'package:world_weather/feature/daily_forCast/data/model/open_meteo_daily_response.dart';

abstract class DailyForeCastRepository {
  Future<Either<Failure, OpenMeteoDailyResponse>> dailyForCastData({
    required double latitude,
    required double longitude,
  });
}
