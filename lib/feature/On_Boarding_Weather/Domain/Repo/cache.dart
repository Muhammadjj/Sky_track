import 'package:world_weather/core/utils/type_def.dart';

abstract class OnBoardingRepo {
  OnBoardingRepo();
  ResultFuture<void> cacheFirstTime();
  ResultFuture<bool> cacheIfUserExistOrNot();
}
