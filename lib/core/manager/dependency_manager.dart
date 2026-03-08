// ignore_for_file: flutter_style_todos

part of 'managers.dart';

final getIt = GetIt.instance;

class DependenceManager {
  static Future<void> init() async {
    //* Register Weather App Repositories
    //! OnBoarding initial (GetIt) Registration
    await _initOnBoardingRepo();
    //! Weather Screens
    getIt
      ..registerLazySingleton<HomeRepository>(HomeRepoImpl.new)
      ..registerLazySingleton<HoursForecastRepo>(HoursForecastRepoImpl.new)
      ..registerLazySingleton<DailyForeCastRepository>(
        DailyForeCastRepoImpl.new,
      );
    if (kDebugMode) log('initialized Successfully', name: 'Dependency Manager');
  }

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
