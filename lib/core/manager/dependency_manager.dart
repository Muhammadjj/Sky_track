// ignore_for_file: flutter_style_todos

part of 'managers.dart';

final getIt = GetIt.instance;

class DependenceManager {
  static Future<void> init() async {}

  //! OnBoarding (GetIt) Register All
  static Future<void> _initOnBoardingRepo() async {
    final prefs = await SharedPreferences.getInstance();
    getIt
      ..registerFactory(
        () => WeatherBloc(
          cacheFirstTimer: getIt(),
          checkIfUserIsFirstTimer: getIt(),
        ),
      )
      //Todo=> Domain
      ..registerLazySingleton(() => CacheFirstTime(repo: getIt()))
      ..registerLazySingleton(() => CacheIfUserExistOrNot(repo: getIt()))
      //Todo=> Data / Repository implement Domain
      ..registerLazySingleton<OnBoardingRepo>(
        () => OnBoardingRepoImpl(localDataSource: getIt()),
      )
      //Todo=>  Data / DataServices
      ..registerLazySingleton<OnBoardingLocalDataSource>(
        () => OnBoardingLocalDataSrcImpl(prefs: getIt()),
      )
      ..registerLazySingleton<SharedPreferences>(() => prefs);
  }

//! fetch all GetIt functions.
  static T get<T extends Object>() {
    return getIt.get<T>();
  }
}
