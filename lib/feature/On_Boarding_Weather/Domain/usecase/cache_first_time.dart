import 'package:world_weather/core/usecase/usecase.dart';
import 'package:world_weather/core/utils/type_def.dart';
import 'package:world_weather/feature/On_Boarding_Weather/Domain/Repo/cache.dart';

class CacheFirstTime extends UseWithOutParams<void> {
  CacheFirstTime({required this.repo});
  OnBoardingRepo repo;
  @override
  ResultFuture<void> call() => repo.cacheFirstTime();
}
