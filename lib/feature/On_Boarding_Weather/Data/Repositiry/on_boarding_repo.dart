import 'package:fpdart/fpdart.dart';
import 'package:world_weather/core/network/network.dart';
import 'package:world_weather/core/utils/type_def.dart';
import 'package:world_weather/feature/On_Boarding_Weather/Data/dataSource/on_boarding_local_datasource.dart';
import 'package:world_weather/feature/On_Boarding_Weather/Domain/Repo/cache.dart';

class OnBoardingRepoImpl implements OnBoardingRepo {
  const OnBoardingRepoImpl({required this.localDataSource});

  final OnBoardingLocalDataSource localDataSource;

  @override
  ResultFuture<void> cacheFirstTime() async {
    try {
      await localDataSource.cacheFirstTimer();
      return const Right(null);
    } on Exception catch (error) {
      return Left(ErrorHandler.handle(error).failure!);
    }
  }

  @override
  ResultFuture<bool> cacheIfUserExistOrNot() async {
    try {
      final result = await localDataSource.checkIfUserIsFirstTimer();
      return Right(result);
    } on Exception catch (error) {
      return Left(ErrorHandler.handle(error).failure!);
    }
  }
}
