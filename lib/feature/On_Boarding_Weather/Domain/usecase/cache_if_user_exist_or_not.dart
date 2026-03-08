import 'package:world_weather/core/usecase/usecase.dart';
import 'package:world_weather/core/utils/type_def.dart';
import 'package:world_weather/feature/On_Boarding_Weather/Domain/Repo/cache.dart';

class CacheIfUserExistOrNot extends UseWithOutParams<bool> {
  CacheIfUserExistOrNot({
    required this.repo,
  });
  OnBoardingRepo repo;
  @override
  ResultFuture<bool> call() => repo.cacheIfUserExistOrNot();
}
